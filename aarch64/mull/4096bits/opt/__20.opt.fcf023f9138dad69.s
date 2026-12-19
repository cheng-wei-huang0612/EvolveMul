// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/dagwhopt/t41/4096bits/__20/sym/__20.sym.s; SHA-256: 90ac5925219f93c5ad0e3582f85e3458ce2c8fb682b8b869c7c313f7e71112af
// DAG preorder v1 input=24ddfb9e31f02018c9f1a025f3a364984a850731e1039f6113bf2eddf096e1b8 preset=gq2 seed=7
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// CPU timing extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// Architecture extension: slothy-related/ldr_word_a76.py; SHA-256: 075d251d00f2f25b346e4630d83f3b108ffafd0f8877d677e3829794c536cd5e
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 94, "instructions": 95, "ordered_pairs": 4465}]}, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855", "definitions": 0}]}}, "allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x16", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone60_begin", "end": "slothy_zone60_end"}, {"begin": "slothy_zone61_begin", "end": "slothy_zone61_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone62_begin", "end": "slothy_zone62_end"}, {"begin": "slothy_zone63_begin", "end": "slothy_zone63_end"}, {"begin": "slothy_zone60_begin", "end": "slothy_zone60_end"}, {"begin": "slothy_zone61_begin", "end": "slothy_zone61_end"}]}}, "region": ["slothy_zone62_begin", "slothy_zone62_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 2, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x16", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone62_begin", "slothy_zone62_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 5.928571428571429, "optimize_seam": 0, "repeat": 3, "stepsize": 0.10843373493975904, "stride_instructions": 18, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone63_begin", "slothy_zone63_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 5.928571428571429, "optimize_seam": 0, "repeat": 3, "stepsize": 0.10843373493975904, "stride_instructions": 18, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 94, "instructions": 95, "ordered_pairs": 4465}]}, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855", "definitions": 0}]}}, "region": ["slothy_zone60_begin", "slothy_zone60_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 3.392857142857143, "optimize_seam": 0, "repeat": 3, "stepsize": 0.18947368421052632, "stride_instructions": 18, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 94, "instructions": 95, "ordered_pairs": 4465}]}, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855", "definitions": 0}]}}, "region": ["slothy_zone61_begin", "slothy_zone61_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 3.392857142857143, "optimize_seam": 0, "repeat": 3, "stepsize": 0.18947368421052632, "stride_instructions": 18, "target_window_instructions": 28}}], "regions": [["slothy_zone62_begin", "slothy_zone62_end"], ["slothy_zone63_begin", "slothy_zone63_end"], ["slothy_zone60_begin", "slothy_zone60_end"], ["slothy_zone61_begin", "slothy_zone61_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x16", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_4096bits__20", "note": "Schedule the subtracting light dots with their guarded physical registers.", "parent": "mull_4096bits__19", "tags": "karatsuba, coefficient-domain, radix57, two-ternary, stencil, split-carry"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 4.0, "variable_size": true, "window_stage": {"allow_renaming": true, "estimate_performance": false, "factor": 3.392857142857143, "optimize_seam": 0, "repeat": 3, "stepsize": 0.18947368421052632, "stride_instructions": 18, "target_window_instructions": 28}, "workers": 1}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_4096bits__20
// @tags: karatsuba, coefficient-domain, radix57, two-ternary, stencil, split-carry
// @parent: mull_4096bits__19
// @note: Schedule the subtracting light dots with their guarded physical registers.
// @wide-recipe: coefficient-hankel __19.sym.s ab9783494cc3b69f9d1ff2b1b638130e30d58ca0f81e6994c2acb0dfcdf2d50f subtract-middle-dot scheduled-light-tiles
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16, x17
// Source parent: mull/4096bits/sym/__19.sym.s; SHA-256: ab9783494cc3b69f9d1ff2b1b638130e30d58ca0f81e6994c2acb0dfcdf2d50f

.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    stp x19, x30, [sp, #-16]!
    mov x19, x0
    sub sp, sp, #4, lsl #12
    sub sp, sp, #32
    add x0, sp, #1, lsl #12
    add x0, x0, #2144
    bl .Lhankel_pack
    mov x0, sp
    add x1, sp, #1, lsl #12
    add x1, x1, #2144
    bl .Lhankel_tiles
    add x0, sp, #3, lsl #12
    add x0, x0, #672
    mov x1, sp
    bl .Lhankel_project
    mov x0, x19
    add x1, sp, #3, lsl #12
    add x1, x1, #672
    mov x2, sp
    bl .Lhankel_carry
    add sp, sp, #32
    add sp, sp, #4, lsl #12
    ldp x19, x30, [sp], #16
    ret
.size mul4096, .-mul4096

// Guarded 4096-bit radix-57 stencil component assembly.
// Generated by tmp/mull-mid-campaign/4096-hankel-product/parts.py.

.p2align 6
.Lhankel_pack:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    add x10, x1, #256
    add x11, x2, #256
    adr x4, .Lhankel_round
    ldr q31, [x4]
    ldur d0, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #5
    ldur d1, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v30.2d, v1.2d, #25
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #5
    ldur d2, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v30.2d, v2.2d, #25
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #5
    ldur d3, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #25
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #5
    ldur d4, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v30.2d, v4.2d, #25
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #5
    ldur d5, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v30.2d, v5.2d, #25
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #5
    ldur d6, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v30.2d, v6.2d, #25
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #5
    ldur d7, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v30.2d, v7.2d, #25
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v9.2d, v9.2d, v30.2d
    shl v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #26
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v10.2d, v10.2d, v30.2d
    shl v29.2d, v10.2d, #2
    ushr v30.2d, v10.2d, #26
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #26
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v12.2d, v12.2d, v30.2d
    shl v29.2d, v12.2d, #2
    ushr v30.2d, v12.2d, #26
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v14.2d, v14.2d, v30.2d
    shl v29.2d, v14.2d, #2
    ushr v30.2d, v14.2d, #26
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v15.2d, v15.2d, v30.2d
    shl v29.2d, v15.2d, #2
    ushr v30.2d, v15.2d, #26
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #2
    ushr v30.2d, v16.2d, #26
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    add x3, x0, #384
    addp v26.4s, v0.4s, v9.4s
    stp q0, q9, [x3, #-384]
    str q26, [x0, #128]
    addp v26.4s, v1.4s, v10.4s
    stp q1, q10, [x3, #-192]
    str q26, [x0, #320]
    addp v26.4s, v2.4s, v11.4s
    stp q2, q11, [x3, #0]
    str q26, [x0, #512]
    sub v24.4s, v0.4s, v1.4s
    sub v25.4s, v9.4s, v10.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #704]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v9.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #896]
    sub v24.4s, v1.4s, v2.4s
    sub v25.4s, v10.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #1088]
    add x3, x3, #1152
    addp v26.4s, v3.4s, v12.4s
    stp q3, q12, [x3, #-384]
    str q26, [x0, #1280]
    addp v26.4s, v4.4s, v13.4s
    stp q4, q13, [x3, #-192]
    str q26, [x0, #1472]
    addp v26.4s, v5.4s, v14.4s
    stp q5, q14, [x3, #0]
    str q26, [x0, #1664]
    sub v24.4s, v3.4s, v4.4s
    sub v25.4s, v12.4s, v13.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #1856]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v12.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #2048]
    sub v24.4s, v4.4s, v5.4s
    sub v25.4s, v13.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #2240]
    add x3, x3, #1152
    addp v26.4s, v6.4s, v15.4s
    stp q6, q15, [x3, #-384]
    str q26, [x0, #2432]
    addp v26.4s, v7.4s, v16.4s
    stp q7, q16, [x3, #-192]
    str q26, [x0, #2624]
    addp v26.4s, v8.4s, v17.4s
    stp q8, q17, [x3, #0]
    str q26, [x0, #2816]
    sub v24.4s, v6.4s, v7.4s
    sub v25.4s, v15.4s, v16.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #3008]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v15.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #3200]
    sub v24.4s, v7.4s, v8.4s
    sub v25.4s, v16.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #3392]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v3.4s
    sub v19.4s, v1.4s, v4.4s
    sub v20.4s, v2.4s, v5.4s
    sub v21.4s, v9.4s, v12.4s
    sub v22.4s, v10.4s, v13.4s
    sub v23.4s, v11.4s, v14.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-384]
    str q26, [x0, #3584]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-192]
    str q26, [x0, #3776]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #0]
    str q26, [x0, #3968]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #4160]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #4352]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #4544]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v6.4s
    sub v19.4s, v1.4s, v7.4s
    sub v20.4s, v2.4s, v8.4s
    sub v21.4s, v9.4s, v15.4s
    sub v22.4s, v10.4s, v16.4s
    sub v23.4s, v11.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-384]
    str q26, [x0, #4736]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-192]
    str q26, [x0, #4928]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #0]
    str q26, [x0, #5120]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #5312]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #5504]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #5696]
    add x3, x3, #1152
    sub v18.4s, v3.4s, v6.4s
    sub v19.4s, v4.4s, v7.4s
    sub v20.4s, v5.4s, v8.4s
    sub v21.4s, v12.4s, v15.4s
    sub v22.4s, v13.4s, v16.4s
    sub v23.4s, v14.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-384]
    str q26, [x0, #5888]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-192]
    str q26, [x0, #6080]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #0]
    str q26, [x0, #6272]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #192]
    str q26, [x0, #6464]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #384]
    str q26, [x0, #6656]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #576]
    str q26, [x0, #6848]
    ldur d0, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #27
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v1.2d, v1.2d, v30.2d
    shl v29.2d, v1.2d, #1
    ushr v30.2d, v1.2d, #27
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v2.2d, v2.2d, v30.2d
    shl v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #27
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #1
    ushr v30.2d, v3.2d, #27
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v4.2d, v4.2d, v30.2d
    shl v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #27
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v5.2d, v5.2d, v30.2d
    shl v29.2d, v5.2d, #1
    ushr v30.2d, v5.2d, #27
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v6.2d, v6.2d, v30.2d
    shl v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #27
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v7.2d, v7.2d, v30.2d
    shl v29.2d, v7.2d, #1
    ushr v30.2d, v7.2d, #27
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #27
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v30.2d, v9.2d, #28
    trn1 v9.4s, v9.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v30.2d, v10.2d, #28
    trn1 v10.4s, v10.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v30.2d, v11.2d, #28
    trn1 v11.4s, v11.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v30.2d, v12.2d, #28
    trn1 v12.4s, v12.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #28
    trn1 v13.4s, v13.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v30.2d, v14.2d, #28
    trn1 v14.4s, v14.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v30.2d, v15.2d, #28
    trn1 v15.4s, v15.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #28
    trn1 v16.4s, v16.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    add x3, x0, #384
    addp v26.4s, v0.4s, v9.4s
    stp q0, q9, [x3, #-352]
    str q26, [x0, #144]
    addp v26.4s, v1.4s, v10.4s
    stp q1, q10, [x3, #-160]
    str q26, [x0, #336]
    addp v26.4s, v2.4s, v11.4s
    stp q2, q11, [x3, #32]
    str q26, [x0, #528]
    sub v24.4s, v0.4s, v1.4s
    sub v25.4s, v9.4s, v10.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #720]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v9.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #912]
    sub v24.4s, v1.4s, v2.4s
    sub v25.4s, v10.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #1104]
    add x3, x3, #1152
    addp v26.4s, v3.4s, v12.4s
    stp q3, q12, [x3, #-352]
    str q26, [x0, #1296]
    addp v26.4s, v4.4s, v13.4s
    stp q4, q13, [x3, #-160]
    str q26, [x0, #1488]
    addp v26.4s, v5.4s, v14.4s
    stp q5, q14, [x3, #32]
    str q26, [x0, #1680]
    sub v24.4s, v3.4s, v4.4s
    sub v25.4s, v12.4s, v13.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #1872]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v12.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #2064]
    sub v24.4s, v4.4s, v5.4s
    sub v25.4s, v13.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #2256]
    add x3, x3, #1152
    addp v26.4s, v6.4s, v15.4s
    stp q6, q15, [x3, #-352]
    str q26, [x0, #2448]
    addp v26.4s, v7.4s, v16.4s
    stp q7, q16, [x3, #-160]
    str q26, [x0, #2640]
    addp v26.4s, v8.4s, v17.4s
    stp q8, q17, [x3, #32]
    str q26, [x0, #2832]
    sub v24.4s, v6.4s, v7.4s
    sub v25.4s, v15.4s, v16.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #3024]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v15.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #3216]
    sub v24.4s, v7.4s, v8.4s
    sub v25.4s, v16.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #3408]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v3.4s
    sub v19.4s, v1.4s, v4.4s
    sub v20.4s, v2.4s, v5.4s
    sub v21.4s, v9.4s, v12.4s
    sub v22.4s, v10.4s, v13.4s
    sub v23.4s, v11.4s, v14.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-352]
    str q26, [x0, #3600]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-160]
    str q26, [x0, #3792]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #32]
    str q26, [x0, #3984]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #4176]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #4368]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #4560]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v6.4s
    sub v19.4s, v1.4s, v7.4s
    sub v20.4s, v2.4s, v8.4s
    sub v21.4s, v9.4s, v15.4s
    sub v22.4s, v10.4s, v16.4s
    sub v23.4s, v11.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-352]
    str q26, [x0, #4752]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-160]
    str q26, [x0, #4944]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #32]
    str q26, [x0, #5136]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #5328]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #5520]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #5712]
    add x3, x3, #1152
    sub v18.4s, v3.4s, v6.4s
    sub v19.4s, v4.4s, v7.4s
    sub v20.4s, v5.4s, v8.4s
    sub v21.4s, v12.4s, v15.4s
    sub v22.4s, v13.4s, v16.4s
    sub v23.4s, v14.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-352]
    str q26, [x0, #5904]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-160]
    str q26, [x0, #6096]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #32]
    str q26, [x0, #6288]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #224]
    str q26, [x0, #6480]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #416]
    str q26, [x0, #6672]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #608]
    str q26, [x0, #6864]
    ldur d0, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #29
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #1
    ushr v30.2d, v1.2d, #29
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #1
    ushr v30.2d, v2.2d, #29
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #1
    ushr v30.2d, v3.2d, #29
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #1
    ushr v30.2d, v5.2d, #29
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #29
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #1
    ushr v30.2d, v7.2d, #29
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #29
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #30
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #2
    ushr v30.2d, v10.2d, #30
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #30
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #2
    ushr v30.2d, v12.2d, #30
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #30
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v29.2d, v14.2d, #2
    ushr v30.2d, v14.2d, #30
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #2
    ushr v30.2d, v15.2d, #30
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #2
    ushr v30.2d, v16.2d, #30
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    add x3, x0, #384
    addp v26.4s, v0.4s, v9.4s
    stp q0, q9, [x3, #-320]
    str q26, [x0, #160]
    addp v26.4s, v1.4s, v10.4s
    stp q1, q10, [x3, #-128]
    str q26, [x0, #352]
    addp v26.4s, v2.4s, v11.4s
    stp q2, q11, [x3, #64]
    str q26, [x0, #544]
    sub v24.4s, v0.4s, v1.4s
    sub v25.4s, v9.4s, v10.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #736]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v9.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #928]
    sub v24.4s, v1.4s, v2.4s
    sub v25.4s, v10.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #1120]
    add x3, x3, #1152
    addp v26.4s, v3.4s, v12.4s
    stp q3, q12, [x3, #-320]
    str q26, [x0, #1312]
    addp v26.4s, v4.4s, v13.4s
    stp q4, q13, [x3, #-128]
    str q26, [x0, #1504]
    addp v26.4s, v5.4s, v14.4s
    stp q5, q14, [x3, #64]
    str q26, [x0, #1696]
    sub v24.4s, v3.4s, v4.4s
    sub v25.4s, v12.4s, v13.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #1888]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v12.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #2080]
    sub v24.4s, v4.4s, v5.4s
    sub v25.4s, v13.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #2272]
    add x3, x3, #1152
    addp v26.4s, v6.4s, v15.4s
    stp q6, q15, [x3, #-320]
    str q26, [x0, #2464]
    addp v26.4s, v7.4s, v16.4s
    stp q7, q16, [x3, #-128]
    str q26, [x0, #2656]
    addp v26.4s, v8.4s, v17.4s
    stp q8, q17, [x3, #64]
    str q26, [x0, #2848]
    sub v24.4s, v6.4s, v7.4s
    sub v25.4s, v15.4s, v16.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #3040]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v15.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #3232]
    sub v24.4s, v7.4s, v8.4s
    sub v25.4s, v16.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #3424]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v3.4s
    sub v19.4s, v1.4s, v4.4s
    sub v20.4s, v2.4s, v5.4s
    sub v21.4s, v9.4s, v12.4s
    sub v22.4s, v10.4s, v13.4s
    sub v23.4s, v11.4s, v14.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-320]
    str q26, [x0, #3616]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-128]
    str q26, [x0, #3808]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #64]
    str q26, [x0, #4000]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #4192]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #4384]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #4576]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v6.4s
    sub v19.4s, v1.4s, v7.4s
    sub v20.4s, v2.4s, v8.4s
    sub v21.4s, v9.4s, v15.4s
    sub v22.4s, v10.4s, v16.4s
    sub v23.4s, v11.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-320]
    str q26, [x0, #4768]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-128]
    str q26, [x0, #4960]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #64]
    str q26, [x0, #5152]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #5344]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #5536]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #5728]
    add x3, x3, #1152
    sub v18.4s, v3.4s, v6.4s
    sub v19.4s, v4.4s, v7.4s
    sub v20.4s, v5.4s, v8.4s
    sub v21.4s, v12.4s, v15.4s
    sub v22.4s, v13.4s, v16.4s
    sub v23.4s, v14.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-320]
    str q26, [x0, #5920]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-128]
    str q26, [x0, #6112]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #64]
    str q26, [x0, #6304]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #256]
    str q26, [x0, #6496]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #448]
    str q26, [x0, #6688]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #640]
    str q26, [x0, #6880]
    ldur d0, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v0.2d, v0.2d, v30.2d
    ushr v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #31
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #3
    ushr v30.2d, v1.2d, #31
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #3
    ushr v30.2d, v2.2d, #31
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v29.2d, v3.2d, #3
    ushr v30.2d, v3.2d, #31
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #3
    ushr v30.2d, v4.2d, #31
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #3
    ushr v30.2d, v5.2d, #31
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #3
    ushr v30.2d, v6.2d, #31
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #3
    ushr v30.2d, v7.2d, #31
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #3
    ushr v30.2d, v8.2d, #31
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #4
    ushr v30.2d, v9.2d, #32
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #4
    ushr v30.2d, v10.2d, #32
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v29.2d, v11.2d, #4
    ushr v30.2d, v11.2d, #32
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #4
    ushr v30.2d, v12.2d, #32
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v29.2d, v14.2d, #4
    ushr v30.2d, v14.2d, #32
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #4
    ushr v30.2d, v15.2d, #32
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #4
    ushr v30.2d, v16.2d, #32
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    ushr v30.2d, v17.2d, #40
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    add x3, x0, #384
    addp v26.4s, v0.4s, v9.4s
    stp q0, q9, [x3, #-288]
    str q26, [x0, #176]
    addp v26.4s, v1.4s, v10.4s
    stp q1, q10, [x3, #-96]
    str q26, [x0, #368]
    addp v26.4s, v2.4s, v11.4s
    stp q2, q11, [x3, #96]
    str q26, [x0, #560]
    sub v24.4s, v0.4s, v1.4s
    sub v25.4s, v9.4s, v10.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #752]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v9.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #944]
    sub v24.4s, v1.4s, v2.4s
    sub v25.4s, v10.4s, v11.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #1136]
    add x3, x3, #1152
    addp v26.4s, v3.4s, v12.4s
    stp q3, q12, [x3, #-288]
    str q26, [x0, #1328]
    addp v26.4s, v4.4s, v13.4s
    stp q4, q13, [x3, #-96]
    str q26, [x0, #1520]
    addp v26.4s, v5.4s, v14.4s
    stp q5, q14, [x3, #96]
    str q26, [x0, #1712]
    sub v24.4s, v3.4s, v4.4s
    sub v25.4s, v12.4s, v13.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #1904]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v12.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #2096]
    sub v24.4s, v4.4s, v5.4s
    sub v25.4s, v13.4s, v14.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #2288]
    add x3, x3, #1152
    addp v26.4s, v6.4s, v15.4s
    stp q6, q15, [x3, #-288]
    str q26, [x0, #2480]
    addp v26.4s, v7.4s, v16.4s
    stp q7, q16, [x3, #-96]
    str q26, [x0, #2672]
    addp v26.4s, v8.4s, v17.4s
    stp q8, q17, [x3, #96]
    str q26, [x0, #2864]
    sub v24.4s, v6.4s, v7.4s
    sub v25.4s, v15.4s, v16.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #3056]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v15.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #3248]
    sub v24.4s, v7.4s, v8.4s
    sub v25.4s, v16.4s, v17.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #3440]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v3.4s
    sub v19.4s, v1.4s, v4.4s
    sub v20.4s, v2.4s, v5.4s
    sub v21.4s, v9.4s, v12.4s
    sub v22.4s, v10.4s, v13.4s
    sub v23.4s, v11.4s, v14.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-288]
    str q26, [x0, #3632]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-96]
    str q26, [x0, #3824]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #96]
    str q26, [x0, #4016]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #4208]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #4400]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #4592]
    add x3, x3, #1152
    sub v18.4s, v0.4s, v6.4s
    sub v19.4s, v1.4s, v7.4s
    sub v20.4s, v2.4s, v8.4s
    sub v21.4s, v9.4s, v15.4s
    sub v22.4s, v10.4s, v16.4s
    sub v23.4s, v11.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-288]
    str q26, [x0, #4784]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-96]
    str q26, [x0, #4976]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #96]
    str q26, [x0, #5168]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #5360]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #5552]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #5744]
    add x3, x3, #1152
    sub v18.4s, v3.4s, v6.4s
    sub v19.4s, v4.4s, v7.4s
    sub v20.4s, v5.4s, v8.4s
    sub v21.4s, v12.4s, v15.4s
    sub v22.4s, v13.4s, v16.4s
    sub v23.4s, v14.4s, v17.4s
    addp v26.4s, v18.4s, v21.4s
    stp q18, q21, [x3, #-288]
    str q26, [x0, #5936]
    addp v26.4s, v19.4s, v22.4s
    stp q19, q22, [x3, #-96]
    str q26, [x0, #6128]
    addp v26.4s, v20.4s, v23.4s
    stp q20, q23, [x3, #96]
    str q26, [x0, #6320]
    sub v24.4s, v18.4s, v19.4s
    sub v25.4s, v21.4s, v22.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #288]
    str q26, [x0, #6512]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v21.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #480]
    str q26, [x0, #6704]
    sub v24.4s, v19.4s, v20.4s
    sub v25.4s, v22.4s, v23.4s
    addp v26.4s, v24.4s, v25.4s
    stp q24, q25, [x3, #672]
    str q26, [x0, #6896]
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret

.p2align 6
.Lhankel_tiles:
    sub sp, sp, #160
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow1
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_shallow2
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    add x0, x0, #360
    add x1, x1, #192
    add x2, x1, #128
    bl .Ltile_weight4
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #160
    ret
// Guarded subtracting middle dots for the radix-57 Hankel light tiles.
.p2align 6
.Ltile_shallow1:
        slothy_zone62_begin:
                                            // Instructions:    166
                                            // Expected cycles: 41
                                            // Expected IPC:    4.05
                                            //
                                            // ----------- cycle (expected) ----------->
                                            // 0                        25
                                            // |------------------------|---------------
        ldp d0, d1, [x1, #112]              // *........................................
        ldp w3, w4, [x2, #56]               // *........................................
        ldp w6, w7, [x2, #48]               // *........................................
        ldp d6, d7, [x1, #80]               // *........................................
        ldp w12, w13, [x2, #32]             // .*.......................................
        ldp d9, d10, [x1, #64]              // .*.......................................
        ldp w9, w10, [x2, #40]              // .*.......................................
        ldp d3, d4, [x1, #96]               // .*.......................................
        smull v2.2D, v0.2S, v1.2S           // ..*......................................
        ldp w22, w23, [x2, #16]             // ..*......................................
        smull x5, w3, w4                    // ..*......................................
        ldp w16, w17, [x2, #24]             // ..*......................................
        smull x8, w6, w4                    // ...*.....................................
        ldp d13, d14, [x1, #48]             // ...*.....................................
        smull v8.2D, v6.2S, v1.2S           // ...*.....................................
        smull v11.2D, v9.2S, v1.2S          // ...*.....................................
        smull x14, w12, w4                  // ....*....................................
        ldp d18, d19, [x1, #32]             // ....*....................................
        smull v12.2D, v9.2S, v4.2S          // ....*....................................
        sub v21.2S, v19.2S, v4.2S           // ....*....................................
        sub w20, w17, w4                    // .....*...................................
        smull x15, w12, w7                  // .....*...................................
        smull v17.2D, v9.2S, v7.2S          // .....*...................................
        sub v16.2S, v14.2S, v1.2S           // .....*...................................
        smull x19, w16, w17                 // ......*..................................
        smlal v11.2D, v6.2S, v4.2S          // ......*..................................
        smaddl x15, w9, w10, x15            // ......*..................................
        smlal v12.2D, v6.2S, v7.2S          // ......*..................................
        smaddl x15, w6, w13, x15            // .......*.................................
        smlal v17.2D, v6.2S, v10.2S         // .......*.................................
        smull x21, w12, w10                 // .......*.................................
        add x15, x15, x19                   // .......*.................................
        smull v20.2D, v18.2S, v14.2S        // ........*................................
        smull x24, w22, w17                 // ........*................................
        smaddl x21, w9, w13, x21            // ........*................................
        smull v15.2D, v13.2S, v14.2S        // ........*................................
        smull x11, w9, w4                   // .........*...............................
        ldr w29, [x2, #0]                   // .........*...............................
        ldp d25, d26, [x1, #0]              // .........*...............................
        smull v5.2D, v3.2S, v1.2S           // .........*...............................
        smlal v12.2D, v3.2S, v10.2S         // ..........*..............................
        smaddl x14, w9, w7, x14             // ..........*..............................
        sub w19, w16, w3                    // ..........*..............................
        smaddl x14, w6, w10, x14            // ..........*..............................
        smlal v20.2D, v13.2S, v19.2S        // ...........*.............................
        smaddl x14, w3, w13, x14            // ...........*.............................
        smlal v5.2D, v0.2S, v4.2S           // ...........*.............................
        smaddl x24, w16, w23, x24           // ...........*.............................
        smlal v8.2D, v3.2S, v4.2S           // ............*............................
        add v12.2D, v12.2D, v15.2D          // ............*............................
        sub v15.2S, v13.2S, v0.2S           // ............*............................
        smaddl x11, w6, w7, x11             // ............*............................
        add v17.2D, v17.2D, v20.2D          // .............*...........................
        smlal v8.2D, v0.2S, v7.2S           // .............*...........................
        add x21, x21, x24                   // .............*...........................
        stp q2, q5, [x0, #0]                // .............*...........................
        add v2.2D, v2.2D, v12.2D            // ..............*..........................
        smaddl x8, w3, w7, x8               // ..............*..........................
        sub w25, w23, w7                    // ..............*..........................
        smlal v11.2D, v3.2S, v7.2S          // ..............*..........................
        smaddl x11, w3, w10, x11            // ...............*.........................
        sub w24, w22, w6                    // ...............*.........................
        smlsl v2.2D, v15.2S, v16.2S         // ...............*.........................
        stp x5, x8, [x0, #240]              // ...............*.........................
        add x5, x5, x15                     // ................*........................
        add x8, x8, x21                     // ................*........................
        smsubl x8, w24, w20, x8             // ................*........................
        add v5.2D, v5.2D, v17.2D            // ................*........................
        stp x11, x14, [x0, #256]            // .................*.......................
        smlal v11.2D, v0.2S, v10.2S         // .................*.......................
        smsubl x8, w19, w25, x8             // .................*.......................
        sub w4, w29, w12                    // .................*.......................
        sub v29.2S, v26.2S, v10.2S          // ..................*......................
        sub v20.2S, v18.2S, v3.2S           // ..................*......................
        smsubl x5, w19, w20, x5             // ..................*......................
        stp q8, q11, [x0, #32]              // ..................*......................
        sub v28.2S, v25.2S, v9.2S           // ...................*.....................
        smull x3, w29, w17                  // ...................*.....................
        smull v27.2D, v25.2S, v14.2S        // ...................*.....................
        smlsl v5.2D, v20.2S, v16.2S         // ...................*.....................
        stp x5, x8, [x0, #272]              // ....................*....................
        smull x5, w12, w13                  // ....................*....................
        ldp w8, w26, [x2, #8]               // ....................*....................
        smlsl v5.2D, v15.2S, v21.2S         // ....................*....................
        ldr w13, [x2, #4]                   // .....................*...................
        sub w28, w26, w10                   // .....................*...................
        smaddl x3, w8, w23, x3              // .....................*...................
        stp q2, q5, [x0, #64]               // .....................*...................
        ldp d5, d22, [x1, #16]              // ......................*..................
        smull v2.2D, v9.2S, v10.2S          // ......................*..................
        smull v23.2D, v5.2S, v14.2S         // ......................*..................
        sub v24.2S, v22.2S, v7.2S           // ......................*..................
        smaddl x3, w22, w26, x3             // .......................*.................
        smlal v27.2D, v5.2S, v19.2S         // .......................*.................
        smull x27, w8, w17                  // .......................*.................
        smlal v27.2D, v18.2S, v22.2S        // .......................*.................
        smaddl x3, w16, w13, x3             // ........................*................
        smlal v23.2D, v18.2S, v19.2S        // ........................*................
        smaddl x27, w22, w23, x27           // ........................*................
        smaddl x27, w16, w26, x27           // ........................*................
        ldr w16, [x2, #36]                  // .........................*...............
        smlal v27.2D, v13.2S, v26.2S        // .........................*...............
        add x14, x3, x14                    // .........................*...............
        smlal v23.2D, v13.2S, v22.2S        // .........................*...............
        smsubl x14, w4, w20, x14            // ..........................*..............
        add x5, x5, x27                     // ..........................*..............
        sub w27, w8, w9                     // ..........................*..............
        smsubl x14, w27, w25, x14           // ..........................*..............
        add x11, x11, x5                    // ...........................*.............
        add v11.2D, v27.2D, v11.2D          // ...........................*.............
        smsubl x14, w24, w28, x14           // ...........................*.............
        add v2.2D, v2.2D, v23.2D            // ...........................*.............
        smsubl x11, w27, w20, x11           // ............................*............
        sub v23.2S, v5.2S, v6.2S            // ............................*............
        smsubl x11, w24, w25, x11           // ............................*............
        add v8.2D, v8.2D, v2.2D             // ............................*............
        smlsl v11.2D, v28.2S, v16.2S        // .............................*...........
        smsubl x11, w19, w28, x11           // .............................*...........
        smlsl v11.2D, v23.2S, v21.2S        // .............................*...........
        sub w17, w13, w16                   // .............................*...........
        smlsl v11.2D, v20.2S, v24.2S        // ..............................*..........
        smsubl x14, w19, w17, x14           // ..............................*..........
        smlsl v11.2D, v15.2S, v29.2S        // ..............................*..........
        smlsl v8.2D, v23.2S, v16.2S         // ..............................*..........
        stp x11, x14, [x0, #288]            // ...............................*.........
        smull x14, w29, w26                 // ...............................*.........
        smlsl v8.2D, v20.2S, v21.2S         // ...............................*.........
        smull x11, w29, w23                 // ...............................*.........
        smlsl v8.2D, v15.2S, v24.2S         // ................................*........
        smaddl x14, w8, w13, x14            // ................................*........
        smaddl x11, w8, w26, x11            // ................................*........
        smaddl x11, w22, w13, x11           // ................................*........
        add x21, x14, x21                   // .................................*.......
        stp q8, q11, [x0, #96]              // .................................*.......
        smull v11.2D, v25.2S, v22.2S        // .................................*.......
        smsubl x21, w4, w28, x21            // .................................*.......
        add x15, x11, x15                   // ..................................*......
        smsubl x15, w4, w25, x15            // ..................................*......
        smull v8.2D, v25.2S, v19.2S         // ..................................*......
        stp x11, x14, [x0, #336]            // ..................................*......
        smsubl x15, w27, w28, x15           // ...................................*.....
        smlal v11.2D, v5.2S, v26.2S         // ...................................*.....
        smsubl x21, w27, w17, x21           // ...................................*.....
        smlal v8.2D, v5.2S, v22.2S          // ...................................*.....
        smsubl x15, w24, w17, x15           // ....................................*....
        smlal v8.2D, v18.2S, v26.2S         // ....................................*....
        add v17.2D, v11.2D, v17.2D          // ....................................*....
        smlsl v17.2D, v28.2S, v24.2S        // ....................................*....
        stp x15, x21, [x0, #304]            // .....................................*...
        smull x15, w29, w13                 // .....................................*...
        smlsl v17.2D, v23.2S, v29.2S        // .....................................*...
        stp q8, q11, [x0, #192]             // .....................................*...
        add v12.2D, v8.2D, v12.2D           // ......................................*..
        add x5, x15, x5                     // ......................................*..
        str x15, [x0, #352]                 // ......................................*..
        smsubl x5, w4, w17, x5              // ......................................*..
        smlsl v12.2D, v28.2S, v21.2S        // .......................................*.
        smlsl v12.2D, v23.2S, v24.2S        // .......................................*.
        stp x5, x3, [x0, #320]              // .......................................*.
        smlsl v12.2D, v20.2S, v29.2S        // .......................................*.
        stp q12, q17, [x0, #128]            // ........................................*
        smull v12.2D, v25.2S, v26.2S        // ........................................*
        str q12, [x0, #224]                 // ........................................*
        add v2.2D, v12.2D, v2.2D            // ........................................*
        smlsl v2.2D, v28.2S, v29.2S         // .........................................*
        stp q2, q27, [x0, #160]             // .........................................*

                                             // ----------- cycle (expected) ------------>
                                             // 0                        25
                                             // |------------------------|----------------
        // ldp d3, d4, [x1, #96]             // .*........................................
        // ldp d0, d1, [x1, #112]            // *.........................................
        // ldp w6, w7, [x2, #48]             // *.........................................
        // ldp w3, w4, [x2, #56]             // *.........................................
        // smull v5.2d, v3.2s, v1.2s         // .........*................................
        // smull x8, w6, w4                  // ...*......................................
        // smull x5, w3, w4                  // ..*.......................................
        // smaddl x8, w3, w7, x8             // ..............*...........................
        // smlal v5.2d, v0.2s, v4.2s         // ...........*..............................
        // smull v2.2d, v0.2s, v1.2s         // ..*.......................................
        // stp x5, x8, [x0, #240]            // ...............*..........................
        // stp q2, q5, [x0, #0]              // .............*............................
        // ldp w12, w13, [x2, #32]           // .*........................................
        // ldp d9, d10, [x1, #64]            // .*........................................
        // ldp d6, d7, [x1, #80]             // *.........................................
        // ldp w9, w10, [x2, #40]            // .*........................................
        // smull x14, w12, w4                // ....*.....................................
        // smull v11.2d, v9.2s, v1.2s        // ...*......................................
        // smlal v11.2d, v6.2s, v4.2s        // ......*...................................
        // smaddl x14, w9, w7, x14           // ..........*...............................
        // smaddl x14, w6, w10, x14          // ..........*...............................
        // smull v8.2d, v6.2s, v1.2s         // ...*......................................
        // smlal v11.2d, v3.2s, v7.2s        // ..............*...........................
        // smlal v8.2d, v3.2s, v4.2s         // ............*.............................
        // smull x11, w9, w4                 // .........*................................
        // smaddl x11, w6, w7, x11           // ............*.............................
        // smlal v11.2d, v0.2s, v10.2s       // .................*........................
        // smaddl x11, w3, w10, x11          // ...............*..........................
        // smlal v8.2d, v0.2s, v7.2s         // .............*............................
        // smaddl x14, w3, w13, x14          // ...........*..............................
        // stp x11, x14, [x0, #256]          // .................*........................
        // stp q8, q11, [x0, #32]            // ..................*.......................
        // ldp w16, w17, [x2, #24]           // ..*.......................................
        // ldp d13, d14, [x1, #48]           // ...*......................................
        // ldp d18, d19, [x1, #32]           // ....*.....................................
        // smull x21, w12, w10               // .......*..................................
        // ldp w22, w23, [x2, #16]           // ..*.......................................
        // smull v17.2d, v9.2s, v7.2s        // .....*....................................
        // smull v20.2d, v18.2s, v14.2s      // ........*.................................
        // smull x24, w22, w17               // ........*.................................
        // smaddl x24, w16, w23, x24         // ...........*..............................
        // smlal v17.2d, v6.2s, v10.2s       // .......*..................................
        // smlal v20.2d, v13.2s, v19.2s      // ...........*..............................
        // add v17.2d, v17.2d, v20.2d        // .............*............................
        // smaddl x21, w9, w13, x21          // ........*.................................
        // add x21, x21, x24                 // .............*............................
        // smull v12.2d, v9.2s, v4.2s        // ....*.....................................
        // smlal v12.2d, v6.2s, v7.2s        // ......*...................................
        // add x8, x8, x21                   // ................*.........................
        // smull v15.2d, v13.2s, v14.2s      // ........*.................................
        // smull x19, w16, w17               // ......*...................................
        // sub v20.2s, v18.2s, v3.2s         // ..................*.......................
        // smull x15, w12, w7                // .....*....................................
        // smaddl x15, w9, w10, x15          // ......*...................................
        // sub w20, w17, w4                  // .....*....................................
        // sub v16.2s, v14.2s, v1.2s         // .....*....................................
        // add v5.2d, v5.2d, v17.2d          // ................*.........................
        // sub w24, w22, w6                  // ...............*..........................
        // smlal v12.2d, v3.2s, v10.2s       // ..........*...............................
        // add v12.2d, v12.2d, v15.2d        // ............*.............................
        // smlsl v5.2d, v20.2s, v16.2s       // ...................*......................
        // add v2.2d, v2.2d, v12.2d          // ..............*...........................
        // smaddl x15, w6, w13, x15          // .......*..................................
        // add x15, x15, x19                 // .......*..................................
        // smsubl x8, w24, w20, x8           // ................*.........................
        // sub v21.2s, v19.2s, v4.2s         // ....*.....................................
        // sub w25, w23, w7                  // ..............*...........................
        // add x5, x5, x15                   // ................*.........................
        // sub v15.2s, v13.2s, v0.2s         // ............*.............................
        // sub w19, w16, w3                  // ..........*...............................
        // smsubl x8, w19, w25, x8           // .................*........................
        // smsubl x5, w19, w20, x5           // ..................*.......................
        // smlsl v2.2d, v15.2s, v16.2s       // ...............*..........................
        // smlsl v5.2d, v15.2s, v21.2s       // ....................*.....................
        // stp q2, q5, [x0, #64]             // .....................*....................
        // stp x5, x8, [x0, #272]            // ....................*.....................
        // ldp d25, d26, [x1, #0]            // .........*................................
        // ldr w29, [x2, #0]                 // .........*................................
        // smull x3, w29, w17                // ...................*......................
        // ldp d5, d22, [x1, #16]            // ......................*...................
        // ldp w8, w26, [x2, #8]             // ....................*.....................
        // smull v27.2d, v25.2s, v14.2s      // ...................*......................
        // smlal v27.2d, v5.2s, v19.2s       // .......................*..................
        // smull x5, w12, w13                // ....................*.....................
        // smaddl x3, w8, w23, x3            // .....................*....................
        // smlal v27.2d, v18.2s, v22.2s      // .......................*..................
        // smaddl x3, w22, w26, x3           // .......................*..................
        // smlal v27.2d, v13.2s, v26.2s      // .........................*................
        // ldr w13, [x2, #4]                 // .....................*....................
        // smaddl x3, w16, w13, x3           // ........................*.................
        // smull x27, w8, w17                // .......................*..................
        // smull v23.2d, v5.2s, v14.2s       // ......................*...................
        // smlal v23.2d, v18.2s, v19.2s      // ........................*.................
        // smaddl x27, w22, w23, x27         // ........................*.................
        // smull v2.2d, v9.2s, v10.2s        // ......................*...................
        // sub v28.2s, v25.2s, v9.2s         // ...................*......................
        // smlal v23.2d, v13.2s, v22.2s      // .........................*................
        // add x14, x3, x14                  // .........................*................
        // sub w4, w29, w12                  // .................*........................
        // smaddl x27, w16, w26, x27         // ........................*.................
        // add x5, x5, x27                   // ..........................*...............
        // add v2.2d, v2.2d, v23.2d          // ...........................*..............
        // sub v23.2s, v5.2s, v6.2s          // ............................*.............
        // add v11.2d, v27.2d, v11.2d        // ...........................*..............
        // smsubl x14, w4, w20, x14          // ..........................*...............
        // sub v24.2s, v22.2s, v7.2s         // ......................*...................
        // add v8.2d, v8.2d, v2.2d           // ............................*.............
        // sub w27, w8, w9                   // ..........................*...............
        // smsubl x14, w27, w25, x14         // ..........................*...............
        // smlsl v11.2d, v28.2s, v16.2s      // .............................*............
        // add x11, x11, x5                  // ...........................*..............
        // ldr w16, [x2, #36]                // .........................*................
        // smlsl v11.2d, v23.2s, v21.2s      // .............................*............
        // sub w28, w26, w10                 // .....................*....................
        // sub v29.2s, v26.2s, v10.2s        // ..................*.......................
        // smlsl v11.2d, v20.2s, v24.2s      // ..............................*...........
        // smlsl v8.2d, v23.2s, v16.2s       // ..............................*...........
        // smsubl x14, w24, w28, x14         // ...........................*..............
        // sub w17, w13, w16                 // .............................*............
        // smsubl x11, w27, w20, x11         // ............................*.............
        // smsubl x11, w24, w25, x11         // ............................*.............
        // smlsl v8.2d, v20.2s, v21.2s       // ...............................*..........
        // smlsl v11.2d, v15.2s, v29.2s      // ..............................*...........
        // smsubl x14, w19, w17, x14         // ..............................*...........
        // smlsl v8.2d, v15.2s, v24.2s       // ................................*.........
        // smsubl x11, w19, w28, x11         // .............................*............
        // stp x11, x14, [x0, #288]          // ...............................*..........
        // stp q8, q11, [x0, #96]            // .................................*........
        // smull v8.2d, v25.2s, v19.2s       // ..................................*.......
        // smull x11, w29, w23               // ...............................*..........
        // smaddl x11, w8, w26, x11          // ................................*.........
        // smlal v8.2d, v5.2s, v22.2s        // ...................................*......
        // smaddl x11, w22, w13, x11         // ................................*.........
        // smlal v8.2d, v18.2s, v26.2s       // ....................................*.....
        // add v12.2d, v8.2d, v12.2d         // ......................................*...
        // add x15, x11, x15                 // ..................................*.......
        // smlsl v12.2d, v28.2s, v21.2s      // .......................................*..
        // smull v11.2d, v25.2s, v22.2s      // .................................*........
        // smlal v11.2d, v5.2s, v26.2s       // ...................................*......
        // add v17.2d, v11.2d, v17.2d        // ....................................*.....
        // smlsl v17.2d, v28.2s, v24.2s      // ....................................*.....
        // smsubl x15, w4, w25, x15          // ..................................*.......
        // smull x14, w29, w26               // ...............................*..........
        // smaddl x14, w8, w13, x14          // ................................*.........
        // stp x11, x14, [x0, #336]          // ..................................*.......
        // add x21, x14, x21                 // .................................*........
        // smsubl x15, w27, w28, x15         // ...................................*......
        // smlsl v12.2d, v23.2s, v24.2s      // .......................................*..
        // stp q8, q11, [x0, #192]           // .....................................*....
        // smsubl x21, w4, w28, x21          // .................................*........
        // smlsl v17.2d, v23.2s, v29.2s      // .....................................*....
        // smlsl v12.2d, v20.2s, v29.2s      // .......................................*..
        // smsubl x15, w24, w17, x15         // ....................................*.....
        // smsubl x21, w27, w17, x21         // ...................................*......
        // stp x15, x21, [x0, #304]          // .....................................*....
        // stp q12, q17, [x0, #128]          // ........................................*.
        // smull v12.2d, v25.2s, v26.2s      // ........................................*.
        // str q12, [x0, #224]               // ........................................*.
        // add v2.2d, v12.2d, v2.2d          // ........................................*.
        // smull x15, w29, w13               // .....................................*....
        // str x15, [x0, #352]               // ......................................*...
        // add x5, x15, x5                   // ......................................*...
        // smlsl v2.2d, v28.2s, v29.2s       // .........................................*
        // smsubl x5, w4, w17, x5            // ......................................*...
        // stp x5, x3, [x0, #320]            // .......................................*..
        // stp q2, q27, [x0, #160]           // .........................................*

        slothy_zone62_end:
    ret
.p2align 6
.Ltile_shallow2:
        slothy_zone63_begin:
                                            // Instructions:    166
                                            // Expected cycles: 41
                                            // Expected IPC:    4.05
                                            //
                                            // ----------- cycle (expected) ----------->
                                            // 0                        25
                                            // |------------------------|---------------
        ldp w3, w4, [x2, #0]                // *........................................
        ldp d0, d1, [x1, #0]                // *........................................
        ldp w15, w16, [x2, #32]             // *........................................
        ldp w10, w9, [x2, #16]              // *........................................
        ldp d4, d3, [x1, #16]               // .*.......................................
        ldp w22, w21, [x2, #40]             // .*.......................................
        ldp w13, w12, [x2, #24]             // .*.......................................
        ldp d7, d6, [x1, #32]               // .*.......................................
        smull x5, w3, w4                    // ..*......................................
        ldp w7, w6, [x2, #8]                // ..*......................................
        smull v2.2D, v0.2S, v1.2S           // ..*......................................
        ldp d10, d9, [x1, #48]              // ..*......................................
        sub w20, w4, w16                    // ...*.....................................
        ldp d12, d13, [x1, #64]             // ...*.....................................
        smull x11, w3, w9                   // ...*.....................................
        ldp d18, d17, [x1, #80]             // ...*.....................................
        smull x23, w15, w21                 // ....*....................................
        smull v5.2D, v0.2S, v3.2S           // ....*....................................
        smull x24, w10, w12                 // ....*....................................
        smull v14.2D, v12.2S, v13.2S        // ....*....................................
        sub v16.2S, v1.2S, v13.2S           // .....*...................................
        smull v15.2D, v4.2S, v9.2S          // .....*...................................
        smull x14, w3, w12                  // .....*...................................
        sub v21.2S, v4.2S, v18.2S           // .....*...................................
        smaddl x24, w13, w9, x24            // ......*..................................
        smull v11.2D, v0.2S, v9.2S          // ......*..................................
        smaddl x14, w7, w9, x14             // ......*..................................
        smlal v5.2D, v4.2S, v1.2S           // ......*..................................
        smaddl x23, w22, w16, x23           // .......*.................................
        smlal v15.2D, v7.2S, v6.2S          // .......*.................................
        smlal v15.2D, v10.2S, v3.2S         // .......*.................................
        smull x8, w3, w6                    // .......*.................................
        add x23, x23, x24                   // ........*................................
        smaddl x14, w10, w6, x14            // ........*................................
        smlal v11.2D, v4.2S, v6.2S          // ........*................................
        sub w24, w6, w21                    // ........*................................
        smull v19.2D, v12.2S, v17.2S        // .........*...............................
        add v14.2D, v14.2D, v15.2D          // .........*...............................
        ldr w29, [x2, #60]                  // .........*...............................
        smull x19, w7, w12                  // .........*...............................
        sub v15.2S, v0.2S, v12.2S           // ..........*..............................
        stp q2, q5, [x0, #0]                // ..........*..............................
        smull x17, w15, w16                 // ..........*..............................
        smull v20.2D, v7.2S, v9.2S          // ..........*..............................
        smull v8.2D, v0.2S, v6.2S           // ...........*.............................
        add v2.2D, v2.2D, v14.2D            // ...........*.............................
        ldp d26, d25, [x1, #112]            // ...........*.............................
        smaddl x19, w10, w9, x19            // ...........*.............................
        smaddl x19, w13, w6, x19            // ............*............................
        smlal v19.2D, v18.2S, v13.2S        // ............*............................
        smaddl x14, w13, w4, x14            // ............*............................
        smlal v20.2D, v10.2S, v6.2S         // ............*............................
        add x17, x17, x19                   // .............*...........................
        smull v23.2D, v10.2S, v9.2S         // .............*...........................
        sub w25, w7, w22                    // .............*...........................
        sub v29.2S, v10.2S, v26.2S          // .............*...........................
        smaddl x8, w7, w4, x8               // ..............*..........................
        smlal v8.2D, v4.2S, v3.2S           // ..............*..........................
        smlal v8.2D, v7.2S, v1.2S           // ..............*..........................
        sub v28.2S, v9.2S, v25.2S           // ..............*..........................
        sub w19, w3, w15                    // ...............*.........................
        smaddl x11, w7, w6, x11             // ...............*.........................
        smlal v11.2D, v7.2S, v3.2S          // ...............*.........................
        add v19.2D, v19.2D, v20.2D          // ...............*.........................
        stp x5, x8, [x0, #240]              // ................*........................
        add x8, x8, x23                     // ................*........................
        add x5, x5, x17                     // ................*........................
        smlal v11.2D, v10.2S, v1.2S         // ................*........................
        sub v20.2S, v3.2S, v17.2S           // .................*.......................
        smsubl x8, w19, w24, x8             // .................*.......................
        smsubl x8, w25, w20, x8             // .................*.......................
        smull v27.2D, v12.2S, v25.2S        // .................*.......................
        sub w3, w12, w29                    // ..................*......................
        add v5.2D, v5.2D, v19.2D            // ..................*......................
        smaddl x11, w10, w4, x11            // ..................*......................
        smlsl v2.2D, v15.2S, v16.2S         // ..................*......................
        smull x27, w13, w12                 // ...................*.....................
        ldr w13, [x2, #56]                  // ...................*.....................
        stp q8, q11, [x0, #32]              // ...................*.....................
        smlsl v5.2D, v15.2S, v20.2S         // ...................*.....................
        stp x11, x14, [x0, #256]            // ....................*....................
        smull x4, w15, w29                  // ....................*....................
        smlsl v5.2D, v21.2S, v16.2S         // ....................*....................
        smsubl x5, w19, w20, x5             // ....................*....................
        stp x5, x8, [x0, #272]              // .....................*...................
        ldp w8, w5, [x2, #48]               // .....................*...................
        stp q2, q5, [x0, #64]               // .....................*...................
        ldp d5, d2, [x1, #96]               // .....................*...................
        smull x26, w15, w5                  // ......................*..................
        sub w28, w10, w8                    // ......................*..................
        ldr w15, [x2, #24]                  // ......................*..................
        smaddl x4, w22, w5, x4              // ......................*..................
        sub v24.2S, v7.2S, v5.2S            // .......................*.................
        smull v22.2D, v12.2S, v2.2S         // .......................*.................
        smaddl x26, w22, w21, x26           // .......................*.................
        smlal v27.2D, v18.2S, v2.2S         // .......................*.................
        smlal v27.2D, v5.2S, v17.2S         // ........................*................
        smaddl x4, w8, w21, x4              // ........................*................
        smlal v22.2D, v18.2S, v17.2S        // ........................*................
        smaddl x26, w8, w16, x26            // ........................*................
        smaddl x4, w13, w16, x4             // .........................*...............
        smlal v22.2D, v5.2S, v13.2S         // .........................*...............
        sub w16, w15, w13                   // .........................*...............
        add x26, x26, x27                   // .........................*...............
        sub w27, w9, w5                     // ..........................*..............
        smlal v27.2D, v26.2S, v13.2S        // ..........................*..............
        add x11, x11, x26                   // ..........................*..............
        smsubl x11, w19, w27, x11           // ..........................*..............
        add x14, x14, x4                    // ...........................*.............
        add v22.2D, v22.2D, v23.2D          // ...........................*.............
        smsubl x11, w25, w24, x11           // ...........................*.............
        add v11.2D, v11.2D, v27.2D          // ...........................*.............
        smsubl x14, w19, w3, x14            // ............................*............
        sub v23.2S, v6.2S, v2.2S            // ............................*............
        add v8.2D, v8.2D, v22.2D            // ............................*............
        smsubl x14, w25, w27, x14           // ............................*............
        smlsl v11.2D, v15.2S, v28.2S        // .............................*...........
        smsubl x14, w28, w24, x14           // .............................*...........
        smlsl v11.2D, v21.2S, v23.2S        // .............................*...........
        smsubl x14, w16, w20, x14           // .............................*...........
        smlsl v11.2D, v24.2S, v20.2S        // ..............................*..........
        smlsl v11.2D, v29.2S, v16.2S        // ..............................*..........
        smsubl x11, w28, w20, x11           // ..............................*..........
        smlsl v8.2D, v15.2S, v23.2S         // ..............................*..........
        smlsl v8.2D, v21.2S, v20.2S         // ...............................*.........
        stp x11, x14, [x0, #288]            // ...............................*.........
        smull x11, w22, w29                 // ...............................*.........
        smlsl v8.2D, v24.2S, v16.2S         // ...............................*.........
        smull x14, w8, w29                  // ................................*........
        smaddl x11, w8, w5, x11             // ................................*........
        smaddl x11, w13, w21, x11           // ................................*........
        stp q8, q11, [x0, #96]              // ................................*........
        smaddl x14, w13, w5, x14            // .................................*.......
        smull v11.2D, v5.2S, v25.2S         // .................................*.......
        add x17, x11, x17                   // .................................*.......
        smull v8.2D, v18.2S, v25.2S         // .................................*.......
        smsubl x17, w25, w3, x17            // ..................................*......
        stp x11, x14, [x0, #336]            // ..................................*......
        add x23, x14, x23                   // ..................................*......
        smlal v11.2D, v26.2S, v2.2S         // ..................................*......
        smsubl x17, w28, w27, x17           // ...................................*.....
        smsubl x17, w16, w24, x17           // ...................................*.....
        smlal v8.2D, v5.2S, v2.2S           // ...................................*.....
        smlal v8.2D, v26.2S, v17.2S         // ...................................*.....
        smsubl x23, w28, w3, x23            // ....................................*....
        add v19.2D, v11.2D, v19.2D          // ....................................*....
        smsubl x23, w16, w27, x23           // ....................................*....
        add v14.2D, v8.2D, v14.2D           // ....................................*....
        stp q8, q11, [x0, #192]             // .....................................*...
        smlsl v19.2D, v24.2S, v28.2S        // .....................................*...
        stp x17, x23, [x0, #304]            // .....................................*...
        smull x17, w13, w29                 // .....................................*...
        smlsl v19.2D, v29.2S, v23.2S        // ......................................*..
        smlsl v14.2D, v21.2S, v28.2S        // ......................................*..
        str x17, [x0, #352]                 // ......................................*..
        smlsl v14.2D, v24.2S, v23.2S        // ......................................*..
        add x26, x17, x26                   // .......................................*.
        smsubl x26, w16, w3, x26            // .......................................*.
        smlsl v14.2D, v29.2S, v20.2S        // .......................................*.
        stp x26, x4, [x0, #320]             // .......................................*.
        stp q14, q19, [x0, #128]            // ........................................*
        smull v14.2D, v26.2S, v25.2S        // ........................................*
        str q14, [x0, #224]                 // ........................................*
        add v22.2D, v14.2D, v22.2D          // ........................................*
        smlsl v22.2D, v29.2S, v28.2S        // .........................................*
        stp q22, q27, [x0, #160]            // .........................................*

                                             // ----------- cycle (expected) ------------>
                                             // 0                        25
                                             // |------------------------|----------------
        // ldp d4, d3, [x1, #16]             // .*........................................
        // ldp d0, d1, [x1, #0]              // *.........................................
        // ldp w7, w6, [x2, #8]              // ..*.......................................
        // ldp w3, w4, [x2, #0]              // *.........................................
        // smull v5.2d, v0.2s, v3.2s         // ....*.....................................
        // smull x8, w3, w6                  // .......*..................................
        // smull x5, w3, w4                  // ..*.......................................
        // smaddl x8, w7, w4, x8             // ..............*...........................
        // smlal v5.2d, v4.2s, v1.2s         // ......*...................................
        // smull v2.2d, v0.2s, v1.2s         // ..*.......................................
        // stp x5, x8, [x0, #240]            // ................*.........................
        // stp q2, q5, [x0, #0]              // ..........*...............................
        // ldp w13, w12, [x2, #24]           // .*........................................
        // ldp d10, d9, [x1, #48]            // ..*.......................................
        // ldp d7, d6, [x1, #32]             // .*........................................
        // ldp w10, w9, [x2, #16]            // *.........................................
        // smull x14, w3, w12                // .....*....................................
        // smull v11.2d, v0.2s, v9.2s        // ......*...................................
        // smlal v11.2d, v4.2s, v6.2s        // ........*.................................
        // smaddl x14, w7, w9, x14           // ......*...................................
        // smaddl x14, w10, w6, x14          // ........*.................................
        // smull v8.2d, v0.2s, v6.2s         // ...........*..............................
        // smlal v11.2d, v7.2s, v3.2s        // ...............*..........................
        // smlal v8.2d, v4.2s, v3.2s         // ..............*...........................
        // smull x11, w3, w9                 // ...*......................................
        // smaddl x11, w7, w6, x11           // ...............*..........................
        // smlal v11.2d, v10.2s, v1.2s       // ................*.........................
        // smaddl x11, w10, w4, x11          // ..................*.......................
        // smlal v8.2d, v7.2s, v1.2s         // ..............*...........................
        // smaddl x14, w13, w4, x14          // ............*.............................
        // stp x11, x14, [x0, #256]          // ....................*.....................
        // stp q8, q11, [x0, #32]            // ...................*......................
        // ldp w22, w21, [x2, #40]           // .*........................................
        // ldp w15, w16, [x2, #32]           // *.........................................
        // ldp d12, d13, [x1, #64]           // ...*......................................
        // ldp d18, d17, [x1, #80]           // ...*......................................
        // smull v19.2d, v12.2s, v17.2s      // .........*................................
        // smull x24, w10, w12               // ....*.....................................
        // smaddl x24, w13, w9, x24          // ......*...................................
        // smull v20.2d, v7.2s, v9.2s        // ..........*...............................
        // smull x23, w15, w21               // ....*.....................................
        // smlal v20.2d, v10.2s, v6.2s       // ............*.............................
        // smlal v19.2d, v18.2s, v13.2s      // ............*.............................
        // smull v15.2d, v4.2s, v9.2s        // .....*....................................
        // smlal v15.2d, v7.2s, v6.2s        // .......*..................................
        // smaddl x23, w22, w16, x23         // .......*..................................
        // smull x17, w15, w16               // ..........*...............................
        // add v19.2d, v19.2d, v20.2d        // ...............*..........................
        // smull x19, w7, w12                // .........*................................
        // smaddl x19, w10, w9, x19          // ...........*..............................
        // smaddl x19, w13, w6, x19          // ............*.............................
        // smlal v15.2d, v10.2s, v3.2s       // .......*..................................
        // add x23, x23, x24                 // ........*.................................
        // add x17, x17, x19                 // .............*............................
        // add x8, x8, x23                   // ................*.........................
        // sub v20.2s, v3.2s, v17.2s         // .................*........................
        // smull v14.2d, v12.2s, v13.2s      // ....*.....................................
        // add v14.2d, v14.2d, v15.2d        // .........*................................
        // add v5.2d, v5.2d, v19.2d          // ..................*.......................
        // sub w24, w6, w21                  // ........*.................................
        // add v2.2d, v2.2d, v14.2d          // ...........*..............................
        // sub v15.2s, v0.2s, v12.2s         // ..........*...............................
        // smlsl v5.2d, v15.2s, v20.2s       // ...................*......................
        // sub w20, w4, w16                  // ...*......................................
        // sub w19, w3, w15                  // ...............*..........................
        // smsubl x8, w19, w24, x8           // .................*........................
        // sub v16.2s, v1.2s, v13.2s         // .....*....................................
        // sub v21.2s, v4.2s, v18.2s         // .....*....................................
        // sub w25, w7, w22                  // .............*............................
        // add x5, x5, x17                   // ................*.........................
        // smsubl x8, w25, w20, x8           // .................*........................
        // smsubl x5, w19, w20, x5           // ....................*.....................
        // smlsl v2.2d, v15.2s, v16.2s       // ..................*.......................
        // smlsl v5.2d, v21.2s, v16.2s       // ....................*.....................
        // stp q2, q5, [x0, #64]             // .....................*....................
        // stp x5, x8, [x0, #272]            // .....................*....................
        // ldp d26, d25, [x1, #112]          // ...........*..............................
        // ldp d5, d2, [x1, #96]             // .....................*....................
        // ldr w29, [x2, #60]                // .........*................................
        // smull x4, w15, w29                // ....................*.....................
        // ldp w8, w5, [x2, #48]             // .....................*....................
        // smull v27.2d, v12.2s, v25.2s      // .................*........................
        // smlal v27.2d, v18.2s, v2.2s       // .......................*..................
        // smull x27, w13, w12               // ...................*......................
        // smaddl x4, w22, w5, x4            // ......................*...................
        // smlal v27.2d, v5.2s, v17.2s       // ........................*.................
        // smaddl x4, w8, w21, x4            // ........................*.................
        // smlal v27.2d, v26.2s, v13.2s      // ..........................*...............
        // ldr w13, [x2, #56]                // ...................*......................
        // smaddl x4, w13, w16, x4           // .........................*................
        // smull x26, w15, w5                // ......................*...................
        // smaddl x26, w22, w21, x26         // .......................*..................
        // smull v22.2d, v12.2s, v2.2s       // .......................*..................
        // sub v28.2s, v9.2s, v25.2s         // ..............*...........................
        // smlal v22.2d, v18.2s, v17.2s      // ........................*.................
        // smlal v22.2d, v5.2s, v13.2s       // .........................*................
        // smull v23.2d, v10.2s, v9.2s       // .............*............................
        // add x14, x14, x4                  // ...........................*..............
        // sub w3, w12, w29                  // ..................*.......................
        // smaddl x26, w8, w16, x26          // ........................*.................
        // add x26, x26, x27                 // .........................*................
        // add v22.2d, v22.2d, v23.2d        // ...........................*..............
        // sub v23.2s, v6.2s, v2.2s          // ............................*.............
        // add v11.2d, v11.2d, v27.2d        // ...........................*..............
        // smsubl x14, w19, w3, x14          // ............................*.............
        // sub v24.2s, v7.2s, v5.2s          // .......................*..................
        // add v8.2d, v8.2d, v22.2d          // ............................*.............
        // sub w27, w9, w5                   // ..........................*...............
        // smsubl x14, w25, w27, x14         // ............................*.............
        // smlsl v11.2d, v15.2s, v28.2s      // .............................*............
        // add x11, x11, x26                 // ..........................*...............
        // ldr w15, [x2, #24]                // ......................*...................
        // smlsl v11.2d, v21.2s, v23.2s      // .............................*............
        // sub w28, w10, w8                  // ......................*...................
        // sub v29.2s, v10.2s, v26.2s        // .............*............................
        // smlsl v11.2d, v24.2s, v20.2s      // ..............................*...........
        // smlsl v8.2d, v15.2s, v23.2s       // ..............................*...........
        // smsubl x14, w28, w24, x14         // .............................*............
        // sub w16, w15, w13                 // .........................*................
        // smsubl x11, w19, w27, x11         // ..........................*...............
        // smsubl x11, w25, w24, x11         // ...........................*..............
        // smlsl v8.2d, v21.2s, v20.2s       // ...............................*..........
        // smlsl v11.2d, v29.2s, v16.2s      // ..............................*...........
        // smsubl x14, w16, w20, x14         // .............................*............
        // smlsl v8.2d, v24.2s, v16.2s       // ...............................*..........
        // smsubl x11, w28, w20, x11         // ..............................*...........
        // stp x11, x14, [x0, #288]          // ...............................*..........
        // stp q8, q11, [x0, #96]            // ................................*.........
        // smull v8.2d, v18.2s, v25.2s       // .................................*........
        // smull x11, w22, w29               // ...............................*..........
        // smaddl x11, w8, w5, x11           // ................................*.........
        // smlal v8.2d, v5.2s, v2.2s         // ...................................*......
        // smaddl x11, w13, w21, x11         // ................................*.........
        // smlal v8.2d, v26.2s, v17.2s       // ...................................*......
        // add v14.2d, v8.2d, v14.2d         // ....................................*.....
        // add x17, x11, x17                 // .................................*........
        // smlsl v14.2d, v21.2s, v28.2s      // ......................................*...
        // smull v11.2d, v5.2s, v25.2s       // .................................*........
        // smlal v11.2d, v26.2s, v2.2s       // ..................................*.......
        // add v19.2d, v11.2d, v19.2d        // ....................................*.....
        // smlsl v19.2d, v24.2s, v28.2s      // .....................................*....
        // smsubl x17, w25, w3, x17          // ..................................*.......
        // smull x14, w8, w29                // ................................*.........
        // smaddl x14, w13, w5, x14          // .................................*........
        // stp x11, x14, [x0, #336]          // ..................................*.......
        // add x23, x14, x23                 // ..................................*.......
        // smsubl x17, w28, w27, x17         // ...................................*......
        // smlsl v14.2d, v24.2s, v23.2s      // ......................................*...
        // stp q8, q11, [x0, #192]           // .....................................*....
        // smsubl x23, w28, w3, x23          // ....................................*.....
        // smlsl v19.2d, v29.2s, v23.2s      // ......................................*...
        // smlsl v14.2d, v29.2s, v20.2s      // .......................................*..
        // smsubl x17, w16, w24, x17         // ...................................*......
        // smsubl x23, w16, w27, x23         // ....................................*.....
        // stp x17, x23, [x0, #304]          // .....................................*....
        // stp q14, q19, [x0, #128]          // ........................................*.
        // smull v14.2d, v26.2s, v25.2s      // ........................................*.
        // str q14, [x0, #224]               // ........................................*.
        // add v22.2d, v14.2d, v22.2d        // ........................................*.
        // smull x17, w13, w29               // .....................................*....
        // str x17, [x0, #352]               // ......................................*...
        // add x26, x17, x26                 // .......................................*..
        // smlsl v22.2d, v29.2s, v28.2s      // .........................................*
        // smsubl x26, w16, w3, x26          // .......................................*..
        // stp x26, x4, [x0, #320]           // .......................................*..
        // stp q22, q27, [x0, #160]          // .........................................*

        slothy_zone63_end:
    ret
.p2align 6
.Ltile_weight4:
    ldp d0, d1, [x1, #0]
    smull v2.2d, v0.2s, v1.2s
    ldp w3, w4, [x2, #0]
    smull x5, w3, w4
    ldp d4, d3, [x1, #16]
    smull v5.2d, v0.2s, v3.2s
    ldp w7, w6, [x2, #8]
    smull x8, w3, w6
    smlal v5.2d, v4.2s, v1.2s
    smaddl x8, w7, w4, x8
    stp q2, q5, [x0, #0]
    stp x5, x8, [x0, #240]
    ldp d2, d5, [x1, #32]
    smull v6.2d, v2.2s, v1.2s
    ldp w5, w8, [x2, #16]
    smull x9, w5, w4
    smlal v6.2d, v4.2s, v3.2s
    smaddl x9, w7, w6, x9
    smlal v6.2d, v0.2s, v5.2s
    smaddl x9, w3, w8, x9
    ldp d8, d7, [x1, #48]
    smull v9.2d, v0.2s, v7.2s
    ldp w11, w10, [x2, #24]
    smull x12, w3, w10
    smlal v9.2d, v4.2s, v5.2s
    smaddl x12, w7, w8, x12
    smlal v9.2d, v2.2s, v3.2s
    smaddl x12, w5, w6, x12
    smlal v9.2d, v8.2s, v1.2s
    smaddl x12, w11, w4, x12
    stp q6, q9, [x0, #32]
    stp x9, x12, [x0, #256]
    ldp d6, d9, [x1, #64]
    smull v10.2d, v6.2s, v1.2s
    ldp w9, w12, [x2, #32]
    smull x13, w9, w4
    smlal v10.2d, v8.2s, v3.2s
    smaddl x13, w11, w6, x13
    smlal v10.2d, v2.2s, v5.2s
    smaddl x13, w5, w8, x13
    smlal v10.2d, v4.2s, v7.2s
    smaddl x13, w7, w10, x13
    smlal v10.2d, v0.2s, v9.2s
    smaddl x13, w3, w12, x13
    smull v11.2d, v6.2s, v3.2s
    smull x14, w9, w6
    ldp d12, d13, [x1, #80]
    smlal v11.2d, v12.2s, v1.2s
    ldp w15, w16, [x2, #40]
    smaddl x14, w15, w4, x14
    smlal v11.2d, v2.2s, v7.2s
    smaddl x14, w5, w10, x14
    smlal v11.2d, v8.2s, v5.2s
    smaddl x14, w11, w8, x14
    smlal v11.2d, v0.2s, v13.2s
    smaddl x14, w3, w16, x14
    smlal v11.2d, v4.2s, v9.2s
    smaddl x14, w7, w12, x14
    stp q10, q11, [x0, #64]
    stp x13, x14, [x0, #272]
    ldp d10, d11, [x1, #96]
    smull v14.2d, v10.2s, v1.2s
    ldp w13, w14, [x2, #48]
    smull x17, w13, w4
    smlal v14.2d, v12.2s, v3.2s
    smaddl x17, w15, w6, x17
    smlal v14.2d, v6.2s, v5.2s
    smaddl x17, w9, w8, x17
    smlal v14.2d, v8.2s, v7.2s
    smaddl x17, w11, w10, x17
    smlal v14.2d, v2.2s, v9.2s
    smaddl x17, w5, w12, x17
    smlal v14.2d, v4.2s, v13.2s
    smaddl x17, w7, w16, x17
    smlal v14.2d, v0.2s, v11.2s
    smaddl x17, w3, w14, x17
    ldp d16, d15, [x1, #112]
    smull v17.2d, v0.2s, v15.2s
    ldp w20, w19, [x2, #56]
    smull x21, w3, w19
    smlal v17.2d, v4.2s, v11.2s
    smaddl x21, w7, w14, x21
    smlal v17.2d, v2.2s, v13.2s
    smaddl x21, w5, w16, x21
    smlal v17.2d, v8.2s, v9.2s
    smaddl x21, w11, w12, x21
    smlal v17.2d, v6.2s, v7.2s
    smaddl x21, w9, w10, x21
    smlal v17.2d, v12.2s, v5.2s
    smaddl x21, w15, w8, x21
    smlal v17.2d, v10.2s, v3.2s
    smaddl x21, w13, w6, x21
    smlal v17.2d, v16.2s, v1.2s
    smaddl x21, w20, w4, x21
    stp q14, q17, [x0, #96]
    stp x17, x21, [x0, #288]
    smull v14.2d, v16.2s, v3.2s
    smull x17, w20, w6
    smlal v14.2d, v10.2s, v5.2s
    smaddl x17, w13, w8, x17
    smlal v14.2d, v12.2s, v7.2s
    smaddl x17, w15, w10, x17
    smlal v14.2d, v6.2s, v9.2s
    smaddl x17, w9, w12, x17
    smlal v14.2d, v8.2s, v13.2s
    smaddl x17, w11, w16, x17
    smlal v14.2d, v2.2s, v11.2s
    smaddl x17, w5, w14, x17
    smlal v14.2d, v4.2s, v15.2s
    smaddl x17, w7, w19, x17
    smull v17.2d, v10.2s, v7.2s
    smull x21, w13, w10
    smlal v17.2d, v16.2s, v5.2s
    smaddl x21, w20, w8, x21
    smlal v17.2d, v6.2s, v13.2s
    smaddl x21, w9, w16, x21
    smlal v17.2d, v12.2s, v9.2s
    smaddl x21, w15, w12, x21
    smlal v17.2d, v2.2s, v15.2s
    smaddl x21, w5, w19, x21
    smlal v17.2d, v8.2s, v11.2s
    smaddl x21, w11, w14, x21
    stp q14, q17, [x0, #128]
    stp x17, x21, [x0, #304]
    smull v14.2d, v16.2s, v7.2s
    smull x17, w20, w10
    smlal v14.2d, v10.2s, v9.2s
    smaddl x17, w13, w12, x17
    smlal v14.2d, v12.2s, v13.2s
    smaddl x17, w15, w16, x17
    smlal v14.2d, v6.2s, v11.2s
    smaddl x17, w9, w14, x17
    smlal v14.2d, v8.2s, v15.2s
    smaddl x17, w11, w19, x17
    smull v17.2d, v6.2s, v15.2s
    smull x21, w9, w19
    smlal v17.2d, v12.2s, v11.2s
    smaddl x21, w15, w14, x21
    smlal v17.2d, v10.2s, v13.2s
    smaddl x21, w13, w16, x21
    smlal v17.2d, v16.2s, v9.2s
    smaddl x21, w20, w12, x21
    stp q14, q17, [x0, #160]
    stp x17, x21, [x0, #320]
    smull v14.2d, v16.2s, v13.2s
    smull x17, w20, w16
    smlal v14.2d, v10.2s, v11.2s
    smaddl x17, w13, w14, x17
    smlal v14.2d, v12.2s, v15.2s
    smaddl x17, w15, w19, x17
    smull v17.2d, v10.2s, v15.2s
    smull x21, w13, w19
    smlal v17.2d, v16.2s, v11.2s
    smaddl x21, w20, w14, x21
    stp q14, q17, [x0, #192]
    stp x17, x21, [x0, #336]
    smull v14.2d, v16.2s, v15.2s
    smull x17, w20, w19
    str q14, [x0, #224]
    str x17, [x0, #352]
    ret


.p2align 6
.Lhankel_project:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x3, x1, #8
    ldr q0, [x3, #576]
    ldr x5, [x1, #712]
    ldr q1, [x1, #96]
    ldr x6, [x1, #288]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #224]
    ldr x6, [x1, #352]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1072]
    ldr x8, [x1, #1320]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #128]
    str x7, [x0, #2368]
    ldr q2, [x1, #944]
    ldr x7, [x1, #1072]
    ldr q4, [x3, #448]
    ldr x9, [x1, #648]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1200]
    ldr x9, [x1, #1384]
    ldr q5, [x1, #1440]
    ldr x10, [x1, #1680]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #256]
    str x10, [x0, #2432]
    ldr q5, [x1, #6480]
    ldr x10, [x1, #6720]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2384]
    ldr x11, [x1, #2512]
    ldr q7, [x1, #816]
    ldr x12, [x1, #1008]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1568]
    ldr x13, [x1, #1744]
    ldr q17, [x3, #1792]
    ldr x14, [x1, #2040]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #384]
    str x12, [x0, #2496]
    ldr q7, [x3, #2736]
    ldr x12, [x1, #2872]
    ldr q17, [x1, #2256]
    ldr x14, [x1, #2448]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6608]
    ldr x14, [x1, #6784]
    ldr q18, [x3, #6832]
    ldr x15, [x1, #7080]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7552]
    ldr x15, [x1, #7800]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #1920]
    ldr x16, [x1, #2104]
    ldr q20, [x3, #3232]
    ldr x17, [x1, #3480]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #512]
    str x15, [x0, #2560]
    ldr q18, [x1, #3104]
    ldr x15, [x1, #3232]
    ldr q20, [x3, #2608]
    ldr x17, [x1, #2808]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #7920]
    ldr x17, [x1, #8160]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7680]
    ldr x17, [x1, #7864]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #6960]
    ldr x17, [x1, #7144]
    ldr q21, [x1, #7200]
    ldr x19, [x1, #7440]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3360]
    ldr x19, [x1, #3544]
    ldr q22, [x1, #3600]
    ldr x20, [x1, #3840]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #640]
    str x10, [x0, #2624]
    ldr q5, [x1, #4544]
    ldr x10, [x1, #4672]
    ldr q22, [x1, #2976]
    ldr x20, [x1, #3168]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7328]
    ldr x20, [x1, #7504]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8640]
    ldr x20, [x1, #8880]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8272]
    ldr x20, [x1, #8520]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8048]
    ldr x21, [x1, #8224]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3728]
    ldr x20, [x1, #3904]
    ldr q23, [x3, #3952]
    ldr x21, [x1, #4200]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #768]
    str x14, [x0, #2688]
    ldr q17, [x3, #4896]
    ldr x14, [x1, #5032]
    ldr q23, [x1, #4416]
    ldr x21, [x1, #4608]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9712]
    ldr x21, [x1, #9960]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8400]
    ldr x21, [x1, #8584]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4080]
    ldr x21, [x1, #4264]
    ldr q24, [x3, #5392]
    ldr x22, [x1, #5640]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8768]
    ldr x22, [x1, #8944]
    ldr q25, [x3, #8992]
    ldr x23, [x1, #9240]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #896]
    str x8, [x0, #2752]
    ldr q3, [x1, #5264]
    ldr x8, [x1, #5392]
    ldr q20, [x3, #4768]
    ldr x17, [x1, #4968]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10080]
    ldr x17, [x1, #10320]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9840]
    ldr x17, [x1, #10024]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5520]
    ldr x17, [x1, #5704]
    ldr q25, [x1, #5760]
    ldr x23, [x1, #6000]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9120]
    ldr x23, [x1, #9304]
    ldr q26, [x1, #9360]
    ldr x24, [x1, #9600]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1024]
    str x6, [x0, #2816]
    ldr q1, [x1, #5136]
    ldr x6, [x1, #5328]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9488]
    ldr x14, [x1, #9664]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10800]
    ldr x14, [x1, #11040]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10432]
    ldr x23, [x1, #10680]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10208]
    ldr x23, [x1, #10384]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5888]
    ldr x23, [x1, #6064]
    ldr q26, [x3, #6112]
    ldr x24, [x1, #6360]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1152]
    str x5, [x0, #2880]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11872]
    ldr x7, [x1, #12120]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10560]
    ldr x7, [x1, #10744]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #10928]
    ldr x7, [x1, #11104]
    ldr q16, [x3, #11152]
    ldr x13, [x1, #11400]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6240]
    ldr x13, [x1, #6424]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1280]
    str x5, [x0, #2944]
    ldr q0, [x1, #12240]
    ldr x5, [x1, #12480]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12000]
    ldr x11, [x1, #12184]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11280]
    ldr x11, [x1, #11464]
    ldr q19, [x1, #11520]
    ldr x16, [x1, #11760]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1408]
    str x5, [x0, #3008]
    ldr q0, [x1, #11648]
    ldr x5, [x1, #11824]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12592]
    ldr x15, [x1, #12840]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12368]
    ldr x15, [x1, #12544]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1536]
    str x7, [x0, #3072]
    ldr q2, [x3, #12720]
    ldr x7, [x1, #12904]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1664]
    str x7, [x0, #3136]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1792]
    str x5, [x0, #3200]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #1920]
    str x5, [x0, #3264]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2048]
    str x5, [x0, #3328]
    ldr q0, [x3, #560]
    ldr x5, [x1, #704]
    ldr q1, [x1, #80]
    ldr x6, [x1, #280]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #208]
    ldr x6, [x1, #344]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1088]
    ldr x8, [x1, #1328]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #144]
    str x7, [x0, #2376]
    ldr q2, [x1, #928]
    ldr x7, [x1, #1064]
    ldr q4, [x3, #432]
    ldr x9, [x1, #640]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1216]
    ldr x9, [x1, #1392]
    ldr q5, [x1, #1456]
    ldr x10, [x1, #1688]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #272]
    str x10, [x0, #2440]
    ldr q5, [x1, #6496]
    ldr x10, [x1, #6728]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2368]
    ldr x11, [x1, #2504]
    ldr q7, [x1, #800]
    ldr x12, [x1, #1000]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1584]
    ldr x13, [x1, #1752]
    ldr q17, [x3, #1808]
    ldr x14, [x1, #2048]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #400]
    str x12, [x0, #2504]
    ldr q7, [x3, #2720]
    ldr x12, [x1, #2864]
    ldr q17, [x1, #2240]
    ldr x14, [x1, #2440]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6624]
    ldr x14, [x1, #6792]
    ldr q18, [x3, #6848]
    ldr x15, [x1, #7088]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7568]
    ldr x15, [x1, #7808]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #1936]
    ldr x16, [x1, #2112]
    ldr q20, [x3, #3248]
    ldr x17, [x1, #3488]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #528]
    str x15, [x0, #2568]
    ldr q18, [x1, #3088]
    ldr x15, [x1, #3224]
    ldr q20, [x3, #2592]
    ldr x17, [x1, #2800]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #7936]
    ldr x17, [x1, #8168]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7696]
    ldr x17, [x1, #7872]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #6976]
    ldr x17, [x1, #7152]
    ldr q21, [x1, #7216]
    ldr x19, [x1, #7448]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3376]
    ldr x19, [x1, #3552]
    ldr q22, [x1, #3616]
    ldr x20, [x1, #3848]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #656]
    str x10, [x0, #2632]
    ldr q5, [x1, #4528]
    ldr x10, [x1, #4664]
    ldr q22, [x1, #2960]
    ldr x20, [x1, #3160]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7344]
    ldr x20, [x1, #7512]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8656]
    ldr x20, [x1, #8888]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8288]
    ldr x20, [x1, #8528]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8064]
    ldr x21, [x1, #8232]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3744]
    ldr x20, [x1, #3912]
    ldr q23, [x3, #3968]
    ldr x21, [x1, #4208]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #784]
    str x14, [x0, #2696]
    ldr q17, [x3, #4880]
    ldr x14, [x1, #5024]
    ldr q23, [x1, #4400]
    ldr x21, [x1, #4600]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9728]
    ldr x21, [x1, #9968]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8416]
    ldr x21, [x1, #8592]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4096]
    ldr x21, [x1, #4272]
    ldr q24, [x3, #5408]
    ldr x22, [x1, #5648]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8784]
    ldr x22, [x1, #8952]
    ldr q25, [x3, #9008]
    ldr x23, [x1, #9248]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #912]
    str x8, [x0, #2760]
    ldr q3, [x1, #5248]
    ldr x8, [x1, #5384]
    ldr q20, [x3, #4752]
    ldr x17, [x1, #4960]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10096]
    ldr x17, [x1, #10328]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9856]
    ldr x17, [x1, #10032]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5536]
    ldr x17, [x1, #5712]
    ldr q25, [x1, #5776]
    ldr x23, [x1, #6008]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9136]
    ldr x23, [x1, #9312]
    ldr q26, [x1, #9376]
    ldr x24, [x1, #9608]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1040]
    str x6, [x0, #2824]
    ldr q1, [x1, #5120]
    ldr x6, [x1, #5320]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9504]
    ldr x14, [x1, #9672]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10816]
    ldr x14, [x1, #11048]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10448]
    ldr x23, [x1, #10688]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10224]
    ldr x23, [x1, #10392]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5904]
    ldr x23, [x1, #6072]
    ldr q26, [x3, #6128]
    ldr x24, [x1, #6368]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1168]
    str x5, [x0, #2888]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11888]
    ldr x7, [x1, #12128]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10576]
    ldr x7, [x1, #10752]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #10944]
    ldr x7, [x1, #11112]
    ldr q16, [x3, #11168]
    ldr x13, [x1, #11408]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6256]
    ldr x13, [x1, #6432]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1296]
    str x5, [x0, #2952]
    ldr q0, [x1, #12256]
    ldr x5, [x1, #12488]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12016]
    ldr x11, [x1, #12192]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11296]
    ldr x11, [x1, #11472]
    ldr q19, [x1, #11536]
    ldr x16, [x1, #11768]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1424]
    str x5, [x0, #3016]
    ldr q0, [x1, #11664]
    ldr x5, [x1, #11832]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12608]
    ldr x15, [x1, #12848]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12384]
    ldr x15, [x1, #12552]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1552]
    str x7, [x0, #3080]
    ldr q2, [x3, #12736]
    ldr x7, [x1, #12912]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1680]
    str x7, [x0, #3144]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1808]
    str x5, [x0, #3208]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #1936]
    str x5, [x0, #3272]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2064]
    str x5, [x0, #3336]
    ldr q0, [x3, #544]
    ldr x5, [x1, #696]
    ldr q1, [x1, #64]
    ldr x6, [x1, #272]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #192]
    ldr x6, [x1, #336]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1104]
    ldr x8, [x1, #1336]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #160]
    str x7, [x0, #2384]
    ldr q2, [x1, #912]
    ldr x7, [x1, #1056]
    ldr q4, [x3, #416]
    ldr x9, [x1, #632]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1232]
    ldr x9, [x1, #1400]
    ldr q5, [x1, #1472]
    ldr x10, [x1, #1696]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #288]
    str x10, [x0, #2448]
    ldr q5, [x1, #6512]
    ldr x10, [x1, #6736]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2352]
    ldr x11, [x1, #2496]
    ldr q7, [x1, #784]
    ldr x12, [x1, #992]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1600]
    ldr x13, [x1, #1760]
    ldr q17, [x3, #1824]
    ldr x14, [x1, #2056]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #416]
    str x12, [x0, #2512]
    ldr q7, [x3, #2704]
    ldr x12, [x1, #2856]
    ldr q17, [x1, #2224]
    ldr x14, [x1, #2432]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6640]
    ldr x14, [x1, #6800]
    ldr q18, [x3, #6864]
    ldr x15, [x1, #7096]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7584]
    ldr x15, [x1, #7816]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #1952]
    ldr x16, [x1, #2120]
    ldr q20, [x3, #3264]
    ldr x17, [x1, #3496]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #544]
    str x15, [x0, #2576]
    ldr q18, [x1, #3072]
    ldr x15, [x1, #3216]
    ldr q20, [x3, #2576]
    ldr x17, [x1, #2792]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #7952]
    ldr x17, [x1, #8176]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7712]
    ldr x17, [x1, #7880]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #6992]
    ldr x17, [x1, #7160]
    ldr q21, [x1, #7232]
    ldr x19, [x1, #7456]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3392]
    ldr x19, [x1, #3560]
    ldr q22, [x1, #3632]
    ldr x20, [x1, #3856]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #672]
    str x10, [x0, #2640]
    ldr q5, [x1, #4512]
    ldr x10, [x1, #4656]
    ldr q22, [x1, #2944]
    ldr x20, [x1, #3152]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7360]
    ldr x20, [x1, #7520]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8672]
    ldr x20, [x1, #8896]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8304]
    ldr x20, [x1, #8536]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8080]
    ldr x21, [x1, #8240]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3760]
    ldr x20, [x1, #3920]
    ldr q23, [x3, #3984]
    ldr x21, [x1, #4216]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #800]
    str x14, [x0, #2704]
    ldr q17, [x3, #4864]
    ldr x14, [x1, #5016]
    ldr q23, [x1, #4384]
    ldr x21, [x1, #4592]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9744]
    ldr x21, [x1, #9976]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8432]
    ldr x21, [x1, #8600]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4112]
    ldr x21, [x1, #4280]
    ldr q24, [x3, #5424]
    ldr x22, [x1, #5656]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8800]
    ldr x22, [x1, #8960]
    ldr q25, [x3, #9024]
    ldr x23, [x1, #9256]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #928]
    str x8, [x0, #2768]
    ldr q3, [x1, #5232]
    ldr x8, [x1, #5376]
    ldr q20, [x3, #4736]
    ldr x17, [x1, #4952]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10112]
    ldr x17, [x1, #10336]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9872]
    ldr x17, [x1, #10040]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5552]
    ldr x17, [x1, #5720]
    ldr q25, [x1, #5792]
    ldr x23, [x1, #6016]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9152]
    ldr x23, [x1, #9320]
    ldr q26, [x1, #9392]
    ldr x24, [x1, #9616]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1056]
    str x6, [x0, #2832]
    ldr q1, [x1, #5104]
    ldr x6, [x1, #5312]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9520]
    ldr x14, [x1, #9680]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10832]
    ldr x14, [x1, #11056]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10464]
    ldr x23, [x1, #10696]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10240]
    ldr x23, [x1, #10400]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5920]
    ldr x23, [x1, #6080]
    ldr q26, [x3, #6144]
    ldr x24, [x1, #6376]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1184]
    str x5, [x0, #2896]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11904]
    ldr x7, [x1, #12136]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10592]
    ldr x7, [x1, #10760]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #10960]
    ldr x7, [x1, #11120]
    ldr q16, [x3, #11184]
    ldr x13, [x1, #11416]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6272]
    ldr x13, [x1, #6440]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1312]
    str x5, [x0, #2960]
    ldr q0, [x1, #12272]
    ldr x5, [x1, #12496]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12032]
    ldr x11, [x1, #12200]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11312]
    ldr x11, [x1, #11480]
    ldr q19, [x1, #11552]
    ldr x16, [x1, #11776]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1440]
    str x5, [x0, #3024]
    ldr q0, [x1, #11680]
    ldr x5, [x1, #11840]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12624]
    ldr x15, [x1, #12856]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12400]
    ldr x15, [x1, #12560]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1568]
    str x7, [x0, #3088]
    ldr q2, [x3, #12752]
    ldr x7, [x1, #12920]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1696]
    str x7, [x0, #3152]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1824]
    str x5, [x0, #3216]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #1952]
    str x5, [x0, #3280]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2080]
    str x5, [x0, #3344]
    ldr q0, [x3, #528]
    ldr x5, [x1, #688]
    ldr q1, [x1, #48]
    ldr x6, [x1, #264]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #176]
    ldr x6, [x1, #328]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1120]
    ldr x8, [x1, #1344]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #176]
    str x7, [x0, #2392]
    ldr q2, [x1, #896]
    ldr x7, [x1, #1048]
    ldr q4, [x3, #400]
    ldr x9, [x1, #624]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1248]
    ldr x9, [x1, #1408]
    ldr q5, [x1, #1488]
    ldr x10, [x1, #1704]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #304]
    str x10, [x0, #2456]
    ldr q5, [x1, #6528]
    ldr x10, [x1, #6744]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2336]
    ldr x11, [x1, #2488]
    ldr q7, [x1, #768]
    ldr x12, [x1, #984]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1616]
    ldr x13, [x1, #1768]
    ldr q17, [x3, #1840]
    ldr x14, [x1, #2064]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #432]
    str x12, [x0, #2520]
    ldr q7, [x3, #2688]
    ldr x12, [x1, #2848]
    ldr q17, [x1, #2208]
    ldr x14, [x1, #2424]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6656]
    ldr x14, [x1, #6808]
    ldr q18, [x3, #6880]
    ldr x15, [x1, #7104]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7600]
    ldr x15, [x1, #7824]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #1968]
    ldr x16, [x1, #2128]
    ldr q20, [x3, #3280]
    ldr x17, [x1, #3504]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #560]
    str x15, [x0, #2584]
    ldr q18, [x1, #3056]
    ldr x15, [x1, #3208]
    ldr q20, [x3, #2560]
    ldr x17, [x1, #2784]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #7968]
    ldr x17, [x1, #8184]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7728]
    ldr x17, [x1, #7888]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7008]
    ldr x17, [x1, #7168]
    ldr q21, [x1, #7248]
    ldr x19, [x1, #7464]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3408]
    ldr x19, [x1, #3568]
    ldr q22, [x1, #3648]
    ldr x20, [x1, #3864]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #688]
    str x10, [x0, #2648]
    ldr q5, [x1, #4496]
    ldr x10, [x1, #4648]
    ldr q22, [x1, #2928]
    ldr x20, [x1, #3144]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7376]
    ldr x20, [x1, #7528]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8688]
    ldr x20, [x1, #8904]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8320]
    ldr x20, [x1, #8544]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8096]
    ldr x21, [x1, #8248]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3776]
    ldr x20, [x1, #3928]
    ldr q23, [x3, #4000]
    ldr x21, [x1, #4224]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #816]
    str x14, [x0, #2712]
    ldr q17, [x3, #4848]
    ldr x14, [x1, #5008]
    ldr q23, [x1, #4368]
    ldr x21, [x1, #4584]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9760]
    ldr x21, [x1, #9984]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8448]
    ldr x21, [x1, #8608]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4128]
    ldr x21, [x1, #4288]
    ldr q24, [x3, #5440]
    ldr x22, [x1, #5664]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8816]
    ldr x22, [x1, #8968]
    ldr q25, [x3, #9040]
    ldr x23, [x1, #9264]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #944]
    str x8, [x0, #2776]
    ldr q3, [x1, #5216]
    ldr x8, [x1, #5368]
    ldr q20, [x3, #4720]
    ldr x17, [x1, #4944]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10128]
    ldr x17, [x1, #10344]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9888]
    ldr x17, [x1, #10048]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5568]
    ldr x17, [x1, #5728]
    ldr q25, [x1, #5808]
    ldr x23, [x1, #6024]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9168]
    ldr x23, [x1, #9328]
    ldr q26, [x1, #9408]
    ldr x24, [x1, #9624]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1072]
    str x6, [x0, #2840]
    ldr q1, [x1, #5088]
    ldr x6, [x1, #5304]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9536]
    ldr x14, [x1, #9688]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10848]
    ldr x14, [x1, #11064]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10480]
    ldr x23, [x1, #10704]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10256]
    ldr x23, [x1, #10408]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5936]
    ldr x23, [x1, #6088]
    ldr q26, [x3, #6160]
    ldr x24, [x1, #6384]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1200]
    str x5, [x0, #2904]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11920]
    ldr x7, [x1, #12144]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10608]
    ldr x7, [x1, #10768]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #10976]
    ldr x7, [x1, #11128]
    ldr q16, [x3, #11200]
    ldr x13, [x1, #11424]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6288]
    ldr x13, [x1, #6448]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1328]
    str x5, [x0, #2968]
    ldr q0, [x1, #12288]
    ldr x5, [x1, #12504]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12048]
    ldr x11, [x1, #12208]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11328]
    ldr x11, [x1, #11488]
    ldr q19, [x1, #11568]
    ldr x16, [x1, #11784]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1456]
    str x5, [x0, #3032]
    ldr q0, [x1, #11696]
    ldr x5, [x1, #11848]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12640]
    ldr x15, [x1, #12864]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12416]
    ldr x15, [x1, #12568]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1584]
    str x7, [x0, #3096]
    ldr q2, [x3, #12768]
    ldr x7, [x1, #12928]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1712]
    str x7, [x0, #3160]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1840]
    str x5, [x0, #3224]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #1968]
    str x5, [x0, #3288]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2096]
    str x5, [x0, #3352]
    ldr q0, [x3, #512]
    ldr x5, [x1, #680]
    ldr q1, [x1, #32]
    ldr x6, [x1, #256]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #160]
    ldr x6, [x1, #320]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1136]
    ldr x8, [x1, #1352]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #192]
    str x7, [x0, #2400]
    ldr q2, [x1, #880]
    ldr x7, [x1, #1040]
    ldr q4, [x3, #384]
    ldr x9, [x1, #616]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1264]
    ldr x9, [x1, #1416]
    ldr q5, [x1, #1504]
    ldr x10, [x1, #1712]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #320]
    str x10, [x0, #2464]
    ldr q5, [x1, #6544]
    ldr x10, [x1, #6752]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2320]
    ldr x11, [x1, #2480]
    ldr q7, [x1, #752]
    ldr x12, [x1, #976]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1632]
    ldr x13, [x1, #1776]
    ldr q17, [x3, #1856]
    ldr x14, [x1, #2072]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #448]
    str x12, [x0, #2528]
    ldr q7, [x3, #2672]
    ldr x12, [x1, #2840]
    ldr q17, [x1, #2192]
    ldr x14, [x1, #2416]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6672]
    ldr x14, [x1, #6816]
    ldr q18, [x3, #6896]
    ldr x15, [x1, #7112]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7616]
    ldr x15, [x1, #7832]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #1984]
    ldr x16, [x1, #2136]
    ldr q20, [x3, #3296]
    ldr x17, [x1, #3512]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #576]
    str x15, [x0, #2592]
    ldr q18, [x1, #3040]
    ldr x15, [x1, #3200]
    ldr q20, [x3, #2544]
    ldr x17, [x1, #2776]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #7984]
    ldr x17, [x1, #8192]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7744]
    ldr x17, [x1, #7896]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7024]
    ldr x17, [x1, #7176]
    ldr q21, [x1, #7264]
    ldr x19, [x1, #7472]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3424]
    ldr x19, [x1, #3576]
    ldr q22, [x1, #3664]
    ldr x20, [x1, #3872]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #704]
    str x10, [x0, #2656]
    ldr q5, [x1, #4480]
    ldr x10, [x1, #4640]
    ldr q22, [x1, #2912]
    ldr x20, [x1, #3136]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7392]
    ldr x20, [x1, #7536]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8704]
    ldr x20, [x1, #8912]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8336]
    ldr x20, [x1, #8552]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8112]
    ldr x21, [x1, #8256]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3792]
    ldr x20, [x1, #3936]
    ldr q23, [x3, #4016]
    ldr x21, [x1, #4232]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #832]
    str x14, [x0, #2720]
    ldr q17, [x3, #4832]
    ldr x14, [x1, #5000]
    ldr q23, [x1, #4352]
    ldr x21, [x1, #4576]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9776]
    ldr x21, [x1, #9992]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8464]
    ldr x21, [x1, #8616]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4144]
    ldr x21, [x1, #4296]
    ldr q24, [x3, #5456]
    ldr x22, [x1, #5672]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8832]
    ldr x22, [x1, #8976]
    ldr q25, [x3, #9056]
    ldr x23, [x1, #9272]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #960]
    str x8, [x0, #2784]
    ldr q3, [x1, #5200]
    ldr x8, [x1, #5360]
    ldr q20, [x3, #4704]
    ldr x17, [x1, #4936]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10144]
    ldr x17, [x1, #10352]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9904]
    ldr x17, [x1, #10056]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5584]
    ldr x17, [x1, #5736]
    ldr q25, [x1, #5824]
    ldr x23, [x1, #6032]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9184]
    ldr x23, [x1, #9336]
    ldr q26, [x1, #9424]
    ldr x24, [x1, #9632]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1088]
    str x6, [x0, #2848]
    ldr q1, [x1, #5072]
    ldr x6, [x1, #5296]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9552]
    ldr x14, [x1, #9696]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10864]
    ldr x14, [x1, #11072]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10496]
    ldr x23, [x1, #10712]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10272]
    ldr x23, [x1, #10416]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5952]
    ldr x23, [x1, #6096]
    ldr q26, [x3, #6176]
    ldr x24, [x1, #6392]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1216]
    str x5, [x0, #2912]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11936]
    ldr x7, [x1, #12152]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10624]
    ldr x7, [x1, #10776]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #10992]
    ldr x7, [x1, #11136]
    ldr q16, [x3, #11216]
    ldr x13, [x1, #11432]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6304]
    ldr x13, [x1, #6456]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1344]
    str x5, [x0, #2976]
    ldr q0, [x1, #12304]
    ldr x5, [x1, #12512]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12064]
    ldr x11, [x1, #12216]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11344]
    ldr x11, [x1, #11496]
    ldr q19, [x1, #11584]
    ldr x16, [x1, #11792]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1472]
    str x5, [x0, #3040]
    ldr q0, [x1, #11712]
    ldr x5, [x1, #11856]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12656]
    ldr x15, [x1, #12872]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12432]
    ldr x15, [x1, #12576]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1600]
    str x7, [x0, #3104]
    ldr q2, [x3, #12784]
    ldr x7, [x1, #12936]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1728]
    str x7, [x0, #3168]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1856]
    str x5, [x0, #3232]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #1984]
    str x5, [x0, #3296]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2112]
    str x5, [x0, #3360]
    ldr q0, [x3, #496]
    ldr x5, [x1, #672]
    ldr q1, [x1, #16]
    ldr x6, [x1, #248]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #144]
    ldr x6, [x1, #312]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1152]
    ldr x8, [x1, #1360]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #208]
    str x7, [x0, #2408]
    ldr q2, [x1, #864]
    ldr x7, [x1, #1032]
    ldr q4, [x3, #368]
    ldr x9, [x1, #608]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1280]
    ldr x9, [x1, #1424]
    ldr q5, [x1, #1520]
    ldr x10, [x1, #1720]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #336]
    str x10, [x0, #2472]
    ldr q5, [x1, #6560]
    ldr x10, [x1, #6760]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2304]
    ldr x11, [x1, #2472]
    ldr q7, [x1, #736]
    ldr x12, [x1, #968]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1648]
    ldr x13, [x1, #1784]
    ldr q17, [x3, #1872]
    ldr x14, [x1, #2080]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #464]
    str x12, [x0, #2536]
    ldr q7, [x3, #2656]
    ldr x12, [x1, #2832]
    ldr q17, [x1, #2176]
    ldr x14, [x1, #2408]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6688]
    ldr x14, [x1, #6824]
    ldr q18, [x3, #6912]
    ldr x15, [x1, #7120]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7632]
    ldr x15, [x1, #7840]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #2000]
    ldr x16, [x1, #2144]
    ldr q20, [x3, #3312]
    ldr x17, [x1, #3520]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #592]
    str x15, [x0, #2600]
    ldr q18, [x1, #3024]
    ldr x15, [x1, #3192]
    ldr q20, [x3, #2528]
    ldr x17, [x1, #2768]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #8000]
    ldr x17, [x1, #8200]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7760]
    ldr x17, [x1, #7904]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7040]
    ldr x17, [x1, #7184]
    ldr q21, [x1, #7280]
    ldr x19, [x1, #7480]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3440]
    ldr x19, [x1, #3584]
    ldr q22, [x1, #3680]
    ldr x20, [x1, #3880]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #720]
    str x10, [x0, #2664]
    ldr q5, [x1, #4464]
    ldr x10, [x1, #4632]
    ldr q22, [x1, #2896]
    ldr x20, [x1, #3128]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7408]
    ldr x20, [x1, #7544]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8720]
    ldr x20, [x1, #8920]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8352]
    ldr x20, [x1, #8560]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8128]
    ldr x21, [x1, #8264]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3808]
    ldr x20, [x1, #3944]
    ldr q23, [x3, #4032]
    ldr x21, [x1, #4240]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #848]
    str x14, [x0, #2728]
    ldr q17, [x3, #4816]
    ldr x14, [x1, #4992]
    ldr q23, [x1, #4336]
    ldr x21, [x1, #4568]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9792]
    ldr x21, [x1, #10000]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8480]
    ldr x21, [x1, #8624]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4160]
    ldr x21, [x1, #4304]
    ldr q24, [x3, #5472]
    ldr x22, [x1, #5680]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8848]
    ldr x22, [x1, #8984]
    ldr q25, [x3, #9072]
    ldr x23, [x1, #9280]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #976]
    str x8, [x0, #2792]
    ldr q3, [x1, #5184]
    ldr x8, [x1, #5352]
    ldr q20, [x3, #4688]
    ldr x17, [x1, #4928]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10160]
    ldr x17, [x1, #10360]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9920]
    ldr x17, [x1, #10064]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5600]
    ldr x17, [x1, #5744]
    ldr q25, [x1, #5840]
    ldr x23, [x1, #6040]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9200]
    ldr x23, [x1, #9344]
    ldr q26, [x1, #9440]
    ldr x24, [x1, #9640]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1104]
    str x6, [x0, #2856]
    ldr q1, [x1, #5056]
    ldr x6, [x1, #5288]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9568]
    ldr x14, [x1, #9704]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10880]
    ldr x14, [x1, #11080]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10512]
    ldr x23, [x1, #10720]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10288]
    ldr x23, [x1, #10424]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5968]
    ldr x23, [x1, #6104]
    ldr q26, [x3, #6192]
    ldr x24, [x1, #6400]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1232]
    str x5, [x0, #2920]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11952]
    ldr x7, [x1, #12160]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10640]
    ldr x7, [x1, #10784]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #11008]
    ldr x7, [x1, #11144]
    ldr q16, [x3, #11232]
    ldr x13, [x1, #11440]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6320]
    ldr x13, [x1, #6464]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1360]
    str x5, [x0, #2984]
    ldr q0, [x1, #12320]
    ldr x5, [x1, #12520]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12080]
    ldr x11, [x1, #12224]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11360]
    ldr x11, [x1, #11504]
    ldr q19, [x1, #11600]
    ldr x16, [x1, #11800]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1488]
    str x5, [x0, #3048]
    ldr q0, [x1, #11728]
    ldr x5, [x1, #11864]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12672]
    ldr x15, [x1, #12880]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12448]
    ldr x15, [x1, #12584]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1616]
    str x7, [x0, #3112]
    ldr q2, [x3, #12800]
    ldr x7, [x1, #12944]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1744]
    str x7, [x0, #3176]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1872]
    str x5, [x0, #3240]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #2000]
    str x5, [x0, #3304]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2128]
    str x5, [x0, #3368]
    ldr q0, [x3, #480]
    ldr x5, [x1, #664]
    ldr q1, [x1, #0]
    ldr x6, [x1, #240]
    add v0.2d, v0.2d, v1.2d
    add x5, x5, x6
    ldr q1, [x1, #128]
    ldr x6, [x1, #304]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1168]
    ldr x8, [x1, #1368]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #224]
    str x7, [x0, #2416]
    ldr q2, [x1, #848]
    ldr x7, [x1, #1024]
    ldr q4, [x3, #352]
    ldr x9, [x1, #600]
    add v2.2d, v2.2d, v4.2d
    add x7, x7, x9
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x3, #1296]
    ldr x9, [x1, #1432]
    ldr q5, [x1, #1536]
    ldr x10, [x1, #1728]
    add v4.2d, v4.2d, v5.2d
    add x9, x9, x10
    sub v5.2d, v1.2d, v4.2d
    sub x10, x6, x9
    str q5, [x0, #352]
    str x10, [x0, #2480]
    ldr q5, [x1, #6576]
    ldr x10, [x1, #6768]
    sub v5.2d, v1.2d, v5.2d
    sub x10, x6, x10
    ldr q6, [x1, #2288]
    ldr x11, [x1, #2464]
    ldr q7, [x1, #720]
    ldr x12, [x1, #960]
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v7.2d, v5.2d, v6.2d
    add x12, x10, x11
    ldr q16, [x1, #1664]
    ldr x13, [x1, #1792]
    ldr q17, [x3, #1888]
    ldr x14, [x1, #2088]
    add v16.2d, v16.2d, v17.2d
    add x13, x13, x14
    sub v7.2d, v7.2d, v16.2d
    sub x12, x12, x13
    str q7, [x0, #480]
    str x12, [x0, #2544]
    ldr q7, [x3, #2640]
    ldr x12, [x1, #2824]
    ldr q17, [x1, #2160]
    ldr x14, [x1, #2400]
    add v7.2d, v7.2d, v17.2d
    add x12, x12, x14
    add v6.2d, v6.2d, v7.2d
    add x11, x11, x12
    add v5.2d, v5.2d, v6.2d
    add x10, x10, x11
    ldr q17, [x1, #6704]
    ldr x14, [x1, #6832]
    ldr q18, [x3, #6928]
    ldr x15, [x1, #7128]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x15
    sub v5.2d, v5.2d, v17.2d
    sub x10, x10, x14
    ldr q18, [x3, #7648]
    ldr x15, [x1, #7848]
    add v18.2d, v5.2d, v18.2d
    add x15, x10, x15
    ldr q19, [x3, #2016]
    ldr x16, [x1, #2152]
    ldr q20, [x3, #3328]
    ldr x17, [x1, #3528]
    add v19.2d, v19.2d, v20.2d
    add x16, x16, x17
    add v3.2d, v3.2d, v19.2d
    add x8, x8, x16
    sub v18.2d, v18.2d, v3.2d
    sub x15, x15, x8
    str q18, [x0, #608]
    str x15, [x0, #2608]
    ldr q18, [x1, #3008]
    ldr x15, [x1, #3184]
    ldr q20, [x3, #2512]
    ldr x17, [x1, #2760]
    add v18.2d, v18.2d, v20.2d
    add x15, x15, x17
    add v5.2d, v5.2d, v18.2d
    add x10, x10, x15
    ldr q20, [x1, #8016]
    ldr x17, [x1, #8208]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7776]
    ldr x17, [x1, #7912]
    add v5.2d, v5.2d, v20.2d
    add x10, x10, x17
    ldr q20, [x3, #7056]
    ldr x17, [x1, #7192]
    ldr q21, [x1, #7296]
    ldr x19, [x1, #7488]
    add v20.2d, v20.2d, v21.2d
    add x17, x17, x19
    sub v5.2d, v5.2d, v20.2d
    sub x10, x10, x17
    ldr q21, [x3, #3456]
    ldr x19, [x1, #3592]
    ldr q22, [x1, #3696]
    ldr x20, [x1, #3888]
    add v21.2d, v21.2d, v22.2d
    add x19, x19, x20
    add v4.2d, v4.2d, v21.2d
    add x9, x9, x19
    sub v5.2d, v5.2d, v4.2d
    sub x10, x10, x9
    str q5, [x0, #736]
    str x10, [x0, #2672]
    ldr q5, [x1, #4448]
    ldr x10, [x1, #4624]
    ldr q22, [x1, #2880]
    ldr x20, [x1, #3120]
    add v5.2d, v5.2d, v22.2d
    add x10, x10, x20
    add v18.2d, v18.2d, v5.2d
    add x15, x15, x10
    add v6.2d, v18.2d, v6.2d
    add x11, x15, x11
    add v1.2d, v6.2d, v1.2d
    add x6, x11, x6
    ldr q22, [x1, #7424]
    ldr x20, [x1, #7552]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    ldr q22, [x1, #8736]
    ldr x20, [x1, #8928]
    sub v1.2d, v1.2d, v22.2d
    sub x6, x6, x20
    sub v20.2d, v1.2d, v20.2d
    sub x17, x6, x17
    ldr q22, [x3, #8368]
    ldr x20, [x1, #8568]
    add v22.2d, v20.2d, v22.2d
    add x20, x17, x20
    ldr q23, [x1, #8144]
    ldr x21, [x1, #8272]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    sub v17.2d, v22.2d, v17.2d
    sub x14, x20, x14
    ldr q22, [x1, #3824]
    ldr x20, [x1, #3952]
    ldr q23, [x3, #4048]
    ldr x21, [x1, #4248]
    add v22.2d, v22.2d, v23.2d
    add x20, x20, x21
    add v16.2d, v16.2d, v22.2d
    add x13, x13, x20
    sub v17.2d, v17.2d, v16.2d
    sub x14, x14, x13
    str q17, [x0, #864]
    str x14, [x0, #2736]
    ldr q17, [x3, #4800]
    ldr x14, [x1, #4984]
    ldr q23, [x1, #4320]
    ldr x21, [x1, #4560]
    add v17.2d, v17.2d, v23.2d
    add x14, x14, x21
    add v20.2d, v20.2d, v17.2d
    add x17, x17, x14
    ldr q23, [x3, #9808]
    ldr x21, [x1, #10008]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #8496]
    ldr x21, [x1, #8632]
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x21
    ldr q23, [x3, #4176]
    ldr x21, [x1, #4312]
    ldr q24, [x3, #5488]
    ldr x22, [x1, #5688]
    add v23.2d, v23.2d, v24.2d
    add x21, x21, x22
    sub v20.2d, v20.2d, v23.2d
    sub x17, x17, x21
    ldr q24, [x1, #8864]
    ldr x22, [x1, #8992]
    ldr q25, [x3, #9088]
    ldr x23, [x1, #9288]
    add v24.2d, v24.2d, v25.2d
    add x22, x22, x23
    sub v20.2d, v20.2d, v24.2d
    sub x17, x17, x22
    sub v3.2d, v20.2d, v3.2d
    sub x8, x17, x8
    str q3, [x0, #992]
    str x8, [x0, #2800]
    ldr q3, [x1, #5168]
    ldr x8, [x1, #5344]
    ldr q20, [x3, #4672]
    ldr x17, [x1, #4920]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    add v17.2d, v17.2d, v3.2d
    add x14, x14, x8
    add v1.2d, v1.2d, v17.2d
    add x6, x6, x14
    ldr q20, [x1, #10176]
    ldr x17, [x1, #10368]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #9936]
    ldr x17, [x1, #10072]
    add v1.2d, v1.2d, v20.2d
    add x6, x6, x17
    ldr q20, [x3, #5616]
    ldr x17, [x1, #5752]
    ldr q25, [x1, #5856]
    ldr x23, [x1, #6048]
    add v20.2d, v20.2d, v25.2d
    add x17, x17, x23
    sub v1.2d, v1.2d, v20.2d
    sub x6, x6, x17
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    ldr q25, [x3, #9216]
    ldr x23, [x1, #9352]
    ldr q26, [x1, #9456]
    ldr x24, [x1, #9648]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v1.2d, v1.2d, v25.2d
    sub x6, x6, x23
    sub v1.2d, v1.2d, v4.2d
    sub x6, x6, x9
    str q1, [x0, #1120]
    str x6, [x0, #2864]
    ldr q1, [x1, #5040]
    ldr x6, [x1, #5280]
    add v4.2d, v17.2d, v1.2d
    add x9, x14, x6
    add v6.2d, v6.2d, v4.2d
    add x11, x11, x9
    ldr q17, [x1, #9584]
    ldr x14, [x1, #9712]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    ldr q17, [x1, #10896]
    ldr x14, [x1, #11088]
    sub v6.2d, v6.2d, v17.2d
    sub x11, x11, x14
    sub v17.2d, v6.2d, v25.2d
    sub x14, x11, x23
    add v0.2d, v17.2d, v0.2d
    add x5, x14, x5
    ldr q25, [x3, #10528]
    ldr x23, [x1, #10728]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #10304]
    ldr x23, [x1, #10432]
    add v0.2d, v0.2d, v25.2d
    add x5, x5, x23
    ldr q25, [x1, #5984]
    ldr x23, [x1, #6112]
    ldr q26, [x3, #6208]
    ldr x24, [x1, #6408]
    add v25.2d, v25.2d, v26.2d
    add x23, x23, x24
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    sub v0.2d, v0.2d, v24.2d
    sub x5, x5, x22
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #1248]
    str x5, [x0, #2928]
    add v0.2d, v17.2d, v2.2d
    add x5, x14, x7
    ldr q2, [x3, #11968]
    ldr x7, [x1, #12168]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    ldr q2, [x3, #10656]
    ldr x7, [x1, #10792]
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    ldr q2, [x1, #11024]
    ldr x7, [x1, #11152]
    ldr q16, [x3, #11248]
    ldr x13, [x1, #11448]
    add v2.2d, v2.2d, v16.2d
    add x7, x7, x13
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q16, [x3, #6336]
    ldr x13, [x1, #6472]
    add v17.2d, v16.2d, v23.2d
    add x14, x13, x21
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1376]
    str x5, [x0, #2992]
    ldr q0, [x1, #12336]
    ldr x5, [x1, #12528]
    add v0.2d, v6.2d, v0.2d
    add x5, x11, x5
    ldr q6, [x3, #12096]
    ldr x11, [x1, #12232]
    add v0.2d, v0.2d, v6.2d
    add x5, x5, x11
    sub v0.2d, v0.2d, v21.2d
    sub x5, x5, x19
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v2.2d
    sub x5, x5, x7
    ldr q6, [x3, #11376]
    ldr x11, [x1, #11512]
    ldr q19, [x1, #11616]
    ldr x16, [x1, #11808]
    add v6.2d, v6.2d, v19.2d
    add x11, x11, x16
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    str q0, [x0, #1504]
    str x5, [x0, #3056]
    ldr q0, [x1, #11744]
    ldr x5, [x1, #11872]
    sub v0.2d, v4.2d, v0.2d
    sub x5, x9, x5
    add v18.2d, v0.2d, v18.2d
    add x15, x5, x15
    sub v6.2d, v18.2d, v6.2d
    sub x11, x15, x11
    add v7.2d, v6.2d, v7.2d
    add x12, x11, x12
    ldr q18, [x3, #12688]
    ldr x15, [x1, #12888]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    ldr q18, [x1, #12464]
    ldr x15, [x1, #12592]
    add v7.2d, v7.2d, v18.2d
    add x12, x12, x15
    sub v7.2d, v7.2d, v22.2d
    sub x12, x12, x20
    sub v7.2d, v7.2d, v25.2d
    sub x12, x12, x23
    sub v2.2d, v7.2d, v2.2d
    sub x7, x12, x7
    str q2, [x0, #1632]
    str x7, [x0, #3120]
    ldr q2, [x3, #12816]
    ldr x7, [x1, #12952]
    add v2.2d, v6.2d, v2.2d
    add x7, x11, x7
    sub v2.2d, v2.2d, v17.2d
    sub x7, x7, x14
    str q2, [x0, #1760]
    str x7, [x0, #3184]
    add v0.2d, v0.2d, v5.2d
    add x5, x5, x10
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    str q0, [x0, #1888]
    str x5, [x0, #3248]
    sub v0.2d, v4.2d, v25.2d
    sub x5, x9, x23
    str q0, [x0, #2016]
    str x5, [x0, #3312]
    add v0.2d, v3.2d, v1.2d
    add x5, x8, x6
    sub v0.2d, v0.2d, v16.2d
    sub x5, x5, x13
    str q0, [x0, #2144]
    str x5, [x0, #3376]
    ldr q0, [x3, #464]
    ldr x5, [x1, #656]
    ldr q1, [x1, #112]
    ldr x6, [x1, #296]
    add v2.2d, v0.2d, v1.2d
    add x7, x5, x6
    ldr q3, [x3, #1184]
    ldr x8, [x1, #1376]
    sub v2.2d, v2.2d, v3.2d
    sub x7, x7, x8
    str q2, [x0, #240]
    str x7, [x0, #2424]
    ldr q2, [x1, #832]
    ldr x7, [x1, #1016]
    add v0.2d, v2.2d, v0.2d
    add x5, x7, x5
    add v1.2d, v0.2d, v1.2d
    add x6, x5, x6
    ldr q4, [x1, #1552]
    ldr x9, [x1, #1736]
    sub v4.2d, v1.2d, v4.2d
    sub x9, x6, x9
    str q4, [x0, #368]
    str x9, [x0, #2488]
    ldr q5, [x1, #6592]
    ldr x10, [x1, #6776]
    sub v6.2d, v1.2d, v5.2d
    sub x11, x6, x10
    ldr q7, [x1, #2272]
    ldr x12, [x1, #2456]
    add v16.2d, v6.2d, v7.2d
    add x13, x11, x12
    ldr q17, [x3, #1904]
    ldr x14, [x1, #2096]
    sub v16.2d, v16.2d, v17.2d
    sub x13, x13, x14
    str q16, [x0, #496]
    str x13, [x0, #2552]
    ldr q16, [x3, #2624]
    ldr x13, [x1, #2816]
    add v7.2d, v16.2d, v7.2d
    add x12, x13, x12
    ldr q18, [x3, #6944]
    ldr x15, [x1, #7136]
    sub v19.2d, v7.2d, v18.2d
    sub x16, x12, x15
    add v6.2d, v19.2d, v6.2d
    add x11, x16, x11
    ldr q20, [x3, #7664]
    ldr x17, [x1, #7856]
    add v6.2d, v6.2d, v20.2d
    add x11, x11, x17
    ldr q20, [x3, #3344]
    ldr x17, [x1, #3536]
    add v3.2d, v3.2d, v20.2d
    add x8, x8, x17
    sub v6.2d, v6.2d, v3.2d
    sub x11, x11, x8
    str q6, [x0, #624]
    str x11, [x0, #2616]
    ldr q6, [x1, #3712]
    ldr x11, [x1, #3896]
    sub v4.2d, v4.2d, v6.2d
    sub x9, x9, x11
    add v19.2d, v19.2d, v4.2d
    add x16, x16, x9
    ldr q21, [x1, #8032]
    ldr x19, [x1, #8216]
    add v19.2d, v19.2d, v21.2d
    add x16, x16, x19
    ldr q21, [x1, #2992]
    ldr x19, [x1, #3176]
    add v19.2d, v19.2d, v21.2d
    add x16, x16, x19
    sub v5.2d, v19.2d, v5.2d
    sub x10, x16, x10
    ldr q19, [x1, #7312]
    ldr x16, [x1, #7496]
    sub v5.2d, v5.2d, v19.2d
    sub x10, x10, x16
    str q5, [x0, #752]
    str x10, [x0, #2680]
    ldr q5, [x1, #4432]
    ldr x10, [x1, #4616]
    add v21.2d, v5.2d, v21.2d
    add x19, x10, x19
    add v7.2d, v7.2d, v21.2d
    add x12, x12, x19
    add v1.2d, v7.2d, v1.2d
    add x6, x12, x6
    sub v1.2d, v1.2d, v19.2d
    sub x6, x6, x16
    ldr q19, [x1, #8752]
    ldr x16, [x1, #8936]
    sub v1.2d, v1.2d, v19.2d
    sub x6, x6, x16
    ldr q22, [x3, #8384]
    ldr x20, [x1, #8576]
    add v22.2d, v1.2d, v22.2d
    add x20, x6, x20
    sub v18.2d, v22.2d, v18.2d
    sub x15, x20, x15
    ldr q22, [x3, #4064]
    ldr x20, [x1, #4256]
    add v17.2d, v17.2d, v22.2d
    add x14, x14, x20
    sub v18.2d, v18.2d, v17.2d
    sub x15, x15, x14
    str q18, [x0, #880]
    str x15, [x0, #2744]
    ldr q18, [x3, #9824]
    ldr x15, [x1, #10016]
    add v1.2d, v1.2d, v18.2d
    add x6, x6, x15
    ldr q18, [x3, #4784]
    ldr x15, [x1, #4976]
    add v1.2d, v1.2d, v18.2d
    add x6, x6, x15
    ldr q23, [x3, #5504]
    ldr x21, [x1, #5696]
    sub v1.2d, v1.2d, v23.2d
    sub x6, x6, x21
    ldr q24, [x3, #9104]
    ldr x22, [x1, #9296]
    sub v1.2d, v1.2d, v24.2d
    sub x6, x6, x22
    sub v1.2d, v1.2d, v3.2d
    sub x6, x6, x8
    str q1, [x0, #1008]
    str x6, [x0, #2808]
    ldr q1, [x1, #5152]
    ldr x6, [x1, #5336]
    add v3.2d, v1.2d, v18.2d
    add x8, x6, x15
    add v7.2d, v7.2d, v3.2d
    add x12, x12, x8
    ldr q18, [x1, #9472]
    ldr x15, [x1, #9656]
    sub v18.2d, v7.2d, v18.2d
    sub x15, x12, x15
    sub v24.2d, v18.2d, v24.2d
    sub x22, x15, x22
    add v4.2d, v24.2d, v4.2d
    add x9, x22, x9
    ldr q25, [x1, #10192]
    ldr x23, [x1, #10376]
    add v4.2d, v4.2d, v25.2d
    add x9, x9, x23
    ldr q25, [x1, #5872]
    ldr x23, [x1, #6056]
    sub v4.2d, v4.2d, v25.2d
    sub x9, x9, x23
    sub v4.2d, v4.2d, v19.2d
    sub x9, x9, x16
    str q4, [x0, #1136]
    str x9, [x0, #2872]
    add v0.2d, v24.2d, v0.2d
    add x5, x22, x5
    ldr q4, [x3, #10544]
    ldr x9, [x1, #10736]
    add v0.2d, v0.2d, v4.2d
    add x5, x5, x9
    ldr q4, [x3, #6224]
    ldr x9, [x1, #6416]
    sub v0.2d, v0.2d, v4.2d
    sub x5, x5, x9
    ldr q19, [x1, #10912]
    ldr x16, [x1, #11096]
    sub v0.2d, v0.2d, v19.2d
    sub x5, x5, x16
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1264]
    str x5, [x0, #2936]
    ldr q0, [x3, #11984]
    ldr x5, [x1, #12176]
    add v0.2d, v18.2d, v0.2d
    add x5, x15, x5
    add v0.2d, v0.2d, v2.2d
    add x5, x5, x7
    sub v0.2d, v0.2d, v20.2d
    sub x5, x5, x17
    sub v0.2d, v0.2d, v23.2d
    sub x5, x5, x21
    ldr q2, [x3, #11264]
    ldr x7, [x1, #11456]
    add v17.2d, v19.2d, v2.2d
    add x14, x16, x7
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1392]
    str x5, [x0, #3000]
    ldr q0, [x1, #12352]
    ldr x5, [x1, #12536]
    add v0.2d, v7.2d, v0.2d
    add x5, x12, x5
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    ldr q6, [x1, #11632]
    ldr x11, [x1, #11816]
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    sub v0.2d, v0.2d, v17.2d
    sub x5, x5, x14
    str q0, [x0, #1520]
    str x5, [x0, #3064]
    add v0.2d, v21.2d, v3.2d
    add x5, x19, x8
    sub v0.2d, v0.2d, v6.2d
    sub x5, x5, x11
    ldr q6, [x3, #12704]
    ldr x11, [x1, #12896]
    add v6.2d, v0.2d, v6.2d
    add x11, x5, x11
    add v6.2d, v6.2d, v16.2d
    add x11, x11, x13
    sub v6.2d, v6.2d, v22.2d
    sub x11, x11, x20
    sub v6.2d, v6.2d, v4.2d
    sub x11, x11, x9
    sub v2.2d, v6.2d, v2.2d
    sub x7, x11, x7
    str q2, [x0, #1648]
    str x7, [x0, #3128]
    sub v0.2d, v0.2d, v23.2d
    sub x5, x5, x21
    str q0, [x0, #1776]
    str x5, [x0, #3192]
    add v0.2d, v3.2d, v5.2d
    add x5, x8, x10
    sub v0.2d, v0.2d, v25.2d
    sub x5, x5, x23
    str q0, [x0, #1904]
    str x5, [x0, #3256]
    sub v0.2d, v3.2d, v4.2d
    sub x5, x8, x9
    str q0, [x0, #2032]
    str x5, [x0, #3320]
    str q1, [x0, #2160]
    str x6, [x0, #3384]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret

.p2align 6
.Lhankel_carry:
    add x16, x1, #2304
    add x3, x2, #1, lsl #12
    add x3, x3, #944
    mov x4, #0
    mov x7, #0
    mov x9, #0
    mov x11, #0
    ldp x5, x6, [x2, #224]
    ldp x13, x8, [x2, #344]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x2, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x2, #192]
    ldp x15, x8, [x2, #328]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x2, #176]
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
    ubfx x17, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #50
    stp x4, x17, [x0, #0]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x17, x11, #21, #36
    ldp x5, x6, [x2, #160]
    ldp x13, x8, [x2, #312]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x2, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x2, #128]
    ldp x15, x8, [x2, #296]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x2, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x17, x17, x11, lsl #36
    stp x4, x17, [x0, #16]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x17, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #22
    stp x4, x17, [x0, #32]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x17, x11, #49, #8
        slothy_zone60_begin:
                                                          // Instructions:    95
                                                          // Expected cycles: 23
                                                          // Expected IPC:    4.13
                                                          //
                                                          // ----- cycle (expected) ------>
                                                          // 0                        25
                                                          // |------------------------|----
        ldp x8, x13, [x16, #64]                           // *.............................
        ldp x5, x6, [x1, #128]                            // *.............................
        sub x8, x8, x5                                    // *.............................
        add x5, x5, x7, lsl           #1                  // *.............................
        sub x8, x8, x6                                    // .*............................
        add x10, x8, x5, asr           #29                // .*............................
        ldp x8, x15, [x16, #80]                           // .*............................
        bfi x5, x10, #29, #28                             // .*............................
        and x5, x5, #0x1ffffffffffffff                    // ..*...........................
        add x12, x5, x9, asr           #28                // ..*...........................
        ldp x5, x7, [x1, #144]                            // ..*...........................
        add x11, x12, x11, asr           #57              // ..*...........................
        sub x13, x13, x5                                  // ...*..........................
        add x5, x5, x6, lsl           #1                  // ...*..........................
        orr x17, x17, x11, lsl           #8               // ...*..........................
        stp x4, x17, [x0, #48]                            // ...*..........................
        ubfx x4, x11, #56, #1                             // ....*.........................
        sub x13, x13, x7                                  // ....*.........................
        add x9, x13, x5, asr               #29            // ....*.........................
        bfi x5, x9, #29, #28                              // ....*.........................
        and x5, x5, #0x1ffffffffffffff                    // .....*........................
        add x13, x5, x10, asr                 #28         // .....*........................
        ldp x5, x6, [x1, #160]                            // .....*........................
        add x11, x13, x11, asr               #57          // .....*........................
        bfi x4, x11, #1, #57                              // ......*.......................
        sub x8, x8, x5                                    // ......*.......................
        add x5, x5, x7, lsl                 #1            // ......*.......................
        sub x8, x8, x6                                    // ......*.......................
        add x10, x8, x5, asr             #29              // .......*......................
        ldp x8, x13, [x16, #96]                           // .......*......................
        bfi x5, x10, #29, #28                             // .......*......................
        and x5, x5, #0x1ffffffffffffff                    // .......*......................
        add x14, x5, x9, asr             #28              // ........*.....................
        ldp x5, x7, [x1, #176]                            // ........*.....................
        add x11, x14, x11, asr           #57              // ........*.....................
        ubfx x17, x11, #6, #51                            // ........*.....................
        sub x15, x15, x5                                  // .........*....................
        add x5, x5, x6, lsl                 #1            // .........*....................
        sub x15, x15, x7                                  // .........*....................
        add x9, x15, x5, asr                 #29          // .........*....................
        bfi x5, x9, #29, #28                              // ..........*...................
        and x5, x5, #0x1ffffffffffffff                    // ..........*...................
        add x15, x5, x10, asr                 #28         // ..........*...................
        ldp x5, x6, [x1, #192]                            // ..........*...................
        orr x4, x4, x11, lsl               #58            // ...........*..................
        add x11, x15, x11, asr                 #57        // ...........*..................
        orr x17, x17, x11, lsl             #51            // ...........*..................
        sub x8, x8, x5                                    // ...........*..................
        add x5, x5, x7, lsl           #1                  // ............*.................
        stp x4, x17, [x0, #64]                            // ............*.................
        ubfx x4, x11, #13, #44                            // ............*.................
        sub x8, x8, x6                                    // ............*.................
        add x10, x8, x5, asr           #29                // .............*................
        bfi x5, x10, #29, #28                             // .............*................
        and x5, x5, #0x1ffffffffffffff                    // .............*................
        ldp x8, x15, [x16, #112]                          // .............*................
        add x12, x5, x9, asr                 #28          // ..............*...............
        ldp x5, x7, [x1, #208]                            // ..............*...............
        add x11, x12, x11, asr               #57          // ..............*...............
        orr x4, x4, x11, lsl             #44              // ..............*...............
        sub x13, x13, x5                                  // ...............*..............
        add x5, x5, x6, lsl                 #1            // ...............*..............
        sub x13, x13, x7                                  // ...............*..............
        add x9, x13, x5, asr               #29            // ...............*..............
        ubfx x17, x11, #20, #37                           // ................*.............
        bfi x5, x9, #29, #28                              // ................*.............
        and x5, x5, #0x1ffffffffffffff                    // ................*.............
        add x13, x5, x10, asr             #28             // ................*.............
        ldp x5, x6, [x1, #224]                            // .................*............
        add x11, x13, x11, asr           #57              // .................*............
        sub x8, x8, x5                                    // .................*............
        add x5, x5, x7, lsl           #1                  // .................*............
        sub x8, x8, x6                                    // ..................*...........
        orr x17, x17, x11, lsl               #37          // ..................*...........
        stp x4, x17, [x0, #80]                            // ..................*...........
        add x10, x8, x5, asr                 #29          // ..................*...........
        ubfx x4, x11, #27, #30                            // ...................*..........
        bfi x5, x10, #29, #28                             // ...................*..........
        and x5, x5, #0x1ffffffffffffff                    // ...................*..........
        add x14, x5, x9, asr                 #28          // ...................*..........
        ldp x5, x7, [x1, #240]                            // ....................*.........
        add x11, x14, x11, asr               #57          // ....................*.........
        orr x4, x4, x11, lsl           #30                // ....................*.........
        sub x15, x15, x5                                  // ....................*.........
        add x5, x5, x6, lsl             #1                // .....................*........
        sub x15, x15, x7                                  // .....................*........
        add x9, x15, x5, asr             #29              // .....................*........
        ubfx x17, x11, #34, #23                           // .....................*........
        bfi x5, x9, #29, #28                              // ......................*.......
        and x5, x5, #0x1ffffffffffffff                    // ......................*.......
        add x15, x5, x10, asr           #28               // ......................*.......
        add x11, x15, x11, asr           #57              // ......................*.......
        orr x17, x17, x11, lsl           #23              // .......................*......
        stp x4, x17, [x0, #96]                            // .......................*......
        ubfx x4, x11, #41, #16                            // .......................*......

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #128]              // *..............................
        // ldp x8, x13, [x16, #64]             // *..............................
        // sub x8, x8, x5                      // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // add x10, x8, x5, asr   #29          // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #144]              // ..*............................
        // sub x13, x13, x5                    // ...*...........................
        // sub x13, x13, x7                    // ....*..........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x5, asr   #29          // ....*..........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // .....*.........................
        // add x13, x5, x10, asr   #28         // .....*.........................
        // ldp x5, x6, [x1, #160]              // .....*.........................
        // ldp x8, x15, [x16, #80]             // .*.............................
        // sub x8, x8, x5                      // ......*........................
        // add x5, x5, x7, lsl   #1            // ......*........................
        // sub x8, x8, x6                      // ......*........................
        // add x10, x8, x5, asr   #29          // .......*.......................
        // bfi x5, x10, #29, #28               // .......*.......................
        // and x5, x5, #0x1ffffffffffffff      // .......*.......................
        // add x11, x12, x11, asr   #57        // ..*............................
        // orr x17, x17, x11, lsl   #8         // ...*...........................
        // add x14, x5, x9, asr   #28          // ........*......................
        // ldp x5, x7, [x1, #176]              // ........*......................
        // sub x15, x15, x5                    // .........*.....................
        // stp x4, x17, [x0, #48]              // ...*...........................
        // add x5, x5, x6, lsl   #1            // .........*.....................
        // sub x15, x15, x7                    // .........*.....................
        // ubfx x4, x11, #56, #1               // ....*..........................
        // add x11, x13, x11, asr   #57        // .....*.........................
        // bfi x4, x11, #1, #57                // ......*........................
        // add x9, x15, x5, asr   #29          // .........*.....................
        // bfi x5, x9, #29, #28                // ..........*....................
        // add x11, x14, x11, asr   #57        // ........*......................
        // and x5, x5, #0x1ffffffffffffff      // ..........*....................
        // orr x4, x4, x11, lsl   #58          // ...........*...................
        // ubfx x17, x11, #6, #51              // ........*......................
        // add x15, x5, x10, asr   #28         // ..........*....................
        // add x11, x15, x11, asr   #57        // ...........*...................
        // orr x17, x17, x11, lsl   #51        // ...........*...................
        // stp x4, x17, [x0, #64]              // ............*..................
        // ldp x5, x6, [x1, #192]              // ..........*....................
        // ldp x8, x13, [x16, #96]             // .......*.......................
        // sub x8, x8, x5                      // ...........*...................
        // add x5, x5, x7, lsl   #1            // ............*..................
        // sub x8, x8, x6                      // ............*..................
        // add x10, x8, x5, asr   #29          // .............*.................
        // bfi x5, x10, #29, #28               // .............*.................
        // and x5, x5, #0x1ffffffffffffff      // .............*.................
        // add x12, x5, x9, asr   #28          // ..............*................
        // ldp x5, x7, [x1, #208]              // ..............*................
        // sub x13, x13, x5                    // ...............*...............
        // sub x13, x13, x7                    // ...............*...............
        // add x5, x5, x6, lsl   #1            // ...............*...............
        // add x9, x13, x5, asr   #29          // ...............*...............
        // bfi x5, x9, #29, #28                // ................*..............
        // and x5, x5, #0x1ffffffffffffff      // ................*..............
        // add x13, x5, x10, asr   #28         // ................*..............
        // ldp x8, x15, [x16, #112]            // .............*.................
        // ldp x5, x6, [x1, #224]              // .................*.............
        // sub x8, x8, x5                      // .................*.............
        // add x5, x5, x7, lsl   #1            // .................*.............
        // sub x8, x8, x6                      // ..................*............
        // add x10, x8, x5, asr   #29          // ..................*............
        // bfi x5, x10, #29, #28               // ...................*...........
        // and x5, x5, #0x1ffffffffffffff      // ...................*...........
        // add x14, x5, x9, asr   #28          // ...................*...........
        // ldp x5, x7, [x1, #240]              // ....................*..........
        // sub x15, x15, x5                    // ....................*..........
        // sub x15, x15, x7                    // .....................*.........
        // ubfx x4, x11, #13, #44              // ............*..................
        // add x11, x12, x11, asr   #57        // ..............*................
        // orr x4, x4, x11, lsl   #44          // ..............*................
        // ubfx x17, x11, #20, #37             // ................*..............
        // add x5, x5, x6, lsl   #1            // .....................*.........
        // add x11, x13, x11, asr   #57        // .................*.............
        // add x9, x15, x5, asr   #29          // .....................*.........
        // bfi x5, x9, #29, #28                // ......................*........
        // orr x17, x17, x11, lsl   #37        // ..................*............
        // stp x4, x17, [x0, #80]              // ..................*............
        // and x5, x5, #0x1ffffffffffffff      // ......................*........
        // ubfx x4, x11, #27, #30              // ...................*...........
        // add x11, x14, x11, asr   #57        // ....................*..........
        // ubfx x17, x11, #34, #23             // .....................*.........
        // orr x4, x4, x11, lsl   #30          // ....................*..........
        // add x15, x5, x10, asr   #28         // ......................*........
        // add x11, x15, x11, asr   #57        // ......................*........
        // orr x17, x17, x11, lsl   #23        // .......................*.......
        // stp x4, x17, [x0, #96]              // .......................*.......
        // ubfx x4, x11, #41, #16              // .......................*.......

        slothy_zone60_end:
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x16, #128]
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
    ldp x8, x15, [x16, #144]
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
    ubfx x17, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #9
    stp x4, x17, [x0, #112]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x17, x11, #5, #52
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x16, #160]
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
    ldp x8, x15, [x16, #176]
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
    orr x17, x17, x11, lsl #52
    stp x4, x17, [x0, #128]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    ubfx x17, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #38
    stp x4, x17, [x0, #144]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    ubfx x17, x11, #33, #24
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x16, #192]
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
    ldp x8, x15, [x16, #208]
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
    orr x17, x17, x11, lsl #24
    stp x4, x17, [x0, #160]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    ubfx x17, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #10
    stp x4, x17, [x0, #176]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x16, #224]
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
    ldp x8, x15, [x16, #240]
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
    ubfx x17, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #53
    stp x4, x17, [x0, #192]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    ubfx x17, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #39
    stp x4, x17, [x0, #208]
    ubfx x4, x11, #25, #32
    add x1, x1, #512
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x16, #256]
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
    ldp x8, x15, [x16, #272]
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
    ubfx x17, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #25
    stp x4, x17, [x0, #224]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    ubfx x17, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #11
    stp x4, x17, [x0, #240]
    ubfx x4, x11, #53, #4
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x16, #288]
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
    ldp x8, x15, [x16, #304]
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
    ubfx x17, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #54
    stp x4, x17, [x0, #256]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    ubfx x17, x11, #17, #40
        slothy_zone61_begin:
                                                          // Instructions:    95
                                                          // Expected cycles: 23
                                                          // Expected IPC:    4.13
                                                          //
                                                          // ----- cycle (expected) ------>
                                                          // 0                        25
                                                          // |------------------------|----
        ldp x8, x13, [x16, #320]                          // *.............................
        ldp x5, x6, [x1, #128]                            // *.............................
        sub x8, x8, x5                                    // *.............................
        add x5, x5, x7, lsl           #1                  // *.............................
        sub x8, x8, x6                                    // .*............................
        add x10, x8, x5, asr           #29                // .*............................
        ldp x8, x15, [x16, #336]                          // .*............................
        bfi x5, x10, #29, #28                             // .*............................
        and x5, x5, #0x1ffffffffffffff                    // ..*...........................
        add x12, x5, x9, asr           #28                // ..*...........................
        ldp x5, x7, [x1, #144]                            // ..*...........................
        add x11, x12, x11, asr           #57              // ..*...........................
        sub x13, x13, x5                                  // ...*..........................
        add x5, x5, x6, lsl           #1                  // ...*..........................
        orr x17, x17, x11, lsl           #40              // ...*..........................
        stp x4, x17, [x0, #272]                           // ...*..........................
        ubfx x4, x11, #24, #33                            // ....*.........................
        sub x13, x13, x7                                  // ....*.........................
        add x9, x13, x5, asr               #29            // ....*.........................
        bfi x5, x9, #29, #28                              // ....*.........................
        and x5, x5, #0x1ffffffffffffff                    // .....*........................
        add x13, x5, x10, asr                 #28         // .....*........................
        ldp x5, x6, [x1, #160]                            // .....*........................
        add x11, x13, x11, asr               #57          // .....*........................
        ubfx x17, x11, #31, #26                           // ......*.......................
        sub x8, x8, x5                                    // ......*.......................
        add x5, x5, x7, lsl                 #1            // ......*.......................
        sub x8, x8, x6                                    // ......*.......................
        add x10, x8, x5, asr             #29              // .......*......................
        ldp x8, x13, [x16, #352]                          // .......*......................
        orr x4, x4, x11, lsl             #33              // .......*......................
        bfi x5, x10, #29, #28                             // .......*......................
        and x5, x5, #0x1ffffffffffffff                    // ........*.....................
        add x14, x5, x9, asr             #28              // ........*.....................
        ldp x5, x7, [x1, #176]                            // ........*.....................
        add x11, x14, x11, asr           #57              // ........*.....................
        orr x17, x17, x11, lsl                 #26        // .........*....................
        sub x15, x15, x5                                  // .........*....................
        stp x4, x17, [x0, #288]                           // .........*....................
        sub x15, x15, x7                                  // .........*....................
        ubfx x4, x11, #38, #19                            // ..........*...................
        add x5, x5, x6, lsl                 #1            // ..........*...................
        add x9, x15, x5, asr                 #29          // ..........*...................
        bfi x5, x9, #29, #28                              // ..........*...................
        and x5, x5, #0x1ffffffffffffff                    // ...........*..................
        add x15, x5, x10, asr                 #28         // ...........*..................
        ldp x5, x6, [x1, #192]                            // ...........*..................
        add x11, x15, x11, asr           #57              // ...........*..................
        ubfx x17, x11, #45, #12                           // ............*.................
        sub x8, x8, x5                                    // ............*.................
        add x5, x5, x7, lsl           #1                  // ............*.................
        sub x8, x8, x6                                    // ............*.................
        add x10, x8, x5, asr           #29                // .............*................
        ldp x8, x15, [x16, #368]                          // .............*................
        bfi x5, x10, #29, #28                             // .............*................
        orr x4, x4, x11, lsl             #19              // .............*................
        and x5, x5, #0x1ffffffffffffff                    // ..............*...............
        add x12, x5, x9, asr                 #28          // ..............*...............
        ldp x5, x7, [x1, #208]                            // ..............*...............
        add x11, x12, x11, asr               #57          // ..............*...............
        sub x13, x13, x5                                  // ...............*..............
        add x5, x5, x6, lsl               #1              // ...............*..............
        orr x17, x17, x11, lsl               #12          // ...............*..............
        stp x4, x17, [x0, #304]                           // ...............*..............
        ubfx x4, x11, #52, #5                             // ................*.............
        sub x13, x13, x7                                  // ................*.............
        add x9, x13, x5, asr             #29              // ................*.............
        bfi x5, x9, #29, #28                              // ................*.............
        and x5, x5, #0x1ffffffffffffff                    // .................*............
        add x13, x5, x10, asr             #28             // .................*............
        ldp x5, x6, [x1, #224]                            // .................*............
        add x11, x13, x11, asr           #57              // .................*............
        sub x8, x8, x5                                    // ..................*...........
        add x5, x5, x7, lsl               #1              // ..................*...........
        bfi x4, x11, #5, #57                              // ..................*...........
        sub x8, x8, x6                                    // ..................*...........
        add x10, x8, x5, asr                 #29          // ...................*..........
        bfi x5, x10, #29, #28                             // ...................*..........
        and x5, x5, #0x1ffffffffffffff                    // ...................*..........
        add x14, x5, x9, asr                 #28          // ...................*..........
        ldp x5, x7, [x1, #240]                            // ....................*.........
        add x11, x14, x11, asr               #57          // ....................*.........
        orr x4, x4, x11, lsl           #62                // ....................*.........
        sub x15, x15, x5                                  // ....................*.........
        add x5, x5, x6, lsl             #1                // .....................*........
        sub x15, x15, x7                                  // .....................*........
        add x9, x15, x5, asr           #29                // .....................*........
        ubfx x17, x11, #2, #55                            // .....................*........
        bfi x5, x9, #29, #28                              // ......................*.......
        and x5, x5, #0x1ffffffffffffff                    // ......................*.......
        add x15, x5, x10, asr           #28               // ......................*.......
        add x11, x15, x11, asr           #57              // ......................*.......
        orr x17, x17, x11, lsl           #55              // .......................*......
        stp x4, x17, [x0, #320]                           // .......................*......
        ubfx x4, x11, #9, #48                             // .......................*......

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #128]              // *..............................
        // ldp x8, x13, [x16, #320]            // *..............................
        // sub x8, x8, x5                      // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // add x10, x8, x5, asr   #29          // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #144]              // ..*............................
        // sub x13, x13, x5                    // ...*...........................
        // sub x13, x13, x7                    // ....*..........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // add x9, x13, x5, asr   #29          // ....*..........................
        // bfi x5, x9, #29, #28                // ....*..........................
        // and x5, x5, #0x1ffffffffffffff      // .....*.........................
        // add x13, x5, x10, asr   #28         // .....*.........................
        // ldp x5, x6, [x1, #160]              // .....*.........................
        // ldp x8, x15, [x16, #336]            // .*.............................
        // sub x8, x8, x5                      // ......*........................
        // add x5, x5, x7, lsl   #1            // ......*........................
        // sub x8, x8, x6                      // ......*........................
        // add x10, x8, x5, asr   #29          // .......*.......................
        // bfi x5, x10, #29, #28               // .......*.......................
        // and x5, x5, #0x1ffffffffffffff      // ........*......................
        // add x11, x12, x11, asr   #57        // ..*............................
        // orr x17, x17, x11, lsl   #40        // ...*...........................
        // add x14, x5, x9, asr   #28          // ........*......................
        // ldp x5, x7, [x1, #176]              // ........*......................
        // stp x4, x17, [x0, #272]             // ...*...........................
        // ubfx x4, x11, #24, #33              // ....*..........................
        // add x11, x13, x11, asr   #57        // .....*.........................
        // orr x4, x4, x11, lsl   #33          // .......*.......................
        // sub x15, x15, x5                    // .........*.....................
        // ubfx x17, x11, #31, #26             // ......*........................
        // add x5, x5, x6, lsl   #1            // ..........*....................
        // add x11, x14, x11, asr   #57        // ........*......................
        // sub x15, x15, x7                    // .........*.....................
        // orr x17, x17, x11, lsl   #26        // .........*.....................
        // add x9, x15, x5, asr   #29          // ..........*....................
        // bfi x5, x9, #29, #28                // ..........*....................
        // and x5, x5, #0x1ffffffffffffff      // ...........*...................
        // stp x4, x17, [x0, #288]             // .........*.....................
        // add x15, x5, x10, asr   #28         // ...........*...................
        // ldp x5, x6, [x1, #192]              // ...........*...................
        // ldp x8, x13, [x16, #352]            // .......*.......................
        // sub x8, x8, x5                      // ............*..................
        // add x5, x5, x7, lsl   #1            // ............*..................
        // sub x8, x8, x6                      // ............*..................
        // add x10, x8, x5, asr   #29          // .............*.................
        // bfi x5, x10, #29, #28               // .............*.................
        // and x5, x5, #0x1ffffffffffffff      // ..............*................
        // add x12, x5, x9, asr   #28          // ..............*................
        // ldp x5, x7, [x1, #208]              // ..............*................
        // sub x13, x13, x5                    // ...............*...............
        // sub x13, x13, x7                    // ................*..............
        // add x5, x5, x6, lsl   #1            // ...............*...............
        // add x9, x13, x5, asr   #29          // ................*..............
        // bfi x5, x9, #29, #28                // ................*..............
        // and x5, x5, #0x1ffffffffffffff      // .................*.............
        // ubfx x4, x11, #38, #19              // ..........*....................
        // add x13, x5, x10, asr   #28         // .................*.............
        // add x11, x15, x11, asr   #57        // ...........*...................
        // ldp x5, x6, [x1, #224]              // .................*.............
        // ldp x8, x15, [x16, #368]            // .............*.................
        // sub x8, x8, x5                      // ..................*............
        // sub x8, x8, x6                      // ..................*............
        // add x5, x5, x7, lsl   #1            // ..................*............
        // add x10, x8, x5, asr   #29          // ...................*...........
        // bfi x5, x10, #29, #28               // ...................*...........
        // and x5, x5, #0x1ffffffffffffff      // ...................*...........
        // add x14, x5, x9, asr   #28          // ...................*...........
        // ubfx x17, x11, #45, #12             // ............*..................
        // orr x4, x4, x11, lsl   #19          // .............*.................
        // add x11, x12, x11, asr   #57        // ..............*................
        // ldp x5, x7, [x1, #240]              // ....................*..........
        // orr x17, x17, x11, lsl   #12        // ...............*...............
        // stp x4, x17, [x0, #304]             // ...............*...............
        // sub x15, x15, x5                    // ....................*..........
        // add x5, x5, x6, lsl   #1            // .....................*.........
        // sub x15, x15, x7                    // .....................*.........
        // ubfx x4, x11, #52, #5               // ................*..............
        // add x9, x15, x5, asr   #29          // .....................*.........
        // add x11, x13, x11, asr   #57        // .................*.............
        // bfi x5, x9, #29, #28                // ......................*........
        // bfi x4, x11, #5, #57                // ..................*............
        // add x11, x14, x11, asr   #57        // ....................*..........
        // ubfx x17, x11, #2, #55              // .....................*.........
        // and x5, x5, #0x1ffffffffffffff      // ......................*........
        // add x15, x5, x10, asr   #28         // ......................*........
        // orr x4, x4, x11, lsl   #62          // ....................*..........
        // add x11, x15, x11, asr   #57        // ......................*........
        // orr x17, x17, x11, lsl   #55        // .......................*.......
        // stp x4, x17, [x0, #320]             // .......................*.......
        // ubfx x4, x11, #9, #48               // .......................*.......

        slothy_zone61_end:
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x16, #384]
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
    ldp x8, x15, [x16, #400]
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
    ubfx x17, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #41
    stp x4, x17, [x0, #336]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    ubfx x17, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #27
    stp x4, x17, [x0, #352]
    ubfx x4, x11, #37, #20
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x16, #416]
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
    ldp x8, x15, [x16, #432]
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
    ubfx x17, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #13
    stp x4, x17, [x0, #368]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    ubfx x17, x11, #1, #56
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x16, #448]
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
    ldp x8, x15, [x16, #464]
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
    orr x17, x17, x11, lsl #56
    stp x4, x17, [x0, #384]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    ubfx x17, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #42
    stp x4, x17, [x0, #400]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    ubfx x17, x11, #29, #28
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x16, #480]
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
    ldp x8, x15, [x16, #496]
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
    orr x17, x17, x11, lsl #28
    stp x4, x17, [x0, #416]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    ubfx x17, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #14
    stp x4, x17, [x0, #432]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    mov x17, #0
    add x1, x1, #512
    add x16, x16, #512
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x16, #0]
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
    ldp x8, x15, [x16, #16]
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
    bfi x17, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #57
    stp x4, x17, [x0, #448]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    ubfx x17, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #43
    stp x4, x17, [x0, #464]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x16, #32]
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
    ldp x8, x15, [x16, #48]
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
    ubfx x17, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #29
    stp x4, x17, [x0, #480]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x17, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #15
    stp x4, x17, [x0, #496]
    ubfx x4, x11, #49, #8
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x16, #64]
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
    ldp x8, x15, [x16, #80]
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
    ubfx x17, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x17, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #58
    add x0, x0, #512
    stp x4, x17, [x0, #0]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x17, x11, #13, #44
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x16, #96]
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
    ldp x8, x15, [x16, #112]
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
    orr x17, x17, x11, lsl #44
    stp x4, x17, [x0, #16]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    ubfx x17, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #30
    stp x4, x17, [x0, #32]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    ubfx x17, x11, #41, #16
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x16, #128]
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
    ldp x8, x15, [x16, #144]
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
    orr x17, x17, x11, lsl #16
    stp x4, x17, [x0, #48]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    ubfx x17, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x17, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #59
    stp x4, x17, [x0, #64]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x16, #160]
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
    ldp x8, x15, [x16, #176]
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
    orr x4, x4, x11, lsl #52
    ubfx x17, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #45
    stp x4, x17, [x0, #80]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    ubfx x17, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #31
    stp x4, x17, [x0, #96]
    ubfx x4, x11, #33, #24
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x16, #192]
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
    ldp x8, x15, [x16, #208]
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
    orr x4, x4, x11, lsl #24
    ubfx x17, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #17
    stp x4, x17, [x0, #112]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    ubfx x17, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x17, x11, #3, #57
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x16, #224]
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
    ldp x8, x15, [x16, #240]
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
    orr x17, x17, x11, lsl #60
    stp x4, x17, [x0, #128]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    ubfx x17, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #46
    stp x4, x17, [x0, #144]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    ubfx x17, x11, #25, #32
    add x1, x1, #512
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x16, #256]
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
    ldp x8, x15, [x16, #272]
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
    orr x17, x17, x11, lsl #32
    stp x4, x17, [x0, #160]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    ubfx x17, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #18
    stp x4, x17, [x0, #176]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    ubfx x17, x11, #53, #4
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x16, #288]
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
    ldp x8, x15, [x16, #304]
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
    bfi x17, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #61
    stp x4, x17, [x0, #192]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    ubfx x17, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #47
    stp x4, x17, [x0, #208]
    ubfx x4, x11, #17, #40
    ldp x5, x6, [x1, #128]
    ldp x8, x13, [x16, #320]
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
    ldp x8, x15, [x16, #336]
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
    orr x4, x4, x11, lsl #40
    ubfx x17, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #33
    stp x4, x17, [x0, #224]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    ubfx x17, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #19
    stp x4, x17, [x0, #240]
    ubfx x4, x11, #45, #12
    ldp x5, x6, [x1, #192]
    ldp x8, x13, [x16, #352]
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
    ldp x8, x15, [x16, #368]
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
    orr x4, x4, x11, lsl #12
    ubfx x17, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x17, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #62
    stp x4, x17, [x0, #256]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    ubfx x17, x11, #9, #48
    ldp x5, x6, [x1, #256]
    ldp x8, x13, [x16, #384]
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
    ldp x8, x15, [x16, #400]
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
    orr x17, x17, x11, lsl #48
    stp x4, x17, [x0, #272]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    ubfx x17, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #34
    stp x4, x17, [x0, #288]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    ubfx x17, x11, #37, #20
    ldp x5, x6, [x1, #320]
    ldp x8, x13, [x16, #416]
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
    ldp x8, x15, [x16, #432]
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
    orr x17, x17, x11, lsl #20
    stp x4, x17, [x0, #304]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    ubfx x17, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x17, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #63
    stp x4, x17, [x0, #320]
    ubfx x4, x11, #1, #56
    ldp x5, x6, [x1, #384]
    ldp x8, x13, [x16, #448]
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
    ldp x8, x15, [x16, #464]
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
    orr x4, x4, x11, lsl #56
    ubfx x17, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #49
    stp x4, x17, [x0, #336]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    ubfx x17, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #35
    stp x4, x17, [x0, #352]
    ubfx x4, x11, #29, #28
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x16, #480]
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
    ldp x8, x15, [x16, #496]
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
    orr x4, x4, x11, lsl #28
    ubfx x17, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #21
    stp x4, x17, [x0, #368]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    ubfx x17, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #7
    stp x4, x17, [x0, #384]
    mov x4, #0
    add x1, x1, #512
    add x16, x16, #512
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x16, #0]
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
    ldp x8, x15, [x16, #16]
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
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    ubfx x17, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #50
    stp x4, x17, [x0, #400]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x17, x11, #21, #36
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x16, #32]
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
    ldp x8, x15, [x16, #48]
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
    orr x17, x17, x11, lsl #36
    stp x4, x17, [x0, #416]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x17, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x17, x17, x11, lsl #22
    stp x4, x17, [x0, #432]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x17, x11, #49, #8
    ldp x5, x6, [x3, #96]
    ldp x13, x8, [x3, #280]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #80]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #64]
    ldp x15, x8, [x3, #264]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x17, x17, x11, lsl #8
    stp x4, x17, [x0, #448]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    ubfx x17, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #51
    stp x4, x17, [x0, #464]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x3, #32]
    ldp x13, x8, [x3, #248]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #0]
    ldr x8, [x3, #240]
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
    orr x4, x4, x11, lsl #44
    ubfx x17, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x17, x17, x11, lsl #37
    stp x4, x17, [x0, #480]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x17, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x17, x17, x11, lsl #23
    stp x4, x17, [x0, #496]
    ret

.section .rodata
.p2align 4
.Lhankel_round:
    .word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
