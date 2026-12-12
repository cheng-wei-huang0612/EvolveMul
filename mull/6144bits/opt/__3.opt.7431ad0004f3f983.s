// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-balanced-campaign/6144/trial-0004/__3.sym.s; SHA-256: ac9654475176b2ce09b3ab068c7fd8d0145dba2df77ce83f859749b967e6c0a2
// SLOTHY version: 0.2.2; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 2, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_6144bits__3", "note": "Compute six-by-three E/O/S products and split the 65-bit even column before carrying.", "parent": "mull_6144bits__2", "tags": "radix57, ternary, karatsuba, mixed-parity, short9, signed-carry"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 15.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_6144bits__3
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__2
// @note: Compute six-by-three E/O/S products and split the 65-bit even column before carrying.
// @wide-recipe: balanced-grid ternary-binary
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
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
    str x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x22, x0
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
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #848
    add x1, sp, #1, lsl #12
    add x1, x1, #1952
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1696
    add x1, sp, #1, lsl #12
    add x1, x1, #2528
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #2544
    add x1, sp, #1, lsl #12
    add x1, x1, #3104
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #3392
    add x1, sp, #1, lsl #12
    add x1, x1, #3680
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #144
    add x1, sp, #2, lsl #12
    add x1, x1, #160
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #992
    add x1, sp, #2, lsl #12
    add x1, x1, #736
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #1840
    add x1, sp, #2, lsl #12
    add x1, x1, #1312
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #2688
    add x1, sp, #2, lsl #12
    add x1, x1, #1888
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #1, lsl #12
    add x0, x0, #3536
    add x1, sp, #2, lsl #12
    add x1, x1, #2464
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #288
    add x1, sp, #2, lsl #12
    add x1, x1, #3040
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #1136
    add x1, sp, #2, lsl #12
    add x1, x1, #3616
    add x2, x1, #144
    str xzr, [x0, #840]
    bl .Lwk_raw_streams
    add x0, sp, #2, lsl #12
    add x0, x0, #1984
    add x1, sp, #3, lsl #12
    add x1, x1, #96
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #2832
    add x1, sp, #3, lsl #12
    add x1, x1, #672
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #2, lsl #12
    add x0, x0, #3680
    add x1, sp, #3, lsl #12
    add x1, x1, #1248
    add x2, x1, #144
    str xzr, [x0, #840]
    bl .Lwk_raw_streams
    add x0, sp, #3, lsl #12
    add x0, x0, #432
    add x1, sp, #3, lsl #12
    add x1, x1, #1824
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #3, lsl #12
    add x0, x0, #1280
    add x1, sp, #3, lsl #12
    add x1, x1, #2400
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #304
    bl .Lwk_fused_short9
    add x0, sp, #3, lsl #12
    add x0, x0, #2128
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #144
    str xzr, [x0, #840]
    bl .Lwk_raw_streams
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    bl .Lgrid_project_pair
    add x0, sp, #4, lsl #12
    add x0, x0, #2336
    add x1, sp, #560
    bl .Lgrid_project_sum
    mov x0, x22
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #3456
    bl .Lgrid_carry
    add sp, sp, #4064
    add sp, sp, #4, lsl #12
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldr x30, [sp, #80]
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
    ldur d0, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v1.2d, v1.2d, v30.2d
    shl v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #26
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v2.2d, v2.2d, v30.2d
    shl v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #27
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #28
    trn1 v3.4s, v3.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #30
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #3
    ushr v30.2d, v6.2d, #31
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #4
    ushr v30.2d, v7.2d, #32
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #0]
    ldur d30, [x13, #0]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x12, #1]
    ldur d30, [x13, #1]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #8]
    ldur d30, [x13, #8]
    zip1 v9.2d, v9.2d, v30.2d
    shl v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #26
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #129]
    ldur d30, [x13, #129]
    zip1 v10.2d, v10.2d, v30.2d
    shl v29.2d, v10.2d, #1
    ushr v30.2d, v10.2d, #27
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #136]
    ldur d30, [x13, #136]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v30.2d, v11.2d, #28
    trn1 v11.4s, v11.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #0]
    str q25, [x0, #144]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #304]
    str q27, [x0, #288]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #576]
    str q25, [x0, #720]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #880]
    str q27, [x0, #864]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1152]
    str q25, [x0, #1296]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1456]
    str q27, [x0, #1440]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1728]
    str q25, [x0, #1872]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2032]
    str q27, [x0, #2016]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2304]
    str q25, [x0, #2448]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2608]
    str q27, [x0, #2592]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2880]
    str q25, [x0, #3024]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3184]
    str q27, [x0, #3168]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3456]
    str q25, [x0, #3600]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3760]
    str q27, [x0, #3744]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4032]
    str q25, [x0, #4176]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4336]
    str q27, [x0, #4320]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4608]
    str q25, [x0, #4752]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4912]
    str q27, [x0, #4896]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5184]
    str q25, [x0, #5328]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5488]
    str q27, [x0, #5472]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5760]
    str q25, [x0, #5904]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6064]
    str q27, [x0, #6048]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6336]
    str q25, [x0, #6480]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6912]
    str q25, [x0, #7056]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7216]
    str q27, [x0, #7200]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7488]
    str q25, [x0, #7632]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7792]
    str q27, [x0, #7776]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8064]
    str q25, [x0, #8208]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8640]
    str q25, [x0, #8784]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #8944]
    str q27, [x0, #8928]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9216]
    str q25, [x0, #9360]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9520]
    str q27, [x0, #9504]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9792]
    str q25, [x0, #9936]
    ldur d0, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #27
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v30.2d, v1.2d, #28
    trn1 v1.4s, v1.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #29
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #30
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #3
    ushr v30.2d, v4.2d, #31
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #4
    ushr v30.2d, v5.2d, #32
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #5
    ldur d6, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v30.2d, v6.2d, #25
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v7.2d, v7.2d, v30.2d
    shl v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #26
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #15]
    ldur d30, [x13, #15]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #27
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #22]
    ldur d30, [x13, #22]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v30.2d, v9.2d, #28
    trn1 v9.4s, v9.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #143]
    ldur d30, [x13, #143]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #1
    ushr v30.2d, v10.2d, #29
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #150]
    ldur d30, [x13, #150]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #30
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #16]
    str q25, [x0, #160]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #336]
    str q27, [x0, #320]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #592]
    str q25, [x0, #736]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #912]
    str q27, [x0, #896]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1168]
    str q25, [x0, #1312]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1488]
    str q27, [x0, #1472]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1744]
    str q25, [x0, #1888]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2064]
    str q27, [x0, #2048]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2320]
    str q25, [x0, #2464]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2640]
    str q27, [x0, #2624]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2896]
    str q25, [x0, #3040]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3216]
    str q27, [x0, #3200]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3472]
    str q25, [x0, #3616]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3792]
    str q27, [x0, #3776]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4048]
    str q25, [x0, #4192]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4368]
    str q27, [x0, #4352]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4624]
    str q25, [x0, #4768]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4944]
    str q27, [x0, #4928]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5200]
    str q25, [x0, #5344]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5520]
    str q27, [x0, #5504]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5776]
    str q25, [x0, #5920]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6096]
    str q27, [x0, #6080]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6352]
    str q25, [x0, #6496]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6928]
    str q25, [x0, #7072]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7248]
    str q27, [x0, #7232]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7504]
    str q25, [x0, #7648]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7824]
    str q27, [x0, #7808]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8080]
    str q25, [x0, #8224]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8656]
    str q25, [x0, #8800]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #8976]
    str q27, [x0, #8960]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9232]
    str q25, [x0, #9376]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9552]
    str q27, [x0, #9536]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9808]
    str q25, [x0, #9952]
    ldur d0, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #29
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #30
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #3
    ushr v30.2d, v2.2d, #31
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #4
    ushr v30.2d, v3.2d, #32
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #5
    ldur d4, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v30.2d, v4.2d, #25
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v5.2d, v5.2d, v30.2d
    shl v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #26
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v6.2d, v6.2d, v30.2d
    shl v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #27
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v30.2d, v7.2d, #28
    trn1 v7.4s, v7.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #29]
    ldur d30, [x13, #29]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #29
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #36]
    ldur d30, [x13, #36]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #30
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #157]
    ldur d30, [x13, #157]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #3
    ushr v30.2d, v10.2d, #31
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #164]
    ldur d30, [x13, #164]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #4
    ushr v30.2d, v11.2d, #32
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #32]
    str q25, [x0, #176]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #368]
    str q27, [x0, #352]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #608]
    str q25, [x0, #752]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #944]
    str q27, [x0, #928]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1184]
    str q25, [x0, #1328]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1520]
    str q27, [x0, #1504]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1760]
    str q25, [x0, #1904]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2096]
    str q27, [x0, #2080]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2336]
    str q25, [x0, #2480]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2672]
    str q27, [x0, #2656]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2912]
    str q25, [x0, #3056]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3248]
    str q27, [x0, #3232]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3488]
    str q25, [x0, #3632]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3824]
    str q27, [x0, #3808]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4064]
    str q25, [x0, #4208]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4400]
    str q27, [x0, #4384]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4640]
    str q25, [x0, #4784]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4976]
    str q27, [x0, #4960]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5216]
    str q25, [x0, #5360]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5552]
    str q27, [x0, #5536]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5792]
    str q25, [x0, #5936]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6128]
    str q27, [x0, #6112]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6368]
    str q25, [x0, #6512]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6944]
    str q25, [x0, #7088]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7280]
    str q27, [x0, #7264]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7520]
    str q25, [x0, #7664]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7856]
    str q27, [x0, #7840]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8096]
    str q25, [x0, #8240]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8672]
    str q25, [x0, #8816]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9008]
    str q27, [x0, #8992]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9248]
    str q25, [x0, #9392]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9584]
    str q27, [x0, #9568]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9824]
    str q25, [x0, #9968]
    ldur d0, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #31
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #4
    ushr v30.2d, v1.2d, #32
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #5
    ldur d2, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v30.2d, v2.2d, #25
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #26
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v4.2d, v4.2d, v30.2d
    shl v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #27
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v30.2d, v5.2d, #28
    trn1 v5.4s, v5.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #29
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #30
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #43]
    ldur d30, [x13, #43]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #3
    ushr v30.2d, v8.2d, #31
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #50]
    ldur d30, [x13, #50]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #4
    ushr v30.2d, v9.2d, #32
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #171]
    ldur d30, [x13, #171]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #5
    ldur d10, [x12, #172]
    ldur d30, [x13, #172]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v30.2d, v10.2d, #25
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #179]
    ldur d30, [x13, #179]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #26
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #48]
    str q25, [x0, #192]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #400]
    str q27, [x0, #384]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #624]
    str q25, [x0, #768]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #976]
    str q27, [x0, #960]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1200]
    str q25, [x0, #1344]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1552]
    str q27, [x0, #1536]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1776]
    str q25, [x0, #1920]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2128]
    str q27, [x0, #2112]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2352]
    str q25, [x0, #2496]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2704]
    str q27, [x0, #2688]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2928]
    str q25, [x0, #3072]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3280]
    str q27, [x0, #3264]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3504]
    str q25, [x0, #3648]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3856]
    str q27, [x0, #3840]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4080]
    str q25, [x0, #4224]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4432]
    str q27, [x0, #4416]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4656]
    str q25, [x0, #4800]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5008]
    str q27, [x0, #4992]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5232]
    str q25, [x0, #5376]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5584]
    str q27, [x0, #5568]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5808]
    str q25, [x0, #5952]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6160]
    str q27, [x0, #6144]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6384]
    str q25, [x0, #6528]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6960]
    str q25, [x0, #7104]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7312]
    str q27, [x0, #7296]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7536]
    str q25, [x0, #7680]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7888]
    str q27, [x0, #7872]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8112]
    str q25, [x0, #8256]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8688]
    str q25, [x0, #8832]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9040]
    str q27, [x0, #9024]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9264]
    str q25, [x0, #9408]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9616]
    str q27, [x0, #9600]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9840]
    str q25, [x0, #9984]
    ldur d0, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #5
    ldur d0, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v1.2d, v1.2d, v30.2d
    shl v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #26
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v2.2d, v2.2d, v30.2d
    shl v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #27
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #28
    trn1 v3.4s, v3.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #30
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #3
    ushr v30.2d, v6.2d, #31
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #4
    ushr v30.2d, v7.2d, #32
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #57]
    ldur d30, [x13, #57]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x12, #58]
    ldur d30, [x13, #58]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #65]
    ldur d30, [x13, #65]
    zip1 v9.2d, v9.2d, v30.2d
    shl v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #26
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #186]
    ldur d30, [x13, #186]
    zip1 v10.2d, v10.2d, v30.2d
    shl v29.2d, v10.2d, #1
    ushr v30.2d, v10.2d, #27
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #193]
    ldur d30, [x13, #193]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v30.2d, v11.2d, #28
    trn1 v11.4s, v11.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #64]
    str q25, [x0, #208]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #432]
    str q27, [x0, #416]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #640]
    str q25, [x0, #784]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1008]
    str q27, [x0, #992]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1216]
    str q25, [x0, #1360]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1584]
    str q27, [x0, #1568]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1792]
    str q25, [x0, #1936]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2160]
    str q27, [x0, #2144]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2368]
    str q25, [x0, #2512]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2736]
    str q27, [x0, #2720]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2944]
    str q25, [x0, #3088]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3312]
    str q27, [x0, #3296]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3520]
    str q25, [x0, #3664]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3888]
    str q27, [x0, #3872]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4096]
    str q25, [x0, #4240]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4464]
    str q27, [x0, #4448]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4672]
    str q25, [x0, #4816]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5040]
    str q27, [x0, #5024]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5248]
    str q25, [x0, #5392]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5616]
    str q27, [x0, #5600]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5824]
    str q25, [x0, #5968]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6192]
    str q27, [x0, #6176]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6400]
    str q25, [x0, #6544]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6976]
    str q25, [x0, #7120]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7344]
    str q27, [x0, #7328]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7552]
    str q25, [x0, #7696]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7920]
    str q27, [x0, #7904]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8128]
    str q25, [x0, #8272]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8704]
    str q25, [x0, #8848]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9072]
    str q27, [x0, #9056]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9280]
    str q25, [x0, #9424]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9648]
    str q27, [x0, #9632]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9856]
    str q25, [x0, #10000]
    ldur d0, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #27
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v30.2d, v1.2d, #28
    trn1 v1.4s, v1.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #29
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #30
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #3
    ushr v30.2d, v4.2d, #31
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #4
    ushr v30.2d, v5.2d, #32
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #5
    ldur d6, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v30.2d, v6.2d, #25
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v7.2d, v7.2d, v30.2d
    shl v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #26
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #72]
    ldur d30, [x13, #72]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #27
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #79]
    ldur d30, [x13, #79]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v30.2d, v9.2d, #28
    trn1 v9.4s, v9.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #200]
    ldur d30, [x13, #200]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #1
    ushr v30.2d, v10.2d, #29
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #207]
    ldur d30, [x13, #207]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #30
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #80]
    str q25, [x0, #224]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #464]
    str q27, [x0, #448]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #656]
    str q25, [x0, #800]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1040]
    str q27, [x0, #1024]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1232]
    str q25, [x0, #1376]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1616]
    str q27, [x0, #1600]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1808]
    str q25, [x0, #1952]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2192]
    str q27, [x0, #2176]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2384]
    str q25, [x0, #2528]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2768]
    str q27, [x0, #2752]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2960]
    str q25, [x0, #3104]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3344]
    str q27, [x0, #3328]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3536]
    str q25, [x0, #3680]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3920]
    str q27, [x0, #3904]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4112]
    str q25, [x0, #4256]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4496]
    str q27, [x0, #4480]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4688]
    str q25, [x0, #4832]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5072]
    str q27, [x0, #5056]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5264]
    str q25, [x0, #5408]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5648]
    str q27, [x0, #5632]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5840]
    str q25, [x0, #5984]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6224]
    str q27, [x0, #6208]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6416]
    str q25, [x0, #6560]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #6992]
    str q25, [x0, #7136]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7376]
    str q27, [x0, #7360]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7568]
    str q25, [x0, #7712]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7952]
    str q27, [x0, #7936]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8144]
    str q25, [x0, #8288]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8720]
    str q25, [x0, #8864]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9104]
    str q27, [x0, #9088]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9296]
    str q25, [x0, #9440]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9680]
    str q27, [x0, #9664]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9872]
    str q25, [x0, #10016]
    ldur d0, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #29
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #30
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #3
    ushr v30.2d, v2.2d, #31
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #4
    ushr v30.2d, v3.2d, #32
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #5
    ldur d4, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v30.2d, v4.2d, #25
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v5.2d, v5.2d, v30.2d
    shl v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #26
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v6.2d, v6.2d, v30.2d
    shl v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #27
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v30.2d, v7.2d, #28
    trn1 v7.4s, v7.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #86]
    ldur d30, [x13, #86]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #29
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #93]
    ldur d30, [x13, #93]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #30
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #214]
    ldur d30, [x13, #214]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #3
    ushr v30.2d, v10.2d, #31
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #221]
    ldur d30, [x13, #221]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #4
    ushr v30.2d, v11.2d, #32
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #96]
    str q25, [x0, #240]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #496]
    str q27, [x0, #480]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #672]
    str q25, [x0, #816]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1072]
    str q27, [x0, #1056]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1248]
    str q25, [x0, #1392]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1648]
    str q27, [x0, #1632]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1824]
    str q25, [x0, #1968]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2224]
    str q27, [x0, #2208]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2400]
    str q25, [x0, #2544]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2800]
    str q27, [x0, #2784]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2976]
    str q25, [x0, #3120]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3376]
    str q27, [x0, #3360]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3552]
    str q25, [x0, #3696]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3952]
    str q27, [x0, #3936]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4128]
    str q25, [x0, #4272]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4528]
    str q27, [x0, #4512]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4704]
    str q25, [x0, #4848]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5104]
    str q27, [x0, #5088]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5280]
    str q25, [x0, #5424]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5680]
    str q27, [x0, #5664]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5856]
    str q25, [x0, #6000]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6256]
    str q27, [x0, #6240]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6432]
    str q25, [x0, #6576]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #7008]
    str q25, [x0, #7152]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7408]
    str q27, [x0, #7392]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7584]
    str q25, [x0, #7728]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7984]
    str q27, [x0, #7968]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8160]
    str q25, [x0, #8304]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8736]
    str q25, [x0, #8880]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9136]
    str q27, [x0, #9120]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9312]
    str q25, [x0, #9456]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9712]
    str q27, [x0, #9696]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9888]
    str q25, [x0, #10032]
    ldur d0, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #31
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #4
    ushr v30.2d, v1.2d, #32
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #5
    ldur d2, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v30.2d, v2.2d, #25
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #26
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v4.2d, v4.2d, v30.2d
    shl v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #27
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v30.2d, v5.2d, #28
    trn1 v5.4s, v5.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #29
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #30
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #100]
    ldur d30, [x13, #100]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #3
    ushr v30.2d, v8.2d, #31
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #107]
    ldur d30, [x13, #107]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #4
    ushr v30.2d, v9.2d, #32
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #228]
    ldur d30, [x13, #228]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #5
    ldur d10, [x12, #229]
    ldur d30, [x13, #229]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v30.2d, v10.2d, #25
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #236]
    ldur d30, [x13, #236]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #26
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #112]
    str q25, [x0, #256]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #528]
    str q27, [x0, #512]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #688]
    str q25, [x0, #832]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1104]
    str q27, [x0, #1088]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1264]
    str q25, [x0, #1408]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1680]
    str q27, [x0, #1664]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1840]
    str q25, [x0, #1984]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2256]
    str q27, [x0, #2240]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2416]
    str q25, [x0, #2560]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2832]
    str q27, [x0, #2816]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #2992]
    str q25, [x0, #3136]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3408]
    str q27, [x0, #3392]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3568]
    str q25, [x0, #3712]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3984]
    str q27, [x0, #3968]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4144]
    str q25, [x0, #4288]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4560]
    str q27, [x0, #4544]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4720]
    str q25, [x0, #4864]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5136]
    str q27, [x0, #5120]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5296]
    str q25, [x0, #5440]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5712]
    str q27, [x0, #5696]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5872]
    str q25, [x0, #6016]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6288]
    str q27, [x0, #6272]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6448]
    str q25, [x0, #6592]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #7024]
    str q25, [x0, #7168]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7440]
    str q27, [x0, #7424]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7600]
    str q25, [x0, #7744]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #8016]
    str q27, [x0, #8000]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8176]
    str q25, [x0, #8320]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8752]
    str q25, [x0, #8896]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9168]
    str q27, [x0, #9152]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9328]
    str q25, [x0, #9472]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9744]
    str q27, [x0, #9728]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9904]
    str q25, [x0, #10048]
    ldur d0, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #5
    ldur d0, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v1.2d, v1.2d, v30.2d
    shl v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #26
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v2.2d, v2.2d, v30.2d
    shl v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #27
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #28
    trn1 v3.4s, v3.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #30
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #3
    ushr v30.2d, v6.2d, #31
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #249]
    ldur d30, [x11, #249]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #4
    ushr v30.2d, v7.2d, #32
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x12, #114]
    ldur d30, [x13, #114]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x12, #115]
    ldur d30, [x13, #115]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x12, #122]
    ldur d30, [x13, #122]
    zip1 v9.2d, v9.2d, v30.2d
    shl v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #26
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x12, #243]
    ldur d30, [x13, #243]
    zip1 v10.2d, v10.2d, v30.2d
    shl v29.2d, v10.2d, #1
    ushr v30.2d, v10.2d, #27
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x12, #248]
    ldur d30, [x13, #248]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #16
    ushr v30.2d, v11.2d, #44
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    zip1 v24.2d, v0.2d, v1.2d
    zip2 v25.2d, v0.2d, v1.2d
    str q24, [x0, #128]
    str q25, [x0, #272]
    sub v26.4s, v1.4s, v0.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #560]
    str q27, [x0, #544]
    zip1 v24.2d, v2.2d, v3.2d
    zip2 v25.2d, v2.2d, v3.2d
    str q24, [x0, #704]
    str q25, [x0, #848]
    sub v26.4s, v3.4s, v2.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1136]
    str q27, [x0, #1120]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #1280]
    str q25, [x0, #1424]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #1712]
    str q27, [x0, #1696]
    zip1 v24.2d, v4.2d, v5.2d
    zip2 v25.2d, v4.2d, v5.2d
    str q24, [x0, #1856]
    str q25, [x0, #2000]
    sub v26.4s, v5.4s, v4.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2288]
    str q27, [x0, #2272]
    zip1 v24.2d, v6.2d, v7.2d
    zip2 v25.2d, v6.2d, v7.2d
    str q24, [x0, #2432]
    str q25, [x0, #2576]
    sub v26.4s, v7.4s, v6.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #2864]
    str q27, [x0, #2848]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #3008]
    str q25, [x0, #3152]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #3440]
    str q27, [x0, #3424]
    zip1 v24.2d, v8.2d, v9.2d
    zip2 v25.2d, v8.2d, v9.2d
    str q24, [x0, #3584]
    str q25, [x0, #3728]
    sub v26.4s, v9.4s, v8.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4016]
    str q27, [x0, #4000]
    zip1 v24.2d, v10.2d, v11.2d
    zip2 v25.2d, v10.2d, v11.2d
    str q24, [x0, #4160]
    str q25, [x0, #4304]
    sub v26.4s, v11.4s, v10.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #4592]
    str q27, [x0, #4576]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #4736]
    str q25, [x0, #4880]
    sub v26.4s, v17.4s, v16.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5168]
    str q27, [x0, #5152]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #5312]
    str q25, [x0, #5456]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #5744]
    str q27, [x0, #5728]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #5888]
    str q25, [x0, #6032]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #6320]
    str q27, [x0, #6304]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #6464]
    str q25, [x0, #6608]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #7040]
    str q25, [x0, #7184]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #7472]
    str q27, [x0, #7456]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #7616]
    str q25, [x0, #7760]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #8048]
    str q27, [x0, #8032]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #8192]
    str q25, [x0, #8336]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    zip1 v24.2d, v12.2d, v13.2d
    zip2 v25.2d, v12.2d, v13.2d
    str q24, [x0, #8768]
    str q25, [x0, #8912]
    sub v26.4s, v13.4s, v12.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9200]
    str q27, [x0, #9184]
    zip1 v24.2d, v14.2d, v15.2d
    zip2 v25.2d, v14.2d, v15.2d
    str q24, [x0, #9344]
    str q25, [x0, #9488]
    sub v26.4s, v15.4s, v14.4s
    addp v27.4s, v24.4s, v25.4s
    str q26, [x0, #9776]
    str q27, [x0, #9760]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    zip1 v24.2d, v16.2d, v17.2d
    zip2 v25.2d, v16.2d, v17.2d
    str q24, [x0, #9920]
    str q25, [x0, #10064]
    ret
.p2align 6
.Lgrid_project_pair:
    add x2, x1, #288
    mov x3, #17
.Lgrid_project_pair_loop:
    ldr q0, [x2, #0]
    ldr q1, [x2, #848]
    ldr q2, [x2, #1696]
    ldr q3, [x2, #2544]
    ldr q4, [x2, #3392]
    ldr q5, [x2, #4240]
    ldr q6, [x2, #5088]
    ldr q7, [x2, #5936]
    ldr q8, [x2, #6784]
    ldr q9, [x2, #7632]
    ldr q10, [x2, #8480]
    ldr q11, [x2, #9328]
    ldr q12, [x2, #10176]
    ldr q13, [x2, #11024]
    ldr q14, [x2, #11872]
    ldr q15, [x2, #12720]
    ldr q16, [x2, #13568]
    ldr q17, [x2, #14416]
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
    mov v18.16b, v0.16b
    mov v19.16b, v2.16b
    mov v20.16b, v1.16b
    mov v21.16b, v11.16b
    mov v22.16b, v10.16b
    mov v23.16b, v5.16b
    mov v24.16b, v4.16b
    mov v25.16b, v14.16b
    mov v26.16b, v13.16b
    mov v27.16b, v8.16b
    mov v28.16b, v7.16b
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
    str q0, [x0, #0]
    add v2.2d, v2.2d, v18.2d
    str q2, [x0, #288]
    add v1.2d, v1.2d, v19.2d
    str q1, [x0, #576]
    add v11.2d, v11.2d, v20.2d
    str q11, [x0, #864]
    add v10.2d, v10.2d, v21.2d
    str q10, [x0, #1152]
    add v5.2d, v5.2d, v22.2d
    str q5, [x0, #1440]
    add v4.2d, v4.2d, v23.2d
    str q4, [x0, #1728]
    add v14.2d, v14.2d, v24.2d
    str q14, [x0, #2016]
    add v13.2d, v13.2d, v25.2d
    str q13, [x0, #2304]
    add v8.2d, v8.2d, v26.2d
    str q8, [x0, #2592]
    add v7.2d, v7.2d, v27.2d
    str q7, [x0, #2880]
    str q28, [x0, #3168]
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
    str q0, [x0, #0]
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
    movi v0.2d, #0
    str q0, [x0, #3168]
    ret
.p2align 6
.Lgrid_project_sum:
    add x2, x1, #144
    mov x3, #9
.Lgrid_project_sum_loop:
    ldr q0, [x2, #0]
    ldr q1, [x2, #848]
    ldr q2, [x2, #1696]
    ldr q3, [x2, #2544]
    ldr q4, [x2, #3392]
    ldr q5, [x2, #4240]
    ldr q6, [x2, #5088]
    ldr q7, [x2, #5936]
    ldr q8, [x2, #6784]
    ldr q9, [x2, #7632]
    ldr q10, [x2, #8480]
    ldr q11, [x2, #9328]
    ldr q12, [x2, #10176]
    ldr q13, [x2, #11024]
    ldr q14, [x2, #11872]
    ldr q15, [x2, #12720]
    ldr q16, [x2, #13568]
    ldr q17, [x2, #14416]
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
    mov v18.16b, v0.16b
    mov v19.16b, v2.16b
    mov v20.16b, v1.16b
    mov v21.16b, v11.16b
    mov v22.16b, v10.16b
    mov v23.16b, v5.16b
    mov v24.16b, v4.16b
    mov v25.16b, v14.16b
    mov v26.16b, v13.16b
    mov v27.16b, v8.16b
    mov v28.16b, v7.16b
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
    str q0, [x0, #0]
    add v2.2d, v2.2d, v18.2d
    str q2, [x0, #144]
    add v1.2d, v1.2d, v19.2d
    str q1, [x0, #288]
    add v11.2d, v11.2d, v20.2d
    str q11, [x0, #432]
    add v10.2d, v10.2d, v21.2d
    str q10, [x0, #576]
    add v5.2d, v5.2d, v22.2d
    str q5, [x0, #720]
    add v4.2d, v4.2d, v23.2d
    str q4, [x0, #864]
    add v14.2d, v14.2d, v24.2d
    str q14, [x0, #1008]
    add v13.2d, v13.2d, v25.2d
    str q13, [x0, #1152]
    add v8.2d, v8.2d, v26.2d
    str q8, [x0, #1296]
    add v7.2d, v7.2d, v27.2d
    str q7, [x0, #1440]
    str q28, [x0, #1584]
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #32]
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
    ldp x8, x15, [x2, #48]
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
        slothy_zone0_begin:
                                                 // Instructions:    38
                                                 // Expected cycles: 9
                                                 // Expected IPC:    4.22
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x5, x6, [x1, #128]                   // *.............................
        ldp x8, x13, [x2, #64]                   // *.............................
        add x17, x7, x5, asr       #1            // *.............................
        sub x8, x8, x5                           // *.............................
        add x5, x5, x7, lsl       #1             // .*............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x17, asr       #28          // .*............................
        bfi x5, x10, #29, #28                    // .*............................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x12, x5, x9, asr         #28         // ..*...........................
        ldp x5, x7, [x1, #144]                   // ..*...........................
        sub x13, x13, x5                         // ..*...........................
        add x17, x6, x5, asr         #1          // ...*..........................
        sub x13, x13, x7                         // ...*..........................
        add x5, x5, x6, lsl         #1           // ...*..........................
        add x9, x13, x17, asr         #28        // ...*..........................
        ldp x8, x15, [x2, #80]                   // ....*.........................
        bfi x5, x9, #29, #28                     // ....*.........................
        and x5, x5, #0x1ffffffffffffff           // ....*.........................
        add x13, x5, x10, asr         #28        // ....*.........................
        ldp x5, x6, [x1, #160]                   // .....*........................
        sub x8, x8, x5                           // .....*........................
        add x17, x7, x5, asr         #1          // .....*........................
        add x5, x5, x7, lsl         #1           // .....*........................
        sub x8, x8, x6                           // ......*.......................
        add x10, x8, x17, asr         #28        // ......*.......................
        bfi x5, x10, #29, #28                    // ......*.......................
        and x5, x5, #0x1ffffffffffffff           // ......*.......................
        add x14, x5, x9, asr         #28         // .......*......................
        ldp x5, x7, [x1, #176]                   // .......*......................
        sub x15, x15, x5                         // .......*......................
        add x17, x6, x5, asr         #1          // .......*......................
        sub x15, x15, x7                         // ........*.....................
        add x5, x5, x6, lsl       #1             // ........*.....................
        add x9, x15, x17, asr       #28          // ........*.....................
        bfi x5, x9, #29, #28                     // ........*.....................
        and x5, x5, #0x1ffffffffffffff           // .........*....................
        add x15, x5, x10, asr       #28          // .........*....................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #128]              // *..............................
        // ldp x8, x13, [x2, #64]              // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x5, x5, x7, lsl   #1            // .*.............................
        // add x10, x8, x17, asr   #28         // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #144]              // ..*............................
        // sub x13, x13, x5                    // ..*............................
        // add x17, x6, x5, asr   #1           // ...*...........................
        // sub x13, x13, x7                    // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x17, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // ....*..........................
        // add x13, x5, x10, asr   #28         // ....*..........................
        // ldp x5, x6, [x1, #160]              // .....*.........................
        // ldp x8, x15, [x2, #80]              // ....*..........................
        // sub x8, x8, x5                      // .....*.........................
        // add x17, x7, x5, asr   #1           // .....*.........................
        // sub x8, x8, x6                      // ......*........................
        // add x5, x5, x7, lsl   #1            // .....*.........................
        // add x10, x8, x17, asr   #28         // ......*........................
        // bfi x5, x10, #29, #28               // ......*........................
        // and x5, x5, #0x1ffffffffffffff      // ......*........................
        // add x14, x5, x9, asr   #28          // .......*.......................
        // ldp x5, x7, [x1, #176]              // .......*.......................
        // sub x15, x15, x5                    // .......*.......................
        // add x17, x6, x5, asr   #1           // .......*.......................
        // sub x15, x15, x7                    // ........*......................
        // add x5, x5, x6, lsl   #1            // ........*......................
        // add x9, x15, x17, asr   #28         // ........*......................
        // bfi x5, x9, #29, #28                // ........*......................
        // and x5, x5, #0x1ffffffffffffff      // .........*.....................
        // add x15, x5, x10, asr   #28         // .........*.....................

        slothy_zone0_end:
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
        slothy_zone1_begin:
                                                 // Instructions:    38
                                                 // Expected cycles: 9
                                                 // Expected IPC:    4.22
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x5, x6, [x1, #192]                   // *.............................
        ldp x8, x13, [x2, #96]                   // *.............................
        add x17, x7, x5, asr       #1            // *.............................
        sub x8, x8, x5                           // *.............................
        add x5, x5, x7, lsl       #1             // .*............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x17, asr       #28          // .*............................
        bfi x5, x10, #29, #28                    // .*............................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x12, x5, x9, asr         #28         // ..*...........................
        ldp x5, x7, [x1, #208]                   // ..*...........................
        sub x13, x13, x5                         // ..*...........................
        add x17, x6, x5, asr         #1          // ...*..........................
        sub x13, x13, x7                         // ...*..........................
        add x5, x5, x6, lsl         #1           // ...*..........................
        add x9, x13, x17, asr         #28        // ...*..........................
        ldp x8, x15, [x2, #112]                  // ....*.........................
        bfi x5, x9, #29, #28                     // ....*.........................
        and x5, x5, #0x1ffffffffffffff           // ....*.........................
        add x13, x5, x10, asr         #28        // ....*.........................
        ldp x5, x6, [x1, #224]                   // .....*........................
        sub x8, x8, x5                           // .....*........................
        add x17, x7, x5, asr         #1          // .....*........................
        add x5, x5, x7, lsl         #1           // .....*........................
        sub x8, x8, x6                           // ......*.......................
        add x10, x8, x17, asr         #28        // ......*.......................
        bfi x5, x10, #29, #28                    // ......*.......................
        and x5, x5, #0x1ffffffffffffff           // ......*.......................
        add x14, x5, x9, asr         #28         // .......*......................
        ldp x5, x7, [x1, #240]                   // .......*......................
        sub x15, x15, x5                         // .......*......................
        add x17, x6, x5, asr         #1          // .......*......................
        sub x15, x15, x7                         // ........*.....................
        add x5, x5, x6, lsl       #1             // ........*.....................
        add x9, x15, x17, asr       #28          // ........*.....................
        bfi x5, x9, #29, #28                     // ........*.....................
        and x5, x5, #0x1ffffffffffffff           // .........*....................
        add x15, x5, x10, asr       #28          // .........*....................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #192]              // *..............................
        // ldp x8, x13, [x2, #96]              // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x5, x5, x7, lsl   #1            // .*.............................
        // add x10, x8, x17, asr   #28         // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #208]              // ..*............................
        // sub x13, x13, x5                    // ..*............................
        // add x17, x6, x5, asr   #1           // ...*...........................
        // sub x13, x13, x7                    // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x17, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // ....*..........................
        // add x13, x5, x10, asr   #28         // ....*..........................
        // ldp x5, x6, [x1, #224]              // .....*.........................
        // ldp x8, x15, [x2, #112]             // ....*..........................
        // sub x8, x8, x5                      // .....*.........................
        // add x17, x7, x5, asr   #1           // .....*.........................
        // sub x8, x8, x6                      // ......*........................
        // add x5, x5, x7, lsl   #1            // .....*.........................
        // add x10, x8, x17, asr   #28         // ......*........................
        // bfi x5, x10, #29, #28               // ......*........................
        // and x5, x5, #0x1ffffffffffffff      // ......*........................
        // add x14, x5, x9, asr   #28          // .......*.......................
        // ldp x5, x7, [x1, #240]              // .......*.......................
        // sub x15, x15, x5                    // .......*.......................
        // add x17, x6, x5, asr   #1           // .......*.......................
        // sub x15, x15, x7                    // ........*......................
        // add x5, x5, x6, lsl   #1            // ........*......................
        // add x9, x15, x17, asr   #28         // ........*......................
        // bfi x5, x9, #29, #28                // ........*......................
        // and x5, x5, #0x1ffffffffffffff      // .........*.....................
        // add x15, x5, x10, asr   #28         // .........*.....................

        slothy_zone1_end:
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #128]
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
    ldp x8, x15, [x2, #144]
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
    ldp x8, x15, [x2, #240]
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
    ldp x8, x15, [x2, #272]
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    ldp x8, x15, [x2, #48]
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
    ldp x8, x15, [x2, #80]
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
    ldp x8, x15, [x2, #112]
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
    ldp x8, x15, [x2, #144]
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
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #224]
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
    ldp x8, x15, [x2, #240]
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
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #256]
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
    ldp x8, x15, [x2, #272]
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    ldp x8, x15, [x2, #48]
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
    ldp x8, x15, [x2, #80]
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
    ldp x8, x15, [x2, #112]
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
    ldp x8, x15, [x2, #144]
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
    ldp x8, x15, [x2, #240]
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
    ldp x8, x15, [x2, #272]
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    add x16, x6, x5, asr #1
    sub x15, x15, x7
    add x5, x5, x6, lsl #1
    add x9, x15, x16, asr #28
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
    ldp x8, x15, [x2, #48]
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
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x2, #64]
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
    ldp x8, x15, [x2, #80]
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
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x2, #96]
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
    ldp x8, x15, [x2, #112]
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
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x2, #128]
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
    ldp x8, x15, [x2, #144]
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
    add x5, x0, #560
    ldp w13, w14, [x3, #-16]
    ldr d29, [x3, #8]
    add x5, x0, #560
    ldp q0, q1, [x1, #0]
    ldp w26, w27, [x3, #56]
    ldr d28, [x3, #0]
    ldp q9, q10, [x2, #0]
    sub w15, w14, w13
    ldr q8, [x1, #128]
    ldp w20, w21, [x3, #24]
    ldp q11, q12, [x2, #32]
    smull v21.2D, v28.2S, v29.2S
    ldp q2, q3, [x1, #32]
    smull v19.2D, v0.2S, v9.2S
    ldr d31, [x3, #72]
    ldp w16, w17, [x3, #-8]
    smull2 v20.2D, v0.4S, v9.4S
    ldr q17, [x2, #128]
    ldr d30, [x3, #40]
    smull2 v26.2D, v0.4S, v11.4S
    ldp q4, q5, [x1, #64]
    smull x8, w14, w21
    ldp q6, q7, [x1, #96]
    smull x1, w13, w16
    sub w24, w21, w20
    smull v25.2D, v0.2S, v11.2S
    smull x11, w14, w27
    ldp q15, q16, [x2, #96]
    smull2 v23.2D, v0.4S, v10.4S
    sub v21.2D, v19.2D, v21.2D
    smull x10, w13, w26
    smlal2 v26.2D, v1.4S, v10.4S
    sub w28, w27, w26
    ldp q13, q14, [x2, #64]
    smlal v25.2D, v1.2S, v10.2S
    smull x7, w13, w20
    add v21.2D, v21.2D, v20.2D
    sub w19, w17, w16
    smull x2, w14, w17
    ldp w13, w14, [x3, #16]
    smlal v25.2D, v2.2S, v9.2S
    smull x9, w15, w24
    smull v22.2D, v0.2S, v10.2S
    smull x6, w15, w19
    smlal v22.2D, v1.2S, v9.2S
    stp q19, q21, [x0, #0]
    smaddl x11, w14, w21, x11
    smull v24.2D, v28.2S, v30.2S
    smaddl x7, w13, w16, x7
    smull v27.2D, v28.2S, v31.2S
    ldr d28, [x3, #32]
    sub x6, x1, x6
    smaddl x10, w13, w20, x10
    smlal2 v23.2D, v1.4S, v9.4S
    add x6, x6, x2
    smull x12, w15, w28
    sub w15, w14, w13
    smlal2 v26.2D, v2.4S, v9.4S
    stp x1, x6, [x5, #0]
    smaddl x8, w14, w17, x8
    ldp w13, w14, [x3, #48]
    smlal v24.2D, v28.2S, v29.2S
    smaddl x12, w15, w24, x12
    smlal v27.2D, v28.2S, v30.2S
    smaddl x9, w15, w19, x9
    ldr d28, [x3, #64]
    smaddl x10, w13, w16, x10
    sub w15, w14, w13
    sub x9, x7, x9
    smaddl x12, w15, w19, x12
    add x9, x9, x8
    add x7, x7, x2
    smaddl x11, w14, w17, x11
    ldp w13, w14, [x3, #144]
    sub v24.2D, v22.2D, v24.2D
    stp x7, x9, [x5, #16]
    add v22.2D, v22.2D, v20.2D
    sub x12, x10, x12
    add x10, x10, x8
    smlal v27.2D, v28.2S, v29.2S
    ldr d28, [x3, #160]
    add x12, x12, x11
    smull2 v19.2D, v3.4S, v9.4S
    smull x9, w13, w16
    sub w15, w14, w13
    add v24.2D, v24.2D, v23.2D
    stp x10, x12, [x5, #32]
    sub v27.2D, v25.2D, v27.2D
    smull x10, w14, w17
    ldp w13, w14, [x3, #112]
    add v25.2D, v25.2D, v23.2D
    stp q22, q24, [x0, #32]
    smull x12, w15, w19
    smull2 v22.2D, v4.4S, v9.4S
    smull v24.2D, v5.2S, v9.2S
    add v27.2D, v27.2D, v26.2D
    smull v18.2D, v3.2S, v9.2S
    sub w15, w14, w13
    stp q25, q27, [x0, #64]
    smull v27.2D, v28.2S, v29.2S
    ldr d28, [x3, #128]
    smlal2 v22.2D, v3.4S, v10.4S
    smull x7, w14, w17
    smaddl x10, w14, w21, x10
    smull2 v25.2D, v5.4S, v9.4S
    smlal v24.2D, v4.2S, v10.2S
    smaddl x9, w13, w20, x9
    smull v23.2D, v28.2S, v29.2S
    smull x6, w13, w16
    smlal v27.2D, v28.2S, v30.2S
    ldp w13, w14, [x3, #80]
    ldr d28, [x3, #96]
    smull v21.2D, v4.2S, v9.2S
    smaddl x12, w15, w24, x12
    smlal v18.2D, v2.2S, v10.2S
    smull x8, w15, w19
    smlal2 v19.2D, v2.4S, v10.4S
    smaddl x7, w14, w21, x7
    smull v20.2D, v28.2S, v29.2S
    ldr d29, [x3, #64]
    sub w15, w14, w13
    smull x2, w15, w19
    smlal v21.2D, v3.2S, v10.2S
    smaddl x8, w15, w24, x8
    smlal v21.2D, v2.2S, v11.2S
    smull x1, w14, w17
    smlal v23.2D, v28.2S, v30.2S
    smlal v23.2D, v29.2S, v31.2S
    smull x4, w13, w16
    smlal v21.2D, v1.2S, v12.2S
    smaddl x12, w15, w28, x12
    ldp w16, w17, [x3, #48]
    smlal v27.2D, v28.2S, v31.2S
    smaddl x10, w14, w27, x10
    ldr d28, [x3, #32]
    smlal v20.2D, v29.2S, v30.2S
    smaddl x9, w13, w26, x9
    smaddl x6, w13, w20, x6
    ldp w13, w14, [x3, #16]
    smlal v24.2D, v3.2S, v11.2S
    smaddl x4, w16, w20, x4
    sub w19, w17, w16
    smlal v24.2D, v2.2S, v12.2S
    smaddl x1, w17, w21, x1
    smlal v24.2D, v1.2S, v13.2S
    ldp w20, w21, [x3, #88]
    smlal v18.2D, v1.2S, v11.2S
    smaddl x7, w17, w27, x7
    smaddl x1, w14, w27, x1
    sub w15, w14, w13
    smlal2 v25.2D, v4.4S, v10.4S
    smaddl x2, w19, w24, x2
    smlal2 v25.2D, v3.4S, v11.4S
    sub w24, w21, w20
    smlal2 v25.2D, v2.4S, v12.4S
    smaddl x12, w19, w24, x12
    smaddl x10, w17, w21, x10
    smlal2 v22.2D, v2.4S, v11.4S
    ldr d30, [x3, #104]
    smaddl x6, w16, w26, x6
    smlal v20.2D, v28.2S, v31.2S
    ldr d31, [x3, #136]
    smaddl x4, w13, w26, x4
    ldp w26, w27, [x3, #120]
    smlal v18.2D, v0.2S, v12.2S
    smaddl x6, w13, w20, x6
    smaddl x7, w14, w21, x7
    smlal2 v22.2D, v1.4S, v12.4S
    smaddl x9, w16, w20, x9
    smlal2 v22.2D, v0.4S, v13.4S
    ldp w16, w17, [x3, #-16]
    smaddl x2, w15, w28, x2
    smlal v24.2D, v0.2S, v14.2S
    smaddl x8, w19, w28, x8
    smaddl x8, w15, w24, x8
    sub w19, w17, w16
    smlal v27.2D, v29.2S, v30.2S
    ldr d29, [x3, #0]
    smlal v27.2D, v28.2S, v31.2S
    smaddl x1, w17, w21, x1
    smaddl x4, w16, w20, x4
    ldp w20, w21, [x3, #152]
    smlal2 v25.2D, v1.4S, v13.4S
    smlal v23.2D, v28.2S, v30.2S
    smaddl x2, w19, w24, x2
    sub w28, w27, w26
    smlal v20.2D, v29.2S, v30.2S
    smaddl x12, w15, w28, x12
    ldr d30, [x3, #168]
    smlal v23.2D, v29.2S, v31.2S
    smaddl x9, w13, w26, x9
    sub x2, x4, x2
    smaddl x9, w16, w20, x9
    add x2, x2, x1
    sub v20.2D, v18.2D, v20.2D
    smlal v21.2D, v0.2S, v13.2S
    add x4, x4, x11
    smaddl x6, w16, w26, x6
    stp x4, x2, [x5, #48]
    ldr d31, [x3, #232]
    smlal v27.2D, v29.2S, v30.2S
    smaddl x8, w19, w28, x8
    smlal2 v19.2D, v1.4S, v11.4S
    smaddl x7, w17, w27, x7
    sub w24, w21, w20
    add v18.2D, v18.2D, v26.2D
    smaddl x10, w14, w27, x10
    smlal2 v19.2D, v0.4S, v12.4S
    sub x8, x6, x8
    add x6, x6, x1
    smlal2 v25.2D, v0.4S, v14.4S
    smaddl x12, w19, w24, x12
    sub v23.2D, v21.2D, v23.2D
    add x8, x8, x7
    stp x6, x8, [x5, #64]
    sub v27.2D, v24.2D, v27.2D
    add v24.2D, v24.2D, v22.2D
    sub x12, x9, x12
    ldp w26, w27, [x3, #184]
    add v23.2D, v23.2D, v22.2D
    add x9, x9, x7
    add v21.2D, v21.2D, v19.2D
    smaddl x10, w17, w21, x10
    smull2 v26.2D, v0.4S, v17.4S
    add v27.2D, v27.2D, v25.2D
    stp q21, q23, [x0, #128]
    smull v23.2D, v29.2S, v31.2S
    ldr d31, [x3, #264]
    add v20.2D, v20.2D, v19.2D
    stp q24, q27, [x0, #160]
    smull x1, w17, w27
    sub w28, w27, w26
    smull2 v22.2D, v0.4S, v16.4S
    stp q18, q20, [x0, #96]
    add x12, x12, x10
    smull x4, w16, w26
    ldp w26, w27, [x3, #216]
    smull x2, w19, w28
    sub w28, w27, w26
    smull v27.2D, v29.2S, v31.2S
    ldr d31, [x3, #200]
    smull x7, w17, w27
    smlal2 v22.2D, v1.4S, v15.4S
    stp x9, x12, [x5, #80]
    smull v21.2D, v0.2S, v16.2S
    smull x6, w16, w26
    ldp w26, w27, [x3, #248]
    smull x8, w19, w28
    smull2 v19.2D, v0.4S, v15.4S
    smull v20.2D, v29.2S, v31.2S
    ldr d29, [x3, #200]
    smaddl x1, w14, w21, x1
    smaddl x2, w15, w24, x2
    smull v18.2D, v0.2S, v15.2S
    smull x11, w17, w27
    smlal v21.2D, v1.2S, v15.2S
    sub w28, w27, w26
    smull x9, w16, w26
    ldp w26, w27, [x3, #216]
    smull x12, w19, w28
    sub w28, w27, w26
    smlal v23.2D, v28.2S, v29.2S
    ldp w16, w17, [x3, #184]
    smlal v20.2D, v28.2S, v30.2S
    ldr d31, [x3, #232]
    smaddl x9, w13, w26, x9
    smlal2 v22.2D, v2.4S, v14.4S
    smaddl x11, w14, w27, x11
    ldp w26, w27, [x3, #120]
    smull v24.2D, v0.2S, v17.2S
    smaddl x4, w13, w20, x4
    smaddl x7, w14, w17, x7
    sub w19, w17, w16
    smlal v18.2D, v1.2S, v14.2S
    smlal v27.2D, v28.2S, v31.2S
    smaddl x6, w13, w16, x6
    ldp w13, w14, [x3, #48]
    smlal v24.2D, v1.2S, v16.2S
    smaddl x12, w15, w28, x12
    sub w28, w27, w26
    smaddl x11, w14, w17, x11
    ldr d28, [x3, #64]
    ldr d31, [x3, #136]
    smlal v18.2D, v2.2S, v13.2S
    smaddl x4, w13, w26, x4
    smlal v18.2D, v3.2S, v12.2S
    smaddl x9, w13, w16, x9
    ldp w16, w17, [x3, #88]
    smlal v18.2D, v4.2S, v11.2S
    smaddl x1, w14, w27, x1
    smlal2 v22.2D, v3.4S, v13.4S
    smlal v23.2D, v28.2S, v30.2S
    smaddl x7, w14, w21, x7
    smlal v20.2D, v28.2S, v31.2S
    smaddl x8, w15, w19, x8
    sub w15, w14, w13
    smlal v27.2D, v28.2S, v29.2S
    ldr d29, [x3, #104]
    smaddl x6, w13, w20, x6
    ldp w13, w14, [x3, #80]
    smaddl x12, w15, w19, x12
    sub w19, w17, w16
    smlal v24.2D, v2.2S, v15.2S
    ldr d28, [x3, #96]
    smaddl x8, w15, w24, x8
    smlal v24.2D, v3.2S, v14.2S
    smaddl x4, w13, w16, x4
    smaddl x6, w13, w26, x6
    smlal v21.2D, v2.2S, v14.2S
    smaddl x7, w14, w27, x7
    smlal v21.2D, v3.2S, v13.2S
    smlal v20.2D, v28.2S, v29.2S
    smaddl x9, w13, w20, x9
    smaddl x11, w14, w21, x11
    ldp w20, w21, [x3, #56]
    smlal2 v26.2D, v1.4S, v16.4S
    smaddl x2, w15, w28, x2
    sub w15, w14, w13
    smlal2 v26.2D, v2.4S, v15.4S
    smaddl x1, w14, w17, x1
    smlal2 v26.2D, v3.4S, v14.4S
    ldp w13, w14, [x3, #112]
    smlal2 v19.2D, v1.4S, v14.4S
    smaddl x12, w15, w24, x12
    smlal v23.2D, v28.2S, v31.2S
    smlal2 v19.2D, v2.4S, v13.4S
    smaddl x6, w13, w16, x6
    smaddl x11, w14, w27, x11
    smlal2 v26.2D, v4.4S, v13.4S
    smaddl x4, w13, w20, x4
    smlal v27.2D, v28.2S, v30.2S
    sub w24, w21, w20
    ldr d28, [x3, #128]
    ldr d30, [x3, #72]
    smaddl x2, w15, w19, x2
    smlal v18.2D, v5.2S, v10.2S
    smaddl x8, w15, w28, x8
    sub w15, w14, w13
    smlal2 v22.2D, v4.4S, v12.4S
    smlal v21.2D, v4.2S, v12.2S
    smaddl x12, w15, w28, x12
    smlal v21.2D, v5.2S, v11.2S
    smaddl x8, w15, w19, x8
    smlal2 v22.2D, v5.4S, v11.4S
    smaddl x9, w13, w26, x9
    smlal v23.2D, v28.2S, v29.2S
    smaddl x7, w14, w17, x7
    ldp w26, w27, [x3, #24]
    smlal v27.2D, v28.2S, v31.2S
    ldr d31, [x3, #40]
    smaddl x1, w14, w21, x1
    ldp w13, w14, [x3, #144]
    smaddl x2, w15, w24, x2
    smlal v20.2D, v28.2S, v30.2S
    ldr d28, [x3, #160]
    smlal2 v26.2D, v5.4S, v12.4S
    sub w28, w27, w26
    smlal v24.2D, v4.2S, v13.2S
    smaddl x1, w14, w27, x1
    sub w15, w14, w13
    smlal v24.2D, v5.2S, v12.2S
    smaddl x6, w13, w20, x6
    smlal v27.2D, v28.2S, v29.2S
    smaddl x7, w14, w21, x7
    smlal v23.2D, v28.2S, v30.2S
    smaddl x11, w14, w17, x11
    smaddl x9, w13, w16, x9
    ldr d29, [x3, #8]
    smlal v20.2D, v28.2S, v31.2S
    ldr d28, [x3, #192]
    smaddl x4, w13, w26, x4
    ldp w16, w17, [x3, #-8]
    ldp w13, w14, [x3, #176]
    smlal v21.2D, v6.2S, v10.2S
    smlal v21.2D, v7.2S, v9.2S
    smaddl x8, w15, w24, x8
    smlal2 v22.2D, v6.4S, v10.4S
    smaddl x12, w15, w19, x12
    smlal v20.2D, v28.2S, v29.2S
    smaddl x2, w15, w28, x2
    smaddl x9, w13, w20, x9
    smlal v23.2D, v28.2S, v31.2S
    sub w15, w14, w13
    smaddl x8, w15, w28, x8
    smlal v27.2D, v28.2S, v30.2S
    sub w19, w17, w16
    ldr d28, [x3, #224]
    smaddl x7, w14, w27, x7
    smaddl x1, w14, w17, x1
    smlal v18.2D, v6.2S, v9.2S
    smlal2 v22.2D, v7.4S, v9.4S
    smaddl x2, w15, w19, x2
    smlal v24.2D, v6.2S, v11.2S
    smaddl x4, w13, w16, x4
    smaddl x6, w13, w26, x6
    smlal v24.2D, v7.2S, v10.2S
    smlal v24.2D, v8.2S, v9.2S
    smaddl x11, w14, w21, x11
    ldp w13, w14, [x3, #208]
    sub x2, x4, x2
    smlal2 v19.2D, v3.4S, v12.4S
    add x2, x2, x1
    smaddl x12, w15, w24, x12
    add x4, x4, x10
    stp x4, x2, [x5, #96]
    smlal2 v19.2D, v4.4S, v11.4S
    smlal2 v19.2D, v5.4S, v10.4S
    smlal2 v26.2D, v6.4S, v11.4S
    sub w15, w14, w13
    smaddl x6, w13, w16, x6
    sub v20.2D, v18.2D, v20.2D
    smlal v23.2D, v28.2S, v29.2S
    add v18.2D, v18.2D, v25.2D
    smaddl x8, w15, w19, x8
    smlal v27.2D, v28.2S, v31.2S
    ldr d28, [x3, #256]
    smaddl x9, w13, w26, x9
    smlal2 v19.2D, v6.4S, v9.4S
    sub x8, x6, x8
    add x6, x6, x1
    smull2 v25.2D, v8.4S, v12.4S
    smaddl x7, w14, w17, x7
    sub v23.2D, v21.2D, v23.2D
    smaddl x11, w14, w27, x11
    smlal2 v26.2D, v7.4S, v10.4S
    ldp w13, w14, [x3, #240]
    add x8, x8, x7
    smaddl x12, w15, w28, x12
    smlal v27.2D, v28.2S, v29.2S
    stp x6, x8, [x5, #112]
    add v23.2D, v23.2D, v22.2D
    smaddl x9, w13, w16, x9
    sub v27.2D, v24.2D, v27.2D
    add v24.2D, v24.2D, v22.2D
    sub w15, w14, w13
    smull2 v22.2D, v8.4S, v11.4S
    add v21.2D, v21.2D, v19.2D
    smaddl x12, w15, w19, x12
    ldr d29, [x3, #224]
    smull x1, w14, w27
    add v20.2D, v20.2D, v19.2D
    smlal2 v26.2D, v8.4S, v9.4S
    sub x12, x9, x12
    add x9, x9, x7
    smaddl x11, w14, w17, x11
    ldp w16, w17, [x3, #208]
    stp q18, q20, [x0, #192]
    smull v18.2D, v8.2S, v10.2S
    smull x4, w13, w26
    ldp w26, w27, [x3, #88]
    smull x6, w13, w20
    smull v20.2D, v28.2S, v31.2S
    smull x2, w15, w28
    stp q21, q23, [x0, #224]
    add x12, x12, x11
    smull2 v19.2D, v8.4S, v10.4S
    stp x9, x12, [x5, #128]
    smlal v18.2D, v7.2S, v11.2S
    ldr d31, [x3, #104]
    smull x8, w15, w24
    smull x7, w14, w21
    sub w28, w27, w26
    add v27.2D, v27.2D, v26.2D
    smull v23.2D, v28.2S, v30.2S
    smaddl x1, w17, w21, x1
    smlal2 v25.2D, v7.4S, v13.4S
    sub w19, w17, w16
    smaddl x4, w16, w20, x4
    ldp w20, w21, [x3, #120]
    smlal2 v19.2D, v7.4S, v11.4S
    stp q24, q27, [x0, #256]
    smaddl x2, w19, w24, x2
    smlal v23.2D, v29.2S, v31.2S
    smull x12, w15, w28
    smull v21.2D, v8.2S, v11.2S
    smaddl x6, w16, w26, x6
    sub w24, w21, w20
    smull x10, w14, w27
    smlal v20.2D, v29.2S, v30.2S
    ldr d30, [x3, #136]
    smaddl x7, w17, w27, x7
    smlal2 v19.2D, v6.4S, v12.4S
    smlal v18.2D, v6.2S, v12.2S
    smaddl x12, w19, w24, x12
    smull v27.2D, v28.2S, v31.2S
    ldr d28, [x3, #192]
    smaddl x10, w17, w21, x10
    smaddl x8, w19, w28, x8
    smlal v21.2D, v7.2S, v12.2S
    smull v24.2D, v8.2S, v12.2S
    smull x9, w13, w26
    ldp w13, w14, [x3, #176]
    smlal v27.2D, v29.2S, v30.2S
    ldr d29, [x3, #160]
    smlal v18.2D, v5.2S, v13.2S
    smaddl x9, w16, w20, x9
    ldp w16, w17, [x3, #144]
    smlal2 v22.2D, v7.4S, v12.4S
    smaddl x1, w14, w27, x1
    sub w15, w14, w13
    smlal2 v22.2D, v6.4S, v13.4S
    smaddl x6, w13, w20, x6
    smaddl x4, w13, w26, x4
    ldp w26, w27, [x3, #152]
    smlal2 v22.2D, v5.4S, v14.4S
    smlal2 v25.2D, v6.4S, v14.4S
    smaddl x7, w14, w21, x7
    sub w19, w17, w16
    smlal v24.2D, v7.2S, v13.2S
    smaddl x2, w15, w28, x2
    smaddl x2, w19, w24, x2
    smlal v21.2D, v6.2S, v13.2S
    smlal v24.2D, v6.2S, v14.2S
    smaddl x9, w13, w26, x9
    sub w28, w27, w26
    smlal2 v25.2D, v5.4S, v15.4S
    smaddl x8, w15, w24, x8
    smaddl x4, w16, w20, x4
    smlal v20.2D, v28.2S, v31.2S
    ldr d31, [x3, #168]
    smaddl x1, w17, w21, x1
    smlal v24.2D, v5.2S, v15.2S
    ldp w20, w21, [x3, #184]
    smlal v24.2D, v4.2S, v16.2S
    smaddl x10, w14, w27, x10
    ldp w13, w14, [x3, #112]
    smaddl x7, w17, w27, x7
    smlal v23.2D, v28.2S, v30.2S
    smlal v27.2D, v28.2S, v31.2S
    ldr d28, [x3, #128]
    smaddl x12, w15, w28, x12
    smlal v20.2D, v29.2S, v30.2S
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #200]
    sub w24, w21, w20
    smaddl x7, w14, w21, x7
    smlal v18.2D, v4.2S, v14.2S
    sub w15, w14, w13
    smaddl x12, w19, w24, x12
    smlal v23.2D, v29.2S, v31.2S
    smaddl x9, w16, w20, x9
    smaddl x6, w16, w26, x6
    smlal v21.2D, v5.2S, v14.2S
    smaddl x1, w14, w27, x1
    smlal v21.2D, v4.2S, v15.2S
    smlal2 v25.2D, v4.4S, v16.4S
    smaddl x2, w15, w28, x2
    smaddl x6, w13, w20, x6
    ldp w16, w17, [x3, #80]
    smlal v18.2D, v3.2S, v15.2S
    smaddl x8, w19, w28, x8
    smlal v27.2D, v29.2S, v30.2S
    smaddl x4, w13, w26, x4
    ldr d29, [x3, #96]
    smlal2 v25.2D, v3.4S, v17.4S
    smlal2 v22.2D, v4.4S, v15.4S
    ldp w26, w27, [x3, #216]
    smaddl x8, w15, w24, x8
    smlal2 v22.2D, v3.4S, v16.4S
    smaddl x1, w17, w21, x1
    sub w19, w17, w16
    smlal v20.2D, v28.2S, v31.2S
    ldr d31, [x3, #232]
    smaddl x4, w16, w20, x4
    smlal2 v19.2D, v5.4S, v13.4S
    ldp w20, w21, [x3, #248]
    smaddl x2, w19, w24, x2
    sub w28, w27, w26
    smaddl x7, w17, w27, x7
    smlal v20.2D, v29.2S, v30.2S
    smaddl x6, w16, w26, x6
    smlal v23.2D, v28.2S, v30.2S
    ldr d30, [x3, #264]
    smaddl x9, w13, w26, x9
    smlal v21.2D, v3.2S, v16.2S
    smaddl x10, w14, w27, x10
    smlal v27.2D, v28.2S, v31.2S
    sub w24, w21, w20
    smlal v18.2D, v2.2S, v16.2S
    smaddl x10, w17, w21, x10
    smlal v18.2D, v1.2S, v17.2S
    smaddl x12, w15, w28, x12
    smaddl x9, w16, w20, x9
    ldp w16, w17, [x3, #48]
    smlal v23.2D, v29.2S, v31.2S
    smaddl x12, w19, w24, x12
    smlal v27.2D, v29.2S, v30.2S
    ldr d29, [x3, #64]
    smaddl x8, w19, w28, x8
    smlal v24.2D, v3.2S, v17.2S
    smlal2 v22.2D, v2.4S, v17.4S
    sub x12, x9, x12
    smaddl x4, w16, w26, x4
    add x12, x12, x10
    smlal v21.2D, v2.2S, v17.2S
    sub w19, w17, w16
    smaddl x8, w19, w24, x8
    smlal v20.2D, v29.2S, v31.2S
    smaddl x2, w19, w28, x2
    smlal v23.2D, v29.2S, v30.2S
    ldr d29, [x3, #32]
    sub v27.2D, v24.2D, v27.2D
    smaddl x1, w17, w27, x1
    smaddl x7, w17, w21, x7
    sub v23.2D, v21.2D, v23.2D
    smlal2 v19.2D, v4.4S, v14.4S
    smaddl x6, w16, w20, x6
    ldp w16, w17, [x3, #16]
    smlal2 v19.2D, v3.4S, v15.4S
    add v27.2D, v27.2D, v25.2D
    add x9, x9, x7
    add v24.2D, v24.2D, v22.2D
    smlal2 v19.2D, v2.4S, v16.4S
    stp x9, x12, [x5, #176]
    add v23.2D, v23.2D, v22.2D
    smlal2 v19.2D, v1.4S, v17.4S
    sub x8, x6, x8
    stp q24, q27, [x0, #352]
    add x8, x8, x7
    smlal v20.2D, v29.2S, v30.2S
    sub w19, w17, w16
    smaddl x4, w16, w20, x4
    smaddl x2, w19, w24, x2
    add v21.2D, v21.2D, v19.2D
    smaddl x1, w17, w21, x1
    stp q21, q23, [x0, #320]
    smull v21.2D, v5.2S, v17.2S
    sub v20.2D, v18.2D, v20.2D
    sub x2, x4, x2
    ldp w16, w17, [x3, #176]
    add x4, x4, x11
    add x6, x6, x1
    add x2, x2, x1
    stp x4, x2, [x5, #144]
    smull x4, w13, w20
    add v20.2D, v20.2D, v19.2D
    add v18.2D, v18.2D, v26.2D
    smull x1, w14, w21
    ldp w13, w14, [x3, #144]
    stp x6, x8, [x5, #160]
    smull2 v19.2D, v4.4S, v17.4S
    stp q18, q20, [x0, #288]
    smull v20.2D, v28.2S, v30.2S
    ldr d28, [x3, #160]
    smull x2, w15, w24
    smull v18.2D, v4.2S, v17.2S
    smull2 v22.2D, v5.4S, v17.4S
    smaddl x1, w14, w27, x1
    sub w15, w14, w13
    smaddl x2, w15, w28, x2
    smlal v18.2D, v5.2S, v16.2S
    smull x7, w14, w21
    smlal v20.2D, v28.2S, v31.2S
    ldr d29, [x3, #192]
    smaddl x4, w13, w26, x4
    smlal v21.2D, v6.2S, v16.2S
    smull x6, w13, w20
    smlal2 v22.2D, v6.4S, v16.4S
    sub w19, w17, w16
    ldp w13, w14, [x3, #184]
    smull v24.2D, v6.2S, v17.2S
    smull x11, w17, w21
    smull v23.2D, v28.2S, v30.2S
    ldr d28, [x3, #200]
    smull x9, w16, w20
    ldp w20, w21, [x3, #152]
    smull v27.2D, v29.2S, v30.2S
    ldr d30, [x3, #168]
    smaddl x1, w17, w14, x1
    smlal2 v19.2D, v5.4S, v16.4S
    smaddl x6, w16, w26, x6
    smlal2 v19.2D, v6.4S, v15.4S
    smaddl x4, w16, w13, x4
    smlal2 v19.2D, v7.4S, v14.4S
    smlal2 v19.2D, v8.4S, v13.4S
    smaddl x7, w17, w27, x7
    ldp w16, w17, [x3, #208]
    smlal2 v22.2D, v7.4S, v15.4S
    smull x8, w15, w24
    sub w15, w14, w13
    smlal v23.2D, v29.2S, v31.2S
    smull x12, w19, w24
    sub w24, w21, w20
    smaddl x8, w19, w28, x8
    smlal v20.2D, v29.2S, v28.2S
    ldr d29, [x3, #224]
    smaddl x2, w19, w15, x2
    sub w19, w17, w16
    smlal v18.2D, v6.2S, v15.2S
    smaddl x9, w16, w26, x9
    smlal v21.2D, v7.2S, v15.2S
    smlal v23.2D, v29.2S, v28.2S
    smaddl x4, w16, w20, x4
    smaddl x6, w16, w13, x6
    smlal2 v22.2D, v8.4S, v14.4S
    smlal v21.2D, v8.2S, v14.2S
    smaddl x11, w17, w27, x11
    ldp w26, w27, [x3, #120]
    smaddl x7, w17, w14, x7
    smull2 v26.2D, v6.4S, v17.4S
    smlal v27.2D, v29.2S, v31.2S
    ldr d31, [x3, #136]
    smaddl x1, w17, w21, x1
    ldp w16, w17, [x3, #240]
    smlal v20.2D, v29.2S, v30.2S
    ldr d29, [x3, #256]
    smaddl x12, w19, w28, x12
    sub w28, w27, w26
    smaddl x2, w19, w24, x2
    smlal v18.2D, v7.2S, v14.2S
    smaddl x8, w19, w15, x8
    smlal v27.2D, v29.2S, v28.2S
    sub w19, w17, w16
    smaddl x6, w16, w20, x6
    smlal v23.2D, v29.2S, v30.2S
    smaddl x8, w19, w24, x8
    smaddl x7, w17, w21, x7
    smlal v20.2D, v29.2S, v31.2S
    sub x8, x6, x8
    smlal v18.2D, v8.2S, v13.2S
    smaddl x1, w17, w27, x1
    smaddl x2, w19, w28, x2
    smlal2 v26.2D, v7.4S, v16.4S
    add x8, x8, x7
    sub v23.2D, v21.2D, v23.2D
    add v21.2D, v21.2D, v19.2D
    smaddl x4, w16, w26, x4
    add x6, x6, x1
    stp x6, x8, [x5, #208]
    smlal2 v26.2D, v8.4S, v15.4S
    smaddl x11, w17, w14, x11
    ldr d28, [x3, #232]
    add v23.2D, v23.2D, v22.2D
    sub v20.2D, v18.2D, v20.2D
    smlal v24.2D, v7.2S, v16.2S
    ldp w20, w21, [x3, #248]
    sub x2, x4, x2
    add x2, x2, x1
    smaddl x9, w16, w13, x9
    add x4, x4, x10
    smlal v24.2D, v8.2S, v15.2S
    stp x4, x2, [x5, #192]
    add v20.2D, v20.2D, v19.2D
    ldp w13, w14, [x3, #216]
    add v18.2D, v18.2D, v25.2D
    ldr d30, [x3, #264]
    stp q21, q23, [x0, #416]
    smaddl x12, w19, w15, x12
    stp q18, q20, [x0, #384]
    smull x6, w16, w20
    smull v18.2D, v8.2S, v16.2S
    sub w24, w21, w20
    sub v27.2D, v24.2D, v27.2D
    add v24.2D, v24.2D, v22.2D
    sub x12, x9, x12
    add x9, x9, x7
    smull x7, w17, w21
    smull2 v19.2D, v8.4S, v16.4S
    smull x4, w16, w13
    smull v20.2D, v29.2S, v28.2S
    add x12, x12, x11
    add v27.2D, v27.2D, v26.2D
    stp x9, x12, [x5, #224]
    smull v23.2D, v29.2S, v30.2S
    smull x1, w17, w14
    ldp w16, w17, [x3, #208]
    ldr d29, [x3, #224]
    str x7, [x5, #272]
    smull v21.2D, v8.2S, v17.2S
    stp q24, q27, [x0, #448]
    smlal2 v19.2D, v7.4S, v17.4S
    smull x8, w19, w24
    sub w15, w14, w13
    smull x2, w19, w15
    smull2 v22.2D, v8.4S, v17.4S
    sub w19, w17, w16
    smaddl x4, w16, w20, x4
    smlal v18.2D, v7.2S, v17.2S
    sub x8, x6, x8
    add x8, x8, x7
    smaddl x2, w19, w24, x2
    sub v23.2D, v21.2D, v23.2D
    smlal v20.2D, v29.2S, v30.2S
    str q22, [x0, #544]
    smaddl x1, w17, w21, x1
    sub x2, x4, x2
    add x2, x2, x1
    add v23.2D, v23.2D, v22.2D
    add v21.2D, v21.2D, v19.2D
    sub v20.2D, v18.2D, v20.2D
    add x4, x4, x11
    add x6, x6, x1
    add v18.2D, v18.2D, v26.2D
    stp x4, x2, [x5, #240]
    add v20.2D, v20.2D, v19.2D
    stp x6, x8, [x5, #256]
    stp q21, q23, [x0, #512]
    stp q18, q20, [x0, #480]
    ret
.p2align 6
.Lwk_raw_streams:
    sub sp, sp, #144
    mov x3, sp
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
    addp v22.4s, v9.4s, v0.4s
    addp v21.4s, v11.4s, v2.4s
    addp v27.4s, v12.4s, v3.4s
    str q22, [x3, #0]
    addp v22.4s, v10.4s, v1.4s
    str q21, [x3, #32]
    addp v31.4s, v13.4s, v4.4s
    str q22, [x3, #16]
    str q27, [x3, #48]
    str q31, [x3, #64]
    addp v23.4s, v16.4s, v7.4s
    addp v29.4s, v17.4s, v8.4s
    addp v28.4s, v14.4s, v5.4s
    addp v26.4s, v15.4s, v6.4s
    str q29, [x3, #128]
    str q23, [x3, #112]
    ext v18.16B, v9.16B, v9.16B, #8
    str q26, [x3, #96]
    str q28, [x3, #80]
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
    add sp, sp, #144
    ret
.section .rodata
.p2align 4
.Lgrid_round:
    .word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
