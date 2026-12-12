// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-mid-campaign/8192/trial-0007/__15.sym.s; SHA-256: 35e83d96633bd0ed4c92e2328149e5c3f3b6a9f7e026e04f4eb97dc14f83f1cb
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 55.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8f9f377208cd1da9aef7f4018bf17cfcb4192628ddcd1baba3c9b822e6e6b8b5", "definitions": 43}]}}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x2", "x3"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone20_begin", "end": "slothy_zone20_end"}, {"begin": "slothy_zone21_begin", "end": "slothy_zone21_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone20_begin", "end": "slothy_zone20_end"}, {"begin": "slothy_zone21_begin", "end": "slothy_zone21_end"}]}}, "region": ["slothy_zone20_begin", "slothy_zone20_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 2, "region_live_gprs": ["x3"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 55.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8f9f377208cd1da9aef7f4018bf17cfcb4192628ddcd1baba3c9b822e6e6b8b5", "definitions": 43}]}}, "region": ["slothy_zone20_begin", "slothy_zone20_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 55.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8f9f377208cd1da9aef7f4018bf17cfcb4192628ddcd1baba3c9b822e6e6b8b5", "definitions": 43}]}}, "region": ["slothy_zone21_begin", "slothy_zone21_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "regions": [["slothy_zone20_begin", "slothy_zone20_end"], ["slothy_zone21_begin", "slothy_zone21_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__15", "note": "Share the overlapping column sum across both coefficient projections.", "parent": "mull_8192bits__14", "tags": "karatsuba, coefficient-domain, three-streams, shared-projection"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 12.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__15
// @tags: karatsuba, coefficient-domain, three-streams, shared-projection
// @parent: mull_8192bits__14
// @note: Share the overlapping column sum across both coefficient projections.
// @wide-recipe: wide-karatsuba paired-signed-stream-overlap25 __14.opt.f7f557362d9c49c9.s f7f557362d9c49c9aedda7aa5c522f2d6e0879c003910b7791def3236602264d
// @region-live-gprs: x3
// Pinned control: mull/8192bits/opt/__14.opt.f7f557362d9c49c9.s; SHA-256: f7f557362d9c49c9aedda7aa5c522f2d6e0879c003910b7791def3236602264d

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    mov x3, xzr
    mov x4, xzr
    bl .Lwide_leaf4096
    add x0, x19, #1024
    add x1, x20, #512
    add x2, x21, #512
    mov x3, xzr
    mov x4, xzr
    bl .Lwide_leaf4096
    add x0, x22, #1024
    mov x1, x20
    mov x2, x21
    mov x3, #512
    bl .Lwide_diff_pair
    sbfx x3, x0, #0, #1
    sbfx x4, x0, #1, #1
    mov x0, x22
    add x1, x22, #1024
    add x2, x22, #1536
    bl .Lwide_leaf4096
    mov x23, x0
    mov x0, x19
    add x1, x19, #1024
    mov x2, x22
    mov x4, xzr
    add x3, x19, #512
    mov x8, #512
    bl .Lwide_recombine
    add sp, sp, #2048
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul8192, .-mul8192
.p2align 4
.Lwide_diff_pair:
    mov x4, #1
    mov x5, #1
    add x6, x1, x3
    add x7, x2, x3
    add x8, x0, x3
.Lwide_dual_difference:
    ldp x16, x13, [x6, #0]
    ldp x17, x10, [x1, #0]
    ldp x12, x11, [x1, #16]
    ldp x9, x14, [x6, #16]
    cmp x4, #1
    sbcs x17, x16, x17
    sbcs x15, x13, x10
    sbcs x13, x9, x12
    stp x17, x15, [x0, #0]
    sbcs x11, x14, x11
    ldp x16, x14, [x2, #0]
    cset x4, cs
    stp x13, x11, [x0, #16]
    ldp x11, x9, [x2, #16]
    cmp x5, #1
    ldp x10, x13, [x7, #0]
    ldp x17, x12, [x7, #16]
    sbcs x10, x16, x10
    sbcs x14, x14, x13
    sbcs x16, x11, x17
    sbcs x11, x9, x12
    cset x5, cs
    stp x10, x14, [x8, #0]
    stp x16, x11, [x8, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_dual_difference
    eor x0, x4, #1
    eor x5, x5, #1
    orr x0, x0, x5, lsl #1
    ret
.Lwide_recombine:
    mov x5, #0
    and x6, x4, #1
    mov x7, #0
.Lwide_fused_low:
    ldp x9, x10, [x1, #0]
    cmp x5, #1
    ldp x16, x13, [x0, #0]
    ldp x15, x11, [x1, #16]
    ldp x17, x14, [x0, #16]
    adcs x9, x16, x9
    adcs x13, x13, x10
    ldp x16, x10, [x2, #0]
    adcs x12, x17, x15
    adcs x17, x14, x11
    cset x5, cs
    ldp x15, x14, [x2, #16]
    eor x11, x16, x4
    eor x16, x10, x4
    cmp x6, #1
    adcs x11, x9, x11
    eor x10, x15, x4
    eor x15, x14, x4
    adcs x14, x13, x16
    adcs x16, x12, x10
    adcs x10, x17, x15
    ldp x13, x9, [x3, #0]
    cset x6, cs
    ldp x17, x15, [x3, #16]
    cmp x7, #1
    stp x13, x9, [x2, #0]
    adcs x12, x11, x13
    adcs x9, x14, x9
    stp x17, x15, [x2, #16]
    adcs x14, x16, x17
    adcs x11, x10, x15
    cset x7, cs
    stp x12, x9, [x3, #0]
    stp x14, x11, [x3, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_low
    sub x8, x3, x0
    sub x0, x2, x8
.Lwide_fused_high:
    ldp x16, x13, [x0, #0]
    cmp x5, #1
    ldp x15, x10, [x1, #0]
    ldp x9, x11, [x1, #16]
    ldp x12, x14, [x0, #16]
    adcs x15, x16, x15
    adcs x13, x13, x10
    adcs x10, x12, x9
    adcs x11, x14, x11
    ldp x12, x14, [x2, #0]
    cset x5, cs
    ldp x16, x17, [x2, #16]
    eor x9, x12, x4
    eor x14, x14, x4
    cmp x6, #1
    adcs x15, x15, x9
    adcs x9, x13, x14
    eor x12, x16, x4
    adcs x16, x10, x12
    eor x17, x17, x4
    ldp x13, x12, [x3, #16]
    adcs x17, x11, x17
    ldp x10, x11, [x3, #0]
    cset x6, cs
    cmp x7, #1
    adcs x14, x15, x10
    adcs x11, x9, x11
    adcs x10, x16, x13
    adcs x12, x17, x12
    cset x7, cs
    stp x14, x11, [x3, #0]
    stp x10, x12, [x3, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_high
    add x7, x7, x5
    add x7, x7, x6
    add x7, x7, x4
    sub x7, x7, x23
    sub x8, x1, x3
.Lwide_fused_tail:
    ldp x16, x13, [x3, #0]
    ldp x12, x14, [x3, #16]
    adds x11, x16, x7
    adcs x17, x13, xzr
    adcs x10, x12, xzr
    adcs x16, x14, xzr
    stp x11, x17, [x3, #0]
    cset x7, cs
    stp x10, x16, [x3, #16]
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_tail
    ret
.text
.p2align 6
.type .Lwide_leaf4096, %function
.Lwide_leaf4096:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #3, lsl #12
    sub sp, sp, #1392
    mov x22, sp
    mov x12, x3
    mov x13, x4
    add x0, x22, #0
    add x2, x22, #1152
    mov x1, x20
    bl .Lwk_pack
    mov x12, x13
    add x0, x22, #576
    add x2, x22, #1872
    mov x1, x21
    bl .Lwk_pack
    add x1, x22, #0
    add x2, x22, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #144
    add x2, x22, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #288
    add x2, x22, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #432
    add x2, x22, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #2, lsl #12
    add x0, x0, #1184
    str xzr, [x0, #840]
    bl .Lwk_raw_streams
    add x0, x22, #2, lsl #12
    add x0, x0, #2032
    add x1, x22, #2592
    bl .Lwk_recombine_even_odd
    add x0, x22, #3, lsl #12
    add x0, x0, #240
    add x1, x22, #3152
    bl .Lwk_recombine_sum
    mov x0, x19
    add x1, x22, #2, lsl #12
    add x1, x1, #2032
    add x2, x22, #3, lsl #12
    add x2, x2, #240
    bl .Lwk_carry
    b .Lwk_return
.size .Lwide_leaf4096, .-.Lwide_leaf4096
.Lwk_pack:
    adr x17, .Lwk_round_shifts
    ldr q31, [x17]
    mov x8, x2
    ldp x3, x4, [x1, #0]
    lsl x2, x3, #1
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x4, x3, #56
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #0]
    ldp x3, x9, [x1, #128]
    lsr x2, x3, #1
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x9, x3, #58
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #144]
    ldp x10, x11, [x1, #256]
    lsr x2, x10, #3
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x11, x10, #60
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #288]
    ldp x14, x15, [x1, #384]
    lsr x2, x14, #5
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x15, x14, #62
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #432]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #0]
    str q5, [x8, #144]
    str q6, [x8, #288]
    str q7, [x8, #432]
    str q16, [x8, #576]
    ldp x16, x17, [x1, #16]
    extr x2, x16, x4, #49
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x17, x16, #42
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #16]
    ldp x4, x16, [x1, #144]
    extr x2, x4, x9, #51
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x16, x4, #44
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #160]
    ldp x4, x9, [x1, #272]
    extr x2, x4, x11, #53
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x9, x4, #46
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #304]
    ldp x4, x11, [x1, #400]
    extr x2, x4, x15, #55
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x11, x4, #48
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #448]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #16]
    str q5, [x8, #160]
    str q6, [x8, #304]
    str q7, [x8, #448]
    str q16, [x8, #592]
    ldp x4, x15, [x1, #32]
    extr x2, x4, x17, #35
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x15, x4, #28
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #32]
    ldp x4, x17, [x1, #160]
    extr x2, x4, x16, #37
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x17, x4, #30
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #176]
    ldp x4, x16, [x1, #288]
    extr x2, x4, x9, #39
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x16, x4, #32
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #320]
    ldp x4, x9, [x1, #416]
    extr x2, x4, x11, #41
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x9, x4, #34
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #464]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #32]
    str q5, [x8, #176]
    str q6, [x8, #320]
    str q7, [x8, #464]
    str q16, [x8, #608]
    ldp x4, x11, [x1, #48]
    extr x2, x4, x15, #21
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x11, x4, #14
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #48]
    ldp x4, x15, [x1, #176]
    extr x2, x4, x17, #23
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x15, x4, #16
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #192]
    ldp x4, x17, [x1, #304]
    extr x2, x4, x16, #25
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x17, x4, #18
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #336]
    ldp x4, x16, [x1, #432]
    extr x2, x4, x9, #27
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x16, x4, #20
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #480]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #48]
    str q5, [x8, #192]
    str q6, [x8, #336]
    str q7, [x8, #480]
    str q16, [x8, #624]
    ldp x4, x9, [x1, #64]
    extr x2, x4, x11, #7
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    lsl x7, x4, #6
    bfi x7, x4, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #64]
    ldr x11, [x1, #192]
    extr x2, x11, x15, #9
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    lsr x2, x11, #2
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #208]
    ldr x15, [x1, #320]
    extr x2, x15, x17, #11
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    lsr x2, x15, #4
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #352]
    ldr x17, [x1, #448]
    extr x2, x17, x16, #13
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    lsr x2, x17, #6
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #496]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #64]
    str q5, [x8, #208]
    str q6, [x8, #352]
    str q7, [x8, #496]
    str q16, [x8, #640]
    extr x2, x9, x4, #57
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldp x4, x16, [x1, #80]
    extr x2, x4, x9, #50
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #80]
    ldr x9, [x1, #200]
    extr x2, x9, x11, #59
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x11, [x1, #208]
    extr x2, x11, x9, #52
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #224]
    ldr x9, [x1, #328]
    extr x2, x9, x15, #61
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x15, [x1, #336]
    extr x2, x15, x9, #54
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #368]
    ldr x9, [x1, #456]
    extr x2, x9, x17, #63
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x17, [x1, #464]
    extr x2, x17, x9, #56
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #512]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #80]
    str q5, [x8, #224]
    str q6, [x8, #368]
    str q7, [x8, #512]
    str q16, [x8, #656]
    extr x2, x16, x4, #43
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldp x4, x9, [x1, #96]
    extr x2, x4, x16, #36
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #96]
    ldr x16, [x1, #216]
    extr x2, x16, x11, #45
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x11, [x1, #224]
    extr x2, x11, x16, #38
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #240]
    ldr x16, [x1, #344]
    extr x2, x16, x15, #47
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x15, [x1, #352]
    extr x2, x15, x16, #40
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #384]
    ldr x16, [x1, #472]
    extr x2, x16, x17, #49
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x17, [x1, #480]
    extr x2, x17, x16, #42
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #528]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #96]
    str q5, [x8, #240]
    str q6, [x8, #384]
    str q7, [x8, #528]
    str q16, [x8, #672]
    extr x2, x9, x4, #29
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldp x4, x16, [x1, #112]
    extr x2, x4, x9, #22
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #112]
    ldr x9, [x1, #232]
    extr x2, x9, x11, #31
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x11, [x1, #240]
    extr x2, x11, x9, #24
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #256]
    ldr x9, [x1, #360]
    extr x2, x9, x15, #33
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x15, [x1, #368]
    extr x2, x15, x9, #26
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #400]
    ldr x9, [x1, #488]
    extr x2, x9, x17, #35
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    ldr x17, [x1, #496]
    extr x2, x17, x9, #28
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #544]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #112]
    str q5, [x8, #256]
    str q6, [x8, #400]
    str q7, [x8, #544]
    str q16, [x8, #688]
    extr x2, x16, x4, #15
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x3, x16, #8
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #128]
    ldr x3, [x1, #248]
    extr x2, x3, x11, #17
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x10, x3, #10
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #272]
    ldr x3, [x1, #376]
    extr x2, x3, x15, #19
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x14, x3, #12
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #416]
    ldr x3, [x1, #504]
    extr x2, x3, x17, #21
    lsl x5, x2, #6
    bfi x5, x2, #2, #30
    extr x2, x12, x3, #14
    lsl x7, x2, #6
    bfi x7, x2, #2, #30
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #560]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #128]
    str q5, [x8, #272]
    str q6, [x8, #416]
    str q7, [x8, #560]
    str q16, [x8, #704]
    ret
.Lwk_recombine_even_odd:
    add x2, x1, #288
    mov x3, #17
.Lwk_recombine_even_odd_loop:
        slothy_zone20_begin:
                                          // Instructions:    51
                                          // Expected cycles: 12
                                          // Expected IPC:    4.25
                                          //
                                          // ----- cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|----
        ldr q21, [x1, #4240]              // *.............................
        ldr q20, [x1, #1696]              // *.............................
        ldr q22, [x1, #6784]              // *.............................
        ldr q6, [x1, #848]                // *.............................
        ldr q23, [x2, #1696]              // .*............................
        ldr q18, [x2, #3392]              // .*............................
        ldr q16, [x1, #5936]              // .*............................
        ldr q3, [x2, #0]                  // .*............................
        ldr q5, [x2, #5088]               // ..*...........................
        ldr q7, [x1, #3392]               // ..*...........................
        ldr q4, [x2, #2544]               // ..*...........................
        ldr q1, [x1, #2544]               // ..*...........................
        ldr q17, [x2, #848]               // ...*..........................
        ldr q0, [x1, #0]                  // ...*..........................
        ldr q2, [x1, #5088]               // ...*..........................
        ldr q19, [x2, #5936]              // ...*..........................
        ldr q24, [x2, #4240]              // ....*.........................
        add v5.2D, v5.2D, v16.2D          // ....*.........................
        add v3.2D, v3.2D, v6.2D           // ....*.........................
        ldr q25, [x2, #6784]              // ....*.........................
        add v4.2D, v4.2D, v7.2D           // .....*........................
        add v6.2D, v3.2D, v0.2D           // .....*........................
        add v16.2D, v5.2D, v2.2D          // .....*........................
        add v7.2D, v4.2D, v1.2D           // .....*........................
        add v4.2D, v4.2D, v18.2D          // ......*.......................
        sub v16.2D, v16.2D, v22.2D        // ......*.......................
        add v5.2D, v5.2D, v19.2D          // ......*.......................
        sub v4.2D, v4.2D, v24.2D          // ......*.......................
        add v3.2D, v3.2D, v17.2D          // .......*......................
        sub v6.2D, v6.2D, v20.2D          // .......*......................
        sub v7.2D, v7.2D, v21.2D          // .......*......................
        str q0, [x0, #0]                  // .......*......................
        str q4, [x0, #1728]               // ........*.....................
        sub v5.2D, v5.2D, v25.2D          // ........*.....................
        sub v3.2D, v3.2D, v23.2D          // ........*.....................
        str q6, [x0, #288]                // ........*.....................
        add v1.2D, v3.2D, v1.2D           // .........*....................
        add v3.2D, v1.2D, v0.2D           // .........*....................
        add v1.2D, v1.2D, v4.2D           // .........*....................
        add v0.2D, v17.2D, v7.2D          // .........*....................
        sub v1.2D, v1.2D, v5.2D           // ..........*...................
        sub v2.2D, v3.2D, v2.2D           // ..........*...................
        str q1, [x0, #1152]               // ..........*...................
        add v1.2D, v0.2D, v6.2D           // ..........*...................
        add v0.2D, v0.2D, v18.2D          // ...........*..................
        str q2, [x0, #576]                // ...........*..................
        str q18, [x0, #2016]              // ...........*..................
        sub v0.2D, v0.2D, v19.2D          // ...........*..................
        sub v1.2D, v1.2D, v16.2D          // ............*.................
        str q1, [x0, #864]                // ............*.................
        str q0, [x0, #1440]               // ............*.................

                                           // ------ cycle (expected) ------>
                                           // 0                        25
                                           // |------------------------|-----
        // ldr q0, [x1, #0]                // ...*...........................
        // ldr q1, [x1, #2544]             // ..*............................
        // ldr q2, [x1, #5088]             // ...*...........................
        // ldr q3, [x2, #0]                // .*.............................
        // ldr q4, [x2, #2544]             // ..*............................
        // ldr q5, [x2, #5088]             // ..*............................
        // ldr q6, [x1, #848]              // *..............................
        // ldr q7, [x1, #3392]             // ..*............................
        // ldr q16, [x1, #5936]            // .*.............................
        // ldr q17, [x2, #848]             // ...*...........................
        // ldr q18, [x2, #3392]            // .*.............................
        // ldr q19, [x2, #5936]            // ...*...........................
        // ldr q20, [x1, #1696]            // *..............................
        // ldr q21, [x1, #4240]            // *..............................
        // ldr q22, [x1, #6784]            // *..............................
        // ldr q23, [x2, #1696]            // .*.............................
        // ldr q24, [x2, #4240]            // ....*..........................
        // ldr q25, [x2, #6784]            // ....*..........................
        // add v3.2D, v3.2D, v6.2D         // ....*..........................
        // add v6.2D, v3.2D, v0.2D         // .....*.........................
        // add v3.2D, v3.2D, v17.2D        // .......*.......................
        // sub v6.2D, v6.2D, v20.2D        // .......*.......................
        // sub v3.2D, v3.2D, v23.2D        // ........*......................
        // add v4.2D, v4.2D, v7.2D         // .....*.........................
        // add v7.2D, v4.2D, v1.2D         // .....*.........................
        // add v4.2D, v4.2D, v18.2D        // ......*........................
        // sub v7.2D, v7.2D, v21.2D        // .......*.......................
        // sub v4.2D, v4.2D, v24.2D        // ......*........................
        // add v5.2D, v5.2D, v16.2D        // ....*..........................
        // add v16.2D, v5.2D, v2.2D        // .....*.........................
        // add v5.2D, v5.2D, v19.2D        // ......*........................
        // sub v16.2D, v16.2D, v22.2D      // ......*........................
        // sub v5.2D, v5.2D, v25.2D        // ........*......................
        // add v1.2D, v3.2D, v1.2D         // .........*.....................
        // add v3.2D, v1.2D, v0.2D         // .........*.....................
        // add v1.2D, v1.2D, v4.2D         // .........*.....................
        // sub v2.2D, v3.2D, v2.2D         // ..........*....................
        // sub v1.2D, v1.2D, v5.2D         // ..........*....................
        // str q0, [x0, #0]                // .......*.......................
        // str q2, [x0, #576]              // ...........*...................
        // str q1, [x0, #1152]             // ..........*....................
        // str q4, [x0, #1728]             // ........*......................
        // add v0.2D, v17.2D, v7.2D        // .........*.....................
        // add v1.2D, v0.2D, v6.2D         // ..........*....................
        // add v0.2D, v0.2D, v18.2D        // ...........*...................
        // sub v1.2D, v1.2D, v16.2D        // ............*..................
        // sub v0.2D, v0.2D, v19.2D        // ...........*...................
        // str q6, [x0, #288]              // ........*......................
        // str q1, [x0, #864]              // ............*..................
        // str q0, [x0, #1440]             // ............*..................
        // str q18, [x0, #2016]            // ...........*...................

        slothy_zone20_end:
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwk_recombine_even_odd_loop
    ldr q0, [x1, #0]
    ldr q1, [x1, #848]
    ldr q2, [x1, #1696]
    ldr q3, [x1, #2544]
    ldr q4, [x1, #3392]
    ldr q5, [x1, #4240]
    ldr q6, [x1, #5088]
    ldr q7, [x1, #5936]
    ldr q8, [x1, #6784]
    add v18.2d, v0.2d, v1.2d
    add v20.2d, v3.2d, v4.2d
    add v21.2d, v6.2d, v7.2d
    sub v2.2d, v18.2d, v2.2d
    sub v5.2d, v20.2d, v5.2d
    add v18.2d, v18.2d, v3.2d
    sub v6.2d, v18.2d, v6.2d
    add v20.2d, v20.2d, v1.2d
    sub v7.2d, v20.2d, v7.2d
    add v18.2d, v2.2d, v5.2d
    sub v18.2d, v18.2d, v21.2d
    add v8.2d, v18.2d, v8.2d
    str q0, [x0, #0]
    str q2, [x0, #288]
    str q6, [x0, #576]
    str q8, [x0, #864]
    str q7, [x0, #1152]
    str q5, [x0, #1440]
    str q4, [x0, #1728]
    movi v31.2d, #0
    str q31, [x0, #2016]
    ret
.Lwk_recombine_sum:
    add x2, x1, #144
    mov x3, #9
.Lwk_recombine_sum_loop:
        slothy_zone21_begin:
                                          // Instructions:    51
                                          // Expected cycles: 12
                                          // Expected IPC:    4.25
                                          //
                                          // ----- cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|----
        ldr q21, [x1, #4240]              // *.............................
        ldr q20, [x1, #1696]              // *.............................
        ldr q22, [x1, #6784]              // *.............................
        ldr q6, [x1, #848]                // *.............................
        ldr q23, [x2, #1696]              // .*............................
        ldr q18, [x2, #3392]              // .*............................
        ldr q16, [x1, #5936]              // .*............................
        ldr q3, [x2, #0]                  // .*............................
        ldr q5, [x2, #5088]               // ..*...........................
        ldr q7, [x1, #3392]               // ..*...........................
        ldr q4, [x2, #2544]               // ..*...........................
        ldr q1, [x1, #2544]               // ..*...........................
        ldr q17, [x2, #848]               // ...*..........................
        ldr q0, [x1, #0]                  // ...*..........................
        ldr q2, [x1, #5088]               // ...*..........................
        ldr q19, [x2, #5936]              // ...*..........................
        ldr q24, [x2, #4240]              // ....*.........................
        add v5.2D, v5.2D, v16.2D          // ....*.........................
        add v3.2D, v3.2D, v6.2D           // ....*.........................
        ldr q25, [x2, #6784]              // ....*.........................
        add v4.2D, v4.2D, v7.2D           // .....*........................
        add v6.2D, v3.2D, v0.2D           // .....*........................
        add v16.2D, v5.2D, v2.2D          // .....*........................
        add v7.2D, v4.2D, v1.2D           // .....*........................
        add v4.2D, v4.2D, v18.2D          // ......*.......................
        sub v16.2D, v16.2D, v22.2D        // ......*.......................
        add v5.2D, v5.2D, v19.2D          // ......*.......................
        sub v4.2D, v4.2D, v24.2D          // ......*.......................
        add v3.2D, v3.2D, v17.2D          // .......*......................
        sub v6.2D, v6.2D, v20.2D          // .......*......................
        sub v7.2D, v7.2D, v21.2D          // .......*......................
        str q0, [x0, #0]                  // .......*......................
        str q4, [x0, #864]                // ........*.....................
        sub v5.2D, v5.2D, v25.2D          // ........*.....................
        sub v3.2D, v3.2D, v23.2D          // ........*.....................
        str q6, [x0, #144]                // ........*.....................
        add v1.2D, v3.2D, v1.2D           // .........*....................
        add v3.2D, v1.2D, v0.2D           // .........*....................
        add v1.2D, v1.2D, v4.2D           // .........*....................
        add v0.2D, v17.2D, v7.2D          // .........*....................
        sub v1.2D, v1.2D, v5.2D           // ..........*...................
        sub v2.2D, v3.2D, v2.2D           // ..........*...................
        str q1, [x0, #576]                // ..........*...................
        add v1.2D, v0.2D, v6.2D           // ..........*...................
        add v0.2D, v0.2D, v18.2D          // ...........*..................
        str q2, [x0, #288]                // ...........*..................
        str q18, [x0, #1008]              // ...........*..................
        sub v0.2D, v0.2D, v19.2D          // ...........*..................
        sub v1.2D, v1.2D, v16.2D          // ............*.................
        str q1, [x0, #432]                // ............*.................
        str q0, [x0, #720]                // ............*.................

                                           // ------ cycle (expected) ------>
                                           // 0                        25
                                           // |------------------------|-----
        // ldr q0, [x1, #0]                // ...*...........................
        // ldr q1, [x1, #2544]             // ..*............................
        // ldr q2, [x1, #5088]             // ...*...........................
        // ldr q3, [x2, #0]                // .*.............................
        // ldr q4, [x2, #2544]             // ..*............................
        // ldr q5, [x2, #5088]             // ..*............................
        // ldr q6, [x1, #848]              // *..............................
        // ldr q7, [x1, #3392]             // ..*............................
        // ldr q16, [x1, #5936]            // .*.............................
        // ldr q17, [x2, #848]             // ...*...........................
        // ldr q18, [x2, #3392]            // .*.............................
        // ldr q19, [x2, #5936]            // ...*...........................
        // ldr q20, [x1, #1696]            // *..............................
        // ldr q21, [x1, #4240]            // *..............................
        // ldr q22, [x1, #6784]            // *..............................
        // ldr q23, [x2, #1696]            // .*.............................
        // ldr q24, [x2, #4240]            // ....*..........................
        // ldr q25, [x2, #6784]            // ....*..........................
        // add v3.2D, v3.2D, v6.2D         // ....*..........................
        // add v6.2D, v3.2D, v0.2D         // .....*.........................
        // add v3.2D, v3.2D, v17.2D        // .......*.......................
        // sub v6.2D, v6.2D, v20.2D        // .......*.......................
        // sub v3.2D, v3.2D, v23.2D        // ........*......................
        // add v4.2D, v4.2D, v7.2D         // .....*.........................
        // add v7.2D, v4.2D, v1.2D         // .....*.........................
        // add v4.2D, v4.2D, v18.2D        // ......*........................
        // sub v7.2D, v7.2D, v21.2D        // .......*.......................
        // sub v4.2D, v4.2D, v24.2D        // ......*........................
        // add v5.2D, v5.2D, v16.2D        // ....*..........................
        // add v16.2D, v5.2D, v2.2D        // .....*.........................
        // add v5.2D, v5.2D, v19.2D        // ......*........................
        // sub v16.2D, v16.2D, v22.2D      // ......*........................
        // sub v5.2D, v5.2D, v25.2D        // ........*......................
        // add v1.2D, v3.2D, v1.2D         // .........*.....................
        // add v3.2D, v1.2D, v0.2D         // .........*.....................
        // add v1.2D, v1.2D, v4.2D         // .........*.....................
        // sub v2.2D, v3.2D, v2.2D         // ..........*....................
        // sub v1.2D, v1.2D, v5.2D         // ..........*....................
        // str q0, [x0, #0]                // .......*.......................
        // str q2, [x0, #288]              // ...........*...................
        // str q1, [x0, #576]              // ..........*....................
        // str q4, [x0, #864]              // ........*......................
        // add v0.2D, v17.2D, v7.2D        // .........*.....................
        // add v1.2D, v0.2D, v6.2D         // ..........*....................
        // add v0.2D, v0.2D, v18.2D        // ...........*...................
        // sub v1.2D, v1.2D, v16.2D        // ............*..................
        // sub v0.2D, v0.2D, v19.2D        // ...........*...................
        // str q6, [x0, #144]              // ........*......................
        // str q1, [x0, #432]              // ............*..................
        // str q0, [x0, #720]              // ............*..................
        // str q18, [x0, #1008]            // ...........*...................

        slothy_zone21_end:
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwk_recombine_sum_loop
    ret
.Lwk_carry:
    mov x4, #0
    mov x9, #0
    mov x10, #0
    mov x12, #0
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #8]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #24]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #40]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #56]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #72]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #88]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #104]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #136]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #152]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #168]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #184]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #200]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #216]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #232]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #296]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #328]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #344]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #392]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #408]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #424]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #456]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #472]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #488]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #512]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #536]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #552]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #560]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #576]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #584]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #592]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #600]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #608]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #616]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #632]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #648]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #656]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #664]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #672]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #680]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #696]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #704]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #712]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #728]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #752]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #760]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #776]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #784]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #800]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #808]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #824]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #840]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #856]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #872]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #880]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #888]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #904]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #912]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #920]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #928]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #936]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #952]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #960]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #968]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #984]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #992]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #1008]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #1016]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #1024]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #1032]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #1040]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #1048]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #1056]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #1064]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #1072]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #1080]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #1088]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #1096]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #1104]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #1112]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #1120]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #1128]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #1136]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #1144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ret
.Lwk_return:
    add sp, sp, #1392
    add sp, sp, #3, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.section .rodata
.p2align 4
.Lwk_round_shifts:
.word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_raw_streams, %function
.Lwk_raw_streams:
    stp x19, x20, [sp, #-224]!
    stp d8, d9, [sp, #16]
    stp d10, d11, [sp, #32]
    stp d12, d13, [sp, #48]
    stp d14, d15, [sp, #64]
    add x3, sp, #80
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
    ldp d14, d15, [sp, #64]
    ldp d12, d13, [sp, #48]
    ldp d10, d11, [sp, #32]
    ldp d8, d9, [sp, #16]
    ldp x19, x20, [sp], #224
    ret
.size .Lwk_raw_streams, .-.Lwk_raw_streams
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_fused_short9, %function
.Lwk_fused_short9:
    sub sp, sp, #288
    mov x3, sp
    mov x4, xzr
    mov x6, xzr
    add x5, x0, #560
    movi v17.2d, #0
    movi v18.2d, #0
    ldr q23, [x1, #16]
    ldr q1, [x2, #16]
    ldr q0, [x2, #0]
    ldr q2, [x2, #32]
    ldr q19, [x1, #32]
    addp v24.4s, v23.4s, v1.4s
    str q24, [x3, #16]
    ext v24.16B, v23.16B, v23.16B, #8
    sub v23.4S, v24.4S, v23.4S
    ext v24.16B, v1.16B, v1.16B, #8
    sub v24.4S, v24.4S, v1.4S
    stp d23, d24, [x3, #160]
    ldr q23, [x1, #0]
    addp v24.4s, v23.4s, v0.4s
    str q24, [x3, #0]
    ext v24.16B, v23.16B, v23.16B, #8
    sub v23.4S, v24.4S, v23.4S
    ext v24.16B, v0.16B, v0.16B, #8
    sub v24.4S, v24.4S, v0.4S
    stp d23, d24, [x3, #144]
    addp v23.4s, v19.4s, v2.4s
    ext v24.16B, v2.16B, v2.16B, #8
    str q23, [x3, #32]
    ext v23.16B, v19.16B, v19.16B, #8
    ldr q4, [x2, #64]
    sub v23.4S, v23.4S, v19.4S
    ldr q5, [x2, #80]
    sub v24.4S, v24.4S, v2.4S
    ldr q21, [x1, #80]
    ldr q20, [x1, #48]
    stp d23, d24, [x3, #176]
    ldr q3, [x2, #48]
    ldr q23, [x1, #64]
    addp v24.4s, v23.4s, v4.4s
    str q24, [x3, #64]
    ext v24.16B, v23.16B, v23.16B, #8
    sub v23.4S, v24.4S, v23.4S
    ext v24.16B, v4.16B, v4.16B, #8
    sub v24.4S, v24.4S, v4.4S
    stp d23, d24, [x3, #208]
    ext v24.16B, v3.16B, v3.16B, #8
    ext v23.16B, v20.16B, v20.16B, #8
    sub v24.4S, v24.4S, v3.4S
    sub v23.4S, v23.4S, v20.4S
    stp d23, d24, [x3, #192]
    addp v23.4s, v20.4s, v3.4s
    str q23, [x3, #48]
    addp v23.4s, v21.4s, v5.4s
    str q23, [x3, #80]
    ldr q23, [x1, #112]
    ldr q7, [x2, #112]
    ldr q22, [x1, #96]
    ldr q16, [x2, #128]
    ldr q6, [x2, #96]
    addp v24.4s, v23.4s, v7.4s
    str q24, [x3, #112]
    ext v24.16B, v23.16B, v23.16B, #8
    sub v23.4S, v24.4S, v23.4S
    ext v24.16B, v7.16B, v7.16B, #8
    sub v24.4S, v24.4S, v7.4S
    stp d23, d24, [x3, #256]
    ext v24.16B, v5.16B, v5.16B, #8
    ext v23.16B, v21.16B, v21.16B, #8
    sub v24.4S, v24.4S, v5.4S
    sub v23.4S, v23.4S, v21.4S
    stp d23, d24, [x3, #224]
    addp v23.4s, v22.4s, v6.4s
    ext v24.16B, v6.16B, v6.16B, #8
    sub v24.4S, v24.4S, v6.4S
    str q23, [x3, #96]
    ext v23.16B, v22.16B, v22.16B, #8
    sub v23.4S, v23.4S, v22.4S
    stp d23, d24, [x3, #240]
    ldr q23, [x1, #128]
    addp v24.4s, v23.4s, v16.4s
    str q24, [x3, #128]
    ext v24.16B, v23.16B, v23.16B, #8
    sub v23.4S, v24.4S, v23.4S
    ext v24.16B, v16.16B, v16.16B, #8
    sub v24.4S, v24.4S, v16.4S
    stp d23, d24, [x3, #272]
    ldp w10, w11, [x3, #24]
    ldp w7, w8, [x3, #0]
    ldr d27, [x3, #152]
    ldr d25, [x3, #168]
    ldr q23, [x1, #0]
    ldr d24, [x3, #144]
    sub x12, x11, x10
    smull x6, w8, w11
    sub x9, x8, x7
    smull x11, w9, w12
    ldp w12, w13, [x3, #8]
    smull v25.2D, v24.2S, v25.2S
    smull x10, w7, w10
    smull v26.2D, v23.2S, v1.2S
    ldr q29, [x1, #16]
    ldp w15, w16, [x3, #16]
    smull2 v18.2D, v23.4S, v1.4S
    sub x14, x13, x12
    ldr d30, [x3, #160]
    smull x9, w9, w14
    smull v28.2D, v23.2S, v0.2S
    smull2 v23.2D, v23.4S, v0.4S
    smull x7, w7, w12
    smull v24.2D, v24.2S, v27.2S
    smull x8, w8, w13
    smlal2 v18.2D, v29.4S, v0.4S
    smaddl x10, w15, w12, x10
    smlal v26.2D, v29.2S, v0.2S
    sub x17, x16, x15
    smlal v25.2D, v30.2S, v27.2S
    smaddl x6, w16, w13, x6
    add v27.2D, v28.2D, v17.2D
    add v28.2D, v28.2D, v23.2D
    add x12, x7, x4
    add x7, x7, x8
    smaddl x11, w17, w14, x11
    add v23.2D, v26.2D, v23.2D
    sub v24.2D, v28.2D, v24.2D
    sub x7, x7, x9
    stp x12, x7, [x5, #0]
    add x7, x10, x8
    stp q27, q24, [x0, #0]
    add v24.2D, v26.2D, v18.2D
    sub v24.2D, v24.2D, v25.2D
    add x8, x10, x6
    sub x8, x8, x11
    stp x7, x8, [x5, #16]
    stp q23, q24, [x0, #32]
    ldp w7, w8, [x3, #0]
    ldp w10, w11, [x3, #56]
    ldp w15, w16, [x3, #16]
    ldr q23, [x1, #0]
    ldr q29, [x1, #16]
    ldr d25, [x3, #200]
    ldr d27, [x3, #184]
    ldr d24, [x3, #144]
    sub x12, x11, x10
    smull x4, w8, w11
    ldr d30, [x3, #160]
    sub x9, x8, x7
    smull v28.2D, v23.2S, v2.2S
    smull x10, w7, w10
    sub x17, x16, x15
    smull x11, w9, w12
    ldp w12, w13, [x3, #40]
    smull2 v17.2D, v23.4S, v3.4S
    smull v25.2D, v24.2S, v25.2S
    smull v24.2D, v24.2S, v27.2S
    smull v26.2D, v23.2S, v3.2S
    smlal2 v17.2D, v29.4S, v2.4S
    smull x8, w8, w13
    sub x14, x13, x12
    smull x9, w9, w14
    smaddl x10, w15, w12, x10
    smull2 v23.2D, v23.4S, v2.4S
    smull x7, w7, w12
    smlal v26.2D, v29.2S, v2.2S
    smaddl x4, w16, w13, x4
    smlal v25.2D, v30.2S, v27.2S
    ldp w12, w13, [x3, #24]
    smaddl x11, w17, w14, x11
    ldr d27, [x3, #168]
    smlal v28.2D, v29.2S, v1.2S
    smlal2 v23.2D, v29.4S, v1.4S
    ldr d29, [x3, #176]
    smlal v26.2D, v19.2S, v1.2S
    smaddl x8, w16, w13, x8
    smlal2 v17.2D, v19.4S, v1.4S
    sub x14, x13, x12
    smaddl x7, w15, w12, x7
    smlal v24.2D, v30.2S, v27.2S
    ldp w15, w16, [x3, #32]
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #152]
    smaddl x9, w17, w14, x9
    smaddl x4, w16, w13, x4
    sub x17, x16, x15
    smaddl x10, w15, w12, x10
    smlal v24.2D, v29.2S, v27.2S
    ldr d29, [x3, #192]
    ldp w12, w13, [x3, #8]
    smaddl x11, w17, w14, x11
    smlal v28.2D, v19.2S, v0.2S
    smlal2 v23.2D, v19.4S, v0.4S
    smlal2 v17.2D, v20.4S, v0.4S
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    smlal v25.2D, v29.2S, v27.2S
    add v27.2D, v28.2D, v18.2D
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #48]
    smlal v26.2D, v20.2S, v0.2S
    add v28.2D, v28.2D, v23.2D
    smaddl x9, w17, w14, x9
    sub v24.2D, v28.2D, v24.2D
    smaddl x10, w15, w12, x10
    add x12, x7, x6
    add x7, x7, x8
    add v23.2D, v26.2D, v23.2D
    stp q27, q24, [x0, #64]
    sub x17, x16, x15
    smaddl x4, w16, w13, x4
    sub x7, x7, x9
    add v24.2D, v26.2D, v17.2D
    smaddl x11, w17, w14, x11
    stp x12, x7, [x5, #32]
    sub v24.2D, v24.2D, v25.2D
    add x7, x10, x8
    add x8, x10, x4
    stp q23, q24, [x0, #96]
    sub x8, x8, x11
    stp x7, x8, [x5, #48]
    ldp w10, w11, [x3, #88]
    ldp w7, w8, [x3, #0]
    ldr q29, [x1, #16]
    ldr q23, [x1, #0]
    ldr d27, [x3, #216]
    ldr d25, [x3, #232]
    ldp w15, w16, [x3, #16]
    ldr d24, [x3, #144]
    sub x9, x8, x7
    sub x12, x11, x10
    smull x6, w8, w11
    ldr d30, [x3, #160]
    smull x11, w9, w12
    ldp w12, w13, [x3, #72]
    smull v28.2D, v23.2S, v4.2S
    smull2 v18.2D, v23.4S, v5.4S
    smull x10, w7, w10
    sub x17, x16, x15
    smull v26.2D, v23.2S, v5.2S
    smlal v28.2D, v29.2S, v3.2S
    smull2 v23.2D, v23.4S, v4.4S
    sub x14, x13, x12
    smull x7, w7, w12
    smaddl x10, w15, w12, x10
    smull v25.2D, v24.2S, v25.2S
    smlal v26.2D, v29.2S, v4.2S
    smull x8, w8, w13
    smull v24.2D, v24.2S, v27.2S
    smaddl x6, w16, w13, x6
    ldp w12, w13, [x3, #56]
    smaddl x11, w17, w14, x11
    smlal v25.2D, v30.2S, v27.2S
    ldr d27, [x3, #200]
    smlal2 v23.2D, v29.4S, v3.4S
    smull x9, w9, w14
    smlal2 v18.2D, v29.4S, v4.4S
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    ldr d29, [x3, #176]
    smlal2 v18.2D, v19.4S, v3.4S
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #32]
    smlal v26.2D, v19.2S, v3.2S
    smlal v26.2D, v20.2S, v2.2S
    smaddl x9, w17, w14, x9
    smlal v24.2D, v30.2S, v27.2S
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #184]
    smaddl x6, w16, w13, x6
    smlal2 v18.2D, v20.4S, v2.4S
    sub x17, x16, x15
    smaddl x10, w15, w12, x10
    smlal2 v23.2D, v19.4S, v2.4S
    ldp w12, w13, [x3, #40]
    smlal2 v23.2D, v20.4S, v1.4S
    smaddl x11, w17, w14, x11
    smlal v24.2D, v29.2S, v27.2S
    ldr d29, [x3, #192]
    smlal v28.2D, v19.2S, v2.2S
    smlal v28.2D, v20.2S, v1.2S
    sub x14, x13, x12
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #48]
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #168]
    smaddl x9, w17, w14, x9
    smaddl x10, w15, w12, x10
    sub x17, x16, x15
    smlal v24.2D, v29.2S, v27.2S
    smaddl x6, w16, w13, x6
    ldp w12, w13, [x3, #24]
    smaddl x11, w17, w14, x11
    smaddl x7, w15, w12, x7
    ldr q29, [x1, #64]
    ldr d30, [x3, #208]
    sub x14, x13, x12
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #64]
    smaddl x9, w17, w14, x9
    smlal2 v23.2D, v29.4S, v0.4S
    smaddl x10, w15, w12, x10
    smlal v28.2D, v29.2S, v0.2S
    sub x17, x16, x15
    smaddl x6, w16, w13, x6
    ldp w12, w13, [x3, #8]
    smlal v25.2D, v30.2S, v27.2S
    smaddl x11, w17, w14, x11
    smlal v26.2D, v29.2S, v1.2S
    ldr d27, [x3, #152]
    smlal2 v18.2D, v29.4S, v1.4S
    ldr d29, [x3, #224]
    smlal2 v18.2D, v21.4S, v0.4S
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    smlal v26.2D, v21.2S, v0.2S
    smaddl x8, w16, w13, x8
    smlal v24.2D, v30.2S, v27.2S
    ldp w15, w16, [x3, #80]
    smaddl x9, w17, w14, x9
    smlal v25.2D, v29.2S, v27.2S
    add v27.2D, v28.2D, v17.2D
    add v28.2D, v28.2D, v23.2D
    smaddl x10, w15, w12, x10
    sub v24.2D, v28.2D, v24.2D
    add x12, x7, x4
    add x7, x7, x8
    sub x17, x16, x15
    smaddl x6, w16, w13, x6
    stp q27, q24, [x0, #128]
    smaddl x11, w17, w14, x11
    add v24.2D, v26.2D, v18.2D
    sub x7, x7, x9
    stp x12, x7, [x5, #64]
    add v23.2D, v26.2D, v23.2D
    add x7, x10, x8
    add x8, x10, x6
    sub x8, x8, x11
    sub v24.2D, v24.2D, v25.2D
    stp x7, x8, [x5, #80]
    stp q23, q24, [x0, #160]
    ldp w10, w11, [x3, #120]
    ldp w7, w8, [x3, #0]
    ldr d24, [x3, #144]
    ldr q23, [x1, #0]
    ldr d27, [x3, #248]
    ldp w15, w16, [x3, #16]
    ldr q29, [x1, #16]
    ldr d30, [x3, #160]
    sub x12, x11, x10
    sub x9, x8, x7
    smull x4, w8, w11
    ldr d25, [x3, #264]
    smull v26.2D, v23.2S, v7.2S
    smull x11, w9, w12
    ldp w12, w13, [x3, #104]
    smull v28.2D, v23.2S, v6.2S
    sub x17, x16, x15
    smull x10, w7, w10
    smull2 v17.2D, v23.4S, v7.4S
    smull v25.2D, v24.2S, v25.2S
    smull v24.2D, v24.2S, v27.2S
    smull x7, w7, w12
    sub x14, x13, x12
    smull x8, w8, w13
    smlal v28.2D, v29.2S, v5.2S
    smlal v25.2D, v30.2S, v27.2S
    ldr d27, [x3, #232]
    smaddl x10, w15, w12, x10
    smlal2 v17.2D, v29.4S, v6.4S
    smaddl x4, w16, w13, x4
    ldp w12, w13, [x3, #88]
    smlal2 v17.2D, v19.4S, v5.4S
    smull x9, w9, w14
    smaddl x11, w17, w14, x11
    smlal v26.2D, v29.2S, v6.2S
    smlal v24.2D, v30.2S, v27.2S
    smaddl x8, w16, w13, x8
    smlal v26.2D, v19.2S, v5.2S
    sub x14, x13, x12
    smaddl x7, w15, w12, x7
    smull2 v23.2D, v23.4S, v6.4S
    ldp w15, w16, [x3, #32]
    smaddl x9, w17, w14, x9
    smaddl x10, w15, w12, x10
    sub x17, x16, x15
    smlal2 v23.2D, v29.4S, v5.4S
    ldr d29, [x3, #176]
    smaddl x4, w16, w13, x4
    ldp w12, w13, [x3, #72]
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #216]
    ldr d30, [x3, #208]
    smaddl x11, w17, w14, x11
    smlal2 v23.2D, v19.4S, v4.4S
    smlal2 v23.2D, v20.4S, v3.4S
    smlal2 v17.2D, v20.4S, v4.4S
    smlal v24.2D, v29.2S, v27.2S
    ldr q29, [x1, #64]
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    smlal v28.2D, v19.2S, v4.2S
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #48]
    smlal v28.2D, v20.2S, v3.2S
    smaddl x9, w17, w14, x9
    smlal v26.2D, v20.2S, v4.2S
    smlal2 v23.2D, v29.4S, v2.4S
    smaddl x10, w15, w12, x10
    smlal v26.2D, v29.2S, v3.2S
    sub x17, x16, x15
    smlal2 v17.2D, v29.4S, v3.4S
    smaddl x4, w16, w13, x4
    ldp w12, w13, [x3, #56]
    smaddl x11, w17, w14, x11
    smlal v28.2D, v29.2S, v2.2S
    ldr d29, [x3, #192]
    smlal v26.2D, v21.2S, v2.2S
    smaddl x8, w16, w13, x8
    sub x14, x13, x12
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #200]
    smaddl x7, w15, w12, x7
    ldp w15, w16, [x3, #64]
    smaddl x9, w17, w14, x9
    smlal v25.2D, v30.2S, v27.2S
    sub x17, x16, x15
    smaddl x10, w15, w12, x10
    smlal v24.2D, v29.2S, v27.2S
    ldr d27, [x3, #184]
    smaddl x4, w16, w13, x4
    ldp w12, w13, [x3, #40]
    smaddl x11, w17, w14, x11
    smlal v24.2D, v30.2S, v27.2S
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #80]
    smlal2 v17.2D, v21.4S, v2.4S
    ldr d29, [x3, #224]
    smlal2 v17.2D, v22.4S, v1.4S
    smaddl x9, w17, w14, x9
    ldr d30, [x3, #256]
    smlal v28.2D, v21.2S, v1.2S
    smlal v28.2D, v22.2S, v0.2S
    smaddl x4, w16, w13, x4
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #168]
    smaddl x10, w15, w12, x10
    ldp w12, w13, [x3, #24]
    smlal2 v23.2D, v21.4S, v1.4S
    sub x17, x16, x15
    smlal2 v23.2D, v22.4S, v0.4S
    smaddl x11, w17, w14, x11
    smlal v26.2D, v22.2S, v1.2S
    smlal v24.2D, v29.2S, v27.2S
    ldr d29, [x3, #240]
    smaddl x8, w16, w13, x8
    sub x14, x13, x12
    smaddl x7, w15, w12, x7
    ldp w15, w16, [x3, #96]
    smaddl x9, w17, w14, x9
    smlal v25.2D, v29.2S, v27.2S
    ldr d27, [x3, #152]
    smaddl x10, w15, w12, x10
    sub x17, x16, x15
    smaddl x4, w16, w13, x4
    ldp w12, w13, [x3, #8]
    smlal v24.2D, v29.2S, v27.2S
    smaddl x11, w17, w14, x11
    ldr q29, [x1, #112]
    smlal v25.2D, v30.2S, v27.2S
    add v27.2D, v28.2D, v18.2D
    add v28.2D, v28.2D, v23.2D
    smaddl x7, w15, w12, x7
    sub x14, x13, x12
    smaddl x8, w16, w13, x8
    ldp w15, w16, [x3, #112]
    sub v24.2D, v28.2D, v24.2D
    smlal v26.2D, v29.2S, v0.2S
    smaddl x9, w17, w14, x9
    smlal2 v17.2D, v29.4S, v0.4S
    stp q27, q24, [x0, #192]
    smaddl x10, w15, w12, x10
    add x12, x7, x6
    add v24.2D, v26.2D, v17.2D
    add x7, x7, x8
    smaddl x4, w16, w13, x4
    sub x7, x7, x9
    add v23.2D, v26.2D, v23.2D
    sub x17, x16, x15
    stp x12, x7, [x5, #96]
    add x7, x10, x8
    smaddl x11, w17, w14, x11
    sub v24.2D, v24.2D, v25.2D
    add x8, x10, x4
    stp q23, q24, [x0, #224]
    sub x8, x8, x11
    stp x7, x8, [x5, #112]
    ldp w13, w14, [x3, #16]
    ldp w10, w11, [x3, #136]
    ldr q23, [x1, #0]
    ldp w7, w8, [x3, #0]
    ldr q27, [x1, #16]
    ldr d28, [x3, #160]
    ldr d24, [x3, #144]
    ldr d30, [x3, #264]
    ldr d25, [x3, #280]
    sub x15, x14, x13
    sub x12, x11, x10
    smull x6, w14, w11
    smull v26.2D, v23.2S, v16.2S
    sub x9, x8, x7
    smull x8, w8, w11
    smull2 v18.2D, v27.4S, v16.4S
    smull x9, w9, w12
    smull2 v23.2D, v23.4S, v16.4S
    smull x11, w15, w12
    ldp w12, w16, [x3, #120]
    smull v29.2D, v27.2S, v16.2S
    smull x7, w7, w10
    smlal v26.2D, v27.2S, v7.2S
    smull x10, w13, w10
    smull v24.2D, v24.2S, v25.2S
    smlal2 v23.2D, v27.4S, v7.4S
    smaddl x8, w14, w16, x8
    ldr d27, [x3, #176]
    smull v25.2D, v28.2S, v25.2S
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #32]
    smlal v24.2D, v28.2S, v30.2S
    ldr d28, [x3, #248]
    sub x17, x16, x12
    smlal2 v23.2D, v19.4S, v6.4S
    smlal v25.2D, v27.2S, v30.2S
    smaddl x9, w15, w17, x9
    smaddl x6, w14, w16, x6
    smlal2 v18.2D, v19.4S, v7.4S
    smlal v24.2D, v27.2S, v28.2S
    smaddl x10, w13, w12, x10
    ldr d27, [x3, #192]
    ldp w12, w16, [x3, #104]
    smlal v29.2D, v19.2S, v7.2S
    sub x15, x14, x13
    smlal v29.2D, v20.2S, v6.2S
    smaddl x11, w15, w17, x11
    smlal2 v18.2D, v20.4S, v6.4S
    smlal v25.2D, v27.2S, v28.2S
    sub x17, x16, x12
    smaddl x8, w14, w16, x8
    smlal v26.2D, v19.2S, v6.2S
    smaddl x7, w13, w12, x7
    ldr d28, [x3, #232]
    smlal v26.2D, v20.2S, v5.2S
    ldp w13, w14, [x3, #48]
    smaddl x9, w15, w17, x9
    smlal2 v23.2D, v20.4S, v5.4S
    ldr d30, [x3, #208]
    smlal v24.2D, v27.2S, v28.2S
    ldr q27, [x1, #64]
    smaddl x6, w14, w16, x6
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smlal v25.2D, v30.2S, v28.2S
    ldr d28, [x3, #216]
    ldp w12, w16, [x3, #88]
    smaddl x11, w15, w17, x11
    smlal v29.2D, v27.2S, v5.2S
    sub x17, x16, x12
    smaddl x8, w14, w16, x8
    smlal v29.2D, v21.2S, v4.2S
    smlal v29.2D, v22.2S, v3.2S
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #64]
    smaddl x9, w15, w17, x9
    smlal2 v23.2D, v27.4S, v4.4S
    smlal2 v23.2D, v21.4S, v3.4S
    smlal2 v18.2D, v27.4S, v5.4S
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smlal2 v18.2D, v21.4S, v4.4S
    smlal2 v18.2D, v22.4S, v3.4S
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #72]
    smaddl x11, w15, w17, x11
    smlal v26.2D, v27.2S, v4.2S
    ldr d27, [x3, #224]
    smlal v24.2D, v30.2S, v28.2S
    smlal v26.2D, v21.2S, v3.2S
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #80]
    smlal v25.2D, v27.2S, v28.2S
    smaddl x9, w15, w17, x9
    ldr d28, [x3, #200]
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #56]
    smlal v24.2D, v27.2S, v28.2S
    smaddl x11, w15, w17, x11
    ldr d27, [x3, #240]
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #96]
    smlal v25.2D, v27.2S, v28.2S
    smaddl x9, w15, w17, x9
    ldr d28, [x3, #184]
    smlal v26.2D, v22.2S, v2.2S
    smlal2 v23.2D, v22.4S, v2.4S
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    ldr d30, [x3, #256]
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #40]
    smaddl x11, w15, w17, x11
    smlal v24.2D, v27.2S, v28.2S
    ldr q27, [x1, #112]
    smlal v25.2D, v30.2S, v28.2S
    ldr d28, [x3, #168]
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smlal v26.2D, v27.2S, v1.2S
    ldp w13, w14, [x3, #112]
    smlal v29.2D, v27.2S, v2.2S
    smaddl x9, w15, w17, x9
    smlal2 v18.2D, v27.4S, v2.4S
    smlal2 v23.2D, v27.4S, v1.4S
    ldr q27, [x1, #128]
    smaddl x6, w14, w16, x6
    smlal v24.2D, v30.2S, v28.2S
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    ldr d30, [x3, #272]
    ldp w12, w16, [x3, #24]
    smaddl x11, w15, w17, x11
    smlal v29.2D, v27.2S, v1.2S
    smlal2 v18.2D, v27.4S, v1.4S
    smaddl x7, w13, w12, x7
    smlal v25.2D, v30.2S, v28.2S
    ldr d28, [x3, #152]
    sub x17, x16, x12
    smaddl x8, w14, w16, x8
    smlal v26.2D, v27.2S, v0.2S
    ldp w13, w14, [x3, #128]
    smlal2 v23.2D, v27.4S, v0.4S
    smaddl x9, w15, w17, x9
    smlal v24.2D, v30.2S, v28.2S
    add v27.2D, v26.2D, v17.2D
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smaddl x6, w14, w16, x6
    add v26.2D, v26.2D, v23.2D
    ldp w12, w16, [x3, #8]
    smaddl x11, w15, w17, x11
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    add v23.2D, v29.2D, v23.2D
    sub v24.2D, v26.2D, v24.2D
    smaddl x8, w14, w16, x8
    stp q27, q24, [x0, #256]
    smaddl x9, w15, w17, x9
    add x12, x7, x4
    add v24.2D, v29.2D, v18.2D
    add x7, x7, x8
    sub x7, x7, x9
    sub v24.2D, v24.2D, v25.2D
    stp x12, x7, [x5, #128]
    add x7, x10, x8
    add x8, x10, x6
    stp q23, q24, [x0, #288]
    sub x8, x8, x11
    stp x7, x8, [x5, #144]
    ldp w13, w14, [x3, #48]
    smull2 v26.2D, v19.4S, v16.4S
    ldp w10, w11, [x3, #136]
    ldr d23, [x3, #176]
    ldp w7, w8, [x3, #32]
    smull v25.2D, v19.2S, v16.2S
    ldr d24, [x3, #280]
    smull2 v17.2D, v20.4S, v16.4S
    ldr d27, [x3, #192]
    ldr d30, [x3, #208]
    smull v28.2D, v20.2S, v16.2S
    sub x15, x14, x13
    smlal v25.2D, v20.2S, v7.2S
    sub x12, x11, x10
    smull x4, w14, w11
    ldr d29, [x3, #264]
    smlal2 v26.2D, v20.4S, v7.4S
    sub x9, x8, x7
    smull x8, w8, w11
    smull v23.2D, v23.2S, v24.2S
    smull x9, w9, w12
    smull v24.2D, v27.2S, v24.2S
    smull x11, w15, w12
    ldp w12, w16, [x3, #120]
    smull x7, w7, w10
    smull x10, w13, w10
    smlal v23.2D, v27.2S, v29.2S
    ldr q27, [x1, #64]
    smlal v24.2D, v30.2S, v29.2S
    ldr d29, [x3, #248]
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #64]
    smlal2 v17.2D, v27.4S, v7.4S
    smaddl x9, w15, w17, x9
    smlal v23.2D, v30.2S, v29.2S
    smlal v28.2D, v27.2S, v7.2S
    smlal v25.2D, v27.2S, v6.2S
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smlal2 v26.2D, v27.4S, v6.4S
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #104]
    smlal2 v17.2D, v21.4S, v6.4S
    ldr d27, [x3, #224]
    smlal2 v17.2D, v22.4S, v5.4S
    ldr d30, [x3, #256]
    smaddl x11, w15, w17, x11
    smlal v25.2D, v21.2S, v5.2S
    smlal v25.2D, v22.2S, v4.2S
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    smlal v24.2D, v27.2S, v29.2S
    ldr d29, [x3, #232]
    smlal2 v26.2D, v21.4S, v5.4S
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #80]
    smaddl x9, w15, w17, x9
    smlal v28.2D, v21.2S, v6.2S
    smlal v28.2D, v22.2S, v5.2S
    smlal v23.2D, v27.2S, v29.2S
    ldr d27, [x3, #240]
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smlal2 v26.2D, v22.4S, v4.4S
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #88]
    smaddl x11, w15, w17, x11
    smlal v24.2D, v27.2S, v29.2S
    ldr d29, [x3, #216]
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #96]
    smlal v23.2D, v27.2S, v29.2S
    ldr q27, [x1, #112]
    smaddl x9, w15, w17, x9
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #72]
    smaddl x11, w15, w17, x11
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    smlal2 v17.2D, v27.4S, v4.4S
    smaddl x8, w14, w16, x8
    smlal v28.2D, v27.2S, v4.2S
    ldp w13, w14, [x3, #112]
    smaddl x9, w15, w17, x9
    smlal v24.2D, v30.2S, v29.2S
    ldr d29, [x3, #200]
    smlal v25.2D, v27.2S, v3.2S
    smlal2 v26.2D, v27.4S, v3.4S
    ldr q27, [x1, #128]
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #56]
    smlal v23.2D, v30.2S, v29.2S
    smaddl x11, w15, w17, x11
    ldr d30, [x3, #272]
    smlal v28.2D, v27.2S, v3.2S
    smlal2 v17.2D, v27.4S, v3.4S
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smlal v25.2D, v27.2S, v2.2S
    ldp w13, w14, [x3, #128]
    smlal v24.2D, v30.2S, v29.2S
    smaddl x9, w15, w17, x9
    ldr d29, [x3, #184]
    smlal2 v26.2D, v27.4S, v2.4S
    add v27.2D, v25.2D, v18.2D
    smaddl x4, w14, w16, x4
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    ldp w12, w16, [x3, #40]
    smlal v23.2D, v30.2S, v29.2S
    add v25.2D, v25.2D, v26.2D
    smaddl x11, w15, w17, x11
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    sub v23.2D, v25.2D, v23.2D
    smaddl x8, w14, w16, x8
    stp q27, q23, [x0, #320]
    add v23.2D, v28.2D, v26.2D
    smaddl x9, w15, w17, x9
    add v25.2D, v28.2D, v17.2D
    add x12, x7, x6
    add x7, x7, x8
    sub v24.2D, v25.2D, v24.2D
    sub x7, x7, x9
    stp x12, x7, [x5, #160]
    add x7, x10, x8
    add x8, x10, x4
    stp q23, q24, [x0, #352]
    sub x8, x8, x11
    stp x7, x8, [x5, #176]
    ldp w7, w8, [x3, #64]
    ldp w10, w11, [x3, #136]
    smull v28.2D, v21.2S, v16.2S
    ldr d27, [x3, #224]
    ldp w13, w14, [x3, #80]
    smull2 v18.2D, v21.4S, v16.4S
    ldr d25, [x3, #280]
    ldr d24, [x3, #208]
    ldr d29, [x3, #264]
    sub x9, x8, x7
    ldr q23, [x1, #64]
    sub x12, x11, x10
    smull x8, w8, w11
    smull x9, w9, w12
    sub x15, x14, x13
    smull v24.2D, v24.2S, v25.2S
    smull x6, w14, w11
    smull v25.2D, v27.2S, v25.2S
    smull x11, w15, w12
    ldp w12, w16, [x3, #120]
    smull v26.2D, v23.2S, v16.2S
    smull x7, w7, w10
    smull x10, w13, w10
    smlal v24.2D, v27.2S, v29.2S
    ldr d27, [x3, #240]
    smull2 v23.2D, v23.4S, v16.4S
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smlal v26.2D, v21.2S, v7.2S
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #96]
    smaddl x10, w13, w12, x10
    ldr d30, [x3, #256]
    smlal v25.2D, v27.2S, v29.2S
    ldr d29, [x3, #248]
    smlal v28.2D, v22.2S, v7.2S
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #104]
    smaddl x9, w15, w17, x9
    smlal2 v23.2D, v21.4S, v7.4S
    sub x15, x14, x13
    smlal2 v23.2D, v22.4S, v6.4S
    smaddl x11, w15, w17, x11
    smlal v24.2D, v27.2S, v29.2S
    ldr q27, [x1, #112]
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    smlal v25.2D, v30.2S, v29.2S
    ldr d29, [x3, #232]
    smaddl x7, w13, w12, x7
    smlal2 v18.2D, v22.4S, v7.4S
    ldp w13, w14, [x3, #112]
    smaddl x9, w15, w17, x9
    smlal v26.2D, v22.2S, v6.2S
    smlal2 v18.2D, v27.4S, v6.4S
    smlal v24.2D, v30.2S, v29.2S
    smaddl x6, w14, w16, x6
    smlal v26.2D, v27.2S, v5.2S
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smlal v28.2D, v27.2S, v6.2S
    ldp w12, w16, [x3, #88]
    smaddl x8, w14, w16, x8
    smlal2 v23.2D, v27.4S, v5.4S
    ldr q27, [x1, #128]
    ldr d30, [x3, #272]
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #128]
    smaddl x11, w15, w17, x11
    sub x17, x16, x12
    smaddl x9, w15, w17, x9
    smlal2 v18.2D, v27.4S, v5.4S
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smlal v25.2D, v30.2S, v29.2S
    ldr d29, [x3, #216]
    smlal v26.2D, v27.2S, v4.2S
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #72]
    smaddl x11, w15, w17, x11
    smlal2 v23.2D, v27.4S, v4.4S
    smlal v28.2D, v27.2S, v5.2S
    smlal v24.2D, v30.2S, v29.2S
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    add v27.2D, v26.2D, v17.2D
    smaddl x7, w13, w12, x7
    add v26.2D, v26.2D, v23.2D
    add v23.2D, v28.2D, v23.2D
    smaddl x9, w15, w17, x9
    sub v24.2D, v26.2D, v24.2D
    add x12, x7, x4
    add x7, x7, x8
    sub x7, x7, x9
    stp q27, q24, [x0, #384]
    add v24.2D, v28.2D, v18.2D
    stp x12, x7, [x5, #192]
    add x7, x10, x8
    add x8, x10, x6
    sub v24.2D, v24.2D, v25.2D
    sub x8, x8, x11
    stp x7, x8, [x5, #208]
    stp q23, q24, [x0, #416]
    smull2 v26.2D, v22.4S, v16.4S
    ldp w10, w11, [x3, #136]
    ldp w13, w14, [x3, #112]
    ldr d24, [x3, #280]
    smull v25.2D, v22.2S, v16.2S
    ldp w7, w8, [x3, #96]
    ldr q27, [x1, #112]
    ldr d23, [x3, #240]
    ldr d28, [x3, #256]
    smull x4, w14, w11
    sub x12, x11, x10
    sub x15, x14, x13
    sub x9, x8, x7
    smull x8, w8, w11
    smull x11, w15, w12
    smull v23.2D, v23.2S, v24.2S
    smull v24.2D, v28.2S, v24.2S
    smull x7, w7, w10
    smull x10, w13, w10
    smull2 v17.2D, v27.4S, v16.4S
    smlal2 v26.2D, v27.4S, v7.4S
    ldr d30, [x3, #264]
    smull x9, w9, w12
    ldp w12, w16, [x3, #120]
    smlal v25.2D, v27.2S, v7.2S
    smull v29.2D, v27.2S, v16.2S
    ldr q27, [x1, #128]
    sub x17, x16, x12
    smaddl x8, w14, w16, x8
    smlal v23.2D, v28.2S, v30.2S
    ldr d28, [x3, #272]
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #128]
    smlal2 v17.2D, v27.4S, v7.4S
    smaddl x9, w15, w17, x9
    smlal v29.2D, v27.2S, v7.2S
    smlal v24.2D, v28.2S, v30.2S
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smaddl x11, w15, w17, x11
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #104]
    smlal v25.2D, v27.2S, v6.2S
    ldr d30, [x3, #248]
    smlal2 v26.2D, v27.4S, v6.4S
    smlal v23.2D, v28.2S, v30.2S
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    add v27.2D, v25.2D, v18.2D
    smaddl x9, w15, w17, x9
    add v25.2D, v25.2D, v26.2D
    smaddl x8, w14, w16, x8
    add x12, x7, x6
    sub v23.2D, v25.2D, v23.2D
    add x7, x7, x8
    add v25.2D, v29.2D, v17.2D
    sub x7, x7, x9
    stp q27, q23, [x0, #448]
    add v23.2D, v29.2D, v26.2D
    stp x12, x7, [x5, #224]
    add x7, x10, x8
    sub v24.2D, v25.2D, v24.2D
    add x8, x10, x4
    sub x8, x8, x11
    stp q23, q24, [x0, #480]
    stp x7, x8, [x5, #240]
    ldp w7, w8, [x3, #128]
    ldp w10, w11, [x3, #136]
    ldr d25, [x3, #280]
    ldr q23, [x1, #128]
    ldr d24, [x3, #272]
    sub x9, x8, x7
    sub x12, x11, x10
    smull v26.2D, v23.2S, v16.2S
    smull x6, w8, w11
    smull x7, w7, w10
    smull2 v18.2D, v23.4S, v16.4S
    smull v23.2D, v24.2S, v25.2S
    smull x8, w9, w12
    add v24.2D, v26.2D, v17.2D
    add v25.2D, v26.2D, v18.2D
    add x9, x7, x4
    add x7, x7, x6
    sub v23.2D, v25.2D, v23.2D
    sub x7, x7, x8
    stp q24, q23, [x0, #512]
    stp x9, x7, [x5, #256]
    str q18, [x0, #544]
    str x6, [x5, #272]
    add sp, sp, #288
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
