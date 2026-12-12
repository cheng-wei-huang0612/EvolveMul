// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-mid-campaign/4096/trial-0019/__18.sym.s; SHA-256: 870d3146c502cef45479c2478781242276a0ddfe741b80e220a852de66cdb605
// SLOTHY version: 0.2.2; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x24", "x25", "x26", "x27", "x28"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": [], "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x2"], "pass_scopes": {"reuse": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Only fixed public pointers, explicitly reserved read-only vector constants, and output partial sums cross regions; no symbolic temporary crosses a boundary", "region_jobs": 0, "region_stages": [{"allocation": null, "mode": "reused", "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": null}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x29", "x30"], "reuse_unchanged_regions": {"archive": "mull/4096bits/opt/__17.opt.9703c51d936f0c63.s", "archive_sha256": "9703c51d936f0c630559293b3bdfd23d7a9bebba180f51b154aab8192dc99b11", "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"]], "slothy_tree_sha256": "a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44", "symbolic_parent": "mull/4096bits/sym/__17.sym.s", "symbolic_parent_sha256": "3cf95ffdf214a9e5c67e4247a6af8c065b40c78a8eea679805cb6807deeffa3e"}, "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_4096bits__18", "note": "Prepare four radix-57 digits before applying their one-bit carry corrections.", "parent": "mull_4096bits__17", "tags": "karatsuba, coefficient-domain, neon, ternary, fmov-pack, split-carry"}, "timeout_seconds_per_solver_call": 6.0, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "workers": 2}
// Solved regions passed SLOTHY selfcheck. Reused regions retain the archive's selfcheck. Callable correctness and speed are recorded in README.md.
// @id: mull_4096bits__18
// @tags: karatsuba, coefficient-domain, neon, ternary, fmov-pack, split-carry
// @parent: mull_4096bits__17
// @note: Prepare four radix-57 digits before applying their one-bit carry corrections.
// @wide-recipe: coefficient-depth3 triangle3 resident9 paired-raw overlap5 normalized-pairs readonly-tables fused-light scalar-carry byte-windows joint-projection terminal-projection symbolic-projection compact-edges split-carry4
// @wide-coeff-neon-pool: d8-d15
// Source parent: mull/4096bits/sym/__17.sym.s; SHA-256: 3cf95ffdf214a9e5c67e4247a6af8c065b40c78a8eea679805cb6807deeffa3e
.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    sub sp, sp, #6, lsl #12
    sub sp, sp, #3936
    mov x22, sp
    mov x0, x22
    bl .Lk4096_pack
    mov x20, x22
    add x21, x22, #2, lsl #12
    add x21, x21, #3904
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_light
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    mov x0, x21
    mov x1, x20
    bl .Lk4096_raw9
    add x20, x20, #432
    add x21, x21, #48
    add x20, x22, #2, lsl #12
    add x20, x20, #3904
    add x21, x22, #5, lsl #12
    add x21, x21, #3712
    add x23, x22, #6, lsl #12
    add x23, x23, #2352
    add x0, x21, #864
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #896
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #928
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #960
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #992
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1024
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1056
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1088
    mov x1, x20
    bl .Lk4096_project_both
    add x20, x20, #1344
    add x23, x23, #16
    add x0, x21, #1120
    mov x1, x20
    bl .Lk4096_project_terminal
    add x20, x20, #1344
    add x23, x23, #16
    sub x23, x23, #576
    mov x0, x19
    mov x1, x21
    mov x2, x23
    bl .Lk4096_finish
    b .Lk4096_return
.size mul4096, .-mul4096

.Lk4096_pack:
    add x10, x1, #256
    add x11, x2, #256
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #3
    ushr v30.2d, v0.2d, #25
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v30.2d, v1.2d, #28
    trn1 v1.4s, v1.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #3
    ushr v30.2d, v2.2d, #31
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #2
    ushr v30.2d, v3.2d, #26
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #1
    ushr v30.2d, v4.2d, #29
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #4
    ushr v30.2d, v5.2d, #32
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v6.2d, v6.2d, v30.2d
    shl v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #27
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #2
    ushr v30.2d, v7.2d, #30
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v29.2d, v8.2d, #5
    ldur d8, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v8.2d, v8.2d, v30.2d
    ushr v30.2d, v8.2d, #25
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v30.2d, v9.2d, #28
    trn1 v9.4s, v9.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #3
    ushr v30.2d, v10.2d, #31
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #2
    ushr v30.2d, v11.2d, #26
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #1
    ushr v30.2d, v12.2d, #29
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #4
    ushr v30.2d, v13.2d, #32
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v14.2d, v14.2d, v30.2d
    shl v29.2d, v14.2d, #1
    ushr v30.2d, v14.2d, #27
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #2
    ushr v30.2d, v15.2d, #30
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #3
    ushr v30.2d, v18.2d, #31
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v19.2d, v19.2d, v30.2d
    shl v29.2d, v19.2d, #2
    ushr v30.2d, v19.2d, #26
    trn1 v19.4s, v29.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #1
    ushr v30.2d, v20.2d, #29
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v29.2d, v21.2d, #4
    ushr v30.2d, v21.2d, #32
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v22.2d, v22.2d, v30.2d
    shl v29.2d, v22.2d, #1
    ushr v30.2d, v22.2d, #27
    trn1 v22.4s, v29.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #2
    ushr v30.2d, v23.2d, #30
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #0]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #32]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #144]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q3, q4, [x3, #0]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #32]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #144]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    stp q6, q7, [x3, #0]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #32]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #144]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q9, q10, [x3, #0]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #32]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #144]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #0]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #32]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #144]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    stp q27, q28, [x3, #0]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #32]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #144]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #0]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #144]
    str q25, [x3, #48]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #168]
    str q26, [x3, #96]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #192]
    add x3, x3, #432
    stp q12, q13, [x3, #0]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #32]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #144]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q15, q16, [x3, #0]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #32]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #144]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    stp q18, q19, [x3, #0]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #32]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #144]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q21, q22, [x3, #0]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #32]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #144]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #0]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #32]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #144]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #176]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #288]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #0]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #32]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #144]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    stp q27, q28, [x3, #0]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #32]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #144]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #176]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #288]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #0]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #144]
    str q25, [x3, #48]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #168]
    str q26, [x3, #96]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #192]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #0]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #32]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #144]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q3, q4, [x3, #0]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #32]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #144]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #0]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #144]
    str q25, [x3, #48]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #168]
    str q26, [x3, #96]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #192]
    add x3, x3, #432
    stp q6, q7, [x3, #0]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #32]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #144]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    stp q9, q10, [x3, #0]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #32]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #144]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #176]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #288]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #320]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #0]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #144]
    str q25, [x3, #48]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #168]
    str q26, [x3, #96]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #192]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #0]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #144]
    str q1, [x3, #48]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #168]
    str q2, [x3, #96]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #192]
    add x3, x3, #432
    str q3, [x3, #0]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #144]
    str q4, [x3, #48]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #168]
    str q5, [x3, #96]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #192]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #0]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #144]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #48]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #168]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #96]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #192]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #0]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #144]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #48]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #168]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #96]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #192]
    add x3, x3, #432
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #2
    ushr v30.2d, v0.2d, #26
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #1
    ushr v30.2d, v1.2d, #29
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #4
    ushr v30.2d, v2.2d, #32
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v3.2d, v3.2d, v30.2d
    shl v29.2d, v3.2d, #1
    ushr v30.2d, v3.2d, #27
    trn1 v3.4s, v29.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #2
    ushr v30.2d, v4.2d, #30
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v29.2d, v5.2d, #5
    ldur d5, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v5.2d, v5.2d, v30.2d
    ushr v30.2d, v5.2d, #25
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v30.2d, v6.2d, #28
    trn1 v6.4s, v6.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #3
    ushr v30.2d, v7.2d, #31
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #2
    ushr v30.2d, v8.2d, #26
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #1
    ushr v30.2d, v9.2d, #29
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #4
    ushr v30.2d, v10.2d, #32
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v11.2d, v11.2d, v30.2d
    shl v29.2d, v11.2d, #1
    ushr v30.2d, v11.2d, #27
    trn1 v11.4s, v29.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #2
    ushr v30.2d, v12.2d, #30
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v29.2d, v13.2d, #5
    ldur d13, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v13.2d, v13.2d, v30.2d
    ushr v30.2d, v13.2d, #25
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v30.2d, v14.2d, #28
    trn1 v14.4s, v14.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #3
    ushr v30.2d, v15.2d, #31
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #2
    ushr v30.2d, v16.2d, #26
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #1
    ushr v30.2d, v17.2d, #29
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #4
    ushr v30.2d, v18.2d, #32
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v19.2d, v19.2d, v30.2d
    shl v29.2d, v19.2d, #1
    ushr v30.2d, v19.2d, #27
    trn1 v19.4s, v29.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #2
    ushr v30.2d, v20.2d, #30
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v29.2d, v21.2d, #5
    ldur d21, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v21.2d, v21.2d, v30.2d
    ushr v30.2d, v21.2d, #25
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v22.2d, v22.2d, v30.2d
    ushr v30.2d, v22.2d, #28
    trn1 v22.4s, v22.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #3
    ushr v30.2d, v23.2d, #31
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #48]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #80]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #192]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q3, q4, [x3, #48]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #80]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #192]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    stp q6, q7, [x3, #48]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #80]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #192]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q9, q10, [x3, #48]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #80]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #192]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #48]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #80]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #192]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    stp q27, q28, [x3, #48]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #80]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #192]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #16]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #152]
    str q25, [x3, #64]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #176]
    str q26, [x3, #112]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #200]
    add x3, x3, #432
    stp q12, q13, [x3, #48]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #80]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #192]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q15, q16, [x3, #48]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #80]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #192]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    stp q18, q19, [x3, #48]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #80]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #192]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q21, q22, [x3, #48]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #80]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #192]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #48]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #80]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #192]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #224]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #336]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #48]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #80]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #192]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    stp q27, q28, [x3, #48]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #80]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #192]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #224]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #336]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #16]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #152]
    str q25, [x3, #64]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #176]
    str q26, [x3, #112]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #200]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #48]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #80]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #192]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q3, q4, [x3, #48]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #80]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #192]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #16]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #152]
    str q25, [x3, #64]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #176]
    str q26, [x3, #112]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #200]
    add x3, x3, #432
    stp q6, q7, [x3, #48]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #80]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #192]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    stp q9, q10, [x3, #48]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #80]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #192]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #224]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #336]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #368]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #16]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #152]
    str q25, [x3, #64]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #176]
    str q26, [x3, #112]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #200]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #16]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #152]
    str q1, [x3, #64]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #176]
    str q2, [x3, #112]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #200]
    add x3, x3, #432
    str q3, [x3, #16]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #152]
    str q4, [x3, #64]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #176]
    str q5, [x3, #112]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #200]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #16]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #152]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #64]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #176]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #112]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #200]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #16]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #152]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #64]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #176]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #112]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #200]
    add x3, x3, #432
    adr x4, .Lk4096_round
    ldr q31, [x4]
    mov x3, x0
    ldur d0, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v0.2d, v0.2d, v30.2d
    shl v29.2d, v0.2d, #1
    ushr v30.2d, v0.2d, #27
    trn1 v0.4s, v29.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    ldur d1, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v1.2d, v1.2d, v30.2d
    ushr v29.2d, v1.2d, #2
    ushr v30.2d, v1.2d, #30
    trn1 v1.4s, v29.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    ldur d2, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v29.2d, v2.2d, #5
    ldur d2, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v2.2d, v2.2d, v30.2d
    ushr v30.2d, v2.2d, #25
    trn1 v2.4s, v29.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    ldur d3, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v3.2d, v3.2d, v30.2d
    ushr v30.2d, v3.2d, #28
    trn1 v3.4s, v3.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    ldur d4, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v4.2d, v4.2d, v30.2d
    ushr v29.2d, v4.2d, #3
    ushr v30.2d, v4.2d, #31
    trn1 v4.4s, v29.4s, v30.4s
    srshl v4.4s, v4.4s, v31.4s
    ldur d5, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v5.2d, v5.2d, v30.2d
    shl v29.2d, v5.2d, #2
    ushr v30.2d, v5.2d, #26
    trn1 v5.4s, v29.4s, v30.4s
    srshl v5.4s, v5.4s, v31.4s
    ldur d6, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v6.2d, v6.2d, v30.2d
    ushr v29.2d, v6.2d, #1
    ushr v30.2d, v6.2d, #29
    trn1 v6.4s, v29.4s, v30.4s
    srshl v6.4s, v6.4s, v31.4s
    ldur d7, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v7.2d, v7.2d, v30.2d
    ushr v29.2d, v7.2d, #4
    ushr v30.2d, v7.2d, #32
    trn1 v7.4s, v29.4s, v30.4s
    srshl v7.4s, v7.4s, v31.4s
    ldur d8, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v8.2d, v8.2d, v30.2d
    shl v29.2d, v8.2d, #1
    ushr v30.2d, v8.2d, #27
    trn1 v8.4s, v29.4s, v30.4s
    srshl v8.4s, v8.4s, v31.4s
    ldur d9, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v9.2d, v9.2d, v30.2d
    ushr v29.2d, v9.2d, #2
    ushr v30.2d, v9.2d, #30
    trn1 v9.4s, v29.4s, v30.4s
    srshl v9.4s, v9.4s, v31.4s
    ldur d10, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v29.2d, v10.2d, #5
    ldur d10, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v10.2d, v10.2d, v30.2d
    ushr v30.2d, v10.2d, #25
    trn1 v10.4s, v29.4s, v30.4s
    srshl v10.4s, v10.4s, v31.4s
    ldur d11, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v11.2d, v11.2d, v30.2d
    ushr v30.2d, v11.2d, #28
    trn1 v11.4s, v11.4s, v30.4s
    srshl v11.4s, v11.4s, v31.4s
    ldur d12, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v12.2d, v12.2d, v30.2d
    ushr v29.2d, v12.2d, #3
    ushr v30.2d, v12.2d, #31
    trn1 v12.4s, v29.4s, v30.4s
    srshl v12.4s, v12.4s, v31.4s
    ldur d13, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v13.2d, v13.2d, v30.2d
    shl v29.2d, v13.2d, #2
    ushr v30.2d, v13.2d, #26
    trn1 v13.4s, v29.4s, v30.4s
    srshl v13.4s, v13.4s, v31.4s
    ldur d14, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v14.2d, v14.2d, v30.2d
    ushr v29.2d, v14.2d, #1
    ushr v30.2d, v14.2d, #29
    trn1 v14.4s, v29.4s, v30.4s
    srshl v14.4s, v14.4s, v31.4s
    ldur d15, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v15.2d, v15.2d, v30.2d
    ushr v29.2d, v15.2d, #4
    ushr v30.2d, v15.2d, #32
    trn1 v15.4s, v29.4s, v30.4s
    srshl v15.4s, v15.4s, v31.4s
    ldur d16, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    ldur d18, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v29.2d, v18.2d, #5
    ldur d18, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v18.2d, v18.2d, v30.2d
    ushr v30.2d, v18.2d, #25
    trn1 v18.4s, v29.4s, v30.4s
    srshl v18.4s, v18.4s, v31.4s
    ldur d19, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v19.2d, v19.2d, v30.2d
    ushr v30.2d, v19.2d, #28
    trn1 v19.4s, v19.4s, v30.4s
    srshl v19.4s, v19.4s, v31.4s
    ldur d20, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v20.2d, v20.2d, v30.2d
    ushr v29.2d, v20.2d, #3
    ushr v30.2d, v20.2d, #31
    trn1 v20.4s, v29.4s, v30.4s
    srshl v20.4s, v20.4s, v31.4s
    ldur d21, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v21.2d, v21.2d, v30.2d
    shl v29.2d, v21.2d, #2
    ushr v30.2d, v21.2d, #26
    trn1 v21.4s, v29.4s, v30.4s
    srshl v21.4s, v21.4s, v31.4s
    ldur d22, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v22.2d, v22.2d, v30.2d
    ushr v29.2d, v22.2d, #1
    ushr v30.2d, v22.2d, #29
    trn1 v22.4s, v29.4s, v30.4s
    srshl v22.4s, v22.4s, v31.4s
    ldur d23, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v23.2d, v23.2d, v30.2d
    ushr v29.2d, v23.2d, #12
    ushr v30.2d, v23.2d, #40
    trn1 v23.4s, v29.4s, v30.4s
    srshl v23.4s, v23.4s, v31.4s
    stp q0, q1, [x3, #96]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #128]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #240]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q3, q4, [x3, #96]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #128]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #240]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    stp q6, q7, [x3, #96]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #128]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #240]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q9, q10, [x3, #96]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #128]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #240]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v6.4s, v0.4s
    sub v25.4s, v7.4s, v1.4s
    sub v26.4s, v8.4s, v2.4s
    sub v27.4s, v9.4s, v3.4s
    sub v28.4s, v10.4s, v4.4s
    sub v29.4s, v11.4s, v5.4s
    stp q24, q25, [x3, #96]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #128]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #240]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    stp q27, q28, [x3, #96]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #128]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #240]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #32]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #160]
    str q25, [x3, #80]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #184]
    str q26, [x3, #128]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #208]
    add x3, x3, #432
    stp q12, q13, [x3, #96]
    addp v24.4s, v12.4s, v13.4s
    str q24, [x3, #128]
    sub v24.4s, v12.4s, v13.4s
    stp q14, q24, [x3, #240]
    addp v24.4s, v14.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v12.4s, v14.4s
    sub v25.4s, v13.4s, v14.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q15, q16, [x3, #96]
    addp v24.4s, v15.4s, v16.4s
    str q24, [x3, #128]
    sub v24.4s, v15.4s, v16.4s
    stp q17, q24, [x3, #240]
    addp v24.4s, v17.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v15.4s, v17.4s
    sub v25.4s, v16.4s, v17.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v15.4s, v12.4s
    sub v25.4s, v16.4s, v13.4s
    sub v26.4s, v17.4s, v14.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    stp q18, q19, [x3, #96]
    addp v24.4s, v18.4s, v19.4s
    str q24, [x3, #128]
    sub v24.4s, v18.4s, v19.4s
    stp q20, q24, [x3, #240]
    addp v24.4s, v20.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v18.4s, v20.4s
    sub v25.4s, v19.4s, v20.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q21, q22, [x3, #96]
    addp v24.4s, v21.4s, v22.4s
    str q24, [x3, #128]
    sub v24.4s, v21.4s, v22.4s
    stp q23, q24, [x3, #240]
    addp v24.4s, v23.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v21.4s, v23.4s
    sub v25.4s, v22.4s, v23.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v21.4s, v18.4s
    sub v25.4s, v22.4s, v19.4s
    sub v26.4s, v23.4s, v20.4s
    stp q24, q25, [x3, #96]
    addp v27.4s, v24.4s, v25.4s
    str q27, [x3, #128]
    sub v27.4s, v24.4s, v25.4s
    stp q26, q27, [x3, #240]
    addp v27.4s, v26.4s, v27.4s
    str q27, [x3, #272]
    sub v27.4s, v24.4s, v26.4s
    sub v28.4s, v25.4s, v26.4s
    stp q27, q28, [x3, #384]
    addp v27.4s, v27.4s, v28.4s
    str q27, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v18.4s, v12.4s
    sub v25.4s, v19.4s, v13.4s
    sub v26.4s, v20.4s, v14.4s
    sub v27.4s, v21.4s, v15.4s
    sub v28.4s, v22.4s, v16.4s
    sub v29.4s, v23.4s, v17.4s
    stp q24, q25, [x3, #96]
    addp v30.4s, v24.4s, v25.4s
    str q30, [x3, #128]
    sub v30.4s, v24.4s, v25.4s
    stp q26, q30, [x3, #240]
    addp v30.4s, v26.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v24.4s, v26.4s
    sub v31.4s, v25.4s, v26.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    stp q27, q28, [x3, #96]
    addp v30.4s, v27.4s, v28.4s
    str q30, [x3, #128]
    sub v30.4s, v27.4s, v28.4s
    stp q29, q30, [x3, #240]
    addp v30.4s, v29.4s, v30.4s
    str q30, [x3, #272]
    sub v30.4s, v27.4s, v29.4s
    sub v31.4s, v28.4s, v29.4s
    stp q30, q31, [x3, #384]
    addp v30.4s, v30.4s, v31.4s
    str q30, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v27.4s, v24.4s
    sub v25.4s, v28.4s, v25.4s
    sub v26.4s, v29.4s, v26.4s
    str q24, [x3, #32]
    addp v30.4s, v24.4s, v24.4s
    str d30, [x3, #160]
    str q25, [x3, #80]
    addp v30.4s, v25.4s, v25.4s
    str d30, [x3, #184]
    str q26, [x3, #128]
    addp v30.4s, v26.4s, v26.4s
    str d30, [x3, #208]
    add x3, x3, #432
    sub v0.4s, v12.4s, v0.4s
    sub v1.4s, v13.4s, v1.4s
    sub v2.4s, v14.4s, v2.4s
    sub v3.4s, v15.4s, v3.4s
    sub v4.4s, v16.4s, v4.4s
    sub v5.4s, v17.4s, v5.4s
    sub v6.4s, v18.4s, v6.4s
    sub v7.4s, v19.4s, v7.4s
    sub v8.4s, v20.4s, v8.4s
    sub v9.4s, v21.4s, v9.4s
    sub v10.4s, v22.4s, v10.4s
    sub v11.4s, v23.4s, v11.4s
    stp q0, q1, [x3, #96]
    addp v24.4s, v0.4s, v1.4s
    str q24, [x3, #128]
    sub v24.4s, v0.4s, v1.4s
    stp q2, q24, [x3, #240]
    addp v24.4s, v2.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v0.4s, v2.4s
    sub v25.4s, v1.4s, v2.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q3, q4, [x3, #96]
    addp v24.4s, v3.4s, v4.4s
    str q24, [x3, #128]
    sub v24.4s, v3.4s, v4.4s
    stp q5, q24, [x3, #240]
    addp v24.4s, v5.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v3.4s, v5.4s
    sub v25.4s, v4.4s, v5.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v3.4s, v0.4s
    sub v25.4s, v4.4s, v1.4s
    sub v26.4s, v5.4s, v2.4s
    str q24, [x3, #32]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #160]
    str q25, [x3, #80]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #184]
    str q26, [x3, #128]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #208]
    add x3, x3, #432
    stp q6, q7, [x3, #96]
    addp v24.4s, v6.4s, v7.4s
    str q24, [x3, #128]
    sub v24.4s, v6.4s, v7.4s
    stp q8, q24, [x3, #240]
    addp v24.4s, v8.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v6.4s, v8.4s
    sub v25.4s, v7.4s, v8.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    stp q9, q10, [x3, #96]
    addp v24.4s, v9.4s, v10.4s
    str q24, [x3, #128]
    sub v24.4s, v9.4s, v10.4s
    stp q11, q24, [x3, #240]
    addp v24.4s, v11.4s, v24.4s
    str q24, [x3, #272]
    sub v24.4s, v9.4s, v11.4s
    sub v25.4s, v10.4s, v11.4s
    stp q24, q25, [x3, #384]
    addp v24.4s, v24.4s, v25.4s
    str q24, [x3, #416]
    add x3, x3, #432
    sub v24.4s, v9.4s, v6.4s
    sub v25.4s, v10.4s, v7.4s
    sub v26.4s, v11.4s, v8.4s
    str q24, [x3, #32]
    addp v27.4s, v24.4s, v24.4s
    str d27, [x3, #160]
    str q25, [x3, #80]
    addp v27.4s, v25.4s, v25.4s
    str d27, [x3, #184]
    str q26, [x3, #128]
    addp v27.4s, v26.4s, v26.4s
    str d27, [x3, #208]
    add x3, x3, #432
    sub v0.4s, v6.4s, v0.4s
    sub v1.4s, v7.4s, v1.4s
    sub v2.4s, v8.4s, v2.4s
    sub v3.4s, v9.4s, v3.4s
    sub v4.4s, v10.4s, v4.4s
    sub v5.4s, v11.4s, v5.4s
    str q0, [x3, #32]
    addp v24.4s, v0.4s, v0.4s
    str d24, [x3, #160]
    str q1, [x3, #80]
    addp v24.4s, v1.4s, v1.4s
    str d24, [x3, #184]
    str q2, [x3, #128]
    addp v24.4s, v2.4s, v2.4s
    str d24, [x3, #208]
    add x3, x3, #432
    str q3, [x3, #32]
    addp v24.4s, v3.4s, v3.4s
    str d24, [x3, #160]
    str q4, [x3, #80]
    addp v24.4s, v4.4s, v4.4s
    str d24, [x3, #184]
    str q5, [x3, #128]
    addp v24.4s, v5.4s, v5.4s
    str d24, [x3, #208]
    add x3, x3, #432
    ext v24.16b, v3.16b, v0.16b, #8
    str q24, [x3, #32]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #160]
    ext v24.16b, v4.16b, v1.16b, #8
    str q24, [x3, #80]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #184]
    ext v24.16b, v5.16b, v2.16b, #8
    str q24, [x3, #128]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #208]
    add x3, x3, #432
    ext v24.16b, v0.16b, v3.16b, #8
    str q24, [x3, #32]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #160]
    ext v24.16b, v1.16b, v4.16b, #8
    str q24, [x3, #80]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #184]
    ext v24.16b, v2.16b, v5.16b, #8
    str q24, [x3, #128]
    addp v25.4s, v24.4s, v24.4s
    str d25, [x3, #208]
    add x3, x3, #432
    ret
.p2align 5
.Lk4096_raw9:
slothy_zone0_begin:
                                            // Instructions:    208
                                            // Expected cycles: 52
                                            // Expected IPC:    4.00
                                            //
                                            // ---------------- cycle (expected) ----------------->
                                            // 0                        25                       50
                                            // |------------------------|------------------------|-
        ldp w7, w8, [x1, #160]              // *...................................................
        ldp d4, d5, [x1, #32]               // *...................................................
        ldp d2, d3, [x1, #16]               // *...................................................
        ldp d16, d17, [x1, #128]            // *...................................................
        ldp w3, w4, [x1, #144]              // .*..................................................
        ldp d14, d15, [x1, #112]            // .*..................................................
        ldp w9, w10, [x1, #168]             // .*..................................................
        ldp w25, w26, [x1, #208]            // .*..................................................
        ldp d6, d7, [x1, #48]               // ..*.................................................
        ldp w5, w6, [x1, #152]              // ..*.................................................
        ldp d8, d9, [x1, #64]               // ..*.................................................
        ldp d12, d13, [x1, #96]             // ..*.................................................
        smull v19.2D, v2.2S, v17.2S         // ...*................................................
        smull x27, w3, w4                   // ...*................................................
        ldp d10, d11, [x1, #80]             // ...*................................................
        ldp w17, w24, [x1, #200]            // ...*................................................
        ldp w13, w14, [x1, #184]            // ....*...............................................
        ldp w15, w16, [x1, #192]            // ....*...............................................
        ldp w11, w12, [x1, #176]            // ....*...............................................
        smull x28, w5, w26                  // ....*...............................................
        smlal v19.2D, v4.2S, v15.2S         // .....*..............................................
        ldp d0, d1, [x1, #0]                // .....*..............................................
        smlal v19.2D, v6.2S, v13.2S         // .....*..............................................
        smlal v19.2D, v8.2S, v11.2S         // .....*..............................................
        smaddl x28, w7, w24, x28            // ......*.............................................
        smaddl x28, w9, w16, x28            // ......*.............................................
        smlal v19.2D, v10.2S, v9.2S         // ......*.............................................
        smaddl x28, w11, w14, x28           // ......*.............................................
        smlal v19.2D, v12.2S, v7.2S         // .......*............................................
        smlal v19.2D, v14.2S, v5.2S         // .......*............................................
        smaddl x28, w13, w12, x28           // .......*............................................
        smlal v19.2D, v16.2S, v3.2S         // .......*............................................
        smaddl x28, w15, w10, x28           // ........*...........................................
        smull v18.2D, v0.2S, v1.2S          // ........*...........................................
        smaddl x28, w17, w8, x28            // ........*...........................................
        smaddl x28, w25, w6, x28            // ........*...........................................
        stp q18, q19, [x0, #0]              // .........*..........................................
        stp x27, x28, [x0, #32]             // .........*..........................................
        add x0, x0, #1344                   // .........*..........................................
        smull v18.2D, v0.2S, v3.2S          // .........*..........................................
        smull x27, w3, w6                   // ..........*.........................................
        smull v19.2D, v4.2S, v17.2S         // ..........*.........................................
        smull x28, w7, w26                  // ..........*.........................................
        smlal v18.2D, v2.2S, v1.2S          // ..........*.........................................
        smaddl x27, w5, w4, x27             // ...........*........................................
        smlal v19.2D, v6.2S, v15.2S         // ...........*........................................
        smaddl x28, w9, w24, x28            // ...........*........................................
        smlal v19.2D, v8.2S, v13.2S         // ...........*........................................
        smaddl x28, w11, w16, x28           // ............*.......................................
        smlal v19.2D, v10.2S, v11.2S        // ............*.......................................
        smaddl x28, w13, w14, x28           // ............*.......................................
        smlal v19.2D, v12.2S, v9.2S         // ............*.......................................
        smaddl x28, w15, w12, x28           // .............*......................................
        smlal v19.2D, v14.2S, v7.2S         // .............*......................................
        smaddl x28, w17, w10, x28           // .............*......................................
        smlal v19.2D, v16.2S, v5.2S         // .............*......................................
        smaddl x28, w25, w8, x28            // ..............*.....................................
        stp q18, q19, [x0, #0]              // ..............*.....................................
        stp x27, x28, [x0, #32]             // ..............*.....................................
        add x0, x0, #1344                   // ..............*.....................................
        smull v18.2D, v0.2S, v5.2S          // ...............*....................................
        smull x27, w3, w8                   // ...............*....................................
        smaddl x28, w5, w6, x27             // ...............*....................................
        smlal v18.2D, v2.2S, v3.2S          // ...............*....................................
        smull v24.2D, v6.2S, v17.2S         // ................*...................................
        smull x27, w9, w26                  // ................*...................................
        smlal v18.2D, v4.2S, v1.2S          // ................*...................................
        smaddl x28, w7, w4, x28             // ................*...................................
        smaddl x27, w11, w24, x27           // .................*..................................
        smull v19.2D, v8.2S, v17.2S         // .................*..................................
        smlal v24.2D, v8.2S, v15.2S         // .................*..................................
        smaddl x27, w13, w16, x27           // .................*..................................
        smlal v24.2D, v10.2S, v13.2S        // ..................*.................................
        smaddl x27, w15, w14, x27           // ..................*.................................
        smlal v24.2D, v12.2S, v11.2S        // ..................*.................................
        smaddl x27, w17, w12, x27           // ..................*.................................
        smlal v24.2D, v14.2S, v9.2S         // ...................*................................
        smaddl x27, w25, w10, x27           // ...................*................................
        smlal v24.2D, v16.2S, v7.2S         // ...................*................................
        stp x28, x27, [x0, #32]             // ...................*................................
        smull x28, w3, w10                  // ....................*...............................
        smlal v19.2D, v10.2S, v15.2S        // ....................*...............................
        smaddl x28, w5, w8, x28             // ....................*...............................
        smlal v19.2D, v12.2S, v13.2S        // ....................*...............................
        stp q18, q24, [x0, #0]              // .....................*..............................
        smull v18.2D, v0.2S, v7.2S          // .....................*..............................
        smaddl x27, w7, w6, x28             // .....................*..............................
        smlal v19.2D, v14.2S, v11.2S        // .....................*..............................
        smull x28, w11, w26                 // ......................*.............................
        smaddl x27, w9, w4, x27             // ......................*.............................
        smlal v18.2D, v2.2S, v5.2S          // ......................*.............................
        smaddl x28, w13, w24, x28           // ......................*.............................
        smlal v18.2D, v4.2S, v3.2S          // .......................*............................
        smaddl x28, w15, w16, x28           // .......................*............................
        add x0, x0, #1344                   // .......................*............................
        smlal v18.2D, v6.2S, v1.2S          // .......................*............................
        smaddl x28, w17, w14, x28           // ........................*...........................
        smlal v19.2D, v16.2S, v9.2S         // ........................*...........................
        smaddl x28, w25, w12, x28           // ........................*...........................
        stp q18, q19, [x0, #0]              // ........................*...........................
        stp x27, x28, [x0, #32]             // .........................*..........................
        add x0, x0, #1344                   // .........................*..........................
        smull v18.2D, v0.2S, v9.2S          // .........................*..........................
        smull x27, w3, w12                  // .........................*..........................
        smull v19.2D, v10.2S, v17.2S        // ..........................*.........................
        smull x28, w13, w26                 // ..........................*.........................
        smlal v18.2D, v2.2S, v7.2S          // ..........................*.........................
        smaddl x27, w5, w10, x27            // ..........................*.........................
        smlal v19.2D, v12.2S, v15.2S        // ...........................*........................
        smaddl x28, w15, w24, x28           // ...........................*........................
        smlal v18.2D, v4.2S, v5.2S          // ...........................*........................
        smaddl x27, w7, w8, x27             // ...........................*........................
        smlal v19.2D, v14.2S, v13.2S        // ............................*.......................
        smaddl x28, w17, w16, x28           // ............................*.......................
        smlal v18.2D, v6.2S, v3.2S          // ............................*.......................
        smaddl x27, w9, w6, x27             // ............................*.......................
        smlal v19.2D, v16.2S, v11.2S        // .............................*......................
        smaddl x28, w25, w14, x28           // .............................*......................
        smlal v18.2D, v8.2S, v1.2S          // .............................*......................
        smaddl x27, w11, w4, x27            // .............................*......................
        stp q18, q19, [x0, #0]              // ..............................*.....................
        stp x27, x28, [x0, #32]             // ..............................*.....................
        add x0, x0, #1344                   // ..............................*.....................
        smull v18.2D, v0.2S, v11.2S         // ..............................*.....................
        smull x27, w3, w14                  // ...............................*....................
        smaddl x28, w5, w12, x27            // ...............................*....................
        smlal v18.2D, v2.2S, v9.2S          // ...............................*....................
        smaddl x27, w7, w10, x28            // ...............................*....................
        smlal v18.2D, v4.2S, v7.2S          // ................................*...................
        smaddl x27, w9, w8, x27             // ................................*...................
        smlal v18.2D, v6.2S, v5.2S          // ................................*...................
        smull v24.2D, v12.2S, v17.2S        // ................................*...................
        smaddl x28, w11, w6, x27            // .................................*..................
        smull x27, w15, w26                 // .................................*..................
        smlal v18.2D, v8.2S, v3.2S          // .................................*..................
        smlal v18.2D, v10.2S, v1.2S         // .................................*..................
        smaddl x28, w13, w4, x28            // ..................................*.................
        smaddl x27, w17, w24, x27           // ..................................*.................
        smlal v24.2D, v14.2S, v15.2S        // ..................................*.................
        smaddl x27, w25, w16, x27           // ..................................*.................
        smlal v24.2D, v16.2S, v13.2S        // ...................................*................
        smull v19.2D, v14.2S, v17.2S        // ...................................*................
        stp x28, x27, [x0, #32]             // ...................................*................
        smull x27, w17, w26                 // ...................................*................
        smaddl x28, w25, w24, x27           // ....................................*...............
        stp q18, q24, [x0, #0]              // ....................................*...............
        smull v18.2D, v0.2S, v13.2S         // ....................................*...............
        smull x27, w3, w16                  // ....................................*...............
        smlal v19.2D, v16.2S, v15.2S        // .....................................*..............
        add x0, x0, #1344                   // .....................................*..............
        smlal v18.2D, v2.2S, v11.2S         // .....................................*..............
        smaddl x27, w5, w14, x27            // .....................................*..............
        smaddl x27, w7, w12, x27            // ......................................*.............
        smlal v18.2D, v4.2S, v9.2S          // ......................................*.............
        smaddl x27, w9, w10, x27            // ......................................*.............
        smlal v18.2D, v6.2S, v7.2S          // ......................................*.............
        smaddl x27, w11, w8, x27            // .......................................*............
        smlal v18.2D, v8.2S, v5.2S          // .......................................*............
        smlal v18.2D, v10.2S, v3.2S         // .......................................*............
        smaddl x27, w13, w6, x27            // .......................................*............
        smlal v18.2D, v12.2S, v1.2S         // ........................................*...........
        smaddl x27, w15, w4, x27            // ........................................*...........
        stp q18, q19, [x0, #0]              // ........................................*...........
        stp x27, x28, [x0, #32]             // ........................................*...........
        add x0, x0, #1344                   // .........................................*..........
        smull v18.2D, v0.2S, v15.2S         // .........................................*..........
        smull x27, w3, w24                  // .........................................*..........
        smull v19.2D, v16.2S, v17.2S        // .........................................*..........
        smull x28, w25, w26                 // ..........................................*.........
        smlal v18.2D, v2.2S, v13.2S         // ..........................................*.........
        smaddl x27, w5, w16, x27            // ..........................................*.........
        smlal v18.2D, v4.2S, v11.2S         // ..........................................*.........
        smaddl x27, w7, w14, x27            // ...........................................*........
        smlal v18.2D, v6.2S, v9.2S          // ...........................................*........
        smaddl x27, w9, w12, x27            // ...........................................*........
        smlal v18.2D, v8.2S, v7.2S          // ...........................................*........
        smaddl x27, w11, w10, x27           // ............................................*.......
        smlal v18.2D, v10.2S, v5.2S         // ............................................*.......
        smaddl x27, w13, w8, x27            // ............................................*.......
        smlal v18.2D, v12.2S, v3.2S         // ............................................*.......
        smaddl x27, w15, w6, x27            // .............................................*......
        smlal v18.2D, v14.2S, v1.2S         // .............................................*......
        smaddl x27, w17, w4, x27            // .............................................*......
        stp q18, q19, [x0, #0]              // .............................................*......
        stp x27, x28, [x0, #32]             // ..............................................*.....
        add x0, x0, #1344                   // ..............................................*.....
        smull v0.2D, v0.2S, v17.2S          // ..............................................*.....
        smlal v0.2D, v2.2S, v15.2S          // ..............................................*.....
        mov x27, #0                         // ...............................................*....
        movi v28.2D, #0                     // ...............................................*....
        smull x3, w3, w26                   // ...............................................*....
        smlal v0.2D, v4.2S, v13.2S          // ...............................................*....
        smaddl x3, w5, w24, x3              // ................................................*...
        smlal v0.2D, v6.2S, v11.2S          // ................................................*...
        smlal v0.2D, v8.2S, v9.2S           // ................................................*...
        smaddl x3, w7, w16, x3              // ................................................*...
        smlal v0.2D, v10.2S, v7.2S          // .................................................*..
        smaddl x3, w9, w14, x3              // .................................................*..
        smlal v0.2D, v12.2S, v5.2S          // .................................................*..
        smaddl x3, w11, w12, x3             // .................................................*..
        smlal v0.2D, v14.2S, v3.2S          // ..................................................*.
        smaddl x3, w13, w10, x3             // ..................................................*.
        smlal v0.2D, v16.2S, v1.2S          // ..................................................*.
        smaddl x3, w15, w8, x3              // ..................................................*.
        smaddl x3, w17, w6, x3              // ...................................................*
        smaddl x3, w25, w4, x3              // ...................................................*
        stp q0, q28, [x0, #0]               // ...................................................*
        stp x3, x27, [x0, #32]              // ...................................................*

                                             // ---------------- cycle (expected) ----------------->
                                             // 0                        25                       50
                                             // |------------------------|------------------------|-
        // ldp d0, d1, [x1, #0]              // .....*..............................................
        // ldp w3, w4, [x1, #144]            // .*..................................................
        // ldp d2, d3, [x1, #16]             // *...................................................
        // ldp w5, w6, [x1, #152]            // ..*.................................................
        // ldp d4, d5, [x1, #32]             // *...................................................
        // ldp w7, w8, [x1, #160]            // *...................................................
        // ldp d6, d7, [x1, #48]             // ..*.................................................
        // ldp w9, w10, [x1, #168]           // .*..................................................
        // ldp d8, d9, [x1, #64]             // ..*.................................................
        // ldp w11, w12, [x1, #176]          // ....*...............................................
        // ldp d10, d11, [x1, #80]           // ...*................................................
        // ldp w13, w14, [x1, #184]          // ....*...............................................
        // ldp d12, d13, [x1, #96]           // ..*.................................................
        // ldp w15, w16, [x1, #192]          // ....*...............................................
        // ldp d14, d15, [x1, #112]          // .*..................................................
        // ldp w17, w24, [x1, #200]          // ...*................................................
        // ldp d16, d17, [x1, #128]          // *...................................................
        // ldp w25, w26, [x1, #208]          // .*..................................................
        // smull v18.2D, v0.2S, v1.2S        // ........*...........................................
        // smull x27, w3, w4                 // ...*................................................
        // smull v19.2D, v2.2S, v17.2S       // ...*................................................
        // smull x28, w5, w26                // ....*...............................................
        // smlal v19.2D, v4.2S, v15.2S       // .....*..............................................
        // smaddl x28, w7, w24, x28          // ......*.............................................
        // smlal v19.2D, v6.2S, v13.2S       // .....*..............................................
        // smaddl x28, w9, w16, x28          // ......*.............................................
        // smlal v19.2D, v8.2S, v11.2S       // .....*..............................................
        // smaddl x28, w11, w14, x28         // ......*.............................................
        // smlal v19.2D, v10.2S, v9.2S       // ......*.............................................
        // smaddl x28, w13, w12, x28         // .......*............................................
        // smlal v19.2D, v12.2S, v7.2S       // .......*............................................
        // smaddl x28, w15, w10, x28         // ........*...........................................
        // smlal v19.2D, v14.2S, v5.2S       // .......*............................................
        // smaddl x28, w17, w8, x28          // ........*...........................................
        // smlal v19.2D, v16.2S, v3.2S       // .......*............................................
        // smaddl x28, w25, w6, x28          // ........*...........................................
        // stp q18, q19, [x0, #0]            // .........*..........................................
        // stp x27, x28, [x0, #32]           // .........*..........................................
        // add x0, x0, #1344                 // .........*..........................................
        // smull v18.2D, v0.2S, v3.2S        // .........*..........................................
        // smull x27, w3, w6                 // ..........*.........................................
        // smull v19.2D, v4.2S, v17.2S       // ..........*.........................................
        // smull x28, w7, w26                // ..........*.........................................
        // smlal v18.2D, v2.2S, v1.2S        // ..........*.........................................
        // smaddl x27, w5, w4, x27           // ...........*........................................
        // smlal v19.2D, v6.2S, v15.2S       // ...........*........................................
        // smaddl x28, w9, w24, x28          // ...........*........................................
        // smlal v19.2D, v8.2S, v13.2S       // ...........*........................................
        // smaddl x28, w11, w16, x28         // ............*.......................................
        // smlal v19.2D, v10.2S, v11.2S      // ............*.......................................
        // smaddl x28, w13, w14, x28         // ............*.......................................
        // smlal v19.2D, v12.2S, v9.2S       // ............*.......................................
        // smaddl x28, w15, w12, x28         // .............*......................................
        // smlal v19.2D, v14.2S, v7.2S       // .............*......................................
        // smaddl x28, w17, w10, x28         // .............*......................................
        // smlal v19.2D, v16.2S, v5.2S       // .............*......................................
        // smaddl x28, w25, w8, x28          // ..............*.....................................
        // stp q18, q19, [x0, #0]            // ..............*.....................................
        // stp x27, x28, [x0, #32]           // ..............*.....................................
        // add x0, x0, #1344                 // ..............*.....................................
        // smull v18.2D, v0.2S, v5.2S        // ...............*....................................
        // smull x27, w3, w8                 // ...............*....................................
        // smull v19.2D, v6.2S, v17.2S       // ................*...................................
        // smull x28, w9, w26                // ................*...................................
        // smlal v18.2D, v2.2S, v3.2S        // ...............*....................................
        // smaddl x27, w5, w6, x27           // ...............*....................................
        // smlal v19.2D, v8.2S, v15.2S       // .................*..................................
        // smaddl x28, w11, w24, x28         // .................*..................................
        // smlal v18.2D, v4.2S, v1.2S        // ................*...................................
        // smaddl x27, w7, w4, x27           // ................*...................................
        // smlal v19.2D, v10.2S, v13.2S      // ..................*.................................
        // smaddl x28, w13, w16, x28         // .................*..................................
        // smlal v19.2D, v12.2S, v11.2S      // ..................*.................................
        // smaddl x28, w15, w14, x28         // ..................*.................................
        // smlal v19.2D, v14.2S, v9.2S       // ...................*................................
        // smaddl x28, w17, w12, x28         // ..................*.................................
        // smlal v19.2D, v16.2S, v7.2S       // ...................*................................
        // smaddl x28, w25, w10, x28         // ...................*................................
        // stp q18, q19, [x0, #0]            // .....................*..............................
        // stp x27, x28, [x0, #32]           // ...................*................................
        // add x0, x0, #1344                 // .......................*............................
        // smull v18.2D, v0.2S, v7.2S        // .....................*..............................
        // smull x27, w3, w10                // ....................*...............................
        // smull v19.2D, v8.2S, v17.2S       // .................*..................................
        // smull x28, w11, w26               // ......................*.............................
        // smlal v18.2D, v2.2S, v5.2S        // ......................*.............................
        // smaddl x27, w5, w8, x27           // ....................*...............................
        // smlal v19.2D, v10.2S, v15.2S      // ....................*...............................
        // smaddl x28, w13, w24, x28         // ......................*.............................
        // smlal v18.2D, v4.2S, v3.2S        // .......................*............................
        // smaddl x27, w7, w6, x27           // .....................*..............................
        // smlal v19.2D, v12.2S, v13.2S      // ....................*...............................
        // smaddl x28, w15, w16, x28         // .......................*............................
        // smlal v18.2D, v6.2S, v1.2S        // .......................*............................
        // smaddl x27, w9, w4, x27           // ......................*.............................
        // smlal v19.2D, v14.2S, v11.2S      // .....................*..............................
        // smaddl x28, w17, w14, x28         // ........................*...........................
        // smlal v19.2D, v16.2S, v9.2S       // ........................*...........................
        // smaddl x28, w25, w12, x28         // ........................*...........................
        // stp q18, q19, [x0, #0]            // ........................*...........................
        // stp x27, x28, [x0, #32]           // .........................*..........................
        // add x0, x0, #1344                 // .........................*..........................
        // smull v18.2D, v0.2S, v9.2S        // .........................*..........................
        // smull x27, w3, w12                // .........................*..........................
        // smull v19.2D, v10.2S, v17.2S      // ..........................*.........................
        // smull x28, w13, w26               // ..........................*.........................
        // smlal v18.2D, v2.2S, v7.2S        // ..........................*.........................
        // smaddl x27, w5, w10, x27          // ..........................*.........................
        // smlal v19.2D, v12.2S, v15.2S      // ...........................*........................
        // smaddl x28, w15, w24, x28         // ...........................*........................
        // smlal v18.2D, v4.2S, v5.2S        // ...........................*........................
        // smaddl x27, w7, w8, x27           // ...........................*........................
        // smlal v19.2D, v14.2S, v13.2S      // ............................*.......................
        // smaddl x28, w17, w16, x28         // ............................*.......................
        // smlal v18.2D, v6.2S, v3.2S        // ............................*.......................
        // smaddl x27, w9, w6, x27           // ............................*.......................
        // smlal v19.2D, v16.2S, v11.2S      // .............................*......................
        // smaddl x28, w25, w14, x28         // .............................*......................
        // smlal v18.2D, v8.2S, v1.2S        // .............................*......................
        // smaddl x27, w11, w4, x27          // .............................*......................
        // stp q18, q19, [x0, #0]            // ..............................*.....................
        // stp x27, x28, [x0, #32]           // ..............................*.....................
        // add x0, x0, #1344                 // ..............................*.....................
        // smull v18.2D, v0.2S, v11.2S       // ..............................*.....................
        // smull x27, w3, w14                // ...............................*....................
        // smull v19.2D, v12.2S, v17.2S      // ................................*...................
        // smull x28, w15, w26               // .................................*..................
        // smlal v18.2D, v2.2S, v9.2S        // ...............................*....................
        // smaddl x27, w5, w12, x27          // ...............................*....................
        // smlal v19.2D, v14.2S, v15.2S      // ..................................*.................
        // smaddl x28, w17, w24, x28         // ..................................*.................
        // smlal v18.2D, v4.2S, v7.2S        // ................................*...................
        // smaddl x27, w7, w10, x27          // ...............................*....................
        // smlal v19.2D, v16.2S, v13.2S      // ...................................*................
        // smaddl x28, w25, w16, x28         // ..................................*.................
        // smlal v18.2D, v6.2S, v5.2S        // ................................*...................
        // smaddl x27, w9, w8, x27           // ................................*...................
        // smlal v18.2D, v8.2S, v3.2S        // .................................*..................
        // smaddl x27, w11, w6, x27          // .................................*..................
        // smlal v18.2D, v10.2S, v1.2S       // .................................*..................
        // smaddl x27, w13, w4, x27          // ..................................*.................
        // stp q18, q19, [x0, #0]            // ....................................*...............
        // stp x27, x28, [x0, #32]           // ...................................*................
        // add x0, x0, #1344                 // .....................................*..............
        // smull v18.2D, v0.2S, v13.2S       // ....................................*...............
        // smull x27, w3, w16                // ....................................*...............
        // smull v19.2D, v14.2S, v17.2S      // ...................................*................
        // smull x28, w17, w26               // ...................................*................
        // smlal v18.2D, v2.2S, v11.2S       // .....................................*..............
        // smaddl x27, w5, w14, x27          // .....................................*..............
        // smlal v19.2D, v16.2S, v15.2S      // .....................................*..............
        // smaddl x28, w25, w24, x28         // ....................................*...............
        // smlal v18.2D, v4.2S, v9.2S        // ......................................*.............
        // smaddl x27, w7, w12, x27          // ......................................*.............
        // smlal v18.2D, v6.2S, v7.2S        // ......................................*.............
        // smaddl x27, w9, w10, x27          // ......................................*.............
        // smlal v18.2D, v8.2S, v5.2S        // .......................................*............
        // smaddl x27, w11, w8, x27          // .......................................*............
        // smlal v18.2D, v10.2S, v3.2S       // .......................................*............
        // smaddl x27, w13, w6, x27          // .......................................*............
        // smlal v18.2D, v12.2S, v1.2S       // ........................................*...........
        // smaddl x27, w15, w4, x27          // ........................................*...........
        // stp q18, q19, [x0, #0]            // ........................................*...........
        // stp x27, x28, [x0, #32]           // ........................................*...........
        // add x0, x0, #1344                 // .........................................*..........
        // smull v18.2D, v0.2S, v15.2S       // .........................................*..........
        // smull x27, w3, w24                // .........................................*..........
        // smull v19.2D, v16.2S, v17.2S      // .........................................*..........
        // smull x28, w25, w26               // ..........................................*.........
        // smlal v18.2D, v2.2S, v13.2S       // ..........................................*.........
        // smaddl x27, w5, w16, x27          // ..........................................*.........
        // smlal v18.2D, v4.2S, v11.2S       // ..........................................*.........
        // smaddl x27, w7, w14, x27          // ...........................................*........
        // smlal v18.2D, v6.2S, v9.2S        // ...........................................*........
        // smaddl x27, w9, w12, x27          // ...........................................*........
        // smlal v18.2D, v8.2S, v7.2S        // ...........................................*........
        // smaddl x27, w11, w10, x27         // ............................................*.......
        // smlal v18.2D, v10.2S, v5.2S       // ............................................*.......
        // smaddl x27, w13, w8, x27          // ............................................*.......
        // smlal v18.2D, v12.2S, v3.2S       // ............................................*.......
        // smaddl x27, w15, w6, x27          // .............................................*......
        // smlal v18.2D, v14.2S, v1.2S       // .............................................*......
        // smaddl x27, w17, w4, x27          // .............................................*......
        // stp q18, q19, [x0, #0]            // .............................................*......
        // stp x27, x28, [x0, #32]           // ..............................................*.....
        // add x0, x0, #1344                 // ..............................................*.....
        // smull v0.2D, v0.2S, v17.2S        // ..............................................*.....
        // smull x3, w3, w26                 // ...............................................*....
        // smlal v0.2D, v2.2S, v15.2S        // ..............................................*.....
        // smaddl x3, w5, w24, x3            // ................................................*...
        // smlal v0.2D, v4.2S, v13.2S        // ...............................................*....
        // smaddl x3, w7, w16, x3            // ................................................*...
        // smlal v0.2D, v6.2S, v11.2S        // ................................................*...
        // smaddl x3, w9, w14, x3            // .................................................*..
        // smlal v0.2D, v8.2S, v9.2S         // ................................................*...
        // smaddl x3, w11, w12, x3           // .................................................*..
        // smlal v0.2D, v10.2S, v7.2S        // .................................................*..
        // smaddl x3, w13, w10, x3           // ..................................................*.
        // smlal v0.2D, v12.2S, v5.2S        // .................................................*..
        // smaddl x3, w15, w8, x3            // ..................................................*.
        // smlal v0.2D, v14.2S, v3.2S        // ..................................................*.
        // smaddl x3, w17, w6, x3            // ...................................................*
        // smlal v0.2D, v16.2S, v1.2S        // ..................................................*.
        // smaddl x3, w25, w4, x3            // ...................................................*
        // movi v1.2D, #0                    // ...............................................*....
        // mov x4, #0                        // ...............................................*....
        // stp q0, q1, [x0, #0]              // ...................................................*
        // stp x3, x4, [x0, #32]             // ...................................................*

slothy_zone0_end:
    ret
.p2align 5
.Lk4096_light:
slothy_zone1_begin:
                                            // Instructions:    280
                                            // Expected cycles: 70
                                            // Expected IPC:    4.00
                                            //
                                            // ------------------------- cycle (expected) -------------------------->
                                            // 0                        25                       50
                                            // |------------------------|------------------------|-------------------
        ldp w3, w4, [x1, #32]               // *.....................................................................
        ldp w13, w14, [x1, #136]            // *.....................................................................
        ldp d10, d11, [x1, #112]            // *.....................................................................
        ldp w9, w10, [x1, #40]              // *.....................................................................
        ldp d8, d9, [x1, #64]               // .*....................................................................
        ldp w5, w6, [x1, #80]               // .*....................................................................
        ldp d18, d1, [x1, #0]               // .*....................................................................
        ldp w7, w8, [x1, #128]              // .*....................................................................
        smull x16, w13, w14                 // ..*...................................................................
        ldp d2, d3, [x1, #48]               // ..*...................................................................
        ldp d4, d21, [x1, #96]              // ..*...................................................................
        smull v19.2D, v10.2S, v11.2S        // ..*...................................................................
        smull x17, w9, w10                  // ...*..................................................................
        ldp w11, w12, [x1, #88]             // ...*..................................................................
        smull v15.2D, v8.2S, v11.2S         // ...*..................................................................
        ldp d6, d7, [x1, #16]               // ...*..................................................................
        smull x15, w3, w6                   // ....*.................................................................
        smull v12.2D, v18.2S, v1.2S         // ....*.................................................................
        smull x28, w7, w8                   // ....*.................................................................
        smull v16.2D, v18.2S, v3.2S         // ....*.................................................................
        smaddl x15, w5, w4, x15             // .....*................................................................
        smlal v15.2D, v10.2S, v9.2S         // .....*................................................................
        smull x25, w9, w12                  // .....*................................................................
        smull v0.2D, v18.2S, v21.2S         // .....*................................................................
        smull x24, w5, w8                   // ......*...............................................................
        smlal v16.2D, v2.2S, v1.2S          // ......*...............................................................
        smaddl x27, w11, w10, x25           // ......*...............................................................
        smull v24.2D, v6.2S, v9.2S          // ......*...............................................................
        smaddl x24, w7, w6, x24             // .......*..............................................................
        smull v28.2D, v6.2S, v7.2S          // .......*..............................................................
        add x26, x28, x27                   // .......*..............................................................
        fmov d18, x15                       // .......*..............................................................
        add x17, x24, x17                   // ........*.............................................................
        smull v17.2D, v4.2S, v21.2S         // ........*.............................................................
        smlal v24.2D, v8.2S, v7.2S          // ........*.............................................................
        smull x24, w3, w4                   // ........*.............................................................
        smull v13.2D, v2.2S, v21.2S         // .........*............................................................
        smull x15, w11, w14                 // .........*............................................................
        ins v18.d[1], x26                   // .........*............................................................
        fmov d14, x24                       // .........*............................................................
        smaddl x15, w13, w12, x15           // ..........*...........................................................
        add v17.2D, v17.2D, v24.2D          // ..........*...........................................................
        smlal v13.2D, v4.2S, v3.2S          // ..........*...........................................................
        fmov d20, x15                       // ..........*...........................................................
        ins v14.d[1], x17                   // ...........*..........................................................
        add v13.2D, v13.2D, v28.2D          // ...........*..........................................................
        ins v20.d[1], x16                   // ...........*..........................................................
        smull x3, w3, w8                    // ...........*..........................................................
        smull v5.2D, v6.2S, v11.2S          // ............*.........................................................
        smull x8, w9, w14                   // ............*.........................................................
        smlal v0.2D, v2.2S, v3.2S           // ............*.........................................................
        smaddl x3, w5, w6, x3               // ............*.........................................................
        smlal v5.2D, v8.2S, v9.2S           // .............*........................................................
        smaddl x5, w11, w12, x8             // .............*........................................................
        smlal v0.2D, v4.2S, v1.2S           // .............*........................................................
        smaddl x3, w7, w4, x3               // .............*........................................................
        smlal v5.2D, v10.2S, v7.2S          // ..............*.......................................................
        smaddl x4, w13, w10, x5             // ..............*.......................................................
        fmov d1, x3                         // ..............*.......................................................
        ins v1.d[1], x4                     // ..............*.......................................................
        add x1, x1, #144                    // ...............*......................................................
        ldp d2, d3, [x1, #0]                // ...............*......................................................
        ldp w3, w4, [x1, #32]               // ...............*......................................................
        ldp d4, d6, [x1, #48]               // ...............*......................................................
        ldp w5, w6, [x1, #80]               // ................*.....................................................
        ldp d7, d8, [x1, #96]               // ................*.....................................................
        ldp w7, w8, [x1, #128]              // ................*.....................................................
        ldp d9, d10, [x1, #16]              // ................*.....................................................
        ldp w9, w10, [x1, #40]              // .................*....................................................
        ldp d11, d21, [x1, #64]             // .................*....................................................
        ldp w11, w12, [x1, #88]             // .................*....................................................
        ldp d22, d23, [x1, #112]            // .................*....................................................
        ldp w13, w14, [x1, #136]            // ..................*...................................................
        smull v24.2D, v2.2S, v3.2S          // ..................*...................................................
        smull x15, w3, w4                   // ..................*...................................................
        smull v25.2D, v4.2S, v8.2S          // ..................*...................................................
        smull x16, w5, w8                   // ...................*..................................................
        smull v26.2D, v9.2S, v10.2S         // ...................*..................................................
        smull x17, w9, w10                  // ...................*..................................................
        smull v27.2D, v11.2S, v23.2S        // ...................*..................................................
        smull x24, w11, w14                 // ....................*.................................................
        smlal v25.2D, v7.2S, v6.2S          // ....................*.................................................
        smaddl x16, w7, w6, x16             // ....................*.................................................
        smlal v27.2D, v22.2S, v21.2S        // ....................*.................................................
        smull x26, w3, w6                   // .....................*................................................
        str q16, [x0, #1344]                // .....................*................................................
        add v29.2D, v13.2D, v12.2D          // .....................*................................................
        umov x27, v20.d[0]                  // .....................*................................................
        smaddl x25, w13, w12, x24           // ......................*...............................................
        str x16, [x0, #8104]                // ......................*...............................................
        add v28.2D, v15.2D, v24.2D          // ......................*...............................................
        umov x24, v14.d[1]                  // ......................*...............................................
        sub v30.2D, v29.2D, v26.2D          // .......................*..............................................
        smaddl x28, w5, w4, x26             // .......................*..............................................
        add x27, x27, x15                   // .......................*..............................................
        umov x26, v14.d[0]                  // .......................*..............................................
        smull v26.2D, v9.2S, v21.2S         // ........................*.............................................
        add v14.2D, v28.2D, v25.2D          // ........................*.............................................
        add x15, x27, x16                   // ........................*.............................................
        add x27, x24, x27                   // ........................*.............................................
        str x26, [x0, #32]                  // .........................*............................................
        add x24, x24, x26                   // .........................*............................................
        add x26, x27, x26                   // .........................*............................................
        smull v29.2D, v2.2S, v6.2S          // .........................*............................................
        sub x25, x26, x25                   // ..........................*...........................................
        sub x24, x24, x17                   // ..........................*...........................................
        umov x26, v18.d[0]                  // ..........................*...........................................
        add v31.2D, v13.2D, v28.2D          // ..........................*...........................................
        fmov d15, x25                       // ...........................*..........................................
        add x16, x27, x16                   // ...........................*..........................................
        smlal v26.2D, v11.2S, v10.2S        // ...........................*..........................................
        str q30, [x0, #4032]                // ...........................*..........................................
        add v24.2D, v31.2D, v12.2D          // ............................*.........................................
        str x24, [x0, #4064]                // ............................*.........................................
        str q12, [x0, #0]                   // ............................*.........................................
        smlal v29.2D, v4.2S, v3.2S          // ............................*.........................................
        smull x17, w9, w12                  // .............................*........................................
        add v13.2D, v31.2D, v25.2D          // .............................*........................................
        str q25, [x0, #8080]                // .............................*........................................
        smull v25.2D, v7.2S, v8.2S          // .............................*........................................
        sub v12.2D, v24.2D, v27.2D          // ..............................*.......................................
        str x26, [x0, #1376]                // ..............................*.......................................
        smull x25, w13, w14                 // ..............................*.......................................
        umov x27, v20.d[1]                  // ..............................*.......................................
        ins v15.d[1], x16                   // ...............................*......................................
        smaddl x24, w11, w10, x17           // ...............................*......................................
        smull v27.2D, v22.2S, v23.2S        // ...............................*......................................
        add x16, x27, x28                   // ...............................*......................................
        umov x27, v18.d[1]                  // ................................*.....................................
        add v18.2D, v19.2D, v29.2D          // ................................*.....................................
        smull x17, w7, w8                   // ................................*.....................................
        add v19.2D, v17.2D, v18.2D          // ................................*.....................................
        add x28, x27, x16                   // .................................*....................................
        add v17.2D, v17.2D, v16.2D          // .................................*....................................
        add x27, x27, x26                   // .................................*....................................
        sub v17.2D, v17.2D, v26.2D          // .................................*....................................
        sub x24, x27, x24                   // ..................................*...................................
        str q17, [x0, #5376]                // ..................................*...................................
        str x24, [x0, #5408]                // ..................................*...................................
        str q25, [x0, #9424]                // ..................................*...................................
        str x17, [x0, #9448]                // ...................................*..................................
        add v16.2D, v19.2D, v16.2D          // ...................................*..................................
        add x24, x28, x26                   // ...................................*..................................
        sub v16.2D, v16.2D, v27.2D          // ...................................*..................................
        sub x24, x24, x25                   // ....................................*.................................
        add v17.2D, v19.2D, v25.2D          // ....................................*.................................
        add x25, x28, x17                   // ....................................*.................................
        add v18.2D, v18.2D, v25.2D          // ....................................*.................................
        add x16, x16, x17                   // .....................................*................................
        fmov d19, x24                       // .....................................*................................
        ins v19.d[1], x25                   // .....................................*................................
        fmov d20, x15                       // .....................................*................................
        ins v20.d[1], x16                   // ......................................*...............................
        smull v2.2D, v2.2S, v8.2S           // ......................................*...............................
        smull x3, w3, w8                    // ......................................*...............................
        smull v8.2D, v9.2S, v23.2S          // ......................................*...............................
        smull x8, w9, w14                   // .......................................*..............................
        smlal v2.2D, v4.2S, v6.2S           // .......................................*..............................
        smaddl x3, w5, w6, x3               // .......................................*..............................
        smlal v8.2D, v11.2S, v21.2S         // .......................................*..............................
        smaddl x5, w11, w12, x8             // ........................................*.............................
        smlal v2.2D, v7.2S, v3.2S           // ........................................*.............................
        smaddl x3, w7, w4, x3               // ........................................*.............................
        smlal v8.2D, v22.2S, v10.2S         // ........................................*.............................
        smaddl x4, w13, w10, x5             // .........................................*............................
        umov x5, v1.d[0]                    // .........................................*............................
        str q0, [x0, #2688]                 // .........................................*............................
        str x5, [x0, #2720]                 // .........................................*............................
        add v28.2D, v0.2D, v5.2D            // ..........................................*...........................
        umov x10, v1.d[1]                   // ..........................................*...........................
        add x1, x1, #144                    // ..........................................*...........................
        mov x24, #0                         // ..........................................*...........................
        ldp w7, w8, [x1, #128]              // ...........................................*..........................
        ldp d11, d21, [x1, #64]             // ...........................................*..........................
        str q2, [x0, #6736]                 // ...........................................*..........................
        add v1.2D, v5.2D, v2.2D             // ...........................................*..........................
        add x26, x5, x10                    // ............................................*.........................
        sub v30.2D, v28.2D, v8.2D           // ............................................*.........................
        ldp d22, d23, [x1, #112]            // ............................................*.........................
        ldp w5, w6, [x1, #80]               // ............................................*.........................
        add x28, x10, x3                    // .............................................*........................
        ldp d3, d4, [x1, #0]                // .............................................*........................
        ldp w9, w10, [x1, #40]              // .............................................*........................
        add x27, x26, x3                    // .............................................*........................
        add v0.2D, v28.2D, v2.2D            // ..............................................*.......................
        fmov d2, x27                        // ..............................................*.......................
        ldp d5, d6, [x1, #48]               // ..............................................*.......................
        ldp d7, d8, [x1, #96]               // ..............................................*.......................
        ldp w11, w12, [x1, #88]             // ...............................................*......................
        ldp w13, w14, [x1, #136]            // ...............................................*......................
        sub x26, x26, x4                    // ...............................................*......................
        str x3, [x0, #6760]                 // ...............................................*......................
        ldp d9, d10, [x1, #16]              // ................................................*.....................
        ldp w3, w4, [x1, #32]               // ................................................*.....................
        smull x16, w5, w8                   // ................................................*.....................
        smull v27.2D, v11.2S, v23.2S        // ................................................*.....................
        smull v24.2D, v3.2S, v4.2S          // .................................................*....................
        str x24, [x0, #10792]               // .................................................*....................
        movi v31.2D, #0                     // .................................................*....................
        smull x17, w9, w10                  // .................................................*....................
        ins v2.d[1], x28                    // ..................................................*...................
        smull v25.2D, v5.2S, v8.2S          // ..................................................*...................
        smaddl x16, w7, w6, x16             // ..................................................*...................
        str q30, [x0, #6720]                // ..................................................*...................
        smlal v27.2D, v22.2S, v21.2S        // ...................................................*..................
        umov x25, v15.d[0]                  // ...................................................*..................
        smull x24, w11, w14                 // ...................................................*..................
        str x26, [x0, #6752]                // ...................................................*..................
        umov x26, v15.d[1]                  // ....................................................*.................
        smull v26.2D, v9.2S, v10.2S         // ....................................................*.................
        smull x15, w3, w4                   // ....................................................*.................
        smlal v25.2D, v7.2S, v6.2S          // ....................................................*.................
        str q31, [x0, #10768]               // .....................................................*................
        smaddl x24, w13, w12, x24           // .....................................................*................
        sub v12.2D, v12.2D, v24.2D          // .....................................................*................
        sub x15, x25, x15                   // .....................................................*................
        sub v13.2D, v13.2D, v25.2D          // ......................................................*...............
        sub x16, x26, x16                   // ......................................................*...............
        umov x25, v20.d[0]                  // ......................................................*...............
        sub v14.2D, v14.2D, v27.2D          // ......................................................*...............
        sub x24, x25, x24                   // .......................................................*..............
        str q14, [x0, #4048]                // .......................................................*..............
        str x24, [x0, #4072]                // .......................................................*..............
        sub v13.2D, v13.2D, v26.2D          // .......................................................*..............
        sub x16, x16, x17                   // ........................................................*.............
        str q12, [x0, #8064]                // ........................................................*.............
        str x15, [x0, #8096]                // ........................................................*.............
        str q13, [x0, #16]                  // ........................................................*.............
        str x16, [x0, #40]                  // .........................................................*............
        smull v12.2D, v3.2S, v6.2S          // .........................................................*............
        smull x15, w3, w6                   // .........................................................*............
        smull v13.2D, v7.2S, v8.2S          // .........................................................*............
        smull x16, w7, w8                   // ..........................................................*...........
        smull v14.2D, v9.2S, v21.2S         // ..........................................................*...........
        smull x17, w9, w12                  // ..........................................................*...........
        smull v15.2D, v22.2S, v23.2S        // ..........................................................*...........
        smull x24, w13, w14                 // ...........................................................*..........
        smlal v12.2D, v5.2S, v4.2S          // ...........................................................*..........
        smaddl x15, w5, w4, x15             // ...........................................................*..........
        smlal v14.2D, v11.2S, v10.2S        // ...........................................................*..........
        smaddl x17, w11, w10, x17           // ............................................................*.........
        umov x25, v19.d[0]                  // ............................................................*.........
        umov x26, v19.d[1]                  // ............................................................*.........
        sub v12.2D, v16.2D, v12.2D          // ............................................................*.........
        sub x15, x25, x15                   // .............................................................*........
        sub v13.2D, v17.2D, v13.2D          // .............................................................*........
        sub x16, x26, x16                   // .............................................................*........
        umov x25, v20.d[1]                  // .............................................................*........
        sub v15.2D, v18.2D, v15.2D          // ..............................................................*.......
        sub x24, x25, x24                   // ..............................................................*.......
        str q15, [x0, #5392]                // ..............................................................*.......
        str x24, [x0, #5416]                // ..............................................................*.......
        sub v13.2D, v13.2D, v14.2D          // ...............................................................*......
        str x15, [x0, #9440]                // ...............................................................*......
        smull v28.2D, v9.2S, v23.2S         // ...............................................................*......
        smull x3, w3, w8                    // ...............................................................*......
        smull v3.2D, v3.2S, v8.2S           // ................................................................*.....
        smull x8, w9, w14                   // ................................................................*.....
        str q12, [x0, #9408]                // ................................................................*.....
        umov x26, v2.d[1]                   // ................................................................*.....
        smaddl x3, w5, w6, x3               // .................................................................*....
        umov x5, v2.d[0]                    // .................................................................*....
        str q13, [x0, #1360]                // .................................................................*....
        smlal v28.2D, v11.2S, v21.2S        // .................................................................*....
        smaddl x3, w7, w4, x3               // ..................................................................*...
        smlal v3.2D, v5.2S, v6.2S           // ..................................................................*...
        sub x3, x5, x3                      // ..................................................................*...
        smaddl x5, w11, w12, x8             // ..................................................................*...
        smlal v3.2D, v7.2S, v4.2S           // ...................................................................*..
        smaddl x4, w13, w10, x5             // ...................................................................*..
        str x3, [x0, #10784]                // ...................................................................*..
        smlal v28.2D, v22.2S, v10.2S        // ...................................................................*..
        sub x4, x26, x4                     // ....................................................................*.
        sub v0.2D, v0.2D, v3.2D             // ....................................................................*.
        str x4, [x0, #2728]                 // ....................................................................*.
        sub x26, x16, x17                   // ....................................................................*.
        sub v1.2D, v1.2D, v28.2D            // .....................................................................*
        str x26, [x0, #1384]                // .....................................................................*
        str q0, [x0, #10752]                // .....................................................................*
        str q1, [x0, #2704]                 // .....................................................................*

                                             // ------------------------- cycle (expected) -------------------------->
                                             // 0                        25                       50
                                             // |------------------------|------------------------|-------------------
        // ldp d0, d1, [x1, #0]              // .*....................................................................
        // ldp w3, w4, [x1, #32]             // *.....................................................................
        // ldp d2, d3, [x1, #48]             // ..*...................................................................
        // ldp w5, w6, [x1, #80]             // .*....................................................................
        // ldp d4, d5, [x1, #96]             // ..*...................................................................
        // ldp w7, w8, [x1, #128]            // .*....................................................................
        // ldp d6, d7, [x1, #16]             // ...*..................................................................
        // ldp w9, w10, [x1, #40]            // *.....................................................................
        // ldp d8, d9, [x1, #64]             // .*....................................................................
        // ldp w11, w12, [x1, #88]           // ...*..................................................................
        // ldp d10, d11, [x1, #112]          // *.....................................................................
        // ldp w13, w14, [x1, #136]          // *.....................................................................
        // smull v12.2D, v0.2S, v1.2S        // ....*.................................................................
        // smull x15, w3, w4                 // ........*.............................................................
        // smull v13.2D, v2.2S, v5.2S        // .........*............................................................
        // smull x16, w5, w8                 // ......*...............................................................
        // smull v14.2D, v6.2S, v7.2S        // .......*..............................................................
        // smull x17, w9, w10                // ...*..................................................................
        // smull v15.2D, v8.2S, v11.2S       // ...*..................................................................
        // smull x24, w11, w14               // .........*............................................................
        // smlal v13.2D, v4.2S, v3.2S        // ..........*...........................................................
        // smaddl x16, w7, w6, x16           // .......*..............................................................
        // smlal v15.2D, v10.2S, v9.2S       // .....*................................................................
        // smaddl x24, w13, w12, x24         // ..........*...........................................................
        // add v13.2D, v13.2D, v14.2D        // ...........*..........................................................
        // add x16, x16, x17                 // ........*.............................................................
        // fmov d14, x15                     // .........*............................................................
        // ins v14.d[1], x16                 // ...........*..........................................................
        // smull v16.2D, v0.2S, v3.2S        // ....*.................................................................
        // smull x15, w3, w6                 // ....*.................................................................
        // smull v17.2D, v4.2S, v5.2S        // ........*.............................................................
        // smull x16, w7, w8                 // ....*.................................................................
        // smull v18.2D, v6.2S, v9.2S        // ......*...............................................................
        // smull x17, w9, w12                // .....*................................................................
        // smull v19.2D, v10.2S, v11.2S      // ..*...................................................................
        // smull x25, w13, w14               // ..*...................................................................
        // smlal v16.2D, v2.2S, v1.2S        // ......*...............................................................
        // smaddl x15, w5, w4, x15           // .....*................................................................
        // smlal v18.2D, v8.2S, v7.2S        // ........*.............................................................
        // smaddl x17, w11, w10, x17         // ......*...............................................................
        // add v17.2D, v17.2D, v18.2D        // ..........*...........................................................
        // add x16, x16, x17                 // .......*..............................................................
        // fmov d18, x15                     // .......*..............................................................
        // ins v18.d[1], x16                 // .........*............................................................
        // fmov d20, x24                     // ..........*...........................................................
        // ins v20.d[1], x25                 // ...........*..........................................................
        // smull v0.2D, v0.2S, v5.2S         // .....*................................................................
        // smull x3, w3, w8                  // ...........*..........................................................
        // smull v5.2D, v6.2S, v11.2S        // ............*.........................................................
        // smull x8, w9, w14                 // ............*.........................................................
        // smlal v0.2D, v2.2S, v3.2S         // ............*.........................................................
        // smaddl x3, w5, w6, x3             // ............*.........................................................
        // smlal v5.2D, v8.2S, v9.2S         // .............*........................................................
        // smaddl x5, w11, w12, x8           // .............*........................................................
        // smlal v0.2D, v4.2S, v1.2S         // .............*........................................................
        // smaddl x3, w7, w4, x3             // .............*........................................................
        // smlal v5.2D, v10.2S, v7.2S        // ..............*.......................................................
        // smaddl x4, w13, w10, x5           // ..............*.......................................................
        // fmov d1, x3                       // ..............*.......................................................
        // ins v1.d[1], x4                   // ..............*.......................................................
        // add x1, x1, #144                  // ...............*......................................................
        // ldp d2, d3, [x1, #0]              // ...............*......................................................
        // ldp w3, w4, [x1, #32]             // ...............*......................................................
        // ldp d4, d6, [x1, #48]             // ...............*......................................................
        // ldp w5, w6, [x1, #80]             // ................*.....................................................
        // ldp d7, d8, [x1, #96]             // ................*.....................................................
        // ldp w7, w8, [x1, #128]            // ................*.....................................................
        // ldp d9, d10, [x1, #16]            // ................*.....................................................
        // ldp w9, w10, [x1, #40]            // .................*....................................................
        // ldp d11, d21, [x1, #64]           // .................*....................................................
        // ldp w11, w12, [x1, #88]           // .................*....................................................
        // ldp d22, d23, [x1, #112]          // .................*....................................................
        // ldp w13, w14, [x1, #136]          // ..................*...................................................
        // smull v24.2D, v2.2S, v3.2S        // ..................*...................................................
        // smull x15, w3, w4                 // ..................*...................................................
        // smull v25.2D, v4.2S, v8.2S        // ..................*...................................................
        // smull x16, w5, w8                 // ...................*..................................................
        // smull v26.2D, v9.2S, v10.2S       // ...................*..................................................
        // smull x17, w9, w10                // ...................*..................................................
        // smull v27.2D, v11.2S, v23.2S      // ...................*..................................................
        // smull x24, w11, w14               // ....................*.................................................
        // smlal v25.2D, v7.2S, v6.2S        // ....................*.................................................
        // smaddl x16, w7, w6, x16           // ....................*.................................................
        // smlal v27.2D, v22.2S, v21.2S      // ....................*.................................................
        // smaddl x24, w13, w12, x24         // ......................*...............................................
        // umov x25, v14.d[0]                // .......................*..............................................
        // str q12, [x0, #0]                 // ............................*.........................................
        // str x25, [x0, #32]                // .........................*............................................
        // umov x26, v14.d[1]                // ......................*...............................................
        // umov x27, v20.d[0]                // .....................*................................................
        // add v14.2D, v15.2D, v24.2D        // ......................*...............................................
        // add x15, x27, x15                 // .......................*..............................................
        // add v15.2D, v13.2D, v14.2D        // ..........................*...........................................
        // add x27, x26, x15                 // ........................*.............................................
        // add v13.2D, v13.2D, v12.2D        // .....................*................................................
        // add x26, x26, x25                 // .........................*............................................
        // sub v13.2D, v13.2D, v26.2D        // .......................*..............................................
        // sub x17, x26, x17                 // ..........................*...........................................
        // str q13, [x0, #4032]              // ...........................*..........................................
        // str x17, [x0, #4064]              // ............................*.........................................
        // str q25, [x0, #8080]              // .............................*........................................
        // str x16, [x0, #8104]              // ......................*...............................................
        // add v12.2D, v15.2D, v12.2D        // ............................*.........................................
        // add x17, x27, x25                 // .........................*............................................
        // sub v12.2D, v12.2D, v27.2D        // ..............................*.......................................
        // sub x17, x17, x24                 // ..........................*...........................................
        // add v13.2D, v15.2D, v25.2D        // .............................*........................................
        // add x24, x27, x16                 // ...........................*..........................................
        // add v14.2D, v14.2D, v25.2D        // ........................*.............................................
        // add x15, x15, x16                 // ........................*.............................................
        // fmov d15, x17                     // ...........................*..........................................
        // ins v15.d[1], x24                 // ...............................*......................................
        // smull v24.2D, v2.2S, v6.2S        // .........................*............................................
        // smull x16, w3, w6                 // .....................*................................................
        // smull v25.2D, v7.2S, v8.2S        // .............................*........................................
        // smull x17, w7, w8                 // ................................*.....................................
        // smull v26.2D, v9.2S, v21.2S       // ........................*.............................................
        // smull x24, w9, w12                // .............................*........................................
        // smull v27.2D, v22.2S, v23.2S      // ...............................*......................................
        // smull x25, w13, w14               // ..............................*.......................................
        // smlal v24.2D, v4.2S, v3.2S        // ............................*.........................................
        // smaddl x16, w5, w4, x16           // .......................*..............................................
        // smlal v26.2D, v11.2S, v10.2S      // ...........................*..........................................
        // smaddl x24, w11, w10, x24         // ...............................*......................................
        // umov x26, v18.d[0]                // ..........................*...........................................
        // str q16, [x0, #1344]              // .....................*................................................
        // str x26, [x0, #1376]              // ..............................*.......................................
        // umov x27, v18.d[1]                // ................................*.....................................
        // umov x28, v20.d[1]                // ..............................*.......................................
        // add v18.2D, v19.2D, v24.2D        // ................................*.....................................
        // add x16, x28, x16                 // ...............................*......................................
        // add v19.2D, v17.2D, v18.2D        // ................................*.....................................
        // add x28, x27, x16                 // .................................*....................................
        // add v17.2D, v17.2D, v16.2D        // .................................*....................................
        // add x27, x27, x26                 // .................................*....................................
        // sub v17.2D, v17.2D, v26.2D        // .................................*....................................
        // sub x24, x27, x24                 // ..................................*...................................
        // str q17, [x0, #5376]              // ..................................*...................................
        // str x24, [x0, #5408]              // ..................................*...................................
        // str q25, [x0, #9424]              // ..................................*...................................
        // str x17, [x0, #9448]              // ...................................*..................................
        // add v16.2D, v19.2D, v16.2D        // ...................................*..................................
        // add x24, x28, x26                 // ...................................*..................................
        // sub v16.2D, v16.2D, v27.2D        // ...................................*..................................
        // sub x24, x24, x25                 // ....................................*.................................
        // add v17.2D, v19.2D, v25.2D        // ....................................*.................................
        // add x25, x28, x17                 // ....................................*.................................
        // add v18.2D, v18.2D, v25.2D        // ....................................*.................................
        // add x16, x16, x17                 // .....................................*................................
        // fmov d19, x24                     // .....................................*................................
        // ins v19.d[1], x25                 // .....................................*................................
        // fmov d20, x15                     // .....................................*................................
        // ins v20.d[1], x16                 // ......................................*...............................
        // smull v2.2D, v2.2S, v8.2S         // ......................................*...............................
        // smull x3, w3, w8                  // ......................................*...............................
        // smull v8.2D, v9.2S, v23.2S        // ......................................*...............................
        // smull x8, w9, w14                 // .......................................*..............................
        // smlal v2.2D, v4.2S, v6.2S         // .......................................*..............................
        // smaddl x3, w5, w6, x3             // .......................................*..............................
        // smlal v8.2D, v11.2S, v21.2S       // .......................................*..............................
        // smaddl x5, w11, w12, x8           // ........................................*.............................
        // smlal v2.2D, v7.2S, v3.2S         // ........................................*.............................
        // smaddl x3, w7, w4, x3             // ........................................*.............................
        // smlal v8.2D, v22.2S, v10.2S       // ........................................*.............................
        // smaddl x4, w13, w10, x5           // .........................................*............................
        // umov x5, v1.d[0]                  // .........................................*............................
        // str q0, [x0, #2688]               // .........................................*............................
        // str x5, [x0, #2720]               // .........................................*............................
        // umov x6, v1.d[1]                  // ..........................................*...........................
        // add v0.2D, v0.2D, v5.2D           // ..........................................*...........................
        // add x5, x5, x6                    // ............................................*.........................
        // sub v1.2D, v0.2D, v8.2D           // ............................................*.........................
        // sub x4, x5, x4                    // ...............................................*......................
        // str q1, [x0, #6720]               // ..................................................*...................
        // str x4, [x0, #6752]               // ...................................................*..................
        // str q2, [x0, #6736]               // ...........................................*..........................
        // str x3, [x0, #6760]               // ...............................................*......................
        // add v0.2D, v0.2D, v2.2D           // ..............................................*.......................
        // add x4, x5, x3                    // .............................................*........................
        // add v1.2D, v5.2D, v2.2D           // ...........................................*..........................
        // add x3, x6, x3                    // .............................................*........................
        // fmov d2, x4                       // ..............................................*.......................
        // ins v2.d[1], x3                   // ..................................................*...................
        // movi v3.2D, #0                    // .................................................*....................
        // mov x3, #0                        // ..........................................*...........................
        // str q3, [x0, #10768]              // .....................................................*................
        // str x3, [x0, #10792]              // .................................................*....................
        // add x1, x1, #144                  // ..........................................*...........................
        // ldp d3, d4, [x1, #0]              // .............................................*........................
        // ldp w3, w4, [x1, #32]             // ................................................*.....................
        // ldp d5, d6, [x1, #48]             // ..............................................*.......................
        // ldp w5, w6, [x1, #80]             // ............................................*.........................
        // ldp d7, d8, [x1, #96]             // ..............................................*.......................
        // ldp w7, w8, [x1, #128]            // ...........................................*..........................
        // ldp d9, d10, [x1, #16]            // ................................................*.....................
        // ldp w9, w10, [x1, #40]            // .............................................*........................
        // ldp d11, d21, [x1, #64]           // ...........................................*..........................
        // ldp w11, w12, [x1, #88]           // ...............................................*......................
        // ldp d22, d23, [x1, #112]          // ............................................*.........................
        // ldp w13, w14, [x1, #136]          // ...............................................*......................
        // smull v24.2D, v3.2S, v4.2S        // .................................................*....................
        // smull x15, w3, w4                 // ....................................................*.................
        // smull v25.2D, v5.2S, v8.2S        // ..................................................*...................
        // smull x16, w5, w8                 // ................................................*.....................
        // smull v26.2D, v9.2S, v10.2S       // ....................................................*.................
        // smull x17, w9, w10                // .................................................*....................
        // smull v27.2D, v11.2S, v23.2S      // ................................................*.....................
        // smull x24, w11, w14               // ...................................................*..................
        // smlal v25.2D, v7.2S, v6.2S        // ....................................................*.................
        // smaddl x16, w7, w6, x16           // ..................................................*...................
        // smlal v27.2D, v22.2S, v21.2S      // ...................................................*..................
        // smaddl x24, w13, w12, x24         // .....................................................*................
        // umov x25, v15.d[0]                // ...................................................*..................
        // umov x26, v15.d[1]                // ....................................................*.................
        // sub v12.2D, v12.2D, v24.2D        // .....................................................*................
        // sub x15, x25, x15                 // .....................................................*................
        // sub v13.2D, v13.2D, v25.2D        // ......................................................*...............
        // sub x16, x26, x16                 // ......................................................*...............
        // umov x25, v20.d[0]                // ......................................................*...............
        // sub v14.2D, v14.2D, v27.2D        // ......................................................*...............
        // sub x24, x25, x24                 // .......................................................*..............
        // str q14, [x0, #4048]              // .......................................................*..............
        // str x24, [x0, #4072]              // .......................................................*..............
        // sub v13.2D, v13.2D, v26.2D        // .......................................................*..............
        // sub x16, x16, x17                 // ........................................................*.............
        // str q12, [x0, #8064]              // ........................................................*.............
        // str x15, [x0, #8096]              // ........................................................*.............
        // str q13, [x0, #16]                // ........................................................*.............
        // str x16, [x0, #40]                // .........................................................*............
        // smull v12.2D, v3.2S, v6.2S        // .........................................................*............
        // smull x15, w3, w6                 // .........................................................*............
        // smull v13.2D, v7.2S, v8.2S        // .........................................................*............
        // smull x16, w7, w8                 // ..........................................................*...........
        // smull v14.2D, v9.2S, v21.2S       // ..........................................................*...........
        // smull x17, w9, w12                // ..........................................................*...........
        // smull v15.2D, v22.2S, v23.2S      // ..........................................................*...........
        // smull x24, w13, w14               // ...........................................................*..........
        // smlal v12.2D, v5.2S, v4.2S        // ...........................................................*..........
        // smaddl x15, w5, w4, x15           // ...........................................................*..........
        // smlal v14.2D, v11.2S, v10.2S      // ...........................................................*..........
        // smaddl x17, w11, w10, x17         // ............................................................*.........
        // umov x25, v19.d[0]                // ............................................................*.........
        // umov x26, v19.d[1]                // ............................................................*.........
        // sub v12.2D, v16.2D, v12.2D        // ............................................................*.........
        // sub x15, x25, x15                 // .............................................................*........
        // sub v13.2D, v17.2D, v13.2D        // .............................................................*........
        // sub x16, x26, x16                 // .............................................................*........
        // umov x25, v20.d[1]                // .............................................................*........
        // sub v15.2D, v18.2D, v15.2D        // ..............................................................*.......
        // sub x24, x25, x24                 // ..............................................................*.......
        // str q15, [x0, #5392]              // ..............................................................*.......
        // str x24, [x0, #5416]              // ..............................................................*.......
        // sub v13.2D, v13.2D, v14.2D        // ...............................................................*......
        // sub x16, x16, x17                 // ....................................................................*.
        // str q12, [x0, #9408]              // ................................................................*.....
        // str x15, [x0, #9440]              // ...............................................................*......
        // str q13, [x0, #1360]              // .................................................................*....
        // str x16, [x0, #1384]              // .....................................................................*
        // smull v3.2D, v3.2S, v8.2S         // ................................................................*.....
        // smull x3, w3, w8                  // ...............................................................*......
        // smull v8.2D, v9.2S, v23.2S        // ...............................................................*......
        // smull x8, w9, w14                 // ................................................................*.....
        // smlal v3.2D, v5.2S, v6.2S         // ..................................................................*...
        // smaddl x3, w5, w6, x3             // .................................................................*....
        // smlal v8.2D, v11.2S, v21.2S       // .................................................................*....
        // smaddl x5, w11, w12, x8           // ..................................................................*...
        // smlal v3.2D, v7.2S, v4.2S         // ...................................................................*..
        // smaddl x3, w7, w4, x3             // ..................................................................*...
        // smlal v8.2D, v22.2S, v10.2S       // ...................................................................*..
        // smaddl x4, w13, w10, x5           // ...................................................................*..
        // umov x5, v2.d[0]                  // .................................................................*....
        // umov x6, v2.d[1]                  // ................................................................*.....
        // sub v0.2D, v0.2D, v3.2D           // ....................................................................*.
        // sub x3, x5, x3                    // ..................................................................*...
        // sub v1.2D, v1.2D, v8.2D           // .....................................................................*
        // sub x4, x6, x4                    // ....................................................................*.
        // str q0, [x0, #10752]              // .....................................................................*
        // str x3, [x0, #10784]              // ...................................................................*..
        // str q1, [x0, #2704]               // .....................................................................*
        // str x4, [x0, #2728]               // ....................................................................*.

slothy_zone1_end:
    ret
.p2align 4
.Lk4096_project_both:
slothy_zone2_begin:
                                          // Instructions:    263
                                          // Expected cycles: 65
                                          // Expected IPC:    4.05
                                          //
                                          // ----------------------- cycle (expected) ----------------------->
                                          // 0                        25                       50
                                          // |------------------------|------------------------|--------------
        ldp x7, x27, [x1, #32]            // *................................................................
        ldp q2, q3, [x1, #48]             // *................................................................
        ldp q0, q1, [x1, #0]              // *................................................................
        ldp q15, q17, [x1, #240]          // *................................................................
        ldp q31, q14, [x1, #144]          // .*...............................................................
        ldp q6, q7, [x1, #192]            // .*...............................................................
        add v1.2D, v1.2D, v2.2D           // .*...............................................................
        ldp q4, q2, [x1, #96]             // .*...............................................................
        ldp x28, x15, [x1, #176]          // ..*..............................................................
        ldp x9, x3, [x1, #224]            // ..*..............................................................
        add v20.2D, v1.2D, v0.2D          // ..*..............................................................
        add v1.2D, v1.2D, v3.2D           // ..*..............................................................
        add v5.2D, v14.2D, v6.2D          // ...*.............................................................
        ldp x5, x14, [x1, #80]            // ...*.............................................................
        sub v1.2D, v1.2D, v2.2D           // ...*.............................................................
        sub v2.2D, v20.2D, v4.2D          // ...*.............................................................
        ldp x11, x8, [x1, #272]           // ....*............................................................
        add v24.2D, v5.2D, v7.2D          // ....*............................................................
        add v6.2D, v5.2D, v31.2D          // ....*............................................................
        ldp x24, x6, [x1, #128]           // ....*............................................................
        add v1.2D, v1.2D, v31.2D          // .....*...........................................................
        add x9, x15, x9                   // .....*...........................................................
        sub v6.2D, v6.2D, v15.2D          // .....*...........................................................
        add x10, x9, x28                  // .....*...........................................................
        add x25, x9, x3                   // ......*..........................................................
        add x17, x27, x5                  // ......*..........................................................
        add x13, x17, x14                 // ......*..........................................................
        add x17, x17, x7                  // ......*..........................................................
        sub v5.2D, v24.2D, v17.2D         // .......*.........................................................
        sub x9, x10, x11                  // .......*.........................................................
        sub x5, x17, x24                  // .......*.........................................................
        sub x8, x25, x8                   // .......*.........................................................
        sub x25, x13, x6                  // ........*........................................................
        add x11, x25, x28                 // ........*........................................................
        add v4.2D, v1.2D, v0.2D           // ........*........................................................
        add x26, x11, x7                  // ........*........................................................
        add v1.2D, v1.2D, v5.2D           // .........*.......................................................
        add x4, x11, x8                   // .........*.......................................................
        add v3.2D, v3.2D, v6.2D           // .........*.......................................................
        add x6, x14, x9                   // .........*.......................................................
        add v6.2D, v3.2D, v2.2D           // ..........*......................................................
        add x9, x6, x5                    // ..........*......................................................
        add v3.2D, v3.2D, v7.2D           // ..........*......................................................
        add x6, x6, x3                    // ..........*......................................................
        ldp q8, q9, [x1, #288]            // ...........*.....................................................
        ldp x11, x12, [x1, #320]          // ...........*.....................................................
        ldp q10, q11, [x1, #336]          // ...........*.....................................................
        ldp x13, x14, [x1, #368]          // ...........*.....................................................
        sub v4.2D, v4.2D, v8.2D           // ............*....................................................
        sub x10, x26, x11                 // ............*....................................................
        sub v3.2D, v3.2D, v11.2D          // ............*....................................................
        sub x6, x6, x14                   // ............*....................................................
        add v9.2D, v9.2D, v10.2D          // .............*...................................................
        add x12, x12, x13                 // .............*...................................................
        add v8.2D, v8.2D, v9.2D           // .............*...................................................
        add x11, x11, x12                 // .............*...................................................
        add v9.2D, v11.2D, v9.2D          // ..............*..................................................
        add x14, x14, x12                 // ..............*..................................................
        sub v6.2D, v6.2D, v8.2D           // ..............*..................................................
        sub x9, x9, x11                   // ..............*..................................................
        sub v1.2D, v1.2D, v9.2D           // ...............*.................................................
        sub x4, x4, x14                   // ...............*.................................................
        ldp q8, q9, [x1, #384]            // ...............*.................................................
        ldp x11, x12, [x1, #416]          // ...............*.................................................
        add v6.2D, v6.2D, v8.2D           // ................*................................................
        add x9, x9, x11                   // ................*................................................
        add v1.2D, v1.2D, v9.2D           // ................*................................................
        add x4, x4, x12                   // ................*................................................
        add x2, x1, #432                  // .................*...............................................
        ldp q12, q28, [x2, #144]          // .................*...............................................
        ldp q14, q15, [x2, #192]          // .................*...............................................
        ldp x15, x16, [x2, #176]          // .................*...............................................
        ldp x17, x24, [x2, #224]          // ..................*..............................................
        ldp q16, q17, [x2, #240]          // ..................*..............................................
        ldp q10, q11, [x2, #48]           // ..................*..............................................
        add v13.2D, v28.2D, v14.2D        // ..................*..............................................
        ldp q8, q9, [x2, #0]              // ...................*.............................................
        ldp x26, x14, [x2, #80]           // ...................*.............................................
        add x16, x16, x17                 // ...................*.............................................
        add v14.2D, v13.2D, v12.2D        // ...................*.............................................
        add x17, x16, x15                 // ....................*............................................
        ldp x11, x12, [x2, #32]           // ....................*............................................
        add v28.2D, v13.2D, v15.2D        // ....................*............................................
        sub v14.2D, v14.2D, v16.2D        // ....................*............................................
        ldp q22, q13, [x2, #96]           // .....................*...........................................
        add v9.2D, v9.2D, v10.2D          // .....................*...........................................
        ldp x13, x27, [x2, #128]          // .....................*...........................................
        ldp x25, x28, [x2, #272]          // .....................*...........................................
        add x12, x12, x26                 // ......................*..........................................
        add v16.2D, v9.2D, v11.2D         // ......................*..........................................
        add v10.2D, v9.2D, v8.2D          // ......................*..........................................
        add x26, x12, x11                 // ......................*..........................................
        add x12, x12, x14                 // .......................*.........................................
        sub v9.2D, v16.2D, v13.2D         // .......................*.........................................
        sub x13, x26, x13                 // .......................*.........................................
        sub x12, x12, x27                 // .......................*.........................................
        add x26, x16, x24                 // ........................*........................................
        sub v13.2D, v28.2D, v17.2D        // ........................*........................................
        sub x17, x17, x25                 // ........................*........................................
        sub v10.2D, v10.2D, v22.2D        // ........................*........................................
        sub x16, x26, x28                 // .........................*.......................................
        add v9.2D, v9.2D, v12.2D          // .........................*.......................................
        add x12, x12, x15                 // .........................*.......................................
        add v12.2D, v9.2D, v8.2D          // .........................*.......................................
        add x15, x12, x11                 // ..........................*......................................
        add v9.2D, v9.2D, v13.2D          // ..........................*......................................
        add x12, x12, x16                 // ..........................*......................................
        add v11.2D, v11.2D, v14.2D        // ..........................*......................................
        add x14, x14, x17                 // ...........................*.....................................
        add v14.2D, v11.2D, v10.2D        // ...........................*.....................................
        add x17, x14, x13                 // ...........................*.....................................
        add v11.2D, v11.2D, v15.2D        // ...........................*.....................................
        add x14, x14, x24                 // ............................*....................................
        ldp q16, q17, [x2, #288]          // ............................*....................................
        ldp x25, x26, [x2, #320]          // ............................*....................................
        ldp q18, q19, [x2, #336]          // ............................*....................................
        ldp x27, x28, [x2, #368]          // .............................*...................................
        sub v12.2D, v12.2D, v16.2D        // .............................*...................................
        sub x15, x15, x25                 // .............................*...................................
        sub v11.2D, v11.2D, v19.2D        // .............................*...................................
        sub x14, x14, x28                 // ..............................*..................................
        add v17.2D, v17.2D, v18.2D        // ..............................*..................................
        add x26, x26, x27                 // ..............................*..................................
        add v16.2D, v16.2D, v17.2D        // ..............................*..................................
        add x25, x25, x26                 // ...............................*.................................
        add v17.2D, v19.2D, v17.2D        // ...............................*.................................
        add x28, x28, x26                 // ...............................*.................................
        sub v14.2D, v14.2D, v16.2D        // ...............................*.................................
        sub x17, x17, x25                 // ................................*................................
        sub v9.2D, v9.2D, v17.2D          // ................................*................................
        sub x12, x12, x28                 // ................................*................................
        ldp q16, q17, [x2, #384]          // ................................*................................
        ldp x25, x26, [x2, #416]          // .................................*...............................
        add v14.2D, v14.2D, v16.2D        // .................................*...............................
        add x17, x17, x25                 // .................................*...............................
        add v9.2D, v9.2D, v17.2D          // .................................*...............................
        add x12, x12, x26                 // ..................................*..............................
        str q2, [x0, #864]                // ..................................*..............................
        str x5, [x23, #432]               // ..................................*..............................
        add v27.2D, v5.2D, v12.2D         // ..................................*..............................
        add x8, x8, x15                   // ...................................*.............................
        stp q4, q6, [x0, #-864]           // ...................................*.............................
        stp q9, q11, [x0, #576]           // ...................................*.............................
        add x15, x8, x10                  // ...................................*.............................
        add x6, x6, x13                   // ....................................*............................
        stp x12, x14, [x23, #288]         // ....................................*............................
        stp x10, x9, [x23, #-432]         // ....................................*............................
        add x8, x8, x16                   // ....................................*............................
        add v14.2D, v7.2D, v14.2D         // .....................................*...........................
        str q13, [x0, #880]               // .....................................*...........................
        str x16, [x23, #440]              // .....................................*...........................
        add v5.2D, v27.2D, v13.2D         // .....................................*...........................
        add v10.2D, v3.2D, v10.2D         // ......................................*..........................
        add v7.2D, v14.2D, v15.2D         // ......................................*..........................
        add v12.2D, v14.2D, v6.2D         // ......................................*..........................
        add x2, x1, #864                  // ......................................*..........................
        add x26, x3, x17                  // .......................................*.........................
        add v3.2D, v10.2D, v11.2D         // .......................................*.........................
        add x28, x26, x24                 // .......................................*.........................
        add x13, x6, x5                   // .......................................*.........................
        add x6, x6, x14                   // ........................................*........................
        add v1.2D, v1.2D, v8.2D           // ........................................*........................
        add v8.2D, v10.2D, v2.2D          // ........................................*........................
        add x4, x4, x11                   // ........................................*........................
        add x17, x26, x9                  // .........................................*.......................
        add v10.2D, v27.2D, v4.2D         // .........................................*.......................
        add x11, x4, x7                   // .........................................*.......................
        add x4, x4, x12                   // .........................................*.......................
        add v0.2D, v1.2D, v0.2D           // ..........................................*......................
        add v1.2D, v1.2D, v9.2D           // ..........................................*......................
        ldp q2, q4, [x2, #0]              // ..........................................*......................
        ldp x3, x5, [x2, #32]             // ..........................................*......................
        ldp q6, q9, [x2, #48]             // ...........................................*.....................
        ldp x7, x9, [x2, #80]             // ...........................................*.....................
        add v4.2D, v4.2D, v6.2D           // ...........................................*.....................
        add x5, x5, x7                    // ...........................................*.....................
        add v6.2D, v4.2D, v2.2D           // ............................................*....................
        add x7, x5, x3                    // ............................................*....................
        add v4.2D, v4.2D, v9.2D           // ............................................*....................
        add x5, x5, x9                    // ............................................*....................
        ldp q11, q13, [x2, #96]           // .............................................*...................
        ldp x12, x14, [x2, #128]          // .............................................*...................
        sub v6.2D, v6.2D, v11.2D          // .............................................*...................
        sub x7, x7, x12                   // .............................................*...................
        sub v4.2D, v4.2D, v13.2D          // ..............................................*..................
        sub x5, x5, x14                   // ..............................................*..................
        ldp q11, q13, [x2, #144]          // ..............................................*..................
        ldp x12, x14, [x2, #176]          // ..............................................*..................
        ldp q14, q15, [x2, #192]          // ...............................................*.................
        ldp x16, x24, [x2, #224]          // ...............................................*.................
        add v13.2D, v13.2D, v14.2D        // ...............................................*.................
        add x14, x14, x16                 // ...............................................*.................
        add v14.2D, v13.2D, v11.2D        // ................................................*................
        add x16, x14, x12                 // ................................................*................
        add v13.2D, v13.2D, v15.2D        // ................................................*................
        add x14, x14, x24                 // ................................................*................
        ldp q16, q17, [x2, #240]          // .................................................*...............
        ldp x25, x26, [x2, #272]          // .................................................*...............
        sub v14.2D, v14.2D, v16.2D        // .................................................*...............
        sub x16, x16, x25                 // .................................................*...............
        sub v13.2D, v13.2D, v17.2D        // ..................................................*..............
        sub x14, x14, x26                 // ..................................................*..............
        add v4.2D, v4.2D, v11.2D          // ..................................................*..............
        add x5, x5, x12                   // ..................................................*..............
        add v11.2D, v4.2D, v2.2D          // ...................................................*.............
        add x10, x9, x16                  // ...................................................*.............
        ldp x27, x16, [x2, #320]          // ...................................................*.............
        add x25, x5, x14                  // ...................................................*.............
        add x12, x5, x3                   // ....................................................*............
        ldp q23, q16, [x2, #288]          // ....................................................*............
        add v9.2D, v9.2D, v14.2D          // ....................................................*............
        add v4.2D, v4.2D, v13.2D          // ....................................................*............
        ldp x26, x9, [x2, #368]           // .....................................................*...........
        add v29.2D, v9.2D, v6.2D          // .....................................................*...........
        add v9.2D, v9.2D, v15.2D          // .....................................................*...........
        ldp q20, q27, [x2, #336]          // .....................................................*...........
        sub x12, x12, x27                 // ......................................................*..........
        add x27, x10, x7                  // ......................................................*..........
        ldp q19, q26, [x2, #384]          // ......................................................*..........
        add x10, x10, x24                 // ......................................................*..........
        sub v11.2D, v11.2D, v23.2D        // .......................................................*.........
        sub x27, x27, x16                 // .......................................................*.........
        ldp x5, x16, [x2, #416]           // .......................................................*.........
        add x2, x1, #1296                 // .......................................................*.........
        ldp q24, q28, [x2, #0]            // ........................................................*........
        sub v16.2D, v29.2D, v16.2D        // ........................................................*........
        sub x9, x10, x9                   // ........................................................*........
        sub x10, x25, x26                 // ........................................................*........
        ldp x25, x26, [x2, #32]           // .........................................................*.......
        sub v31.2D, v4.2D, v20.2D         // .........................................................*.......
        sub v21.2D, v16.2D, v19.2D        // .........................................................*.......
        sub x27, x27, x5                  // .........................................................*.......
        sub v20.2D, v31.2D, v26.2D        // ..........................................................*......
        sub x5, x10, x16                  // ..........................................................*......
        sub v9.2D, v9.2D, v27.2D          // ..........................................................*......
        sub v4.2D, v20.2D, v28.2D         // ..........................................................*......
        sub v14.2D, v21.2D, v24.2D        // ...........................................................*.....
        sub x16, x27, x25                 // ...........................................................*.....
        sub x5, x5, x26                   // ...........................................................*.....
        sub v0.2D, v0.2D, v2.2D           // ...........................................................*.....
        sub x11, x11, x3                  // ............................................................*....
        sub v2.2D, v8.2D, v6.2D           // ............................................................*....
        sub x13, x13, x7                  // ............................................................*....
        sub v6.2D, v10.2D, v11.2D         // ............................................................*....
        sub x15, x15, x12                 // .............................................................*...
        sub v8.2D, v12.2D, v14.2D         // .............................................................*...
        sub x17, x17, x16                 // .............................................................*...
        sub v1.2D, v1.2D, v4.2D           // .............................................................*...
        sub x4, x4, x5                    // ..............................................................*..
        sub v3.2D, v3.2D, v9.2D           // ..............................................................*..
        sub x6, x6, x9                    // ..............................................................*..
        sub v4.2D, v5.2D, v13.2D          // ..............................................................*..
        sub x8, x8, x14                   // ...............................................................*.
        sub v5.2D, v7.2D, v15.2D          // ...............................................................*.
        sub x10, x28, x24                 // ...............................................................*.
        stp q0, q2, [x0, #-576]           // ...............................................................*.
        stp x11, x13, [x23, #-288]        // ................................................................*
        stp q6, q8, [x0, #-288]           // ................................................................*
        stp x15, x17, [x23, #-144]        // ................................................................*
        stp q1, q3, [x0, #0]              // ................................................................*
        stp x4, x6, [x23, #0]             // .................................................................*
        stp q4, q5, [x0, #288]            // .................................................................*
        stp x8, x10, [x23, #144]          // .................................................................*

                                           // ----------------------- cycle (expected) ------------------------>
                                           // 0                        25                       50
                                           // |------------------------|------------------------|---------------
        // ldp q0, q1, [x1, #0]            // *.................................................................
        // ldp x7, x3, [x1, #32]           // *.................................................................
        // ldp q2, q3, [x1, #48]           // *.................................................................
        // ldp x5, x14, [x1, #80]          // ...*..............................................................
        // add v1.2D, v1.2D, v2.2D         // .*................................................................
        // add x3, x3, x5                  // ......*...........................................................
        // add v2.2D, v1.2D, v0.2D         // ..*...............................................................
        // add x17, x3, x7                 // ......*...........................................................
        // add v1.2D, v1.2D, v3.2D         // ..*...............................................................
        // add x13, x3, x14                // ......*...........................................................
        // ldp q4, q5, [x1, #96]           // .*................................................................
        // ldp x28, x6, [x1, #128]         // ....*.............................................................
        // sub v2.2D, v2.2D, v4.2D         // ...*..............................................................
        // sub x5, x17, x28                // .......*..........................................................
        // sub v1.2D, v1.2D, v5.2D         // ...*..............................................................
        // sub x25, x13, x6                // ........*.........................................................
        // ldp q4, q5, [x1, #144]          // .*................................................................
        // ldp x28, x15, [x1, #176]        // ..*...............................................................
        // ldp q6, q7, [x1, #192]          // .*................................................................
        // ldp x9, x3, [x1, #224]          // ..*...............................................................
        // add v5.2D, v5.2D, v6.2D         // ...*..............................................................
        // add x12, x15, x9                // .....*............................................................
        // add v6.2D, v5.2D, v4.2D         // ....*.............................................................
        // add x9, x12, x28                // .....*............................................................
        // add v5.2D, v5.2D, v7.2D         // ....*.............................................................
        // add x24, x12, x3                // ......*...........................................................
        // ldp q8, q9, [x1, #240]          // *.................................................................
        // ldp x11, x12, [x1, #272]        // ....*.............................................................
        // sub v6.2D, v6.2D, v8.2D         // .....*............................................................
        // sub x9, x9, x11                 // .......*..........................................................
        // sub v5.2D, v5.2D, v9.2D         // .......*..........................................................
        // sub x8, x24, x12                // .......*..........................................................
        // add v1.2D, v1.2D, v4.2D         // .....*............................................................
        // add x11, x25, x28               // ........*.........................................................
        // add v4.2D, v1.2D, v0.2D         // ........*.........................................................
        // add x26, x11, x7                // ........*.........................................................
        // add v1.2D, v1.2D, v5.2D         // .........*........................................................
        // add x4, x11, x8                 // .........*........................................................
        // add v3.2D, v3.2D, v6.2D         // .........*........................................................
        // add x6, x14, x9                 // .........*........................................................
        // add v6.2D, v3.2D, v2.2D         // ..........*.......................................................
        // add x9, x6, x5                  // ..........*.......................................................
        // add v3.2D, v3.2D, v7.2D         // ..........*.......................................................
        // add x6, x6, x3                  // ..........*.......................................................
        // ldp q8, q9, [x1, #288]          // ...........*......................................................
        // ldp x11, x12, [x1, #320]        // ...........*......................................................
        // ldp q10, q11, [x1, #336]        // ...........*......................................................
        // ldp x13, x14, [x1, #368]        // ...........*......................................................
        // sub v4.2D, v4.2D, v8.2D         // ............*.....................................................
        // sub x10, x26, x11               // ............*.....................................................
        // sub v3.2D, v3.2D, v11.2D        // ............*.....................................................
        // sub x6, x6, x14                 // ............*.....................................................
        // add v9.2D, v9.2D, v10.2D        // .............*....................................................
        // add x12, x12, x13               // .............*....................................................
        // add v8.2D, v8.2D, v9.2D         // .............*....................................................
        // add x11, x11, x12               // .............*....................................................
        // add v9.2D, v11.2D, v9.2D        // ..............*...................................................
        // add x14, x14, x12               // ..............*...................................................
        // sub v6.2D, v6.2D, v8.2D         // ..............*...................................................
        // sub x9, x9, x11                 // ..............*...................................................
        // sub v1.2D, v1.2D, v9.2D         // ...............*..................................................
        // sub x4, x4, x14                 // ...............*..................................................
        // ldp q8, q9, [x1, #384]          // ...............*..................................................
        // ldp x11, x12, [x1, #416]        // ...............*..................................................
        // add v6.2D, v6.2D, v8.2D         // ................*.................................................
        // add x9, x9, x11                 // ................*.................................................
        // add v1.2D, v1.2D, v9.2D         // ................*.................................................
        // add x4, x4, x12                 // ................*.................................................
        // add x2, x1, #432                // .................*................................................
        // ldp q8, q9, [x2, #0]            // ...................*..............................................
        // ldp x11, x12, [x2, #32]         // ....................*.............................................
        // ldp q10, q11, [x2, #48]         // ..................*...............................................
        // ldp x13, x14, [x2, #80]         // ...................*..............................................
        // add v9.2D, v9.2D, v10.2D        // .....................*............................................
        // add x12, x12, x13               // ......................*...........................................
        // add v10.2D, v9.2D, v8.2D        // ......................*...........................................
        // add x13, x12, x11               // ......................*...........................................
        // add v9.2D, v9.2D, v11.2D        // ......................*...........................................
        // add x12, x12, x14               // .......................*..........................................
        // ldp q12, q13, [x2, #96]         // .....................*............................................
        // ldp x15, x16, [x2, #128]        // .....................*............................................
        // sub v10.2D, v10.2D, v12.2D      // ........................*.........................................
        // sub x13, x13, x15               // .......................*..........................................
        // sub v9.2D, v9.2D, v13.2D        // .......................*..........................................
        // sub x12, x12, x16               // .......................*..........................................
        // ldp q12, q13, [x2, #144]        // .................*................................................
        // ldp x15, x16, [x2, #176]        // .................*................................................
        // ldp q14, q15, [x2, #192]        // .................*................................................
        // ldp x17, x24, [x2, #224]        // ..................*...............................................
        // add v13.2D, v13.2D, v14.2D      // ..................*...............................................
        // add x16, x16, x17               // ...................*..............................................
        // add v14.2D, v13.2D, v12.2D      // ...................*..............................................
        // add x17, x16, x15               // ....................*.............................................
        // add v13.2D, v13.2D, v15.2D      // ....................*.............................................
        // add x16, x16, x24               // ........................*.........................................
        // ldp q16, q17, [x2, #240]        // ..................*...............................................
        // ldp x25, x26, [x2, #272]        // .....................*............................................
        // sub v14.2D, v14.2D, v16.2D      // ....................*.............................................
        // sub x17, x17, x25               // ........................*.........................................
        // sub v13.2D, v13.2D, v17.2D      // ........................*.........................................
        // sub x16, x16, x26               // .........................*........................................
        // add v9.2D, v9.2D, v12.2D        // .........................*........................................
        // add x12, x12, x15               // .........................*........................................
        // add v12.2D, v9.2D, v8.2D        // .........................*........................................
        // add x15, x12, x11               // ..........................*.......................................
        // add v9.2D, v9.2D, v13.2D        // ..........................*.......................................
        // add x12, x12, x16               // ..........................*.......................................
        // add v11.2D, v11.2D, v14.2D      // ..........................*.......................................
        // add x14, x14, x17               // ...........................*......................................
        // add v14.2D, v11.2D, v10.2D      // ...........................*......................................
        // add x17, x14, x13               // ...........................*......................................
        // add v11.2D, v11.2D, v15.2D      // ...........................*......................................
        // add x14, x14, x24               // ............................*.....................................
        // ldp q16, q17, [x2, #288]        // ............................*.....................................
        // ldp x25, x26, [x2, #320]        // ............................*.....................................
        // ldp q18, q19, [x2, #336]        // ............................*.....................................
        // ldp x27, x28, [x2, #368]        // .............................*....................................
        // sub v12.2D, v12.2D, v16.2D      // .............................*....................................
        // sub x15, x15, x25               // .............................*....................................
        // sub v11.2D, v11.2D, v19.2D      // .............................*....................................
        // sub x14, x14, x28               // ..............................*...................................
        // add v17.2D, v17.2D, v18.2D      // ..............................*...................................
        // add x26, x26, x27               // ..............................*...................................
        // add v16.2D, v16.2D, v17.2D      // ..............................*...................................
        // add x25, x25, x26               // ...............................*..................................
        // add v17.2D, v19.2D, v17.2D      // ...............................*..................................
        // add x28, x28, x26               // ...............................*..................................
        // sub v14.2D, v14.2D, v16.2D      // ...............................*..................................
        // sub x17, x17, x25               // ................................*.................................
        // sub v9.2D, v9.2D, v17.2D        // ................................*.................................
        // sub x12, x12, x28               // ................................*.................................
        // ldp q16, q17, [x2, #384]        // ................................*.................................
        // ldp x25, x26, [x2, #416]        // .................................*................................
        // add v14.2D, v14.2D, v16.2D      // .................................*................................
        // add x17, x17, x25               // .................................*................................
        // add v9.2D, v9.2D, v17.2D        // .................................*................................
        // add x12, x12, x26               // ..................................*...............................
        // add v1.2D, v1.2D, v8.2D         // ........................................*.........................
        // add x4, x4, x11                 // ........................................*.........................
        // add v0.2D, v1.2D, v0.2D         // ..........................................*.......................
        // add x11, x4, x7                 // .........................................*........................
        // add v1.2D, v1.2D, v9.2D         // ..........................................*.......................
        // add x4, x4, x12                 // .........................................*........................
        // add v3.2D, v3.2D, v10.2D        // ......................................*...........................
        // add x6, x6, x13                 // ....................................*.............................
        // add v8.2D, v3.2D, v2.2D         // ........................................*.........................
        // add x13, x6, x5                 // .......................................*..........................
        // add v3.2D, v3.2D, v11.2D        // .......................................*..........................
        // add x6, x6, x14                 // ........................................*.........................
        // add v5.2D, v5.2D, v12.2D        // ..................................*...............................
        // add x8, x8, x15                 // ...................................*..............................
        // add v10.2D, v5.2D, v4.2D        // .........................................*........................
        // add x15, x8, x10                // ...................................*..............................
        // add v5.2D, v5.2D, v13.2D        // .....................................*............................
        // add x8, x8, x16                 // ....................................*.............................
        // add v7.2D, v7.2D, v14.2D        // .....................................*............................
        // add x28, x3, x17                // .......................................*..........................
        // add v12.2D, v7.2D, v6.2D        // ......................................*...........................
        // add x17, x28, x9                // .........................................*........................
        // add v7.2D, v7.2D, v15.2D        // ......................................*...........................
        // add x28, x28, x24               // .......................................*..........................
        // str q2, [x0, #864]              // ..................................*...............................
        // str x5, [x23, #432]             // ..................................*...............................
        // stp q4, q6, [x0, #-864]         // ...................................*..............................
        // stp x10, x9, [x23, #-432]       // ....................................*.............................
        // stp q9, q11, [x0, #576]         // ...................................*..............................
        // stp x12, x14, [x23, #288]       // ....................................*.............................
        // str q13, [x0, #880]             // .....................................*............................
        // str x16, [x23, #440]            // .....................................*............................
        // add x2, x1, #864                // ......................................*...........................
        // ldp q2, q4, [x2, #0]            // ..........................................*.......................
        // ldp x3, x5, [x2, #32]           // ..........................................*.......................
        // ldp q6, q9, [x2, #48]           // ...........................................*......................
        // ldp x7, x9, [x2, #80]           // ...........................................*......................
        // add v4.2D, v4.2D, v6.2D         // ...........................................*......................
        // add x5, x5, x7                  // ...........................................*......................
        // add v6.2D, v4.2D, v2.2D         // ............................................*.....................
        // add x7, x5, x3                  // ............................................*.....................
        // add v4.2D, v4.2D, v9.2D         // ............................................*.....................
        // add x5, x5, x9                  // ............................................*.....................
        // ldp q11, q13, [x2, #96]         // .............................................*....................
        // ldp x12, x14, [x2, #128]        // .............................................*....................
        // sub v6.2D, v6.2D, v11.2D        // .............................................*....................
        // sub x7, x7, x12                 // .............................................*....................
        // sub v4.2D, v4.2D, v13.2D        // ..............................................*...................
        // sub x5, x5, x14                 // ..............................................*...................
        // ldp q11, q13, [x2, #144]        // ..............................................*...................
        // ldp x12, x14, [x2, #176]        // ..............................................*...................
        // ldp q14, q15, [x2, #192]        // ...............................................*..................
        // ldp x16, x24, [x2, #224]        // ...............................................*..................
        // add v13.2D, v13.2D, v14.2D      // ...............................................*..................
        // add x14, x14, x16               // ...............................................*..................
        // add v14.2D, v13.2D, v11.2D      // ................................................*.................
        // add x16, x14, x12               // ................................................*.................
        // add v13.2D, v13.2D, v15.2D      // ................................................*.................
        // add x14, x14, x24               // ................................................*.................
        // ldp q16, q17, [x2, #240]        // .................................................*................
        // ldp x25, x26, [x2, #272]        // .................................................*................
        // sub v14.2D, v14.2D, v16.2D      // .................................................*................
        // sub x16, x16, x25               // .................................................*................
        // sub v13.2D, v13.2D, v17.2D      // ..................................................*...............
        // sub x14, x14, x26               // ..................................................*...............
        // add v4.2D, v4.2D, v11.2D        // ..................................................*...............
        // add x5, x5, x12                 // ..................................................*...............
        // add v11.2D, v4.2D, v2.2D        // ...................................................*..............
        // add x12, x5, x3                 // ....................................................*.............
        // add v4.2D, v4.2D, v13.2D        // ....................................................*.............
        // add x5, x5, x14                 // ...................................................*..............
        // add v9.2D, v9.2D, v14.2D        // ....................................................*.............
        // add x9, x9, x16                 // ...................................................*..............
        // add v14.2D, v9.2D, v6.2D        // .....................................................*............
        // add x16, x9, x7                 // ......................................................*...........
        // add v9.2D, v9.2D, v15.2D        // .....................................................*............
        // add x9, x9, x24                 // ......................................................*...........
        // ldp q16, q17, [x2, #288]        // ....................................................*.............
        // ldp x25, x26, [x2, #320]        // ...................................................*..............
        // ldp q18, q19, [x2, #336]        // .....................................................*............
        // ldp x27, x10, [x2, #368]        // .....................................................*............
        // sub v11.2D, v11.2D, v16.2D      // .......................................................*..........
        // sub x12, x12, x25               // ......................................................*...........
        // sub v9.2D, v9.2D, v19.2D        // ..........................................................*.......
        // sub x9, x9, x10                 // ........................................................*.........
        // sub v14.2D, v14.2D, v17.2D      // ........................................................*.........
        // sub x16, x16, x26               // .......................................................*..........
        // sub v4.2D, v4.2D, v18.2D        // .........................................................*........
        // sub x5, x5, x27                 // ........................................................*.........
        // ldp q16, q17, [x2, #384]        // ......................................................*...........
        // ldp x25, x26, [x2, #416]        // .......................................................*..........
        // sub v14.2D, v14.2D, v16.2D      // .........................................................*........
        // sub x16, x16, x25               // .........................................................*........
        // sub v4.2D, v4.2D, v17.2D        // ..........................................................*.......
        // sub x5, x5, x26                 // ..........................................................*.......
        // add x2, x1, #1296               // .......................................................*..........
        // ldp q16, q17, [x2, #0]          // ........................................................*.........
        // ldp x25, x26, [x2, #32]         // .........................................................*........
        // sub v14.2D, v14.2D, v16.2D      // ...........................................................*......
        // sub x16, x16, x25               // ...........................................................*......
        // sub v4.2D, v4.2D, v17.2D        // ..........................................................*.......
        // sub x5, x5, x26                 // ...........................................................*......
        // sub v0.2D, v0.2D, v2.2D         // ...........................................................*......
        // sub x11, x11, x3                // ............................................................*.....
        // sub v2.2D, v8.2D, v6.2D         // ............................................................*.....
        // sub x13, x13, x7                // ............................................................*.....
        // sub v6.2D, v10.2D, v11.2D       // ............................................................*.....
        // sub x15, x15, x12               // .............................................................*....
        // sub v8.2D, v12.2D, v14.2D       // .............................................................*....
        // sub x17, x17, x16               // .............................................................*....
        // sub v1.2D, v1.2D, v4.2D         // .............................................................*....
        // sub x4, x4, x5                  // ..............................................................*...
        // sub v3.2D, v3.2D, v9.2D         // ..............................................................*...
        // sub x6, x6, x9                  // ..............................................................*...
        // sub v4.2D, v5.2D, v13.2D        // ..............................................................*...
        // sub x8, x8, x14                 // ...............................................................*..
        // sub v5.2D, v7.2D, v15.2D        // ...............................................................*..
        // sub x10, x28, x24               // ...............................................................*..
        // stp q0, q2, [x0, #-576]         // ...............................................................*..
        // stp x11, x13, [x23, #-288]      // ................................................................*.
        // stp q6, q8, [x0, #-288]         // ................................................................*.
        // stp x15, x17, [x23, #-144]      // ................................................................*.
        // stp q1, q3, [x0, #0]            // ................................................................*.
        // stp x4, x6, [x23, #0]           // .................................................................*
        // stp q4, q5, [x0, #288]          // .................................................................*
        // stp x8, x10, [x23, #144]        // .................................................................*

slothy_zone2_end:
    ret
.p2align 4
.Lk4096_project_terminal:
    movi v31.2d, #0
    ldr q0, [x1, #0]
    ldr x3, [x1, #32]
    ldr q1, [x1, #48]
    ldr x4, [x1, #80]
    ldr q2, [x1, #96]
    ldr x5, [x1, #128]
    add v3.2d, v0.2d, v1.2d
    add x6, x3, x4
    sub v2.2d, v3.2d, v2.2d
    sub x5, x6, x5
    ldr q3, [x1, #144]
    ldr x6, [x1, #176]
    ldr q4, [x1, #192]
    ldr x7, [x1, #224]
    ldr q5, [x1, #240]
    ldr x8, [x1, #272]
    add v6.2d, v3.2d, v4.2d
    add x9, x6, x7
    sub v5.2d, v6.2d, v5.2d
    sub x8, x9, x8
    add v1.2d, v1.2d, v3.2d
    add x4, x4, x6
    add v3.2d, v1.2d, v0.2d
    add x6, x4, x3
    add v6.2d, v5.2d, v2.2d
    add x9, x8, x5
    add v1.2d, v1.2d, v4.2d
    add x4, x4, x7
    ldr q7, [x1, #288]
    ldr x10, [x1, #320]
    ldr q8, [x1, #336]
    ldr x11, [x1, #368]
    ldr q9, [x1, #384]
    ldr x12, [x1, #416]
    add v10.2d, v7.2d, v8.2d
    add x13, x10, x11
    sub v9.2d, v10.2d, v9.2d
    sub x12, x13, x12
    sub v3.2d, v3.2d, v7.2d
    sub x6, x6, x10
    sub v6.2d, v6.2d, v9.2d
    sub x9, x9, x12
    sub v1.2d, v1.2d, v8.2d
    sub x4, x4, x11
    ldr q7, [x1, #432]
    ldr x10, [x1, #464]
    ldr q8, [x1, #480]
    ldr x11, [x1, #512]
    ldr q9, [x1, #528]
    ldr x12, [x1, #560]
    add v10.2d, v7.2d, v8.2d
    add x13, x10, x11
    sub v9.2d, v10.2d, v9.2d
    sub x12, x13, x12
    ldr q10, [x1, #576]
    ldr x13, [x1, #608]
    ldr q11, [x1, #624]
    ldr x14, [x1, #656]
    ldr q12, [x1, #672]
    ldr x15, [x1, #704]
    add v13.2d, v10.2d, v11.2d
    add x16, x13, x14
    sub v12.2d, v13.2d, v12.2d
    sub x15, x16, x15
    add v8.2d, v8.2d, v10.2d
    add x11, x11, x13
    add v10.2d, v8.2d, v7.2d
    add x13, x11, x10
    add v13.2d, v12.2d, v9.2d
    add x16, x15, x12
    add v8.2d, v8.2d, v11.2d
    add x11, x11, x14
    ldr q14, [x1, #720]
    ldr x17, [x1, #752]
    ldr q15, [x1, #768]
    ldr x24, [x1, #800]
    ldr q16, [x1, #816]
    ldr x25, [x1, #848]
    add v17.2d, v14.2d, v15.2d
    add x26, x17, x24
    sub v16.2d, v17.2d, v16.2d
    sub x25, x26, x25
    sub v10.2d, v10.2d, v14.2d
    sub x13, x13, x17
    sub v13.2d, v13.2d, v16.2d
    sub x16, x16, x25
    sub v8.2d, v8.2d, v15.2d
    sub x11, x11, x24
    add v1.2d, v1.2d, v7.2d
    add x4, x4, x10
    add v5.2d, v5.2d, v9.2d
    add x8, x8, x12
    add v4.2d, v4.2d, v10.2d
    add x7, x7, x13
    add v7.2d, v1.2d, v0.2d
    add x10, x4, x3
    add v9.2d, v5.2d, v2.2d
    add x12, x8, x5
    add v10.2d, v4.2d, v3.2d
    add x13, x7, x6
    add v14.2d, v13.2d, v6.2d
    add x17, x16, x9
    add v1.2d, v1.2d, v8.2d
    add x4, x4, x11
    add v5.2d, v5.2d, v12.2d
    add x8, x8, x15
    add v4.2d, v4.2d, v11.2d
    add x7, x7, x14
    str q2, [x0, #864]
    str x5, [x23, #432]
    stp q3, q6, [x0, #-864]
    stp x6, x9, [x23, #-432]
    stp q8, q12, [x0, #576]
    stp x11, x15, [x23, #288]
    str q11, [x0, #880]
    str x14, [x23, #440]
    ldr q0, [x1, #864]
    ldr x3, [x1, #896]
    ldr q2, [x1, #912]
    ldr x5, [x1, #944]
    ldr q3, [x1, #960]
    ldr x6, [x1, #992]
    add v6.2d, v0.2d, v2.2d
    add x9, x3, x5
    sub v3.2d, v6.2d, v3.2d
    sub x6, x9, x6
    ldr q6, [x1, #1008]
    ldr x9, [x1, #1040]
    ldr q8, [x1, #1056]
    ldr x11, [x1, #1088]
    ldr q11, [x1, #1104]
    ldr x14, [x1, #1136]
    add v12.2d, v6.2d, v8.2d
    add x15, x9, x11
    sub v11.2d, v12.2d, v11.2d
    sub x14, x15, x14
    add v2.2d, v2.2d, v6.2d
    add x5, x5, x9
    add v6.2d, v2.2d, v0.2d
    add x9, x5, x3
    add v12.2d, v11.2d, v3.2d
    add x15, x14, x6
    add v2.2d, v2.2d, v8.2d
    add x5, x5, x11
    ldr q15, [x1, #1152]
    ldr x24, [x1, #1184]
    ldr q16, [x1, #1200]
    ldr x25, [x1, #1232]
    ldr q17, [x1, #1248]
    ldr x26, [x1, #1280]
    ldr q18, [x1, #1296]
    ldr x27, [x1, #1328]
    add v17.2d, v17.2d, v18.2d
    add x26, x26, x27
    sub v6.2d, v6.2d, v15.2d
    sub x9, x9, x24
    sub v12.2d, v12.2d, v17.2d
    sub x15, x15, x26
    sub v2.2d, v2.2d, v16.2d
    sub x5, x5, x25
    sub v0.2d, v7.2d, v0.2d
    sub x3, x10, x3
    sub v3.2d, v9.2d, v3.2d
    sub x6, x12, x6
    stp q0, q3, [x0, #-576]
    stp x3, x6, [x23, #-288]
    sub v0.2d, v10.2d, v6.2d
    sub x3, x13, x9
    sub v3.2d, v14.2d, v12.2d
    sub x6, x17, x15
    stp q0, q3, [x0, #-288]
    stp x3, x6, [x23, #-144]
    sub v0.2d, v1.2d, v2.2d
    sub x3, x4, x5
    sub v1.2d, v5.2d, v11.2d
    sub x4, x8, x14
    stp q0, q1, [x0, #0]
    stp x3, x4, [x23, #0]
    sub v0.2d, v4.2d, v8.2d
    sub x3, x7, x11
    stp q0, q13, [x0, #288]
    stp x3, x16, [x23, #144]
    ret
.Lk4096_finish:
    mov x4, #0
    mov x7, #0
    mov x9, #0
    mov x11, #0
    add x3, x1, #1728
    ldr x5, [x22, #12096]
    ldr x6, [x22, #12104]
    ldr x8, [x22, #12128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #13440]
    ldr x7, [x22, #13448]
    ldr x8, [x22, #13472]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #14784]
    ldr x6, [x22, #14792]
    ldr x8, [x22, #14816]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #16128]
    ldr x7, [x22, #16136]
    ldr x8, [x22, #16160]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #0]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #8]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #16]
    ubfx x4, x11, #21, #36
    ldr x5, [x22, #17472]
    ldr x6, [x22, #17480]
    ldr x8, [x22, #17504]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #18816]
    ldr x7, [x22, #18824]
    ldr x8, [x22, #18848]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #20160]
    ldr x6, [x22, #20168]
    ldr x8, [x22, #20192]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #21504]
    ldr x7, [x22, #21512]
    ldr x8, [x22, #21536]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #24]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #32]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #40]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #48]
    ubfx x4, x11, #49, #8
    ldr x5, [x22, #22848]
    ldr x6, [x22, #22856]
    ldr x8, [x22, #22880]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #0]
    ldr x8, [x2, #864]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #32]
    ldr x8, [x2, #880]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #64]
    ldr x8, [x2, #896]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #56]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #64]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #72]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x3, #96]
    ldr x8, [x2, #912]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #128]
    ldr x8, [x2, #928]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #160]
    ldr x8, [x2, #944]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #192]
    ldr x8, [x2, #960]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    str x4, [x0, #80]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #88]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #96]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #104]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x3, #224]
    ldr x8, [x2, #976]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #256]
    ldr x8, [x2, #992]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #16]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    str x4, [x0, #112]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    str x4, [x0, #120]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    str x4, [x0, #128]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #48]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #80]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    str x4, [x0, #136]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    str x4, [x0, #144]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    str x4, [x0, #152]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    str x4, [x0, #160]
    ubfx x4, x11, #33, #24
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #112]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #8]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    str x4, [x0, #168]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    str x4, [x0, #176]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    str x4, [x0, #184]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #24]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #40]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #56]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #72]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    str x4, [x0, #192]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    str x4, [x0, #200]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    str x4, [x0, #208]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    str x4, [x0, #216]
    ubfx x4, x11, #25, #32
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #88]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #104]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #120]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #136]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    str x4, [x0, #224]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    str x4, [x0, #232]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    str x4, [x0, #240]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    str x4, [x0, #248]
    ubfx x4, x11, #53, #4
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #144]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #160]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #176]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #192]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    str x4, [x0, #256]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    str x4, [x0, #264]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    str x4, [x0, #272]
    ubfx x4, x11, #17, #40
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #208]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #224]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #240]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #256]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    str x4, [x0, #280]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    str x4, [x0, #288]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    str x4, [x0, #296]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    str x4, [x0, #304]
    ubfx x4, x11, #45, #12
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #272]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #152]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #168]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #184]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    str x4, [x0, #312]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    str x4, [x0, #320]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    str x4, [x0, #328]
    ubfx x4, x11, #9, #48
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #200]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #216]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #232]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #248]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    str x4, [x0, #336]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    str x4, [x0, #344]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    str x4, [x0, #352]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    str x4, [x0, #360]
    ubfx x4, x11, #37, #20
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #264]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #280]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #288]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #304]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    str x4, [x0, #368]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    str x4, [x0, #376]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    str x4, [x0, #384]
    ubfx x4, x11, #1, #56
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #320]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #336]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #352]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #368]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    str x4, [x0, #392]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    str x4, [x0, #400]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    str x4, [x0, #408]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    str x4, [x0, #416]
    ubfx x4, x11, #29, #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #384]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #400]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #416]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #296]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    str x4, [x0, #424]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    str x4, [x0, #432]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    str x4, [x0, #440]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #312]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #328]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #344]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #360]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #456]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #464]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #472]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #376]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #392]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #408]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #424]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #480]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #488]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #496]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #504]
    ubfx x4, x11, #49, #8
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #432]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #448]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #464]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #480]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #512]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #520]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #528]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #496]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #512]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #528]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #544]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    str x4, [x0, #536]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #544]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #552]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #560]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #560]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #440]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #456]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #472]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    str x4, [x0, #568]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    str x4, [x0, #576]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    str x4, [x0, #584]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #488]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #504]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #520]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #536]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    str x4, [x0, #592]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    str x4, [x0, #600]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    str x4, [x0, #608]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    str x4, [x0, #616]
    ubfx x4, x11, #33, #24
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #552]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #568]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #576]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #592]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    str x4, [x0, #624]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    str x4, [x0, #632]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    str x4, [x0, #640]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #608]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #624]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #640]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #656]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    str x4, [x0, #648]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    str x4, [x0, #656]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    str x4, [x0, #664]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    str x4, [x0, #672]
    ubfx x4, x11, #25, #32
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #672]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #688]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #704]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #584]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    str x4, [x0, #680]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    str x4, [x0, #688]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    str x4, [x0, #696]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    str x4, [x0, #704]
    ubfx x4, x11, #53, #4
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #600]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #616]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #632]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #648]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    str x4, [x0, #712]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    str x4, [x0, #720]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    str x4, [x0, #728]
    ubfx x4, x11, #17, #40
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #664]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #680]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #696]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #712]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    str x4, [x0, #736]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    str x4, [x0, #744]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    str x4, [x0, #752]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    str x4, [x0, #760]
    ubfx x4, x11, #45, #12
    add x1, x1, #288
    ldp x5, x6, [x1, #0]
    ldr x8, [x2, #720]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #32]
    ldr x8, [x2, #736]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #64]
    ldr x8, [x2, #752]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #96]
    ldr x8, [x2, #768]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    str x4, [x0, #768]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    str x4, [x0, #776]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    str x4, [x0, #784]
    ubfx x4, x11, #9, #48
    ldp x5, x6, [x1, #128]
    ldr x8, [x2, #784]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #160]
    ldr x8, [x2, #800]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #192]
    ldr x8, [x2, #816]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #224]
    ldr x8, [x2, #832]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    str x4, [x0, #792]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    str x4, [x0, #800]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    str x4, [x0, #808]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    str x4, [x0, #816]
    ubfx x4, x11, #37, #20
    ldp x5, x6, [x1, #256]
    ldr x8, [x2, #848]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldr x8, [x2, #728]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #48]
    ldr x8, [x2, #744]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    ldr x8, [x2, #760]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    str x4, [x0, #824]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    str x4, [x0, #832]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    str x4, [x0, #840]
    ubfx x4, x11, #1, #56
    ldp x5, x6, [x1, #112]
    ldr x8, [x2, #776]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #144]
    ldr x8, [x2, #792]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #176]
    ldr x8, [x2, #808]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #208]
    ldr x8, [x2, #824]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    str x4, [x0, #848]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    str x4, [x0, #856]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    str x4, [x0, #864]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    str x4, [x0, #872]
    ubfx x4, x11, #29, #28
    ldp x5, x6, [x1, #240]
    ldr x8, [x2, #840]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #272]
    ldr x8, [x2, #856]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #16]
    ldr x8, [x2, #872]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #48]
    ldr x8, [x2, #888]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    str x4, [x0, #880]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    str x4, [x0, #888]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    str x4, [x0, #896]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    ldp x5, x6, [x3, #80]
    ldr x8, [x2, #904]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #112]
    ldr x8, [x2, #920]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #144]
    ldr x8, [x2, #936]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x3, #176]
    ldr x8, [x2, #952]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    str x4, [x0, #912]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    str x4, [x0, #920]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    str x4, [x0, #928]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x3, #208]
    ldr x8, [x2, #968]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x3, #240]
    ldr x8, [x2, #984]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x3, #272]
    ldr x8, [x2, #1000]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #12736]
    ldr x7, [x22, #12744]
    ldr x8, [x22, #12760]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    str x4, [x0, #936]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    str x4, [x0, #944]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    str x4, [x0, #952]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    str x4, [x0, #960]
    ubfx x4, x11, #49, #8
    ldr x5, [x22, #14080]
    ldr x6, [x22, #14088]
    ldr x8, [x22, #14104]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #15424]
    ldr x7, [x22, #15432]
    ldr x8, [x22, #15448]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #16768]
    ldr x6, [x22, #16776]
    ldr x8, [x22, #16792]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldr x5, [x22, #18112]
    ldr x7, [x22, #18120]
    ldr x8, [x22, #18136]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    str x4, [x0, #968]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    str x4, [x0, #976]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    str x4, [x0, #984]
    ubfx x4, x11, #13, #44
    ldr x5, [x22, #19456]
    ldr x6, [x22, #19464]
    ldr x8, [x22, #19480]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldr x5, [x22, #20800]
    ldr x7, [x22, #20808]
    ldr x8, [x22, #20824]
    sub x8, x8, x5
    add x5, x5, x6, lsl #1
    sub x8, x8, x7
    add x9, x8, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldr x5, [x22, #22144]
    ldr x6, [x22, #22152]
    ldr x8, [x22, #22168]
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
    str x4, [x0, #992]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    str x4, [x0, #1016]
    ret
.Lk4096_return:
    add sp, sp, #3936
    add sp, sp, #6, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.section .rodata
.p2align 4
.Lk4096_round:
    .word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
