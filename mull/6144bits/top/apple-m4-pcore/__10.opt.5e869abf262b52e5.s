// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull50.QvjPckYp/jobs/6144/m108a1/sym/__10.sym.s; SHA-256: d3e53e9951876ea826150d0adacf44342d9ce26cfe3aeaabef4a663a6f88e590
// CFGpreprocessor v1 input=23968d0f3dd59000695c6ca2bd163f66356c2c7a33286a6de4c2cf4a4a3cc1b4 preset=gq2 seed=24 iterations=0 latency=0 contention=0 ooo=0 rob=off
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "3c115c751e27e5943339c7bbf73328973218a6026e48a5192fb10aaa76df0db0", "definitions": 4}]}}, "allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 2, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "3c115c751e27e5943339c7bbf73328973218a6026e48a5192fb10aaa76df0db0", "definitions": 4}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.1875, "optimize_seam": 0, "repeat": 1, "stepsize": 0.47368421052631576, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "3c115c751e27e5943339c7bbf73328973218a6026e48a5192fb10aaa76df0db0", "definitions": 4}]}}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.1875, "optimize_seam": 0, "repeat": 1, "stepsize": 0.47368421052631576, "stride_instructions": 18, "target_window_instructions": 32}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 24, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_6144bits__10", "note": "Recenter selected outer differences before the binary split.", "parent": "mull_6144bits__8", "tags": "radix57, ternary, karatsuba, mixed-parity, short9, signed-carry"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 5.0, "variable_size": true, "window_stage": {"allow_renaming": true, "estimate_performance": false, "factor": 1.1875, "optimize_seam": 0, "repeat": 1, "stepsize": 0.47368421052631576, "stride_instructions": 18, "target_window_instructions": 32}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_6144bits__10
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__8
// @note: Recenter selected outer differences before the binary split.
// @wide-recipe: balanced-grid cube-3-trn-1-0-1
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
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    str x0, [sp, #-16]!
    sub sp, sp, #4, lsl #12
    sub sp, sp, #4064
    add x0, sp, #1, lsl #12
    add x0, x0, #1376
    bl .Lgrid_pack
    add x0, sp, #0
    add x1, sp, #1, lsl #12
    add x1, x1, #1376
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #848
    add x1, sp, #1, lsl #12
    add x1, x1, #1952
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1696
    add x1, sp, #1, lsl #12
    add x1, x1, #2528
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2544
    add x1, sp, #1, lsl #12
    add x1, x1, #3104
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #3392
    add x1, sp, #1, lsl #12
    add x1, x1, #3680
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #144
    add x1, sp, #2, lsl #12
    add x1, x1, #160
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #992
    add x1, sp, #2, lsl #12
    add x1, x1, #736
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #1840
    add x1, sp, #2, lsl #12
    add x1, x1, #1312
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #2688
    add x1, sp, #2, lsl #12
    add x1, x1, #1888
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #3536
    add x1, sp, #2, lsl #12
    add x1, x1, #2464
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #288
    add x1, sp, #2, lsl #12
    add x1, x1, #3040
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #1136
    add x1, sp, #2, lsl #12
    add x1, x1, #3616
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #1984
    add x1, sp, #3, lsl #12
    add x1, x1, #96
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #2832
    add x1, sp, #3, lsl #12
    add x1, x1, #672
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #3680
    add x1, sp, #3, lsl #12
    add x1, x1, #1248
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #3, lsl #12
    add x0, x0, #432
    add x1, sp, #3, lsl #12
    add x1, x1, #1824
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #3, lsl #12
    add x0, x0, #1280
    add x1, sp, #3, lsl #12
    add x1, x1, #2400
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    add x0, x0, #320
    bl .Lwk_fused_short9
    add x0, sp, #3, lsl #12
    add x0, x0, #2128
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    bl .Lwk_raw_streams
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    bl .Lgrid_project_pair
    add x0, sp, #4, lsl #12
    add x0, x0, #2336
    add x1, sp, #560
    bl .Lgrid_project_sum
    ldr x0, [sp, #20448]
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #3456
    bl .Lgrid_carry
    add sp, sp, #4064
    add sp, sp, #4, lsl #12
    add sp, sp, #16
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size mul6144, .-mul6144
.p2align 6
.Lgrid_pack:
    add x10, x1, #256
    add x11, x2, #256
    add x12, x1, #512
    add x13, x2, #512
    adr x3, .Lgrid_round
    ldr q31, [x3]
    ldr q28, [x3, #16]
    ldur x6, [x1, #0]
    lsl x3, x6, #7
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #7]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #0]
    lsl x3, x6, #7
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #7]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #0]
    str q1, [x0, #144]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #288]
    str q2, [x0, #576]
    str q3, [x0, #720]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #864]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1152]
    str q17, [x0, #1296]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1440]
    ldur d12, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1728]
    str q5, [x0, #1872]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2016]
    str q6, [x0, #2304]
    str q7, [x0, #2448]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2592]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2880]
    str q17, [x0, #3024]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3168]
    ldur d12, [x12, #0]
    ldur d30, [x13, #0]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x12, #1]
    ldur d30, [x13, #1]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #8]
    ldur d30, [x13, #8]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #129]
    ldur d30, [x13, #129]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #136]
    ldur d30, [x13, #136]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3456]
    str q9, [x0, #3600]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3744]
    str q10, [x0, #4032]
    str q11, [x0, #4176]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4320]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4608]
    str q17, [x0, #4752]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4896]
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
    str q12, [x0, #5184]
    str q13, [x0, #5328]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5472]
    str q14, [x0, #5760]
    str q15, [x0, #5904]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6048]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6336]
    str q17, [x0, #6480]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6624]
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
    str q12, [x0, #6912]
    str q13, [x0, #7056]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7200]
    str q14, [x0, #7488]
    str q15, [x0, #7632]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7776]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8064]
    str q17, [x0, #8208]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8352]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8640]
    str q13, [x0, #8784]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #8928]
    str q14, [x0, #9216]
    str q15, [x0, #9360]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9504]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9792]
    str q17, [x0, #9936]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10080]
    ldur x6, [x1, #14]
    lsl x3, x6, #5
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #21]
    lsl x4, x6, #4
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #14]
    lsl x3, x6, #5
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #21]
    lsl x4, x6, #4
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #16]
    str q1, [x0, #160]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #304]
    str q2, [x0, #592]
    str q3, [x0, #736]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #880]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1168]
    str q17, [x0, #1312]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1456]
    ldur d12, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1744]
    str q5, [x0, #1888]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2032]
    str q6, [x0, #2320]
    str q7, [x0, #2464]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2608]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2896]
    str q17, [x0, #3040]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3184]
    ldur d12, [x12, #15]
    ldur d30, [x13, #15]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #22]
    ldur d30, [x13, #22]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #143]
    ldur d30, [x13, #143]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #150]
    ldur d30, [x13, #150]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3472]
    str q9, [x0, #3616]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3760]
    str q10, [x0, #4048]
    str q11, [x0, #4192]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4336]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4624]
    str q17, [x0, #4768]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4912]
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
    str q12, [x0, #5200]
    str q13, [x0, #5344]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5488]
    str q14, [x0, #5776]
    str q15, [x0, #5920]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6064]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6352]
    str q17, [x0, #6496]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6640]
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
    str q12, [x0, #6928]
    str q13, [x0, #7072]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7216]
    str q14, [x0, #7504]
    str q15, [x0, #7648]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7792]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8080]
    str q17, [x0, #8224]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8368]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8656]
    str q13, [x0, #8800]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #8944]
    str q14, [x0, #9232]
    str q15, [x0, #9376]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9520]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9808]
    str q17, [x0, #9952]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10096]
    ldur x6, [x1, #28]
    lsl x3, x6, #3
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #35]
    lsl x4, x6, #2
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #28]
    lsl x3, x6, #3
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #35]
    lsl x4, x6, #2
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #32]
    str q1, [x0, #176]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #320]
    str q2, [x0, #608]
    str q3, [x0, #752]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #896]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1184]
    str q17, [x0, #1328]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1472]
    ldur d12, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1760]
    str q5, [x0, #1904]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2048]
    str q6, [x0, #2336]
    str q7, [x0, #2480]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2624]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2912]
    str q17, [x0, #3056]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3200]
    ldur d12, [x12, #29]
    ldur d30, [x13, #29]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #36]
    ldur d30, [x13, #36]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #157]
    ldur d30, [x13, #157]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #164]
    ldur d30, [x13, #164]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3488]
    str q9, [x0, #3632]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3776]
    str q10, [x0, #4064]
    str q11, [x0, #4208]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4352]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4640]
    str q17, [x0, #4784]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4928]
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
    str q12, [x0, #5216]
    str q13, [x0, #5360]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5504]
    str q14, [x0, #5792]
    str q15, [x0, #5936]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6080]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6368]
    str q17, [x0, #6512]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6656]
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
    str q12, [x0, #6944]
    str q13, [x0, #7088]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7232]
    str q14, [x0, #7520]
    str q15, [x0, #7664]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7808]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8096]
    str q17, [x0, #8240]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8384]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8672]
    str q13, [x0, #8816]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #8960]
    str q14, [x0, #9248]
    str q15, [x0, #9392]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9536]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9824]
    str q17, [x0, #9968]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10112]
    ldur x6, [x1, #42]
    lsl x3, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #49]
    mov x4, x6
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #42]
    lsl x3, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #49]
    mov x4, x6
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #48]
    str q1, [x0, #192]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #336]
    str q2, [x0, #624]
    str q3, [x0, #768]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #912]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1200]
    str q17, [x0, #1344]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1488]
    ldur d12, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1776]
    str q5, [x0, #1920]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2064]
    str q6, [x0, #2352]
    str q7, [x0, #2496]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2640]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2928]
    str q17, [x0, #3072]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3216]
    ldur d12, [x12, #43]
    ldur d30, [x13, #43]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #50]
    ldur d30, [x13, #50]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #171]
    ldur d30, [x13, #171]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x12, #172]
    ldur d30, [x13, #172]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #179]
    ldur d30, [x13, #179]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3504]
    str q9, [x0, #3648]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3792]
    str q10, [x0, #4080]
    str q11, [x0, #4224]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4368]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4656]
    str q17, [x0, #4800]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4944]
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
    str q12, [x0, #5232]
    str q13, [x0, #5376]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5520]
    str q14, [x0, #5808]
    str q15, [x0, #5952]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6096]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6384]
    str q17, [x0, #6528]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6672]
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
    str q12, [x0, #6960]
    str q13, [x0, #7104]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7248]
    str q14, [x0, #7536]
    str q15, [x0, #7680]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7824]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8112]
    str q17, [x0, #8256]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8400]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8688]
    str q13, [x0, #8832]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #8976]
    str q14, [x0, #9264]
    str q15, [x0, #9408]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9552]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9840]
    str q17, [x0, #9984]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10128]
    ldur x6, [x1, #56]
    ldur x7, [x1, #64]
    extr x3, x7, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #64]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #56]
    ldur x7, [x2, #64]
    extr x3, x7, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #64]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #64]
    str q1, [x0, #208]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #352]
    str q2, [x0, #640]
    str q3, [x0, #784]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #928]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1216]
    str q17, [x0, #1360]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1504]
    ldur d12, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1792]
    str q5, [x0, #1936]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2080]
    str q6, [x0, #2368]
    str q7, [x0, #2512]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2656]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2944]
    str q17, [x0, #3088]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3232]
    ldur d12, [x12, #57]
    ldur d30, [x13, #57]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x12, #58]
    ldur d30, [x13, #58]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #65]
    ldur d30, [x13, #65]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #186]
    ldur d30, [x13, #186]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #193]
    ldur d30, [x13, #193]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3520]
    str q9, [x0, #3664]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3808]
    str q10, [x0, #4096]
    str q11, [x0, #4240]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4384]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4672]
    str q17, [x0, #4816]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4960]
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
    str q12, [x0, #5248]
    str q13, [x0, #5392]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5536]
    str q14, [x0, #5824]
    str q15, [x0, #5968]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6112]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6400]
    str q17, [x0, #6544]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6688]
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
    str q12, [x0, #6976]
    str q13, [x0, #7120]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7264]
    str q14, [x0, #7552]
    str q15, [x0, #7696]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7840]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8128]
    str q17, [x0, #8272]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8416]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8704]
    str q13, [x0, #8848]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #8992]
    str q14, [x0, #9280]
    str q15, [x0, #9424]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9568]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9856]
    str q17, [x0, #10000]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10144]
    ldur x6, [x1, #71]
    lsl x3, x6, #5
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #78]
    lsl x4, x6, #4
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #71]
    lsl x3, x6, #5
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #78]
    lsl x4, x6, #4
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #80]
    str q1, [x0, #224]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #368]
    str q2, [x0, #656]
    str q3, [x0, #800]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #944]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1232]
    str q17, [x0, #1376]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1520]
    ldur d12, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1808]
    str q5, [x0, #1952]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2096]
    str q6, [x0, #2384]
    str q7, [x0, #2528]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2672]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2960]
    str q17, [x0, #3104]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3248]
    ldur d12, [x12, #72]
    ldur d30, [x13, #72]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #79]
    ldur d30, [x13, #79]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #200]
    ldur d30, [x13, #200]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #207]
    ldur d30, [x13, #207]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3536]
    str q9, [x0, #3680]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3824]
    str q10, [x0, #4112]
    str q11, [x0, #4256]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4400]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4688]
    str q17, [x0, #4832]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4976]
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
    str q12, [x0, #5264]
    str q13, [x0, #5408]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5552]
    str q14, [x0, #5840]
    str q15, [x0, #5984]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6416]
    str q17, [x0, #6560]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6704]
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
    str q12, [x0, #6992]
    str q13, [x0, #7136]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7280]
    str q14, [x0, #7568]
    str q15, [x0, #7712]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7856]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8144]
    str q17, [x0, #8288]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8432]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8720]
    str q13, [x0, #8864]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #9008]
    str q14, [x0, #9296]
    str q15, [x0, #9440]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9584]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9872]
    str q17, [x0, #10016]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10160]
    ldur x6, [x1, #85]
    lsl x3, x6, #3
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #92]
    lsl x4, x6, #2
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #85]
    lsl x3, x6, #3
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #92]
    lsl x4, x6, #2
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #96]
    str q1, [x0, #240]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #384]
    str q2, [x0, #672]
    str q3, [x0, #816]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #960]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1248]
    str q17, [x0, #1392]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1536]
    ldur d12, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1824]
    str q5, [x0, #1968]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2112]
    str q6, [x0, #2400]
    str q7, [x0, #2544]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2688]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2976]
    str q17, [x0, #3120]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3264]
    ldur d12, [x12, #86]
    ldur d30, [x13, #86]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #93]
    ldur d30, [x13, #93]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #214]
    ldur d30, [x13, #214]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #221]
    ldur d30, [x13, #221]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3552]
    str q9, [x0, #3696]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3840]
    str q10, [x0, #4128]
    str q11, [x0, #4272]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4416]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4704]
    str q17, [x0, #4848]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #4992]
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
    str q12, [x0, #5280]
    str q13, [x0, #5424]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5568]
    str q14, [x0, #5856]
    str q15, [x0, #6000]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6144]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6432]
    str q17, [x0, #6576]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6720]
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
    str q12, [x0, #7008]
    str q13, [x0, #7152]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7296]
    str q14, [x0, #7584]
    str q15, [x0, #7728]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7872]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8160]
    str q17, [x0, #8304]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8448]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8736]
    str q13, [x0, #8880]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #9024]
    str q14, [x0, #9312]
    str q15, [x0, #9456]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9600]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9888]
    str q17, [x0, #10032]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10176]
    ldur x6, [x1, #99]
    lsl x3, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #106]
    mov x4, x6
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #99]
    lsl x3, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #106]
    mov x4, x6
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #112]
    str q1, [x0, #256]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #400]
    str q2, [x0, #688]
    str q3, [x0, #832]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #976]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1264]
    str q17, [x0, #1408]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1552]
    ldur d12, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1840]
    str q5, [x0, #1984]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2128]
    str q6, [x0, #2416]
    str q7, [x0, #2560]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2704]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #2992]
    str q17, [x0, #3136]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3280]
    ldur d12, [x12, #100]
    ldur d30, [x13, #100]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #107]
    ldur d30, [x13, #107]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #228]
    ldur d30, [x13, #228]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x12, #229]
    ldur d30, [x13, #229]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #236]
    ldur d30, [x13, #236]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3568]
    str q9, [x0, #3712]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3856]
    str q10, [x0, #4144]
    str q11, [x0, #4288]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4432]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4720]
    str q17, [x0, #4864]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #5008]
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
    str q12, [x0, #5296]
    str q13, [x0, #5440]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5584]
    str q14, [x0, #5872]
    str q15, [x0, #6016]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6448]
    str q17, [x0, #6592]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6736]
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
    str q12, [x0, #7024]
    str q13, [x0, #7168]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7312]
    str q14, [x0, #7600]
    str q15, [x0, #7744]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7888]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8176]
    str q17, [x0, #8320]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8464]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8752]
    str q13, [x0, #8896]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #9040]
    str q14, [x0, #9328]
    str q15, [x0, #9472]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9616]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9904]
    str q17, [x0, #10048]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10192]
    ldur x6, [x1, #113]
    ldur x7, [x1, #121]
    extr x3, x7, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x1, #121]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d0, x3
    mov v0.d[1], x4
    srshl v0.4s, v0.4s, v31.4s
    ldur x6, [x2, #113]
    ldur x7, [x2, #121]
    extr x3, x7, x6, #1
    bfxil x3, x3, #4, #32
    ldur x6, [x2, #121]
    lsl x4, x6, #6
    bfxil x4, x4, #4, #32
    fmov d1, x3
    mov v1.d[1], x4
    srshl v1.4s, v1.4s, v31.4s
    ldur d12, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v2.2d, v12.2d, v13.2d
    zip2 v3.2d, v12.2d, v13.2d
    str q0, [x0, #128]
    str q1, [x0, #272]
    addp v20.4s, v0.4s, v1.4s
    str q20, [x0, #416]
    str q2, [x0, #704]
    str q3, [x0, #848]
    addp v20.4s, v2.4s, v3.4s
    str q20, [x0, #992]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    str q16, [x0, #1280]
    str q17, [x0, #1424]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #1568]
    ldur d12, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v4.2d, v12.2d, v13.2d
    zip2 v5.2d, v12.2d, v13.2d
    ldur d12, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #249]
    ldur d30, [x11, #249]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v6.2d, v12.2d, v13.2d
    zip2 v7.2d, v12.2d, v13.2d
    str q4, [x0, #1856]
    str q5, [x0, #2000]
    addp v20.4s, v4.4s, v5.4s
    str q20, [x0, #2144]
    str q6, [x0, #2432]
    str q7, [x0, #2576]
    addp v20.4s, v6.4s, v7.4s
    str q20, [x0, #2720]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    str q16, [x0, #3008]
    str q17, [x0, #3152]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #3296]
    ldur d12, [x12, #114]
    ldur d30, [x13, #114]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #5
    ldur d12, [x12, #115]
    ldur d30, [x13, #115]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #25
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #122]
    ldur d30, [x13, #122]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v8.2d, v12.2d, v13.2d
    zip2 v9.2d, v12.2d, v13.2d
    ldur d12, [x12, #243]
    ldur d30, [x13, #243]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #27
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x12, #248]
    ldur d30, [x13, #248]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #16
    ushr v30.2d, v13.2d, #44
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    zip1 v10.2d, v12.2d, v13.2d
    zip2 v11.2d, v12.2d, v13.2d
    str q8, [x0, #3584]
    str q9, [x0, #3728]
    addp v20.4s, v8.4s, v9.4s
    str q20, [x0, #3872]
    str q10, [x0, #4160]
    str q11, [x0, #4304]
    addp v20.4s, v10.4s, v11.4s
    str q20, [x0, #4448]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    str q16, [x0, #4736]
    str q17, [x0, #4880]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #5024]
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
    str q12, [x0, #5312]
    str q13, [x0, #5456]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #5600]
    str q14, [x0, #5888]
    str q15, [x0, #6032]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #6176]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #6464]
    str q17, [x0, #6608]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #6752]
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
    str q12, [x0, #7040]
    str q13, [x0, #7184]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #7328]
    str q14, [x0, #7616]
    str q15, [x0, #7760]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #7904]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #8192]
    str q17, [x0, #8336]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #8480]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    str q12, [x0, #8768]
    str q13, [x0, #8912]
    addp v20.4s, v12.4s, v13.4s
    str q20, [x0, #9056]
    str q14, [x0, #9344]
    str q15, [x0, #9488]
    addp v20.4s, v14.4s, v15.4s
    str q20, [x0, #9632]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #9920]
    str q17, [x0, #10064]
    addp v20.4s, v16.4s, v17.4s
    str q20, [x0, #10208]
    ret
.p2align 6
.Lgrid_project_pair:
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
    ret
.p2align 6
.Lgrid_project_sum:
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
    ret
.p2align 6
.Lgrid_carry:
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
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #160]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #176]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #192]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #208]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #224]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    ldp x8, x15, [x2, #240]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #256]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    ldp x8, x15, [x2, #272]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #288]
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
    ldp x5, x6, [x1, #96]
    ldp x8, x15, [x2, #304]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #320]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #160]
    ldp x8, x15, [x2, #336]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #176]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #352]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #224]
    ldp x8, x15, [x2, #368]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #240]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #384]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #288]
    ldp x8, x15, [x2, #400]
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
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #416]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #432]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #448]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #464]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #480]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    ldp x8, x15, [x2, #496]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    ldp x8, x15, [x2, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #96]
    ldp x8, x15, [x2, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #112]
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
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x3, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #15
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #49, #8
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #160]
    ldp x8, x15, [x2, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #176]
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
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x3, x11, #13, #44
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #224]
    ldp x8, x15, [x2, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #240]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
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
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #160]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #176]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #192]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #208]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
                                                 // Expected cycles: 9
                                                 // Expected IPC:    4.22
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x8, x13, [x2, #224]                  // *.............................
        ldp x5, x6, [x1, #448]                   // *.............................
        sub x8, x8, x5                           // *.............................
        add x16, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // .*............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x16, asr       #28          // .*............................
        ldp x8, x15, [x2, #240]                  // .*............................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x12, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #464]                   // ..*...........................
        sub x13, x13, x5                         // ...*..........................
        add x17, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x13, x13, x7                         // ...*..........................
        add x9, x13, x17, asr       #28          // ....*.........................
        bfi x5, x9, #29, #28                     // ....*.........................
        and x5, x5, #0x1ffffffffffffff           // ....*.........................
        add x13, x5, x10, asr         #28        // ....*.........................
        ldp x5, x6, [x1, #480]                   // .....*........................
        sub x8, x8, x5                           // .....*........................
        add x17, x7, x5, asr         #1          // .....*........................
        add x5, x5, x7, lsl         #1           // .....*........................
        sub x8, x8, x6                           // ......*.......................
        add x10, x8, x17, asr         #28        // ......*.......................
        bfi x5, x10, #29, #28                    // ......*.......................
        and x5, x5, #0x1ffffffffffffff           // ......*.......................
        add x14, x5, x9, asr         #28         // .......*......................
        ldp x5, x7, [x1, #496]                   // .......*......................
        sub x15, x15, x5                         // .......*......................
        add x16, x6, x5, asr       #1            // .......*......................
        add x5, x5, x6, lsl       #1             // ........*.....................
        sub x15, x15, x7                         // ........*.....................
        add x9, x15, x16, asr       #28          // ........*.....................
        bfi x5, x9, #29, #28                     // ........*.....................
        and x5, x5, #0x1ffffffffffffff           // .........*....................
        add x15, x5, x10, asr       #28          // .........*....................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x8, x13, [x2, #224]             // *..............................
        // ldp x5, x6, [x1, #448]              // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x16, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x10, x8, x16, asr   #28         // .*.............................
        // add x5, x5, x7, lsl   #1            // .*.............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #464]              // ..*............................
        // sub x13, x13, x5                    // ...*...........................
        // sub x13, x13, x7                    // ...*...........................
        // add x16, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x16, asr   #28         // ....*..........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // ....*..........................
        // add x13, x5, x10, asr   #28         // ....*..........................
        // ldp x5, x6, [x1, #480]              // .....*.........................
        // ldp x8, x15, [x2, #240]             // .*.............................
        // sub x8, x8, x5                      // .....*.........................
        // add x16, x7, x5, asr   #1           // .....*.........................
        // sub x8, x8, x6                      // ......*........................
        // add x5, x5, x7, lsl   #1            // .....*.........................
        // add x10, x8, x16, asr   #28         // ......*........................
        // bfi x5, x10, #29, #28               // ......*........................
        // and x5, x5, #0x1ffffffffffffff      // ......*........................
        // add x14, x5, x9, asr   #28          // .......*.......................
        // ldp x5, x7, [x1, #496]              // .......*.......................
        // sub x15, x15, x5                    // .......*.......................
        // sub x15, x15, x7                    // ........*......................
        // add x16, x6, x5, asr   #1           // .......*.......................
        // add x5, x5, x6, lsl   #1            // ........*......................
        // add x9, x15, x16, asr   #28         // ........*......................
        // bfi x5, x9, #29, #28                // ........*......................
        // and x5, x5, #0x1ffffffffffffff      // .........*.....................
        // add x15, x5, x10, asr   #28         // .........*.....................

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
                                                 // Expected cycles: 9
                                                 // Expected IPC:    4.22
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x8, x13, [x2, #256]                  // *.............................
        ldp x5, x6, [x1, #0]                     // *.............................
        sub x8, x8, x5                           // *.............................
        add x16, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // .*............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x16, asr       #28          // .*............................
        ldp x8, x15, [x2, #272]                  // .*............................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x12, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #16]                    // ..*...........................
        sub x13, x13, x5                         // ...*..........................
        add x17, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x13, x13, x7                         // ...*..........................
        add x9, x13, x17, asr       #28          // ....*.........................
        bfi x5, x9, #29, #28                     // ....*.........................
        and x5, x5, #0x1ffffffffffffff           // ....*.........................
        add x13, x5, x10, asr         #28        // ....*.........................
        ldp x5, x6, [x1, #32]                    // .....*........................
        sub x8, x8, x5                           // .....*........................
        add x17, x7, x5, asr         #1          // .....*........................
        add x5, x5, x7, lsl         #1           // .....*........................
        sub x8, x8, x6                           // ......*.......................
        add x10, x8, x17, asr         #28        // ......*.......................
        bfi x5, x10, #29, #28                    // ......*.......................
        and x5, x5, #0x1ffffffffffffff           // ......*.......................
        add x14, x5, x9, asr         #28         // .......*......................
        ldp x5, x7, [x1, #48]                    // .......*......................
        sub x15, x15, x5                         // .......*......................
        add x16, x6, x5, asr       #1            // .......*......................
        add x5, x5, x6, lsl       #1             // ........*.....................
        sub x15, x15, x7                         // ........*.....................
        add x9, x15, x16, asr       #28          // ........*.....................
        bfi x5, x9, #29, #28                     // ........*.....................
        and x5, x5, #0x1ffffffffffffff           // .........*....................
        add x15, x5, x10, asr       #28          // .........*....................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x8, x13, [x2, #256]             // *..............................
        // ldp x5, x6, [x1, #0]                // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x16, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x10, x8, x16, asr   #28         // .*.............................
        // add x5, x5, x7, lsl   #1            // .*.............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #16]               // ..*............................
        // sub x13, x13, x5                    // ...*...........................
        // sub x13, x13, x7                    // ...*...........................
        // add x16, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x16, asr   #28         // ....*..........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // ....*..........................
        // add x13, x5, x10, asr   #28         // ....*..........................
        // ldp x5, x6, [x1, #32]               // .....*.........................
        // ldp x8, x15, [x2, #272]             // .*.............................
        // sub x8, x8, x5                      // .....*.........................
        // add x16, x7, x5, asr   #1           // .....*.........................
        // sub x8, x8, x6                      // ......*........................
        // add x5, x5, x7, lsl   #1            // .....*.........................
        // add x10, x8, x16, asr   #28         // ......*........................
        // bfi x5, x10, #29, #28               // ......*........................
        // and x5, x5, #0x1ffffffffffffff      // ......*........................
        // add x14, x5, x9, asr   #28          // .......*.......................
        // ldp x5, x7, [x1, #48]               // .......*.......................
        // sub x15, x15, x5                    // .......*.......................
        // sub x15, x15, x7                    // ........*......................
        // add x16, x6, x5, asr   #1           // .......*.......................
        // add x5, x5, x6, lsl   #1            // ........*......................
        // add x9, x15, x16, asr   #28         // ........*......................
        // bfi x5, x9, #29, #28                // ........*......................
        // and x5, x5, #0x1ffffffffffffff      // .........*.....................
        // add x15, x5, x10, asr   #28         // .........*.....................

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
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #288]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #96]
    ldp x8, x15, [x2, #304]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #112]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #320]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #160]
    ldp x8, x15, [x2, #336]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #176]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #352]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #224]
    ldp x8, x15, [x2, #368]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #240]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #384]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #288]
    ldp x8, x15, [x2, #400]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #304]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #416]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #432]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #448]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #464]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #480]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    ldp x8, x15, [x2, #496]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #0]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    sub x13, x13, x5
    add x16, x6, x5, asr #1
    sub x13, x13, x7
    add x5, x5, x6, lsl #1
    add x9, x13, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    ldp x8, x15, [x2, #16]
    sub x8, x8, x5
    add x16, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x16, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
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
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x3, x11, #21, #36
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
    ldp x5, x6, [x1, #96]
    ldp x8, x15, [x2, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #160]
    ldp x8, x15, [x2, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #176]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #224]
    ldp x8, x15, [x2, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #240]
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
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x3, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #23
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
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
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x3, x11, #5, #52
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #160]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #176]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #192]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #208]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #224]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    ldp x8, x15, [x2, #240]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #256]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    ldp x8, x15, [x2, #272]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #288]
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
    ldp x5, x6, [x1, #96]
    ldp x8, x15, [x2, #304]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #320]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #160]
    ldp x8, x15, [x2, #336]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #176]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #352]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #224]
    ldp x8, x15, [x2, #368]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #240]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #384]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #288]
    ldp x8, x15, [x2, #400]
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
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x2, #416]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #336]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #352]
    ldp x8, x15, [x2, #432]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #368]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x2, #448]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #400]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #416]
    ldp x8, x15, [x2, #464]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #432]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #480]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    ldp x8, x15, [x2, #496]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    ldp x8, x15, [x2, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    ret
.p2align 6
.Lwk_fused_short9:
    ldp q0, q1, [x1, #0]
    ldr q2, [x1, #128]
    ldp q3, q4, [x2, #0]
    ldp w12, w13, [x3, #40]
    ldp q5, q6, [x1, #32]
    ldp w4, w29, [x3, #16]
    ldp q7, q8, [x2, #32]
    ldp w10, w11, [x3, #24]
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ldp q12, q13, [x1, #64]
    ldp w6, w7, [x3, #32]
    ldp q14, q15, [x1, #96]
    ldp q16, q17, [x2, #96]
    ldp w1, w2, [x3, #0]
    ext v18.16B, v0.16B, v0.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    ldp w8, w9, [x3, #8]
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull v22.2D, v0.2S, v3.2S
    ext v23.16B, v1.16B, v5.16B, #8
    smull2 v24.2D, v1.4S, v7.4S
    smlal v19.2D, v18.2S, v3.2S
    smull x24, w4, w10
    smull v18.2D, v18.2S, v4.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w29, w13
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x24, w29, w12, x24
    smull v25.2D, v0.2S, v4.2S
    smull x27, w6, w13
    sub v26.4S, v0.4S, v23.4S
    smlal2 v18.2D, v21.4S, v3.4S
    smull x28, w7, w13
    smlal2 v18.2D, v1.4S, v4.4S
    ext v27.16B, v4.16B, v7.16B, #8
    smaddl x26, w6, w12, x26
    ext v28.16B, v4.16B, v4.16B, #8
    smlal v24.2D, v5.2S, v7.2S
    smull x14, w1, w8
    sub v21.4S, v21.4S, v5.4S
    sub v28.4S, v28.4S, v7.4S
    smull x15, w1, w9
    smlal2 v25.2D, v0.4S, v3.4S
    sub v29.4S, v3.4S, v27.4S
    smull x16, w1, w10
    add v30.2D, v19.2D, v20.2D
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w29
    add v31.2D, v22.2D, v18.2D
    smaddl x21, w4, w9, x21
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v18.2D, v21.4S, v29.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v21.16B, v21.16B, v26.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smaddl x27, w7, w12, x27
    smlsl v31.2D, v26.2S, v29.2S
    sub w10, w10, w13
    ldp w12, w13, [x3, #88]
    smlal v25.2D, v1.2S, v3.2S
    smaddl x21, w29, w11, x21
    sub w2, w2, w6
    ext v29.16B, v29.16B, v29.16B, #8
    smaddl x16, w4, w8, x16
    smull2 v23.2D, v23.4S, v7.4S
    stp q22, q19, [x0, #-320]
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #80]
    smlsl v30.2D, v26.2S, v29.2S
    sub w8, w8, w11
    sub w4, w4, w7
    smlsl2 v30.2D, v26.4S, v29.4S
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smull2 v19.2D, v12.4S, v10.4S
    smsubl x20, w4, w8, x20
    smull v22.2D, v6.2S, v9.2S
    ext v29.16B, v29.16B, v29.16B, #8
    sub v28.2D, v24.2D, v28.2D
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #240]
    add v28.2D, v25.2D, v28.2D
    smlsl v28.2D, v21.2S, v29.2S
    smlsl2 v28.2D, v26.4S, v29.4S
    smsubl x19, w2, w8, x19
    smlal2 v23.2D, v5.4S, v27.4S
    ext v27.16B, v9.16B, v10.16B, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #48]
    smull2 v29.2D, v5.4S, v7.4S
    ext v26.16B, v12.16B, v13.16B, #8
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #72]
    stp q25, q31, [x0, #-288]
    smlal v19.2D, v13.2S, v10.2S
    smsubl x21, w4, w9, x21
    ldp w4, w29, [x3, #64]
    ldp w8, w9, [x3, #56]
    smlal2 v22.2D, v6.4S, v8.4S
    smull x22, w6, w13
    smull x23, w5, w13
    ext v31.16B, v6.16B, v6.16B, #8
    sub v25.4S, v8.4S, v27.4S
    smull x15, w2, w10
    smlal v22.2D, v12.2S, v8.2S
    smull x7, w29, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smaddl x25, w5, w12, x22
    sub v21.4S, v6.4S, v26.4S
    smull x14, w4, w10
    smlal v29.2D, v31.2S, v8.2S
    stp x19, x20, [x0, #272]
    stp x16, x17, [x0, #256]
    smull v31.2D, v31.2S, v9.2S
    stp q30, q28, [x0, #-256]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    ext v28.16B, v6.16B, v12.16B, #8
    smlal v23.2D, v6.2S, v8.2S
    smull x22, w1, w10
    add v24.2D, v24.2D, v22.2D
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v30.2D, v12.2S, v9.2S
    add x24, x24, x28
    smlal2 v19.2D, v13.4S, v9.4S
    smaddl x19, w2, w9, x22
    smlal2 v31.2D, v28.4S, v8.4S
    sub w2, w2, w6
    add v20.2D, v20.2D, v29.2D
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v18.2D, v18.2D, v23.2D
    smaddl x17, w6, w12, x7
    smlal2 v31.2D, v12.4S, v9.4S
    sub w4, w4, w5
    smlal v30.2D, v26.2S, v10.2S
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    sub v28.4S, v28.4S, v13.4S
    smlal2 v30.2D, v26.4S, v9.4S
    smaddl x27, w1, w8, x27
    add v22.2D, v22.2D, v19.2D
    sub w8, w8, w11
    add x16, x20, x17
    add v23.2D, v23.2D, v31.2D
    smlsl2 v31.2D, v28.4S, v25.4S
    smaddl x15, w29, w11, x15
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x13, w2, w9, x16
    smlsl v23.2D, v21.2S, v25.2S
    add v29.2D, v29.2D, v30.2D
    add x21, x21, x27
    stp x21, x24, [x0, #288]
    smsubl x22, w4, w8, x13
    smull2 v26.2D, v26.4S, v10.4S
    stp q24, q23, [x0, #-192]
    ldp w19, w13, [x3, #136]
    sub w1, w1, w29
    add x27, x27, x15
    ext v23.16B, v28.16B, v21.16B, #8
    ldp w7, w5, [x3, #128]
    smsubl x15, w4, w9, x15
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smaddl x16, w29, w12, x14
    ldp w20, w29, [x3, #112]
    smaddl x16, w6, w11, x16
    ldp w21, w11, [x3, #120]
    smlsl v29.2D, v28.2S, v25.2S
    stp q18, q20, [x0, #-224]
    smull v20.2D, v14.2S, v17.2S
    smlal2 v26.2D, v13.4S, v27.4S
    smsubl x27, w1, w8, x27
    stp x26, x27, [x0, #304]
    sub v0.4S, v0.4S, v6.4S
    smsubl x14, w1, w10, x22
    smlal v26.2D, v14.2S, v16.2S
    smull2 v27.2D, v13.4S, v10.4S
    ldp w24, w12, [x3, #96]
    smsubl x15, w2, w10, x15
    ext v18.16B, v9.16B, v9.16B, #8
    add x28, x28, x16
    smsubl x28, w1, w9, x28
    sub v18.4S, v18.4S, v10.4S
    ldp w26, w9, [x3, #104]
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smsubl x16, w4, w10, x16
    sub v1.4S, v1.4S, v12.4S
    smull x27, w29, w13
    smlal2 v20.2D, v14.4S, v16.4S
    smsubl x28, w2, w8, x28
    stp q29, q22, [x0, #-160]
    stp x28, x14, [x0, #320]
    smlal v20.2D, v15.2S, v16.2S
    sub w10, w24, w29
    smull2 v22.2D, v15.4S, v11.4S
    smaddl x27, w7, w19, x27
    ext v29.16B, v16.16B, v17.16B, #8
    smlsl2 v30.2D, v28.4S, v18.4S
    smull x28, w7, w13
    ext v18.16B, v14.16B, v15.16B, #8
    smlal v27.2D, v14.2S, v29.2S
    smlal v27.2D, v18.2S, v16.2S
    ext v28.16B, v15.16B, v2.16B, #8
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smull x6, w20, w21
    smull x22, w24, w21
    sub w8, w21, w13
    smlal2 v22.2D, v28.4S, v21.4S
    sub v5.4S, v5.4S, v13.4S
    smlal2 v22.2D, v2.4S, v17.4S
    add v31.2D, v31.2D, v26.2D
    smaddl x1, w24, w9, x23
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x4, w24, w26, x25
    smull2 v25.2D, v18.4S, v29.4S
    sub v3.4S, v3.4S, v8.4S
    sub v8.4S, v8.4S, v16.4S
    sub w25, w26, w11
    smull x24, w12, w21
    smlal2 v23.2D, v15.4S, v17.4S
    sub v7.4S, v7.4S, v10.4S
    add v19.2D, v19.2D, v20.2D
    smaddl x2, w12, w9, x22
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smaddl x24, w20, w9, x24
    smlal2 v25.2D, v15.4S, v21.4S
    smaddl x24, w29, w11, x24
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x21, w20, w26, x2
    add v20.2D, v20.2D, v22.2D
    add x14, x4, x24
    smaddl x23, w12, w26, x1
    smlal2 v24.2D, v2.4S, v21.4S
    add x17, x17, x21
    add v26.2D, v26.2D, v23.2D
    add x16, x16, x23
    smaddl x27, w5, w11, x27
    smsubl x22, w10, w25, x14
    sub v4.4S, v4.4S, v9.4S
    sub w2, w12, w7
    ldp w14, w12, [x3, #80]
    sub v28.4S, v14.4S, v28.4S
    sub w9, w9, w19
    sub w4, w20, w5
    smaddl x28, w5, w19, x28
    add x21, x21, x27
    smaddl x26, w29, w19, x6
    add x1, x17, x27
    sub v21.4S, v16.4S, v21.4S
    smull2 v16.2D, v2.4S, v11.4S
    add v23.2D, v23.2D, v24.2D
    add x24, x24, x28
    sub v18.4S, v18.4S, v2.4S
    add x20, x22, x28
    add v30.2D, v30.2D, v27.2D
    stp x27, x28, [x0, #496]
    smlsl v26.2D, v28.2S, v21.2S
    smsubl x21, w2, w9, x21
    sub v29.4S, v29.4S, v11.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    stp x15, x16, [x0, #336]
    smull x29, w5, w13
    add v27.2D, v27.2D, v25.2D
    smlsl2 v20.2D, v28.4S, v21.4S
    ext v21.16B, v29.16B, v21.16B, #8
    sub w6, w12, w5
    smaddl x26, w7, w11, x26
    smlsl2 v20.2D, v18.4S, v21.4S
    sub w27, w14, w7
    str x29, [x0, #512]
    sub v14.4S, v6.4S, v14.4S
    smsubl x21, w4, w25, x21
    smsubl x24, w4, w9, x24
    sub v15.4S, v12.4S, v15.4S
    add x28, x23, x26
    ldp w12, w5, [x3, #88]
    add x26, x26, x29
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x26, w4, w8, x26
    ldp w4, w11, [x3, #112]
    smlsl2 v27.2D, v28.4S, v21.4S
    smsubl x14, w10, w9, x28
    ldp x7, x23, [x0, #320]
    stp q22, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v22.2D, v19.2D, v22.2D
    smsubl x21, w10, w8, x21
    add x16, x16, x26
    ldp w9, w28, [x3, #64]
    smsubl x24, w2, w8, x24
    sub w13, w5, w13
    smlsl2 v23.2D, v28.4S, v29.4S
    sub v11.4S, v10.4S, v11.4S
    sub w12, w12, w19
    smsubl x10, w2, w25, x14
    sub v17.4S, v9.4S, v17.4S
    ldp q9, q10, [x0, #-160]
    str x21, [x0, #472]
    stp x24, x26, [x0, #480]
    ldp x8, x26, [x0, #288]
    stp x10, x21, [x0, #368]
    add v12.2D, v12.2D, v22.2D
    smlsl v20.2D, v28.2S, v21.2S
    add x21, x21, x23
    add x15, x15, x24
    ldp w5, w2, [x3, #96]
    ldp w19, w25, [x3, #48]
    add x14, x10, x29
    add v25.2D, v25.2D, v16.2D
    sub w4, w9, w4
    sub w29, w28, w11
    smlsl v12.2D, v14.2S, v17.2S
    str q16, [x0, #224]
    ldp w10, w11, [x3, #120]
    smlsl2 v22.2D, v15.4S, v11.4S
    sub v2.4S, v13.4S, v2.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    add v16.2D, v27.2D, v16.2D
    add x26, x26, x16
    smsubl x16, w4, w13, x16
    smlsl v12.2D, v15.2S, v8.2S
    add x24, x8, x15
    ldp w8, w9, [x3, #104]
    smsubl x16, w29, w12, x16
    ldp w23, w28, [x3, #72]
    sub w19, w19, w5
    smlsl v22.2D, v2.2S, v11.2S
    add x5, x7, x14
    smsubl x7, w6, w13, x14
    smsubl x21, w19, w13, x21
    add v10.2D, v20.2D, v10.2D
    sub w2, w25, w2
    smlsl2 v25.2D, v18.4S, v29.4S
    smsubl x15, w2, w13, x15
    ldp w14, w25, [x3, #56]
    sub w11, w28, w11
    ext v29.16B, v14.16B, v14.16B, #8
    ldp q18, q13, [x0, #-224]
    smsubl x15, w4, w12, x15
    smlsl2 v22.2D, v2.4S, v17.4S
    sub w10, w23, w10
    add v9.2D, v9.2D, v16.2D
    smsubl x21, w2, w12, x21
    smlsl2 v16.2D, v2.4S, v11.4S
    ext v21.16B, v15.16B, v15.16B, #8
    smlsl2 v10.2D, v29.4S, v11.4S
    smsubl x21, w4, w11, x21
    stp q23, q25, [x0, #160]
    smsubl x28, w19, w12, x5
    smlsl v10.2D, v29.2S, v11.2S
    add v25.2D, v30.2D, v25.2D
    str q20, [x0, #144]
    smlsl2 v10.2D, v21.4S, v17.4S
    ext v28.16B, v2.16B, v2.16B, #8
    smsubl x21, w29, w10, x21
    smlsl v10.2D, v21.2S, v17.2S
    add v23.2D, v31.2D, v23.2D
    ldp x23, x5, [x0, #304]
    smsubl x28, w2, w11, x28
    sub w8, w14, w8
    smlsl v9.2D, v14.2S, v11.2S
    smsubl x16, w27, w11, x16
    sub w9, w25, w9
    add v13.2D, v13.2D, v25.2D
    smlsl2 v9.2D, v14.4S, v17.4S
    smsubl x24, w19, w8, x24
    add v18.2D, v18.2D, v23.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    add v24.2D, v26.2D, v24.2D
    smsubl x26, w19, w9, x26
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v13.2D, v29.4S, v8.4S
    smsubl x16, w6, w10, x16
    smsubl x26, w2, w8, x26
    add v6.2D, v6.2D, v24.2D
    add x14, x5, x20
    smlsl v23.2D, v15.2S, v11.2S
    smsubl x25, w27, w13, x20
    add x20, x23, x1
    smlsl v9.2D, v15.2S, v17.2S
    smsubl x25, w6, w12, x25
    smsubl x13, w29, w13, x1
    smlsl2 v24.2D, v28.4S, v11.4S
    stp x25, x7, [x0, #456]
    ldp w1, w25, [x3, #40]
    smsubl x7, w27, w12, x13
    ldp w12, w13, [x3, #136]
    smlsl v24.2D, v28.2S, v11.2S
    smsubl x14, w19, w11, x14
    smlsl2 v9.2D, v15.4S, v8.4S
    smsubl x14, w2, w10, x14
    smlsl2 v25.2D, v21.4S, v11.4S
    smsubl x19, w19, w10, x20
    smlsl v25.2D, v21.2S, v11.2S
    smsubl x20, w2, w9, x19
    ldp w2, w19, [x3, #0]
    sub w12, w1, w12
    smlsl v13.2D, v29.2S, v8.2S
    stp q24, q16, [x0, #112]
    sub w13, w25, w13
    ldp w1, w25, [x3, #96]
    add v11.4S, v7.4S, v11.4S
    smsubl x28, w4, w10, x28
    smlsl2 v23.2D, v15.4S, v17.4S
    add v15.4S, v1.4S, v15.4S
    smlsl v23.2D, v2.2S, v17.2S
    smsubl x7, w6, w11, x7
    smsubl x15, w29, w11, x15
    smlsl v18.2D, v14.2S, v8.2S
    smsubl x15, w27, w10, x15
    ldp w10, w11, [x3, #24]
    stp x16, x7, [x0, #440]
    ldp w16, w7, [x3, #120]
    smlsl v10.2D, v28.2S, v8.2S
    sub w1, w2, w1
    smsubl x2, w4, w8, x20
    add v14.4S, v0.4S, v14.4S
    sub w20, w19, w25
    smlsl2 v23.2D, v2.4S, v8.4S
    smsubl x19, w29, w9, x28
    ext v16.16B, v15.16B, v15.16B, #8
    smlsl2 v6.2D, v29.4S, v17.4S
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v25.2D, v28.4S, v17.4S
    ldp w25, w28, [x3, #112]
    smsubl x4, w4, w9, x14
    smlsl v25.2D, v28.2S, v17.2S
    smsubl x21, w27, w9, x21
    smlsl v6.2D, v29.2S, v17.2S
    sub w11, w11, w7
    add v17.4S, v4.4S, v17.4S
    ldp w14, w7, [x3, #104]
    sub w10, w10, w16
    stp q10, q23, [x0, #48]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x15, w6, w9, x15
    ldp w16, w9, [x3, #16]
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x29, w29, w8, x4
    stp q25, q22, [x0, #80]
    smlsl2 v20.2D, v24.4S, v11.4S
    smsubl x21, w6, w8, x21
    ldp w6, w4, [x3, #32]
    add v2.4S, v5.4S, v2.4S
    smsubl x22, w1, w11, x22
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x27, w27, w8, x19
    ldp x8, x19, [x0, #336]
    sub w9, w9, w28
    sub w28, w16, w25
    ldp w16, w25, [x3, #8]
    ext v22.16B, v2.16B, v2.16B, #8
    stp x21, x15, [x0, #424]
    ldp w21, w15, [x3, #128]
    sub w25, w25, w7
    sub w7, w16, w14
    ldp x16, x14, [x0, #368]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl v26.2D, v24.2S, v17.2S
    smsubl x24, w20, w13, x24
    smlsl2 v9.2D, v2.4S, v11.4S
    str q9, [x0, #32]
    sub w4, w4, w15
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x15, w9, w13, x2
    sub w6, w6, w21
    smlsl2 v18.2D, v14.4S, v11.4S
    smsubl x24, w28, w12, x24
    add v9.4S, v3.4S, v8.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl2 v20.2D, v16.4S, v17.4S
    smsubl x26, w28, w13, x26
    ldp w2, w21, [x3, #72]
    smlsl2 v6.2D, v21.4S, v8.4S
    ldp q25, q23, [x0, #-256]
    smsubl x26, w9, w12, x26
    smsubl x17, w1, w10, x17
    smlsl v20.2D, v16.2S, v17.2S
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x24, w9, w11, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    smsubl x27, w4, w13, x27
    str x27, [x0, #416]
    smlsl v6.2D, v21.2S, v8.2S
    smsubl x24, w6, w10, x24
    smlsl v27.2D, v15.2S, v17.2S
    smsubl x26, w6, w11, x26
    smlsl2 v13.2D, v16.4S, v11.4S
    smsubl x24, w4, w25, x24
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w6, w12, x15
    smlsl2 v12.2D, v2.4S, v17.4S
    smlsl2 v18.2D, v15.4S, v17.4S
    smsubl x27, w4, w11, x27
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x15, w1, w12, x16
    smsubl x16, w1, w13, x14
    smlsl2 v6.2D, v22.4S, v11.4S
    ldp q8, q21, [x0, #-160]
    smsubl x14, w6, w13, x29
    ldp x13, x29, [x0, #272]
    smlsl v6.2D, v22.2S, v11.2S
    stp q12, q6, [x0, #0]
    smsubl x15, w20, w11, x15
    ldp q6, q12, [x0, #-224]
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w20, w12, x16
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x11, w28, w11, x16
    smlsl v18.2D, v2.2S, v17.2S
    smsubl x16, w4, w12, x14
    ldp w12, w14, [x3, #24]
    stp x27, x16, [x0, #400]
    ldp x27, x16, [x0, #256]
    smsubl x15, w28, w10, x15
    smlsl2 v19.2D, v14.4S, v9.4S
    smsubl x11, w9, w10, x11
    smlsl2 v26.2D, v16.4S, v9.4S
    sub w12, w12, w2
    smsubl x2, w20, w10, x22
    smlsl2 v18.2D, v2.4S, v9.4S
    sub w22, w14, w21
    ldp x14, x21, [x0, #320]
    smlsl2 v27.2D, v15.4S, v9.4S
    smsubl x26, w4, w10, x26
    stp x24, x26, [x0, #384]
    ldp w10, w24, [x3, #80]
    ldp q10, q29, [x0, #-192]
    smsubl x26, w6, w25, x11
    smlsl v27.2D, v2.2S, v9.2S
    ldp q2, q28, [x0, #-288]
    smlsl v26.2D, v16.2S, v9.2S
    smsubl x11, w4, w7, x26
    ldp w4, w26, [x3, #32]
    add x13, x13, x14
    smlsl v30.2D, v24.2S, v9.2S
    smsubl x14, w9, w25, x15
    add x15, x29, x21
    ldp x29, x21, [x0, #288]
    smlsl v31.2D, v14.2S, v9.2S
    smsubl x6, w6, w7, x14
    add x14, x6, x13
    add v8.2D, v25.2D, v8.2D
    add x6, x11, x15
    smsubl x11, w20, w25, x17
    smlsl v19.2D, v15.2S, v9.2S
    smlsl v13.2D, v16.2S, v11.2S
    add v21.2D, v23.2D, v21.2D
    smsubl x17, w1, w25, x19
    str x6, [x0, #376]
    sub w26, w26, w24
    ldp x19, x6, [x0, #240]
    smsubl x20, w20, w7, x17
    sub w17, w4, w10
    add v27.2D, v27.2D, v8.2D
    ldp w4, w10, [x3, #8]
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x24, w28, w25, x2
    ldp w25, w2, [x3, #56]
    sub w10, w10, w2
    sub w2, w4, w25
    smlsl v13.2D, v22.2S, v17.2S
    stp q18, q13, [x0, #-32]
    smsubl x9, w9, w7, x24
    add x24, x19, x29
    ldp w19, w29, [x3, #48]
    ldp w4, w25, [x3, #0]
    smsubl x1, w1, w7, x8
    add x8, x6, x21
    ldp q13, q18, [x0, #-320]
    smsubl x6, w28, w7, x11
    ldp w21, w28, [x3, #16]
    ext v17.16B, v0.16B, v0.16B, #8
    add x7, x20, x8
    ldp w11, w20, [x3, #64]
    sub w4, w4, w19
    add x1, x1, x24
    sub w19, w25, w29
    add v20.2D, v20.2D, v21.2D
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v8.2D, v0.4S, v4.4S
    smlsl2 v27.2D, v5.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    add x25, x27, x23
    add x27, x16, x5
    add v10.2D, v2.2D, v10.2D
    smsubl x29, w4, w2, x24
    smlsl v8.2D, v1.2S, v4.2S
    smsubl x24, w4, w10, x8
    ldp w23, w16, [x3, #88]
    ldp w5, w8, [x3, #40]
    smsubl x24, w19, w2, x24
    stp x29, x24, [x0, #288]
    add x29, x6, x25
    add v19.2D, v19.2D, v10.2D
    add x24, x9, x27
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x6, w4, w12, x25
    sub w25, w28, w20
    smlsl2 v29.2D, v17.4S, v4.4S
    smsubl x9, w19, w10, x6
    sub w6, w21, w11
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    smsubl x27, w4, w22, x27
    smlsl2 v10.2D, v0.4S, v3.4S
    sub w20, w5, w23
    smlsl2 v19.2D, v1.4S, v7.4S
    smsubl x27, w19, w12, x27
    smsubl x28, w6, w2, x9
    add v12.2D, v18.2D, v12.2D
    sub w21, w8, w16
    smsubl x27, w6, w10, x27
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    smsubl x27, w25, w2, x27
    smlsl v19.2D, v5.2S, v7.2S
    add v30.2D, v30.2D, v12.2D
    smsubl x11, w4, w20, x13
    smlsl v29.2D, v17.2S, v4.2S
    smsubl x9, w4, w21, x15
    add v31.2D, v31.2D, v6.2D
    ext v18.16B, v5.16B, v5.16B, #8
    smsubl x5, w19, w22, x11
    smsubl x23, w19, w20, x9
    smlsl v21.2D, v17.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smsubl x15, w6, w21, x7
    smsubl x8, w19, w21, x1
    smlsl2 v29.2D, v13.4S, v3.4S
    smsubl x16, w6, w12, x5
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v30.2D, v13.4S, v7.4S
    smsubl x13, w6, w22, x23
    smlsl2 v8.2D, v1.4S, v3.4S
    smsubl x4, w6, w20, x8
    smlsl v21.2D, v13.2S, v4.2S
    smsubl x11, w25, w10, x16
    stp x28, x27, [x0, #304]
    smsubl x9, w25, w22, x4
    smlsl v30.2D, v13.2S, v7.2S
    smlsl2 v12.2D, v17.4S, v3.4S
    smsubl x7, w25, w12, x13
    smlsl v6.2D, v0.2S, v3.2S
    smsubl x16, w25, w21, x29
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w17, w2, x11
    smlsl v12.2D, v17.2S, v3.2S
    stp q6, q12, [x0, #-224]
    smsubl x15, w25, w20, x15
    smsubl x19, w17, w10, x7
    smlsl v30.2D, v18.2S, v4.2S
    smlsl v31.2D, v1.2S, v7.2S
    smsubl x1, w17, w12, x9
    smlsl2 v31.2D, v1.4S, v4.4S
    smsubl x15, w17, w22, x15
    smsubl x5, w17, w21, x24
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v21.2D, v18.4S, v3.4S
    smsubl x23, w26, w2, x19
    stp x28, x23, [x0, #320]
    smlsl2 v26.2D, v18.4S, v7.4S
    stp q27, q20, [x0, #-64]
    smlsl v21.2D, v18.2S, v3.2S
    smsubl x19, w26, w21, x14
    str x19, [x0, #368]
    smsubl x21, w26, w10, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    smlsl2 v19.2D, v5.4S, v4.4S
    smsubl x15, w26, w12, x15
    stp x21, x15, [x0, #336]
    smsubl x16, w17, w20, x16
    smlsl v26.2D, v18.2S, v7.2S
    stp q19, q26, [x0, #-96]
    smsubl x17, w26, w20, x5
    smlsl v29.2D, v13.2S, v3.2S
    stp q10, q29, [x0, #-192]
    smsubl x16, w26, w22, x16
    stp x16, x17, [x0, #352]
    smlsl v8.2D, v5.2S, v3.2S
    stp q8, q21, [x0, #-160]
    ret
.p2align 6
.Lwk_raw_streams:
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
    ret
.section .rodata
.p2align 4
.Lgrid_round:
    .word -3, -4, -3, -4
    .word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
