// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mul8192-6000/trial-000027/__32.sym.s; SHA-256: b2491b4916f94a7434fb2fca37fd6d3ec6fbd311b8efac122ffcb91f45df8e45
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// Architecture extension: slothy-related/mov_xzr_a76.py; SHA-256: 532a3a988937a7f447acca4617b7b7d5cf66730115278daee433935da01652a8
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9"]}, "mode": "window", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"reuse": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}, {"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 0, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "reused", "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": null}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "reuse_unchanged_regions": {"archive": "mull/8192bits/opt/__31.opt.a9fe2d402b6d54b5.s", "archive_sha256": "a9fe2d402b6d54b5aebd77ce1493f9e9676457b82e45ed085337df4a502126f7", "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "slothy_tree_sha256": "a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44", "symbolic_parent": "mull/8192bits/sym/__31.sym.s", "symbolic_parent_sha256": "45a45a3faf7af4c15f5eb2bafc9d0bea30f5d628117007a19dc4afce54e86f80"}, "seed": 92, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__32", "note": "Reconstruct six interior bands with a shared 24-operation add/sub circuit.", "parent": "mull_8192bits__31", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed"}, "timeout_seconds_per_solver_call": 7.0, "workers": 4}
// Solved regions passed SLOTHY selfcheck. Reused regions retain the archive's selfcheck. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__32
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed
// @parent: mull_8192bits__31
// @note: Reconstruct six interior bands with a shared 24-operation add/sub circuit.
// @wide-recipe: wide-karatsuba short9-three-degree-tiles __31.sym.s 45a45a3faf7af4c15f5eb2bafc9d0bea30f5d628117007a19dc4afce54e86f80 six-rows hankel skew48 0 0 chain seed
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x17
// Source parent: mull/8192bits/sym/__31.sym.s; SHA-256: 45a45a3faf7af4c15f5eb2bafc9d0bea30f5d628117007a19dc4afce54e86f80
// Leaf archive: mull/8192bits/opt/__20.opt.895fe440084f2fe3.s; SHA-256: 895fe440084f2fe3fb5d3f273adb01f5a6dab64ac4efcbc2460114592aa65804
// Carry archive: mull/8192bits/opt/__17.opt.928ab02c94bc0be9.s; SHA-256: 928ab02c94bc0be9d071c95a0e6da3e190ccb99fdcd7bf296b4d0ec154678252

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-48]!
    stp x26, x27, [sp, #16]
    stp x28, x29, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #1392
    sub sp, sp, #1152
    mov x23, sp
    add x25, x23, #3, lsl #12
    add x25, x25, #1392
    mov x0, x22
    add x1, x23, #1152
    add x2, x22, #576
    add x3, x23, #1872
    mov x4, x20
    mov x5, x21
    mov x6, xzr
    mov x7, xzr
    bl .Lwk_pack_pair
    mov x0, x23
    mov x1, x22
    bl .Lwk_compute
    mov x0, x19
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    mov x3, x23
    add x4, x20, #512
    add x5, x21, #512
    mov x6, xzr
    mov x7, xzr
    bl .Lwk_pack_carry
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute
    add x0, x19, #1024
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    mov x3, x23
    mov x4, x22
    bl .Lwk_local_difference_pack
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute
    mov x0, x19
    bl .Ldifference_prepare
    mov x14, x0
    mov x20, x1
    add x0, x19, #512
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    bl .Ldifference_stream_carry
    add x7, x20, x0
    add x7, x7, x1
    add x3, x19, #1536
    mov x8, #512
    bl .Lwide_fused_tail
    add sp, sp, #1152
    add sp, sp, #1392
    add sp, sp, #3, lsl #12
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x28, x29, [sp, #32]
    ldp x26, x27, [sp, #16]
    ldp x24, x25, [sp], #48
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul8192, .-mul8192
.p2align 4
.text
.p2align 5
.Ldifference_prepare:
    add x1, x0, #512
    add x3, x0, #1536
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x17, #512
.Ldifference_prepare_loop:
slothy_zone30_begin:
                                         // Instructions:    18
                                         // Expected cycles: 4
                                         // Expected IPC:    4.50
                                         //
                                         // ----- cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|----
        cmp x4, #1                       // *.............................
        ldp x7, x8, [x1, #0]             // *.............................
        ldp x16, x15, [x3, #-512]        // *.............................
        ldp x9, x10, [x1, #16]           // *.............................
        adcs x7, x7, x16                 // .*............................
        adcs x8, x8, x15                 // .*............................
        ldp x15, x16, [x3, #-496]        // .*............................
        ldp x11, x12, [x1, #32]          // .*............................
        adcs x9, x9, x15                 // ..*...........................
        adcs x10, x10, x16               // ..*...........................
        ldp x15, x16, [x3, #-480]        // ..*...........................
        ldp x13, x14, [x1, #48]          // ..*...........................
        adcs x11, x11, x15               // ...*..........................
        adcs x12, x12, x16               // ...*..........................
        ldp x16, x15, [x3, #-464]        // ...*..........................
        adcs x13, x13, x16               // ...*..........................
        adcs x14, x14, x15               // ....*.........................
        cset x4, cs                      // ....*.........................

                                          // ------ cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|-----
        // cmp x4, #1                     // *..............................
        // ldp x7, x8, [x1, #0]           // *..............................
        // ldp x16, x15, [x3, #-512]      // *..............................
        // adcs x7, x7, x16               // .*.............................
        // adcs x8, x8, x15               // .*.............................
        // ldp x9, x10, [x1, #16]         // *..............................
        // ldp x15, x16, [x3, #-496]      // .*.............................
        // adcs x9, x9, x15               // ..*............................
        // adcs x10, x10, x16             // ..*............................
        // ldp x11, x12, [x1, #32]        // .*.............................
        // ldp x15, x16, [x3, #-480]      // ..*............................
        // adcs x11, x11, x15             // ...*...........................
        // adcs x12, x12, x16             // ...*...........................
        // ldp x13, x14, [x1, #48]        // ..*............................
        // ldp x16, x15, [x3, #-464]      // ...*...........................
        // adcs x13, x13, x16             // ...*...........................
        // adcs x14, x14, x15             // ....*..........................
        // cset x4, cs                    // ....*..........................

slothy_zone30_end:
slothy_zone31_begin:
                                         // Instructions:    36
                                         // Expected cycles: 9
                                         // Expected IPC:    4.00
                                         //
                                         // ----- cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|----
        cmp x5, #1                       // *.............................
        ldp x15, x16, [x1, #-512]        // *.............................
        adcs x15, x15, x7                // *.............................
        adcs x16, x16, x8                // *.............................
        stp x15, x16, [x1, #0]           // .*............................
        ldp x15, x16, [x1, #-496]        // .*............................
        adcs x15, x15, x9                // .*............................
        adcs x16, x16, x10               // .*............................
        stp x15, x16, [x1, #16]          // ..*...........................
        ldp x15, x16, [x1, #-480]        // ..*...........................
        adcs x15, x15, x11               // ..*...........................
        adcs x16, x16, x12               // ..*...........................
        stp x15, x16, [x1, #32]          // ...*..........................
        ldp x15, x16, [x1, #-464]        // ...*..........................
        adcs x15, x15, x13               // ...*..........................
        adcs x16, x16, x14               // ...*..........................
        stp x15, x16, [x1, #48]          // ....*.........................
        cset x5, cs                      // ....*.........................
        ldp x15, x16, [x3, #0]           // ....*.........................
        cmp x6, #1                       // ....*.........................
        adcs x15, x15, x7                // .....*........................
        adcs x16, x16, x8                // .....*........................
        stp x15, x16, [x3, #-512]        // .....*........................
        ldp x15, x16, [x3, #16]          // .....*........................
        adcs x15, x15, x9                // ......*.......................
        adcs x16, x16, x10               // ......*.......................
        stp x15, x16, [x3, #-496]        // ......*.......................
        ldp x15, x16, [x3, #32]          // ......*.......................
        adcs x15, x15, x11               // .......*......................
        adcs x16, x16, x12               // .......*......................
        stp x15, x16, [x3, #-480]        // .......*......................
        ldp x15, x16, [x3, #48]          // .......*......................
        adcs x15, x15, x13               // ........*.....................
        adcs x16, x16, x14               // ........*.....................
        stp x15, x16, [x3, #-464]        // ........*.....................
        cset x6, cs                      // ........*.....................

                                          // ------ cycle (expected) ------>
                                          // 0                        25
                                          // |------------------------|-----
        // cmp x5, #1                     // *..............................
        // ldp x15, x16, [x1, #-512]      // *..............................
        // adcs x15, x15, x7              // *..............................
        // adcs x16, x16, x8              // *..............................
        // stp x15, x16, [x1, #0]         // .*.............................
        // ldp x15, x16, [x1, #-496]      // .*.............................
        // adcs x15, x15, x9              // .*.............................
        // adcs x16, x16, x10             // .*.............................
        // stp x15, x16, [x1, #16]        // ..*............................
        // ldp x15, x16, [x1, #-480]      // ..*............................
        // adcs x15, x15, x11             // ..*............................
        // adcs x16, x16, x12             // ..*............................
        // stp x15, x16, [x1, #32]        // ...*...........................
        // ldp x15, x16, [x1, #-464]      // ...*...........................
        // adcs x15, x15, x13             // ...*...........................
        // adcs x16, x16, x14             // ...*...........................
        // stp x15, x16, [x1, #48]        // ....*..........................
        // cset x5, cs                    // ....*..........................
        // cmp x6, #1                     // ....*..........................
        // ldp x15, x16, [x3, #0]         // ....*..........................
        // adcs x15, x15, x7              // .....*.........................
        // adcs x16, x16, x8              // .....*.........................
        // stp x15, x16, [x3, #-512]      // .....*.........................
        // ldp x15, x16, [x3, #16]        // .....*.........................
        // adcs x15, x15, x9              // ......*........................
        // adcs x16, x16, x10             // ......*........................
        // stp x15, x16, [x3, #-496]      // ......*........................
        // ldp x15, x16, [x3, #32]        // ......*........................
        // adcs x15, x15, x11             // .......*.......................
        // adcs x16, x16, x12             // .......*.......................
        // stp x15, x16, [x3, #-480]      // .......*.......................
        // ldp x15, x16, [x3, #48]        // .......*.......................
        // adcs x15, x15, x13             // ........*......................
        // adcs x16, x16, x14             // ........*......................
        // stp x15, x16, [x3, #-464]      // ........*......................
        // cset x6, cs                    // ........*......................

slothy_zone31_end:
    add x1, x1, #64
    add x3, x3, #64
    sub x17, x17, #64
    cbnz x17, .Ldifference_prepare_loop
    add x0, x4, x5
    add x1, x4, x6
    ret
.Lwide_fused_tail:
    ldp x13, x14, [x3, #0]
    adds x13, x13, x7
    b .Lwide_fused_tail_nzcv_more
.Lwide_fused_tail_nzcv_loop:
    ldp x13, x14, [x3, #0]
    adcs x13, x13, xzr
.Lwide_fused_tail_nzcv_more:
    ldp x12, x16, [x3, #16]
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #0]
    stp x12, x16, [x3, #16]
    ldp x13, x14, [x3, #32]
    ldp x12, x16, [x3, #48]
    adcs x13, x13, xzr
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #32]
    stp x12, x16, [x3, #48]
    add x3, x3, #64
    sub x8, x8, #64
    cbnz x8, .Lwide_fused_tail_nzcv_loop
    cset x7, cs
    ret
.text
.p2align 6
.type .Lwide_leaf4096, %function
.p2align 5
.Lwk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    mov x22, x0
    mov x23, x1
    add x1, x23, #0
    add x2, x23, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    mov x3, x25
    bl .Lwk_fused_short9
    add x1, x23, #144
    add x2, x23, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    add x3, x25, #144
    bl .Lwk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    add x3, x25, #576
    bl .Lwk_fused_short9
    add x1, x23, #288
    add x2, x23, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    add x3, x25, #288
    bl .Lwk_fused_short9
    add x1, x23, #432
    add x2, x23, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    add x3, x25, #432
    bl .Lwk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    add x3, x25, #720
    bl .Lwk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    add x3, x25, #864
    bl .Lwk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    add x3, x25, #1008
    bl .Lwk_fused_short9
    add x0, x22, #2, lsl #12
    add x0, x0, #2032
    add x1, x22, #2592
    add x2, x22, #3, lsl #12
    add x2, x2, #240
    add x3, x22, #3152
    bl .Lwk_project_joint
    sub x0, x2, #1440
    sub x1, x2, #2, lsl #12
    sub x2, x1, #1888
    sub x1, x1, #2608
    bl .Lwk_raw_streams
    movi v31.2d, #0
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_pack_pair:
    mov x9, x1
    mov x8, x2
    mov x1, x4
    mov x2, x5
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lwk_round_shifts
    ldr q31, [x12]
    ldp q12, q13, [x12, #16]
    ldp q14, q15, [x12, #48]
    ldp q22, q23, [x12, #80]
    ldp q24, q26, [x12, #112]
    fmov d28, x6
    ins v28.d[1], x7
    shl v28.2d, v28.2d, #24
    ldur d16, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #0]
    str q4, [x8, #0]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #0]
    ldur q16, [x1, #127]
    ldur q17, [x2, #127]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #144]
    str q5, [x8, #144]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #144]
    ldur q16, [x10, #-1]
    ldur q17, [x11, #-1]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #288]
    str q6, [x8, #288]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #288]
    ldur q16, [x10, #127]
    ldur q17, [x11, #127]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #432]
    str q7, [x8, #432]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #432]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #0]
    str q17, [x9, #144]
    str q18, [x9, #288]
    str q19, [x9, #432]
    str q20, [x9, #576]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #0]
    str q17, [x3, #144]
    str q18, [x3, #288]
    str q19, [x3, #432]
    str q20, [x3, #576]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #576]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #720]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1008]
    ldur q16, [x1, #13]
    ldur q17, [x2, #13]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #16]
    str q4, [x8, #16]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #16]
    ldur q16, [x1, #141]
    ldur q17, [x2, #141]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #160]
    str q5, [x8, #160]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #160]
    ldur q16, [x10, #13]
    ldur q17, [x11, #13]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #304]
    str q6, [x8, #304]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #304]
    ldur q16, [x10, #142]
    ldur q17, [x11, #142]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #448]
    str q7, [x8, #448]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #448]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #16]
    str q17, [x9, #160]
    str q18, [x9, #304]
    str q19, [x9, #448]
    str q20, [x9, #592]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #16]
    str q17, [x3, #160]
    str q18, [x3, #304]
    str q19, [x3, #448]
    str q20, [x3, #592]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #592]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #736]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1024]
    ldur q16, [x1, #27]
    ldur q17, [x2, #27]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #32]
    str q4, [x8, #32]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #32]
    ldur q16, [x1, #155]
    ldur q17, [x2, #155]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #176]
    str q5, [x8, #176]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #176]
    ldur q16, [x10, #28]
    ldur q17, [x11, #28]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #320]
    str q6, [x8, #320]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #320]
    ldur q16, [x10, #156]
    ldur q17, [x11, #156]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #464]
    str q7, [x8, #464]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #464]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #32]
    str q17, [x9, #176]
    str q18, [x9, #320]
    str q19, [x9, #464]
    str q20, [x9, #608]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #32]
    str q17, [x3, #176]
    str q18, [x3, #320]
    str q19, [x3, #464]
    str q20, [x3, #608]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #608]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #752]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1040]
    ldur q16, [x1, #41]
    ldur q17, [x2, #41]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #48]
    str q4, [x8, #48]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #48]
    ldur q16, [x1, #170]
    ldur q17, [x2, #170]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #192]
    str q5, [x8, #192]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #192]
    ldur q16, [x10, #42]
    ldur q17, [x11, #42]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #336]
    str q6, [x8, #336]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #336]
    ldur q16, [x10, #170]
    ldur q17, [x11, #170]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #480]
    str q7, [x8, #480]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #480]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #48]
    str q17, [x9, #192]
    str q18, [x9, #336]
    str q19, [x9, #480]
    str q20, [x9, #624]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #48]
    str q17, [x3, #192]
    str q18, [x3, #336]
    str q19, [x3, #480]
    str q20, [x3, #624]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #624]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #768]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #912]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1056]
    ldur q16, [x1, #56]
    ldur q17, [x2, #56]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #64]
    str q4, [x8, #64]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #64]
    ldur q16, [x1, #184]
    ldur q17, [x2, #184]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #208]
    str q5, [x8, #208]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #208]
    ldur q16, [x10, #56]
    ldur q17, [x11, #56]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #352]
    str q6, [x8, #352]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #352]
    ldur q16, [x10, #184]
    ldur q17, [x11, #184]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #496]
    str q7, [x8, #496]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #496]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #64]
    str q17, [x9, #208]
    str q18, [x9, #352]
    str q19, [x9, #496]
    str q20, [x9, #640]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #64]
    str q17, [x3, #208]
    str q18, [x3, #352]
    str q19, [x3, #496]
    str q20, [x3, #640]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #640]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #784]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1072]
    ldur q16, [x1, #70]
    ldur q17, [x2, #70]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #80]
    str q4, [x8, #80]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #80]
    ldur q16, [x1, #198]
    ldur q17, [x2, #198]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #224]
    str q5, [x8, #224]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #224]
    ldur q16, [x10, #70]
    ldur q17, [x11, #70]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #368]
    str q6, [x8, #368]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #368]
    ldur q16, [x10, #199]
    ldur q17, [x11, #199]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #512]
    str q7, [x8, #512]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #512]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #80]
    str q17, [x9, #224]
    str q18, [x9, #368]
    str q19, [x9, #512]
    str q20, [x9, #656]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #80]
    str q17, [x3, #224]
    str q18, [x3, #368]
    str q19, [x3, #512]
    str q20, [x3, #656]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #656]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #800]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #944]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1088]
    ldur q16, [x1, #84]
    ldur q17, [x2, #84]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #96]
    str q4, [x8, #96]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #96]
    ldur q16, [x1, #212]
    ldur q17, [x2, #212]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #240]
    str q5, [x8, #240]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #240]
    ldur q16, [x10, #85]
    ldur q17, [x11, #85]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #384]
    str q6, [x8, #384]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #384]
    ldur q16, [x10, #213]
    ldur q17, [x11, #213]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #528]
    str q7, [x8, #528]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #528]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #96]
    str q17, [x9, #240]
    str q18, [x9, #384]
    str q19, [x9, #528]
    str q20, [x9, #672]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #96]
    str q17, [x3, #240]
    str q18, [x3, #384]
    str q19, [x3, #528]
    str q20, [x3, #672]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #672]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #816]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1104]
    ldur q16, [x1, #98]
    ldur q17, [x2, #98]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v24.2d
    ushl v17.2d, v17.2d, v24.2d
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #112]
    str q4, [x8, #112]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #112]
    ldur q16, [x1, #227]
    ldur q17, [x2, #227]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #256]
    str q5, [x8, #256]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #256]
    ldur q16, [x10, #99]
    ldur q17, [x11, #99]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #400]
    str q6, [x8, #400]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #400]
    ldur q16, [x10, #227]
    ldur q17, [x11, #227]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v3.4s, v16.4s, v29.4s
    trn1 v7.4s, v17.4s, v30.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    str q3, [x0, #544]
    str q7, [x8, #544]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #544]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #112]
    str q17, [x9, #256]
    str q18, [x9, #400]
    str q19, [x9, #544]
    str q20, [x9, #688]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #112]
    str q17, [x3, #256]
    str q18, [x3, #400]
    str q19, [x3, #544]
    str q20, [x3, #688]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #688]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #832]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #976]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1120]
    ldur q16, [x1, #113]
    ldur q17, [x2, #113]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v12.2d
    ushl v17.2d, v17.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    ushl v30.2d, v30.2d, v13.2d
    trn1 v0.4s, v16.4s, v29.4s
    trn1 v4.4s, v17.4s, v30.4s
    srshl v0.4s, v0.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    str q0, [x0, #128]
    str q4, [x8, #128]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #128]
    ldur q16, [x1, #241]
    ldur q17, [x2, #241]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v14.2d
    ushl v17.2d, v17.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v30.2d, v30.2d, v15.2d
    trn1 v1.4s, v16.4s, v29.4s
    trn1 v5.4s, v17.4s, v30.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    str q1, [x0, #272]
    str q5, [x8, #272]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #272]
    ldur q16, [x10, #113]
    ldur q17, [x11, #113]
    ext v29.16b, v16.16b, v16.16b, #1
    ext v30.16b, v17.16b, v17.16b, #1
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v29.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v6.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    str q2, [x0, #416]
    str q6, [x8, #416]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #416]
    ldur d16, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    ushr v30.2d, v17.2d, #40
    orr v30.16b, v30.16b, v28.16b
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #560]
    str q7, [x8, #560]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #560]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #128]
    str q17, [x9, #272]
    str q18, [x9, #416]
    str q19, [x9, #560]
    str q20, [x9, #704]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #128]
    str q17, [x3, #272]
    str q18, [x3, #416]
    str q19, [x3, #560]
    str q20, [x3, #704]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #704]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #848]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #992]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1136]
    ret
.p2align 5
.Lwk_pack_carry:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x13, x3, #1152
    add x14, x3, #576
    add x15, x3, #1872
    mov x19, x7
    mov x17, x6
    mov x7, x4
    mov x16, x5
    mov x21, x13
    mov x4, #0
    mov x9, #0
    mov x20, x14
    mov x10, #0
    mov x12, #0
    mov x13, x7
    sub x29, x1, #1, lsl #12
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    ldr x5, [x29, #560]
    mov x14, x16
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add x22, x13, #256
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x23, x14, #256
    add x6, x6, x5, lsl #29
    adr x24, .Lwk_round_shifts
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q31, [x24]
    ldp q12, q13, [x24, #16]
    ldp q14, q15, [x24, #48]
    ldp q22, q23, [x24, #80]
    ldp q24, q26, [x24, #112]
    ldp x6, x12, [x29, #16]
    ldr x5, [x29, #568]
    fmov d28, x17
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ins v28.d[1], x19
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    shl v28.2d, v28.2d, #24
    add x6, x6, x5, lsl #29
    ldur d16, [x13, #0]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #0]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x29, #32]
    ldr x5, [x29, #576]
    shl v29.2d, v16.2d, #3
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v16.2d, #25
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #7]
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldur d30, [x14, #7]
    ldp x6, x12, [x29, #48]
    ldr x5, [x29, #584]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    shl v29.2d, v17.2d, #2
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushr v30.2d, v17.2d, #26
    add x6, x6, x5, lsl #29
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    zip1 v0.2d, v16.2d, v17.2d
    ldp x6, x11, [x29, #64]
    ldr x5, [x29, #592]
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q0, [x3, #0]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q4, [x20, #0]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #0]
    add x6, x6, x5, lsl #29
    ldur q16, [x13, #127]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    ldur q17, [x14, #127]
    ldr x5, [x29, #600]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v29.16b, v16.16b, v16.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v14.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #96]
    ushl v17.2d, v17.2d, v14.2d
    ldr x5, [x29, #608]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v15.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v15.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    trn1 v5.4s, v17.4s, v30.4s
    ldr x5, [x29, #616]
    sub x5, x5, x6
    srshl v1.4s, v1.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v5.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    str q1, [x3, #144]
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    str q5, [x20, #144]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #144]
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    ldur q16, [x22, #-1]
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    ldur q17, [x23, #-1]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    ext v29.16b, v16.16b, v16.16b, #1
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ext v30.16b, v17.16b, v17.16b, #1
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #128]
    ldr x5, [x29, #624]
    ushl v16.2d, v16.2d, v22.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushl v17.2d, v17.2d, v22.2d
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v29.2d, v29.2d, v23.2d
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    trn1 v2.4s, v16.4s, v29.4s
    ldr x5, [x29, #632]
    sub x5, x5, x6
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v2.4s, v2.4s, v31.4s
    add x6, x6, x5, lsl #29
    srshl v6.4s, v6.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #160]
    ldr x5, [x29, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    str q2, [x3, #288]
    ldr x5, [x29, #648]
    sub x5, x5, x6
    str q6, [x20, #288]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #288]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q16, [x22, #127]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x23, #127]
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    ushl v16.2d, v16.2d, v24.2d
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    ushl v17.2d, v17.2d, v24.2d
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ushl v29.2d, v29.2d, v26.2d
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    ushl v30.2d, v30.2d, v26.2d
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    trn1 v3.4s, v16.4s, v29.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #192]
    trn1 v7.4s, v17.4s, v30.4s
    ldr x5, [x29, #656]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v3.4s, v3.4s, v31.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v7.4s, v7.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    ldr x5, [x29, #664]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x3, #432]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #224]
    str q7, [x20, #432]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #432]
    ldr x5, [x29, #672]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v17.4s, v3.4s, v2.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v2.4s, v0.4s
    add x17, x6, x9, asr #28
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x12, [x29, #240]
    ldr x5, [x29, #680]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q16, [x21, #0]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q17, [x21, #144]
    add x24, x6, x8, asr #28
    str q18, [x21, #288]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    str q19, [x21, #432]
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    str q20, [x21, #576]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v16.4s, v5.4s, v4.4s
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    sub v17.4s, v7.4s, v6.4s
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x29, #256]
    str q16, [x15, #0]
    ldr x5, [x29, #688]
    sub x5, x5, x6
    str q17, [x15, #144]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q18, [x15, #288]
    add x6, x6, x5, lsl #29
    str q19, [x15, #432]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    str q20, [x15, #576]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #576]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #720]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1008]
    ldr x5, [x29, #696]
    sub x5, x5, x6
    ldur q16, [x13, #13]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q17, [x14, #13]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ext v30.16b, v17.16b, v17.16b, #1
    ldr x5, [x2, #144]
    sub x5, x5, x6
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v17.2d, v17.2d, v14.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v15.2d
    add x17, x6, x9, asr #28
    ushl v30.2d, v30.2d, v15.2d
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #152]
    trn1 v0.4s, v16.4s, v29.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v4.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v0.4s, v31.4s
    add x24, x6, x8, asr #28
    srshl v4.4s, v4.4s, v31.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    add x10, x17, x10, asr #57
    str q0, [x3, #16]
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    str q4, [x20, #16]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #16]
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ldur q16, [x13, #141]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldur q17, [x14, #141]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v30.16b, v17.16b, v17.16b, #1
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v22.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    ushl v17.2d, v17.2d, v22.2d
    ldr x5, [x2, #168]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v23.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v30.2d, v30.2d, v23.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x16, x6, x8, asr #28
    trn1 v5.4s, v17.4s, v30.4s
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #176]
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v5.4s, v5.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #184]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q1, [x3, #160]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    str q5, [x20, #160]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #160]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #52
    ldur q16, [x22, #13]
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldur q17, [x23, #13]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    ext v29.16b, v16.16b, v16.16b, #1
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushl v16.2d, v16.2d, v24.2d
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v24.2d
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ushl v29.2d, v29.2d, v26.2d
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ushl v30.2d, v30.2d, v26.2d
    ldr x5, [x2, #192]
    sub x5, x5, x6
    trn1 v2.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v6.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    srshl v6.4s, v6.4s, v31.4s
    ldr x5, [x2, #200]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #208]
    str q2, [x3, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #304]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #304]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #142]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #142]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #216]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v12.2d
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v12.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #24
    ushl v29.2d, v29.2d, v13.2d
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ushl v30.2d, v30.2d, v13.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #17
    trn1 v3.4s, v16.4s, v29.4s
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #10
    srshl v3.4s, v3.4s, v31.4s
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    srshl v7.4s, v7.4s, v31.4s
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #232]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x3, #448]
    add x16, x6, x8, asr #28
    str q7, [x20, #448]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #448]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #240]
    sub v16.4s, v1.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v17.4s, v3.4s, v2.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #248]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q16, [x21, #16]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q17, [x21, #160]
    add x6, x6, x5, lsl #29
    str q18, [x21, #304]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q19, [x21, #448]
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    str q20, [x21, #592]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #53
    sub v16.4s, v5.4s, v4.4s
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    sub v17.4s, v7.4s, v6.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #46
    sub v18.4s, v6.4s, v4.4s
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    sub v19.4s, v7.4s, v5.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q16, [x15, #16]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    str q17, [x15, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x15, #304]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q19, [x15, #448]
    add x6, x6, x5, lsl #29
    str q20, [x15, #592]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #592]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #736]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1024]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ldur q16, [x13, #27]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur q17, [x14, #27]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v16.2d, v16.2d, v22.2d
    ldr x5, [x2, #272]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v23.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    trn1 v0.4s, v16.4s, v29.4s
    ldr x5, [x2, #280]
    sub x5, x5, x6
    trn1 v4.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v0.4s, v0.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v4.4s, v4.4s, v31.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    str q0, [x3, #32]
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    str q4, [x20, #32]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #32]
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    ldur q16, [x13, #155]
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ldur q17, [x14, #155]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v16.2d, v16.2d, v24.2d
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v24.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    ushl v29.2d, v29.2d, v26.2d
    ldr x5, [x2, #296]
    sub x5, x5, x6
    ushl v30.2d, v30.2d, v26.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    trn1 v1.4s, v16.4s, v29.4s
    add x6, x6, x5, lsl #29
    trn1 v5.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    srshl v1.4s, v1.4s, v31.4s
    ldr x5, [x2, #304]
    sub x5, x5, x6
    srshl v5.4s, v5.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x3, #176]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q5, [x20, #176]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #176]
    add x24, x6, x8, asr #28
    ldur q16, [x22, #28]
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    ldur q17, [x23, #28]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #3, #54
    add x10, x17, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ushl v16.2d, v16.2d, v12.2d
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v12.2d
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    ushl v29.2d, v29.2d, v13.2d
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ushl v30.2d, v30.2d, v13.2d
    ldr x5, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v2.4s, v16.4s, v29.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    srshl v6.4s, v6.4s, v31.4s
    ldr x5, [x2, #328]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q2, [x3, #320]
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #344]
    str q6, [x20, #320]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #320]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q16, [x22, #156]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x23, #156]
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #40
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    ushl v16.2d, v16.2d, v14.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    ushl v17.2d, v17.2d, v14.2d
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    add x10, x17, x10, asr #57
    ushl v29.2d, v29.2d, v15.2d
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    ushl v30.2d, v30.2d, v15.2d
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    trn1 v3.4s, v16.4s, v29.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    trn1 v7.4s, v17.4s, v30.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    srshl v3.4s, v3.4s, v31.4s
    ldr x5, [x2, #352]
    sub x5, x5, x6
    srshl v7.4s, v7.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    str q3, [x3, #464]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q7, [x20, #464]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #464]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub v17.4s, v3.4s, v2.4s
    ldr x5, [x2, #368]
    sub x5, x5, x6
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v3.4s, v1.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v20.4s, v17.4s, v16.4s
    add x17, x6, x9, asr #28
    str q16, [x21, #32]
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    str q17, [x21, #176]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q18, [x21, #320]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q19, [x21, #464]
    add x24, x6, x8, asr #28
    str q20, [x21, #608]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v16.4s, v5.4s, v4.4s
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    sub v17.4s, v7.4s, v6.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    sub v18.4s, v6.4s, v4.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #2, #55
    add x10, x24, x10, asr #57
    sub v20.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    str q16, [x15, #32]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q17, [x15, #176]
    ldr x5, [x2, #384]
    sub x5, x5, x6
    str q18, [x15, #320]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q19, [x15, #464]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q20, [x15, #608]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #608]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #752]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1040]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ldur q16, [x13, #41]
    ldr x5, [x2, #392]
    sub x5, x5, x6
    ldur q17, [x14, #41]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v29.16b, v16.16b, v16.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x16, x6, x8, asr #28
    ushl v16.2d, v16.2d, v24.2d
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #400]
    ushl v17.2d, v17.2d, v24.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v26.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v26.2d
    add x17, x6, x9, asr #28
    trn1 v0.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #408]
    trn1 v4.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v0.4s, v0.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v4.4s, v4.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    str q0, [x3, #48]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #34
    str q4, [x20, #48]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #48]
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    add x10, x24, x10, asr #57
    ldur q16, [x13, #170]
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ldur q17, [x14, #170]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ext v29.16b, v16.16b, v16.16b, #1
    ldr x5, [x2, #416]
    sub x5, x5, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v16.2d, v16.2d, v12.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v12.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    ushl v29.2d, v29.2d, v13.2d
    ldr x5, [x2, #424]
    sub x5, x5, x6
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v1.4s, v16.4s, v29.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v5.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    srshl v1.4s, v1.4s, v31.4s
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #432]
    srshl v5.4s, v5.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #20
    str q1, [x3, #192]
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    str q5, [x20, #192]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #192]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    ldur q16, [x22, #42]
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ldur q17, [x23, #42]
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #63
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ushl v16.2d, v16.2d, v14.2d
    ldr x5, [x2, #448]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v15.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v15.2d
    add x7, x6, x9, asr #28
    trn1 v2.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #456]
    trn1 v6.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v2.4s, v2.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v6.4s, v6.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q2, [x3, #336]
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q6, [x20, #336]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #336]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #472]
    ldur q16, [x22, #170]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur q17, [x23, #170]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushl v16.2d, v16.2d, v22.2d
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ushl v17.2d, v17.2d, v22.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #49
    ushl v29.2d, v29.2d, v23.2d
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ushl v30.2d, v30.2d, v23.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #42
    trn1 v3.4s, v16.4s, v29.4s
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    srshl v3.4s, v3.4s, v31.4s
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    srshl v7.4s, v7.4s, v31.4s
    ldr x5, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #488]
    str q3, [x3, #480]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q7, [x20, #480]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #480]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    sub v17.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #496]
    sub v18.4s, v2.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v19.4s, v3.4s, v1.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    str q16, [x21, #48]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    str q17, [x21, #192]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q18, [x21, #336]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q19, [x21, #480]
    add x6, x6, x5, lsl #29
    str q20, [x21, #624]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #28
    str x4, [x0, #424]
    sub v17.4s, v7.4s, v6.4s
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #21
    sub v18.4s, v6.4s, v4.4s
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    sub v19.4s, v7.4s, v5.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    str q16, [x15, #48]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q17, [x15, #192]
    str x4, [x0, #448]
    mov x4, #0
    str q18, [x15, #336]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #512]
    str q19, [x15, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q20, [x15, #624]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #624]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #768]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #912]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1056]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q16, [x13, #56]
    add x6, x6, x5, lsl #29
    ldur q17, [x14, #56]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ext v29.16b, v16.16b, v16.16b, #1
    ldr x5, [x2, #520]
    sub x5, x5, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v12.2d
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v12.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v29.2d, v29.2d, v13.2d
    ldr x5, [x2, #528]
    sub x5, x5, x6
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v0.4s, v16.4s, v29.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v4.4s, v17.4s, v30.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    srshl v0.4s, v0.4s, v31.4s
    ldr x5, [x2, #536]
    sub x5, x5, x6
    srshl v4.4s, v4.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    str q0, [x3, #64]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    str q4, [x20, #64]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #64]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldur q16, [x13, #184]
    ldr x5, [x2, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur q17, [x14, #184]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x5, lsl #29
    ext v30.16b, v17.16b, v17.16b, #1
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    ushl v16.2d, v16.2d, v14.2d
    ldr x5, [x2, #552]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v14.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v29.2d, v29.2d, v15.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v15.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    trn1 v1.4s, v16.4s, v29.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    trn1 v5.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v1.4s, v1.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v5.4s, v5.4s, v31.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q1, [x3, #208]
    add x24, x6, x8, asr #28
    str q5, [x20, #208]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #208]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    ldur q16, [x22, #56]
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldur q17, [x23, #56]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ushl v16.2d, v16.2d, v22.2d
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    ushl v17.2d, v17.2d, v22.2d
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    ushl v29.2d, v29.2d, v23.2d
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ushl v30.2d, v30.2d, v23.2d
    ldr x5, [x2, #576]
    sub x5, x5, x6
    trn1 v2.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    trn1 v6.4s, v17.4s, v30.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    srshl v6.4s, v6.4s, v31.4s
    ldr x5, [x2, #584]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #592]
    sub x5, x5, x6
    str q2, [x3, #352]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #352]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #352]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #184]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #184]
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #600]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v30.16b, v17.16b, v17.16b, #1
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v24.2d
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v24.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    ushl v29.2d, v29.2d, v26.2d
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ushl v30.2d, v30.2d, v26.2d
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    trn1 v3.4s, v16.4s, v29.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    trn1 v7.4s, v17.4s, v30.4s
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    srshl v3.4s, v3.4s, v31.4s
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    srshl v7.4s, v7.4s, v31.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #608]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    str q3, [x3, #496]
    ldr x5, [x2, #616]
    sub x5, x5, x6
    str q7, [x20, #496]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #496]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v16.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v17.4s, v3.4s, v2.4s
    add x16, x6, x8, asr #28
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #624]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v20.4s, v17.4s, v16.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q16, [x21, #64]
    add x17, x6, x9, asr #28
    str q17, [x21, #208]
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #632]
    str q18, [x21, #352]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q19, [x21, #496]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q20, [x21, #640]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    sub v16.4s, v5.4s, v4.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v17.4s, v7.4s, v6.4s
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    sub v18.4s, v6.4s, v4.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    sub v20.4s, v17.4s, v16.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q16, [x15, #64]
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    str q17, [x15, #208]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    str q18, [x15, #352]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    str q19, [x15, #496]
    ldr x5, [x2, #640]
    sub x5, x5, x6
    str q20, [x15, #640]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #640]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #784]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1072]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q16, [x13, #70]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q17, [x14, #70]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ext v29.16b, v16.16b, v16.16b, #1
    ldr x5, [x2, #648]
    sub x5, x5, x6
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v16.2d, v16.2d, v14.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v17.2d, v17.2d, v14.2d
    add x16, x6, x8, asr #28
    ushl v29.2d, v29.2d, v15.2d
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #656]
    ushl v30.2d, v30.2d, v15.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v0.4s, v16.4s, v29.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v4.4s, v17.4s, v30.4s
    add x17, x6, x9, asr #28
    srshl v0.4s, v0.4s, v31.4s
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #664]
    srshl v4.4s, v4.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #16
    str q0, [x3, #80]
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    str q4, [x20, #80]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #80]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #9
    ldur q16, [x13, #198]
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    ldur q17, [x14, #198]
    add x10, x17, x10, asr #57
    bfi x4, x10, #2, #57
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #59
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ushl v16.2d, v16.2d, v22.2d
    ldr x5, [x2, #672]
    sub x5, x5, x6
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v29.2d, v29.2d, v23.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v30.2d, v30.2d, v23.2d
    add x7, x6, x9, asr #28
    trn1 v1.4s, v16.4s, v29.4s
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #680]
    trn1 v5.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v1.4s, v1.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v5.4s, v5.4s, v31.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q1, [x3, #224]
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #696]
    str q5, [x20, #224]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #224]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur q16, [x22, #70]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur q17, [x23, #70]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x4, x4, x10, lsl #52
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ushl v16.2d, v16.2d, v24.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    ushl v17.2d, v17.2d, v24.2d
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ushl v29.2d, v29.2d, v26.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushl v30.2d, v30.2d, v26.2d
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    trn1 v2.4s, v16.4s, v29.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #31
    trn1 v6.4s, v17.4s, v30.4s
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    srshl v2.4s, v2.4s, v31.4s
    ldr x5, [x2, #704]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #712]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q2, [x3, #368]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q6, [x20, #368]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #368]
    add x16, x6, x8, asr #28
    ldur q16, [x22, #199]
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    ldur q17, [x23, #199]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v29.16b, v16.16b, v16.16b, #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v12.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #728]
    ushl v17.2d, v17.2d, v12.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushl v29.2d, v29.2d, v13.2d
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v30.2d, v30.2d, v13.2d
    add x6, x6, x5, lsl #29
    trn1 v3.4s, v16.4s, v29.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    trn1 v7.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #24
    str x4, [x0, #624]
    srshl v3.4s, v3.4s, v31.4s
    ubfx x4, x10, #40, #17
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #17
    srshl v7.4s, v7.4s, v31.4s
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    str q3, [x3, #512]
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    str q7, [x20, #512]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #512]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v1.4s, v0.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #752]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q16, [x21, #80]
    add x6, x6, x5, lsl #29
    str q17, [x21, #224]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    str q18, [x21, #368]
    ldr x5, [x2, #760]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q19, [x21, #512]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q20, [x21, #656]
    add x6, x6, x5, lsl #29
    sub v16.4s, v5.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v17.4s, v7.4s, v6.4s
    orr x4, x4, x10, lsl #60
    str x4, [x0, #648]
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #4, #53
    add x10, x16, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    sub v20.4s, v17.4s, v16.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q16, [x15, #80]
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    str q17, [x15, #224]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q18, [x15, #368]
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    str q19, [x15, #512]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q20, [x15, #656]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #656]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #800]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #944]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1088]
    ldr x5, [x2, #768]
    sub x5, x5, x6
    ldur q16, [x13, #84]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q17, [x14, #84]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ext v30.16b, v17.16b, v17.16b, #1
    ldr x5, [x2, #776]
    sub x5, x5, x6
    ushl v16.2d, v16.2d, v22.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v17.2d, v17.2d, v22.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v23.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ushl v30.2d, v30.2d, v23.2d
    ldr x5, [x2, #784]
    sub x5, x5, x6
    trn1 v0.4s, v16.4s, v29.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v4.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v0.4s, v31.4s
    add x17, x6, x9, asr #28
    srshl v4.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #32
    str q0, [x3, #96]
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    str q4, [x20, #96]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #96]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #25
    ldur q16, [x13, #212]
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    ldur q17, [x14, #212]
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    ext v30.16b, v17.16b, v17.16b, #1
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ushl v16.2d, v16.2d, v24.2d
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ushl v17.2d, v17.2d, v24.2d
    ldr x5, [x2, #800]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v26.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ushl v30.2d, v30.2d, v26.2d
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    trn1 v5.4s, v17.4s, v30.4s
    ldr x5, [x2, #808]
    sub x5, x5, x6
    srshl v1.4s, v1.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v5.4s, v5.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q1, [x3, #240]
    add x17, x6, x9, asr #28
    str q5, [x20, #240]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #240]
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #824]
    ldur q16, [x22, #85]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldur q17, [x23, #85]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x24, x6, x8, asr #28
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    ushl v16.2d, v16.2d, v12.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    ushl v17.2d, v17.2d, v12.2d
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    ushl v29.2d, v29.2d, v13.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #54
    ushl v30.2d, v30.2d, v13.2d
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    trn1 v2.4s, v16.4s, v29.4s
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    trn1 v6.4s, v17.4s, v30.4s
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    srshl v2.4s, v2.4s, v31.4s
    ldr x5, [x2, #832]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #840]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #848]
    str q2, [x3, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q6, [x20, #384]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #384]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #213]
    add x17, x6, x9, asr #28
    ldur q17, [x23, #213]
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #856]
    ext v29.16b, v16.16b, v16.16b, #1
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v30.16b, v17.16b, v17.16b, #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ushl v17.2d, v17.2d, v14.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #40
    ushl v29.2d, v29.2d, v15.2d
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    ushl v30.2d, v30.2d, v15.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    trn1 v3.4s, v16.4s, v29.4s
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    trn1 v7.4s, v17.4s, v30.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #26
    srshl v3.4s, v3.4s, v31.4s
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    srshl v7.4s, v7.4s, v31.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x3, #528]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #528]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #528]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub v16.4s, v1.4s, v0.4s
    ldr x5, [x2, #872]
    sub x5, x5, x6
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v18.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v19.4s, v3.4s, v1.4s
    add x16, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #880]
    str q16, [x21, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x21, #240]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q18, [x21, #384]
    add x17, x6, x9, asr #28
    str q19, [x21, #528]
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #888]
    str q20, [x21, #672]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    sub v20.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #5, #57
    str q16, [x15, #96]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #62
    str q17, [x15, #240]
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    str q18, [x15, #384]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q19, [x15, #528]
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q20, [x15, #672]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #672]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #816]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1104]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    ldur q16, [x13, #98]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldur q17, [x14, #98]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x7, x6, x9, asr #28
    ext v30.16b, v17.16b, v17.16b, #1
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #904]
    ushl v16.2d, v16.2d, v24.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v17.2d, v17.2d, v24.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v26.2d
    add x16, x6, x8, asr #28
    ushl v30.2d, v30.2d, v26.2d
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #912]
    trn1 v0.4s, v16.4s, v29.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v4.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v0.4s, v0.4s, v31.4s
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    srshl v4.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #920]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q0, [x3, #112]
    orr x4, x4, x10, lsl #48
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    str q4, [x20, #112]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #112]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldur q16, [x13, #227]
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldur q17, [x14, #227]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #34
    ext v29.16b, v16.16b, v16.16b, #1
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ext v30.16b, v17.16b, v17.16b, #1
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #27
    ushl v16.2d, v16.2d, v12.2d
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ushl v17.2d, v17.2d, v12.2d
    ldr x5, [x2, #928]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v13.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v30.2d, v30.2d, v13.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v1.4s, v16.4s, v29.4s
    add x7, x6, x9, asr #28
    trn1 v5.4s, v17.4s, v30.4s
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #936]
    srshl v1.4s, v1.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v5.4s, v5.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #952]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q1, [x3, #256]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q5, [x20, #256]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #256]
    add x6, x6, x5, lsl #29
    ldur q16, [x22, #99]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ldur q17, [x23, #99]
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #44, #13
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    ushl v16.2d, v16.2d, v14.2d
    add x10, x17, x10, asr #57
    bfi x4, x10, #6, #57
    ushl v17.2d, v17.2d, v14.2d
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #63
    ushl v29.2d, v29.2d, v15.2d
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ushl v30.2d, v30.2d, v15.2d
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #960]
    trn1 v2.4s, v16.4s, v29.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    trn1 v6.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v2.4s, v2.4s, v31.4s
    add x7, x6, x9, asr #28
    srshl v6.4s, v6.4s, v31.4s
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #968]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q2, [x3, #400]
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    str q6, [x20, #400]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur q16, [x22, #227]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldur q17, [x23, #227]
    add x6, x6, x5, lsl #29
    ext v29.16b, v16.16b, v16.16b, #1
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    ext v30.16b, v17.16b, v17.16b, #1
    ldr x5, [x2, #984]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushl v16.2d, v16.2d, v22.2d
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ushl v17.2d, v17.2d, v22.2d
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v23.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushl v30.2d, v30.2d, v23.2d
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    trn1 v3.4s, v16.4s, v29.4s
    ubfx x4, x10, #8, #49
    add x10, x16, x10, asr #57
    trn1 v7.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    srshl v3.4s, v3.4s, v31.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #42
    srshl v7.4s, v7.4s, v31.4s
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #992]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q3, [x3, #544]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #544]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #544]
    add x7, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v18.4s, v2.4s, v0.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x5, lsl #29
    sub v20.4s, v17.4s, v16.4s
    add x16, x6, x8, asr #28
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    str q16, [x21, #112]
    ldr x5, [x29, #416]
    sub x5, x5, x6
    str q17, [x21, #256]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q18, [x21, #400]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q19, [x21, #544]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    str q20, [x21, #688]
    ldr x5, [x29, #424]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #36, #21
    add x10, x16, x10, asr #57
    str q16, [x15, #112]
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    str q17, [x15, #256]
    ubfx x4, x10, #43, #14
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #14
    str q18, [x15, #400]
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    str q19, [x15, #544]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q20, [x15, #688]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #688]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #832]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #976]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1120]
    str x4, [x0, #904]
    mov x4, #0
    ldur q16, [x13, #113]
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    ldur q17, [x14, #113]
    ldr x5, [x29, #432]
    sub x5, x5, x6
    ext v29.16b, v16.16b, v16.16b, #1
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v30.16b, v17.16b, v17.16b, #1
    add x6, x6, x5, lsl #29
    ushl v16.2d, v16.2d, v12.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    ushl v17.2d, v17.2d, v12.2d
    ldr x5, [x29, #440]
    sub x5, x5, x6
    ushl v29.2d, v29.2d, v13.2d
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ushl v30.2d, v30.2d, v13.2d
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    trn1 v0.4s, v16.4s, v29.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    trn1 v4.4s, v17.4s, v30.4s
    ldr x5, [x29, #448]
    sub x5, x5, x6
    srshl v0.4s, v0.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v4.4s, v4.4s, v31.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    ldp x6, x12, [x29, #80]
    ldr x5, [x29, #456]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #57
    str q0, [x3, #128]
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    str q4, [x20, #128]
    addp v8.4s, v0.4s, v4.4s
    str q8, [x25, #128]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #50
    ldur q16, [x13, #241]
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    ldur q17, [x14, #241]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    ext v29.16b, v16.16b, v16.16b, #1
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x29, #96]
    ext v30.16b, v17.16b, v17.16b, #1
    ldr x5, [x29, #464]
    sub x5, x5, x6
    ushl v16.2d, v16.2d, v14.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ushl v17.2d, v17.2d, v14.2d
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushl v29.2d, v29.2d, v15.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    ushl v30.2d, v30.2d, v15.2d
    ldr x5, [x29, #472]
    sub x5, x5, x6
    trn1 v1.4s, v16.4s, v29.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    trn1 v5.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v1.4s, v1.4s, v31.4s
    add x16, x6, x8, asr #28
    srshl v5.4s, v5.4s, v31.4s
    ldp x6, x11, [x29, #128]
    ldr x5, [x29, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q1, [x3, #272]
    ldp x6, x12, [x29, #144]
    ldr x5, [x29, #488]
    str q5, [x20, #272]
    addp v9.4s, v1.4s, v5.4s
    str q9, [x25, #272]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur q16, [x22, #113]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur q17, [x23, #113]
    add x6, x6, x5, lsl #29
    add x24, x6, x8, asr #28
    ext v29.16b, v16.16b, v16.16b, #1
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    ext v30.16b, v17.16b, v17.16b, #1
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    ushl v16.2d, v16.2d, v22.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #29
    ushl v17.2d, v17.2d, v22.2d
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    ushl v29.2d, v29.2d, v23.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    ushl v30.2d, v30.2d, v23.2d
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    trn1 v2.4s, v16.4s, v29.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    trn1 v6.4s, v17.4s, v30.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #160]
    srshl v2.4s, v2.4s, v31.4s
    ldr x5, [x29, #496]
    sub x5, x5, x6
    srshl v6.4s, v6.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x7, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    ldr x5, [x29, #504]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q2, [x3, #416]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q6, [x20, #416]
    addp v10.4s, v2.4s, v6.4s
    str q10, [x25, #416]
    add x16, x6, x8, asr #28
    ldur d16, [x22, #242]
    ldp x6, x11, [x29, #192]
    ldr x5, [x29, #512]
    ldur d30, [x23, #242]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ushr v29.2d, v16.2d, #3
    add x17, x6, x9, asr #28
    ushr v30.2d, v16.2d, #31
    ldp x6, x12, [x29, #208]
    ldr x5, [x29, #520]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldur d17, [x22, #248]
    add x6, x6, x5, lsl #29
    ldur d30, [x23, #248]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ushr v29.2d, v17.2d, #12
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    ushr v30.2d, v17.2d, #40
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    orr v30.16b, v30.16b, v28.16b
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #224]
    zip1 v3.2d, v16.2d, v17.2d
    ldr x5, [x29, #528]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x3, #560]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q7, [x20, #560]
    addp v11.4s, v3.4s, v7.4s
    str q11, [x25, #560]
    add x7, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x29, #240]
    ldr x5, [x29, #536]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v18.4s, v2.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v19.4s, v3.4s, v1.4s
    add x16, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x29, #256]
    ldr x5, [x29, #544]
    str q16, [x21, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x21, #272]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q18, [x21, #416]
    add x6, x6, x5, lsl #29
    add x17, x6, x9, asr #28
    str q19, [x21, #560]
    mov x6, xzr
    mov x12, xzr
    str q20, [x21, #704]
    ldr x5, [x29, #552]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v17.4s, v7.4s, v6.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v6.4s, v4.4s
    add x24, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    sub v20.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q16, [x15, #128]
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    str q17, [x15, #272]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q18, [x15, #416]
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    str q19, [x15, #560]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q20, [x15, #704]
    sub v21.4s, v9.4s, v8.4s
    str q21, [x25, #704]
    sub v21.4s, v11.4s, v10.4s
    str q21, [x25, #848]
    sub v21.4s, v10.4s, v8.4s
    str q21, [x25, #992]
    sub v21.4s, v11.4s, v9.4s
    str q21, [x25, #1136]
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_project_joint:
    mov x4, #8
    add x3, x3, #496
    add x6, x2, #432
.Ljoint_loop:
    ldr q0, [x1, #0]
    ldr q2, [x1, #288]
    ldp x8, x9, [x3, #-496]
    ldr q4, [x1, #848]
    ldp x10, x11, [x3, #-352]
    ldr q6, [x1, #1136]
    ldp x12, x13, [x3, #352]
    add v8.2d, v2.2d, v4.2d
    ldr q10, [x1, #1696]
    ldp x14, x15, [x3, #496]
    ldr q12, [x1, #1984]
    add x16, x10, x12
    sub v14.2d, v8.2d, v10.2d
    add x17, x11, x13
    sub v16.2d, v8.2d, v12.2d
    add x5, x3, #1696
    add v18.2d, v14.2d, v0.2d
    str q18, [x0, #288]
    ldp x19, x20, [x5, #-496]
    ldr q20, [x1, #2544]
    ldp x21, x22, [x5, #-352]
    ldr q22, [x1, #2832]
    sub x23, x16, x19
    add v24.2d, v6.2d, v20.2d
    add v26.2d, v0.2d, v24.2d
    sub x24, x17, x20
    ldr q28, [x1, #3392]
    sub x29, x16, x21
    ldr q30, [x1, #3680]
    sub x26, x17, x22
    add v2.2d, v22.2d, v28.2d
    add x27, x23, x8
    add v4.2d, v30.2d, v24.2d
    ldr q10, [x1, #4240]
    add x28, x24, x9
    ldr q8, [x1, #4528]
    stp x27, x28, [x6, #-288]
    sub v12.2d, v2.2d, v10.2d
    ldp x10, x11, [x5, #352]
    sub v18.2d, v2.2d, v8.2d
    ldp x12, x13, [x5, #496]
    add v6.2d, v18.2d, v30.2d
    str q6, [x0, #1728]
    add x19, x14, x10
    ldr q20, [x1, #5088]
    add x20, x15, x11
    ldr q0, [x1, #5376]
    add x16, x8, x19
    sub v22.2d, v26.2d, v20.2d
    add v28.2d, v16.2d, v22.2d
    add x17, x9, x20
    str q28, [x0, #576]
    add x5, x5, #1696
    ldr q24, [x1, #5936]
    ldp x21, x22, [x5, #-496]
    ldr q10, [x1, #6224]
    ldp x27, x28, [x5, #-352]
    add v2.2d, v0.2d, v24.2d
    sub v8.2d, v4.2d, v10.2d
    add x14, x12, x21
    add v30.2d, v12.2d, v8.2d
    add x15, x13, x22
    str q30, [x0, #1440]
    add x10, x27, x19
    add v6.2d, v14.2d, v22.2d
    add x11, x28, x20
    add v26.2d, v18.2d, v8.2d
    add v20.2d, v6.2d, v12.2d
    ldp x8, x9, [x5, #352]
    add v28.2d, v26.2d, v16.2d
    ldp x12, x13, [x5, #496]
    sub v0.2d, v20.2d, v2.2d
    sub x21, x14, x8
    sub v24.2d, v28.2d, v2.2d
    str q0, [x0, #864]
    sub x22, x15, x9
    str q24, [x0, #1152]
    sub x19, x14, x12
    ldr q1, [x1, #16]
    sub x20, x15, x13
    ldr q3, [x1, #304]
    add x8, x19, x27
    ldr q5, [x1, #864]
    ldr q7, [x1, #1152]
    add x9, x20, x28
    add v9.2d, v3.2d, v5.2d
    stp x8, x9, [x6, #432]
    ldr q11, [x1, #1712]
    add x5, x5, #1696
    ldr q13, [x1, #2000]
    sub v15.2d, v9.2d, v11.2d
    ldp x14, x15, [x5, #-496]
    sub v17.2d, v9.2d, v13.2d
    ldp x12, x13, [x5, #-352]
    add v19.2d, v15.2d, v1.2d
    sub x27, x16, x14
    str q19, [x0, #304]
    sub x28, x17, x15
    ldr q21, [x1, #2560]
    ldr q23, [x1, #2848]
    add x8, x29, x27
    add v25.2d, v7.2d, v21.2d
    add x9, x26, x28
    add v27.2d, v1.2d, v25.2d
    stp x8, x9, [x6, #-144]
    ldr q29, [x1, #3408]
    ldp x16, x17, [x5, #352]
    ldr q31, [x1, #3696]
    add v3.2d, v23.2d, v29.2d
    ldp x14, x15, [x5, #496]
    add v5.2d, v31.2d, v25.2d
    add x8, x12, x16
    ldr q11, [x1, #4256]
    add x9, x13, x17
    ldr q9, [x1, #4544]
    sub v13.2d, v3.2d, v11.2d
    sub x12, x10, x14
    sub v19.2d, v3.2d, v9.2d
    sub x13, x11, x15
    add v7.2d, v19.2d, v31.2d
    add x16, x21, x12
    str q7, [x0, #1744]
    add x17, x22, x13
    ldr q21, [x1, #5104]
    ldr q1, [x1, #5392]
    stp x16, x17, [x6, #288]
    sub v23.2d, v27.2d, v21.2d
    add x10, x23, x27
    add v29.2d, v17.2d, v23.2d
    add x11, x24, x28
    str q29, [x0, #592]
    add x14, x19, x12
    ldr q25, [x1, #5952]
    ldr q11, [x1, #6240]
    add x15, x20, x13
    add v3.2d, v1.2d, v25.2d
    add x16, x10, x21
    sub v9.2d, v5.2d, v11.2d
    add x17, x11, x22
    add v31.2d, v13.2d, v9.2d
    str q31, [x0, #1456]
    add x23, x14, x29
    add v7.2d, v15.2d, v23.2d
    add x24, x15, x26
    add v27.2d, v19.2d, v9.2d
    sub x27, x16, x8
    add v21.2d, v7.2d, v13.2d
    sub x28, x17, x9
    add v29.2d, v27.2d, v17.2d
    sub v1.2d, v21.2d, v3.2d
    sub x19, x23, x8
    sub v25.2d, v29.2d, v3.2d
    sub x20, x24, x9
    str q1, [x0, #880]
    stp x27, x28, [x6, #0]
    str q25, [x0, #1168]
    stp x19, x20, [x6, #144]
    add x0, x0, #32
    add x1, x1, #32
    add x6, x6, #16
    add x3, x3, #16
    subs x4, x4, #1
    b.ne .Ljoint_loop
    ldr q0, [x1, #0]
    ldr q2, [x1, #288]
    ldp x8, x9, [x3, #-496]
    ldr q4, [x1, #848]
    ldp x10, x11, [x3, #-352]
    ldr q6, [x1, #1136]
    ldp x12, x13, [x3, #352]
    add v8.2d, v2.2d, v4.2d
    ldp x14, x15, [x3, #496]
    ldr q10, [x1, #1696]
    add x16, x10, x12
    ldr q12, [x1, #1984]
    add x17, x11, x13
    sub v14.2d, v8.2d, v10.2d
    add x5, x3, #1696
    sub v16.2d, v8.2d, v12.2d
    ldp x19, x20, [x5, #-496]
    add v18.2d, v14.2d, v0.2d
    ldp x21, x22, [x5, #-352]
    str q18, [x0, #288]
    sub x23, x16, x19
    ldr q20, [x1, #2544]
    sub x24, x17, x20
    ldr q22, [x1, #2832]
    sub x29, x16, x21
    add v24.2d, v6.2d, v20.2d
    sub x26, x17, x22
    add v26.2d, v0.2d, v24.2d
    add x27, x23, x8
    ldr q28, [x1, #3392]
    add x28, x24, x9
    ldr q30, [x1, #3680]
    stp x27, x28, [x6, #-288]
    add v2.2d, v22.2d, v28.2d
    ldp x10, x11, [x5, #352]
    add v4.2d, v30.2d, v24.2d
    ldp x12, x13, [x5, #496]
    ldr q10, [x1, #4240]
    add x19, x14, x10
    ldr q8, [x1, #4528]
    add x20, x15, x11
    sub v12.2d, v2.2d, v10.2d
    add x16, x8, x19
    sub v18.2d, v2.2d, v8.2d
    add x17, x9, x20
    add v6.2d, v18.2d, v30.2d
    add x5, x5, #1696
    str q6, [x0, #1728]
    ldp x21, x22, [x5, #-496]
    ldr q20, [x1, #5088]
    ldp x27, x28, [x5, #-352]
    ldr q0, [x1, #5376]
    add x14, x12, x21
    sub v22.2d, v26.2d, v20.2d
    add x15, x13, x22
    add v28.2d, v16.2d, v22.2d
    add x10, x27, x19
    str q28, [x0, #576]
    add x11, x28, x20
    ldr q24, [x1, #5936]
    ldp x8, x9, [x5, #352]
    ldr q10, [x1, #6224]
    ldp x12, x13, [x5, #496]
    add v2.2d, v0.2d, v24.2d
    sub x21, x14, x8
    sub v8.2d, v4.2d, v10.2d
    sub x22, x15, x9
    add v30.2d, v12.2d, v8.2d
    sub x19, x14, x12
    str q30, [x0, #1440]
    add v6.2d, v14.2d, v22.2d
    sub x20, x15, x13
    add v26.2d, v18.2d, v8.2d
    add x8, x19, x27
    add v20.2d, v6.2d, v12.2d
    add x9, x20, x28
    add v28.2d, v26.2d, v16.2d
    stp x8, x9, [x6, #432]
    sub v0.2d, v20.2d, v2.2d
    add x5, x5, #1696
    sub v24.2d, v28.2d, v2.2d
    ldp x14, x15, [x5, #-496]
    str q0, [x0, #864]
    ldp x12, x13, [x5, #-352]
    str q24, [x0, #1152]
    sub x27, x16, x14
    ldr q1, [x1, #16]
    sub x28, x17, x15
    ldr q3, [x1, #864]
    add x8, x29, x27
    ldr q5, [x1, #1712]
    add x9, x26, x28
    sub v7.2d, v3.2d, v5.2d
    stp x8, x9, [x6, #-144]
    add v9.2d, v7.2d, v1.2d
    ldp x16, x17, [x5, #352]
    str q9, [x0, #304]
    ldp x14, x15, [x5, #496]
    ldr q11, [x1, #2560]
    add x8, x12, x16
    add v13.2d, v1.2d, v11.2d
    add x9, x13, x17
    ldr q15, [x1, #3408]
    sub x12, x10, x14
    ldr q17, [x1, #4256]
    sub x13, x11, x15
    sub v19.2d, v15.2d, v17.2d
    add x16, x21, x12
    str q15, [x0, #1744]
    add x17, x22, x13
    ldr q21, [x1, #5104]
    stp x16, x17, [x6, #288]
    sub v23.2d, v13.2d, v21.2d
    add x10, x23, x27
    add v25.2d, v3.2d, v23.2d
    add x11, x24, x28
    str q25, [x0, #592]
    add x14, x19, x12
    ldr q27, [x1, #5952]
    add x15, x20, x13
    add v29.2d, v19.2d, v11.2d
    add x16, x10, x21
    str q29, [x0, #1456]
    add x17, x11, x22
    add v31.2d, v7.2d, v23.2d
    add x23, x14, x29
    add v5.2d, v15.2d, v11.2d
    add x24, x15, x26
    add v9.2d, v31.2d, v19.2d
    sub x27, x16, x8
    add v1.2d, v5.2d, v3.2d
    sub x28, x17, x9
    sub v17.2d, v9.2d, v27.2d
    sub x19, x23, x8
    sub v13.2d, v1.2d, v27.2d
    sub x20, x24, x9
    str q17, [x0, #880]
    stp x27, x28, [x6, #0]
    str q13, [x0, #1168]
    stp x19, x20, [x6, #144]
    ret
.text
.p2align 5
.Ldifference_stream_carry:
    adds xzr, xzr, xzr
    add x16, x0, #512
    ldp x13, x15, [x0, #0]
    mov x4, #0
    mov x9, #0
    mov x10, #0
    mov x12, #0
    sub x3, x1, #1, lsl #12
    sub x3, x3, #3536
    add x7, x3, #560
    ldp x6, x11, [x3, #0]
    ldp x5, x17, [x7, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #32]
    ldp x5, x17, [x7, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x15, x15, x4
    stp x13, x15, [x0, #208]
    ldp x13, x15, [x0, #224]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    ldp x13, x15, [x0, #256]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    stp x13, x15, [x0, #272]
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x13, x13, x4
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    ldp x13, x15, [x0, #336]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    ldp x13, x15, [x0, #368]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x13, x13, x4
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x13, x13, x4
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    add x2, x2, #512
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x15, x15, x4
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x13, x13, x4
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x15, x15, x4
    stp x13, x15, [x0, #464]
    ldp x13, x15, [x0, #480]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x13, x13, x4
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    add x10, x10, x14, lsl #49
    orr x4, x4, x10, lsl #15
    adcs x15, x15, x4
    stp x13, x15, [x0, #496]
    ldp x13, x15, [x16, #0]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    stp x13, x15, [x16, #0]
    ldp x13, x15, [x16, #16]
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x13, x13, x4
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    stp x13, x15, [x16, #16]
    ldp x13, x15, [x16, #32]
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    stp x13, x15, [x16, #32]
    ldp x13, x15, [x16, #48]
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x13, x13, x4
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x15, x15, x4
    stp x13, x15, [x16, #48]
    ldp x13, x15, [x16, #64]
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x15, x15, x4
    stp x13, x15, [x16, #64]
    ldp x13, x15, [x16, #80]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x15, x15, x4
    stp x13, x15, [x16, #80]
    ldp x13, x15, [x16, #96]
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x15, x15, x4
    stp x13, x15, [x16, #96]
    ldp x13, x15, [x16, #112]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x15, x15, x4
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x15, x15, x4
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x13, x13, x4
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x15, x15, x4
    stp x13, x15, [x16, #160]
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x13, x13, x4
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    stp x13, x15, [x16, #176]
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x13, x13, x4
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x15, x15, x4
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x13, x13, x4
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x15, x15, x4
    stp x13, x15, [x16, #208]
    ldp x13, x15, [x16, #224]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    ldp x13, x15, [x16, #240]
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x15, x15, x4
    stp x13, x15, [x16, #240]
    ldp x13, x15, [x16, #256]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x13, x13, x4
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x15, x15, x4
    stp x13, x15, [x16, #256]
    ldp x13, x15, [x16, #272]
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x13, x13, x4
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x15, x15, x4
    stp x13, x15, [x16, #272]
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x13, x13, x4
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x15, x15, x4
    stp x13, x15, [x16, #288]
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x13, x13, x4
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    ldp x13, x15, [x16, #320]
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x15, x15, x4
    stp x13, x15, [x16, #320]
    ldp x13, x15, [x16, #336]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    ldp x13, x15, [x16, #352]
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x15, x15, x4
    stp x13, x15, [x16, #352]
    ldp x13, x15, [x16, #368]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    add x3, x3, #3680
    add x7, x3, #416
    ldp x6, x11, [x3, #0]
    ldp x5, x17, [x7, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x13, x13, x4
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #384]
    ldp x13, x15, [x16, #400]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x3, #32]
    add x2, x2, #512
    ldp x5, x17, [x7, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x16, #400]
    ldp x13, x15, [x16, #416]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x16, #416]
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x16, #432]
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x22, x6, x8, asr #28
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x23, x6, x9, asr #28
    mov x6, xzr
    mov x12, xzr
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x16, #496]
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #2
    ret
.section .rodata
.p2align 4
.Lwk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.Lwk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_raw_streams, %function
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
    ldr q27, [x0, #0]
    smlal v27.2D, v9.2S, v0.2S
    ldr q21, [x0, #16]
    smlal2 v21.2D, v18.4S, v0.4S
    ldp w19, w4, [x3, #24]
    ldr q22, [x0, #48]
    smlal2 v22.2D, v18.4S, v1.4S
    ldr q24, [x0, #32]
    smlal v24.2D, v9.2S, v1.2S
    ldr x21, [x0, #1872]
    smaddl x12, w8, w5, x21
    ldr x21, [x0, #1880]
    smaddl x20, w8, w13, x21
    ldr x21, [x0, #1888]
    smaddl x6, w8, w19, x21
    ldr x21, [x0, #1896]
    smaddl x15, w8, w4, x21
    ldp w4, w10, [x3, #16]
    smlal2 v24.2D, v9.4S, v0.4S
    smlal v24.2D, v10.2S, v0.2S
    smaddl x17, w16, w5, x20
    smaddl x11, w16, w19, x15
    smlal v21.2D, v18.2S, v0.2S
    smaddl x14, w16, w13, x6
    smlal v22.2D, v18.2S, v1.2S
    str q24, [x0, #32]
    str x17, [x0, #1880]
    smaddl x9, w4, w5, x14
    smlal2 v22.2D, v19.4S, v0.4S
    str q27, [x0, #0]
    str x12, [x0, #1872]
    smaddl x7, w4, w13, x11
    smlal v22.2D, v19.2S, v0.2S
    str x9, [x0, #1888]
    smaddl x5, w10, w5, x7
    str q21, [x0, #16]
    str q22, [x0, #48]
    str x5, [x0, #1896]
    ldp w8, w13, [x3, #0]
    ldp w11, w12, [x3, #40]
    ldr q27, [x0, #64]
    smlal v27.2D, v9.2S, v2.2S
    ldr q21, [x0, #80]
    smlal2 v21.2D, v18.4S, v2.4S
    ldp w20, w4, [x3, #56]
    ldr q22, [x0, #112]
    smlal2 v22.2D, v18.4S, v3.4S
    ldr q24, [x0, #96]
    smlal v24.2D, v9.2S, v3.2S
    ldr x21, [x0, #1904]
    smaddl x16, w8, w11, x21
    smlal2 v27.2D, v9.4S, v1.4S
    ldr x21, [x0, #1912]
    smaddl x19, w8, w12, x21
    smlal v27.2D, v10.2S, v1.2S
    ldr x21, [x0, #1920]
    smaddl x6, w8, w20, x21
    smlal v21.2D, v18.2S, v2.2S
    ldr x21, [x0, #1928]
    smaddl x17, w8, w4, x21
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
    str x11, [x0, #1904]
    smaddl x10, w9, w16, x7
    smlal v22.2D, v20.2S, v1.2S
    smaddl x9, w9, w8, x4
    ldp w4, w7, [x3, #48]
    smlal2 v22.2D, v31.4S, v0.4S
    smlal v22.2D, v31.2S, v0.2S
    str q21, [x0, #80]
    smaddl x5, w4, w16, x5
    smaddl x4, w4, w17, x9
    str x10, [x0, #1912]
    str q24, [x0, #96]
    smaddl x8, w7, w16, x4
    str q22, [x0, #112]
    str x5, [x0, #1920]
    str x8, [x0, #1928]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #72]
    ldr q27, [x0, #128]
    smlal v27.2D, v9.2S, v4.2S
    ldr q21, [x0, #144]
    smlal2 v21.2D, v18.4S, v4.4S
    ldp w19, w5, [x3, #88]
    ldr q22, [x0, #176]
    smlal2 v22.2D, v18.4S, v5.4S
    ldr q24, [x0, #160]
    smlal v24.2D, v9.2S, v5.2S
    ldr x21, [x0, #1936]
    smaddl x12, w8, w11, x21
    smlal2 v27.2D, v9.4S, v3.4S
    ldp w4, w10, [x3, #16]
    smlal v27.2D, v10.2S, v3.2S
    ldr x21, [x0, #1944]
    smaddl x20, w8, w13, x21
    ldr x21, [x0, #1952]
    smaddl x6, w8, w19, x21
    smlal v21.2D, v18.2S, v4.2S
    ldr x21, [x0, #1960]
    smaddl x15, w8, w5, x21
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
    str x10, [x0, #1944]
    str q24, [x0, #160]
    str x11, [x0, #1936]
    str q21, [x0, #144]
    str q22, [x0, #176]
    smaddl x5, w4, w17, x5
    smaddl x4, w4, w14, x9
    str x5, [x0, #1952]
    smaddl x4, w7, w17, x4
    str x4, [x0, #1960]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #104]
    ldr q27, [x0, #192]
    smlal v27.2D, v9.2S, v6.2S
    ldr q21, [x0, #208]
    smlal2 v21.2D, v18.4S, v6.4S
    ldp w6, w4, [x3, #120]
    ldr q22, [x0, #240]
    smlal2 v22.2D, v18.4S, v7.4S
    ldr q24, [x0, #224]
    smlal v24.2D, v9.2S, v7.2S
    ldr x21, [x0, #1968]
    smaddl x20, w8, w11, x21
    smlal2 v27.2D, v9.4S, v5.4S
    ldr x21, [x0, #1976]
    smaddl x19, w8, w13, x21
    smlal v27.2D, v10.2S, v5.2S
    ldr x21, [x0, #1984]
    smaddl x12, w8, w6, x21
    smlal v22.2D, v18.2S, v7.2S
    ldr x21, [x0, #1992]
    smaddl x15, w8, w4, x21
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
    str x10, [x0, #1976]
    str q24, [x0, #224]
    smaddl x9, w9, w6, x4
    smlal v22.2D, v29.2S, v0.2S
    ldp w4, w7, [x3, #112]
    str q27, [x0, #192]
    str x11, [x0, #1968]
    str q21, [x0, #208]
    smaddl x5, w4, w17, x5
    str q22, [x0, #240]
    smaddl x4, w4, w14, x9
    smaddl x8, w7, w17, x4
    str x5, [x0, #1984]
    str x8, [x0, #1992]
    ldp w4, w13, [x3, #136]
    ldr q24, [x0, #256]
    smlal v24.2D, v9.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    ldp w8, w16, [x3, #0]
    ldr q22, [x0, #272]
    smlal2 v22.2D, v18.4S, v8.4S
    ldr q21, [x0, #288]
    smlal2 v21.2D, v9.4S, v8.4S
    ldr q27, [x0, #304]
    smlal2 v27.2D, v19.4S, v8.4S
    ldr x21, [x0, #2000]
    smaddl x12, w8, w4, x21
    smlal2 v24.2D, v9.4S, v7.4S
    smlal v24.2D, v10.2S, v7.2S
    ldr x21, [x0, #2008]
    smaddl x20, w8, w13, x21
    ldp w15, w8, [x3, #120]
    smlal2 v24.2D, v10.4S, v6.4S
    ldr x21, [x0, #2016]
    smaddl x19, w16, w13, x21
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
    ldr x21, [x0, #2024]
    smaddl x10, w5, w13, x21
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
    str x9, [x0, #2000]
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w15, x11
    smaddl x7, w10, w17, x7
    smaddl x5, w10, w14, x5
    smaddl x4, w10, w6, x4
    str x7, [x0, #2008]
    str x5, [x0, #2016]
    str x4, [x0, #2024]
    ldp w8, w16, [x3, #16]
    ldp w8, w13, [x3, #136]
    ldr q22, [x0, #320]
    smlal2 v22.2D, v10.4S, v8.4S
    ldp w4, w12, [x3, #32]
    ldr q24, [x0, #336]
    smlal2 v24.2D, v20.4S, v8.4S
    ldp w19, w15, [x3, #120]
    ldr q21, [x0, #352]
    smlal2 v21.2D, v11.4S, v8.4S
    ldr x21, [x0, #2032]
    smaddl x20, w16, w13, x21
    smlal v22.2D, v11.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal2 v22.2D, v11.4S, v7.4S
    ldr x21, [x0, #2040]
    smaddl x6, w4, w13, x21
    smaddl x20, w4, w8, x20
    smlal v24.2D, v20.2S, v8.2S
    ldp w4, w10, [x3, #48]
    smaddl x17, w12, w15, x20
    smlal v22.2D, v12.2S, v7.2S
    smaddl x14, w12, w8, x6
    smlal2 v22.2D, v12.4S, v6.4S
    smlal v22.2D, v13.2S, v6.2S
    ldr x21, [x0, #2048]
    smaddl x11, w12, w13, x21
    smaddl x7, w4, w19, x17
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x9, w4, w15, x14
    smlal v21.2D, v12.2S, v8.2S
    ldp w6, w14, [x3, #104]
    smaddl x5, w4, w8, x11
    ldr q27, [x0, #368]
    smlal2 v27.2D, v31.4S, v8.4S
    ldr x21, [x0, #2056]
    smaddl x4, w4, w13, x21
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
    str x8, [x0, #2056]
    smaddl x7, w14, w4, x7
    str x5, [x0, #2040]
    smaddl x4, w14, w17, x10
    str x7, [x0, #2032]
    str x4, [x0, #2048]
    ldp w8, w16, [x3, #48]
    ldp w8, w13, [x3, #136]
    ldr q22, [x0, #384]
    smlal2 v22.2D, v12.4S, v8.4S
    ext v28.16B, v14.16B, v14.16B, #8
    ldp w4, w20, [x3, #64]
    ext v31.16B, v13.16B, v13.16B, #8
    ldr q21, [x0, #416]
    smlal2 v21.2D, v13.4S, v8.4S
    ldr x21, [x0, #2064]
    smaddl x12, w16, w13, x21
    smlal v22.2D, v13.2S, v8.2S
    smlal2 v22.2D, v13.4S, v7.4S
    ldr x21, [x0, #2072]
    smaddl x6, w4, w13, x21
    smaddl x19, w4, w8, x12
    ldr q27, [x0, #432]
    smlal2 v27.2D, v28.4S, v8.4S
    ldp w12, w15, [x3, #120]
    smaddl x14, w20, w8, x6
    ldp w4, w10, [x3, #80]
    smlal v21.2D, v14.2S, v8.2S
    smlal2 v21.2D, v14.4S, v7.4S
    ldr x21, [x0, #2080]
    smaddl x11, w20, w13, x21
    ldr q24, [x0, #400]
    smlal2 v24.2D, v31.4S, v8.4S
    smaddl x17, w20, w15, x19
    smlal v22.2D, v14.2S, v7.2S
    smaddl x7, w4, w12, x17
    smlal2 v22.2D, v14.4S, v6.4S
    smaddl x9, w4, w15, x14
    ldp w20, w14, [x3, #104]
    smlal v24.2D, v31.2S, v8.2S
    smaddl x5, w4, w8, x11
    smlal2 v24.2D, v28.4S, v7.4S
    ldr x21, [x0, #2088]
    smaddl x4, w4, w13, x21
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
    str x5, [x0, #2072]
    str x8, [x0, #2088]
    smaddl x4, w14, w17, x10
    str x7, [x0, #2064]
    str x4, [x0, #2080]
    ldp w8, w16, [x3, #80]
    ldp w10, w8, [x3, #136]
    ldr q22, [x0, #448]
    smlal2 v22.2D, v14.4S, v8.4S
    ext v31.16B, v16.16B, v16.16B, #8
    ldp w15, w13, [x3, #96]
    ext v21.16B, v15.16B, v15.16B, #8
    ldr q24, [x0, #464]
    smlal2 v24.2D, v21.4S, v8.4S
    ldr x21, [x0, #2096]
    smaddl x12, w16, w8, x21
    smlal v22.2D, v15.2S, v8.2S
    smlal2 v22.2D, v15.4S, v7.4S
    ldr x21, [x0, #2112]
    smaddl x11, w13, w8, x21
    smaddl x16, w15, w10, x12
    smlal v22.2D, v16.2S, v7.2S
    ldr x21, [x0, #2104]
    smaddl x12, w15, w8, x21
    ldp w20, w15, [x3, #120]
    smlal v24.2D, v21.2S, v8.2S
    ldr q21, [x0, #480]
    smlal2 v21.2D, v15.4S, v8.4S
    smaddl x17, w13, w10, x12
    ldp w12, w6, [x3, #112]
    smaddl x16, w13, w15, x16
    smlal2 v22.2D, v16.4S, v6.4S
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x14, w12, w20, x16
    smlal v22.2D, v17.2S, v6.2S
    ldr x21, [x0, #2120]
    smaddl x16, w12, w8, x21
    smlal v21.2D, v16.2S, v8.2S
    smlal2 v21.2D, v16.4S, v7.4S
    smaddl x13, w12, w15, x17
    smaddl x17, w12, w10, x11
    ldp w5, w11, [x3, #104]
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x8, w6, w10, x16
    ldr q27, [x0, #496]
    smlal2 v27.2D, v31.4S, v8.4S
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
    str x5, [x0, #2104]
    smaddl x16, w10, w20, x4
    smlal2 v27.2D, v28.4S, v7.4S
    smlal v27.2D, v28.2S, v7.2S
    smaddl x15, w10, w11, x9
    str x13, [x0, #2096]
    str q24, [x0, #464]
    str q27, [x0, #496]
    str x16, [x0, #2120]
    str q21, [x0, #480]
    str x15, [x0, #2112]
    ldp w8, w16, [x3, #112]
    ldp w6, w8, [x3, #136]
    ldr q22, [x0, #512]
    smlal2 v22.2D, v16.4S, v8.4S
    ldp w12, w15, [x3, #128]
    ext v21.16B, v17.16B, v17.16B, #8
    ldr x21, [x0, #2128]
    smaddl x16, w16, w8, x21
    smlal v22.2D, v17.2S, v8.2S
    smaddl x20, w12, w6, x16
    ldr q24, [x0, #528]
    smlal2 v24.2D, v21.4S, v8.4S
    ldp w17, w13, [x3, #120]
    smlal2 v22.2D, v17.4S, v7.4S
    ldr x21, [x0, #2136]
    smaddl x19, w12, w8, x21
    smaddl x12, w15, w13, x20
    smlal v24.2D, v21.2S, v8.2S
    smaddl x20, w15, w6, x19
    ldr q27, [x0, #544]
    smlal2 v27.2D, v17.4S, v8.4S
    str q22, [x0, #512]
    str x12, [x0, #2128]
    str q24, [x0, #528]
    ldr x21, [x0, #2144]
    smaddl x19, w15, w8, x21
    str x20, [x0, #2136]
    str q27, [x0, #544]
    str x19, [x0, #2144]
    add sp, sp, #144
    ret
.size .Lwk_raw_streams, .-.Lwk_raw_streams
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_fused_short9, %function
.Lwk_fused_short9:
slothy_zone40_begin:
                                                 // Instructions:    735
                                                 // Expected cycles: 183
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ---------------------------------------------------------------------------------- cycle (expected) ---------------------------------------------------------------------------------->
                                                 // 0                        25                       50                       75                       100                      125                      150                      175
                                                 // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|-------
        ldp q0, q1, [x1, #0]                     // *......................................................................................................................................................................................
        ldp q3, q4, [x2, #0]                     // *......................................................................................................................................................................................
        add x5, x0, #560                         // *......................................................................................................................................................................................
        ldp q5, q9, [x2, #32]                    // *......................................................................................................................................................................................
        ldp w4, w29, [x3, #16]                   // .*.....................................................................................................................................................................................
        ldp w10, w11, [x3, #24]                  // .*.....................................................................................................................................................................................
        ldp w12, w13, [x3, #40]                  // .*.....................................................................................................................................................................................
        ldp w6, w7, [x3, #32]                    // .*.....................................................................................................................................................................................
        ext v18.16B, v0.16B, v0.16B, #8          // ..*....................................................................................................................................................................................
        ldp q2, q6, [x1, #32]                    // ..*....................................................................................................................................................................................
        smull v25.2D, v1.2S, v4.2S               // ..*....................................................................................................................................................................................
        ext v19.16B, v1.16B, v1.16B, #8          // ..*....................................................................................................................................................................................
        smull2 v29.2D, v1.4S, v5.4S              // ...*...................................................................................................................................................................................
        ldp q7, q8, [x1, #64]                    // ...*...................................................................................................................................................................................
        smull2 v22.2D, v18.4S, v3.4S             // ...*...................................................................................................................................................................................
        smull x19, w4, w10                       // ...*...................................................................................................................................................................................
        ldp q12, q13, [x1, #96]                  // ....*..................................................................................................................................................................................
        smlal v25.2D, v19.2S, v5.2S              // ....*..................................................................................................................................................................................
        smull x26, w29, w13                      // ....*..................................................................................................................................................................................
        ldr q17, [x2, #128]                      // ....*..................................................................................................................................................................................
        ldr q14, [x1, #128]                      // .....*.................................................................................................................................................................................
        ext v20.16B, v2.16B, v2.16B, #8          // .....*.................................................................................................................................................................................
        ldp q10, q11, [x2, #64]                  // .....*.................................................................................................................................................................................
        smull v24.2D, v18.2S, v4.2S              // .....*.................................................................................................................................................................................
        smaddl x19, w29, w12, x19                // ......*................................................................................................................................................................................
        smull2 v31.2D, v2.4S, v5.4S              // ......*................................................................................................................................................................................
        smaddl x19, w6, w11, x19                 // ......*................................................................................................................................................................................
        ext v26.16B, v4.16B, v4.16B, #8          // ......*................................................................................................................................................................................
        ldp q15, q16, [x2, #96]                  // .......*...............................................................................................................................................................................
        smull2 v30.2D, v20.4S, v5.4S             // .......*...............................................................................................................................................................................
        ldp w1, w2, [x3, #0]                     // .......*...............................................................................................................................................................................
        smull x28, w7, w13                       // .......*...............................................................................................................................................................................
        ldp w8, w9, [x3, #8]                     // ........*..............................................................................................................................................................................
        smlal2 v25.2D, v20.4S, v4.4S             // ........*..............................................................................................................................................................................
        smaddl x26, w6, w12, x26                 // ........*..............................................................................................................................................................................
        sub v26.4S, v26.4S, v5.4S                // ........*..............................................................................................................................................................................
        smlal2 v24.2D, v19.4S, v3.4S             // .........*.............................................................................................................................................................................
        smaddl x26, w7, w11, x26                 // .........*.............................................................................................................................................................................
        sub v19.4S, v19.4S, v2.4S                // .........*.............................................................................................................................................................................
        add x24, x19, x28                        // .........*.............................................................................................................................................................................
        smlal2 v24.2D, v1.4S, v4.4S              // ..........*............................................................................................................................................................................
        smull x27, w6, w13                       // ..........*............................................................................................................................................................................
        smlal v22.2D, v18.2S, v3.2S              // ..........*............................................................................................................................................................................
        ext v18.16B, v1.16B, v2.16B, #8          // ..........*............................................................................................................................................................................
        smull x16, w1, w10                       // ...........*...........................................................................................................................................................................
        smlal v30.2D, v20.2S, v5.2S              // ...........*...........................................................................................................................................................................
        add v28.2D, v25.2D, v31.2D               // ...........*...........................................................................................................................................................................
        smull x14, w1, w8                        // ...........*...........................................................................................................................................................................
        smull v23.2D, v0.2S, v4.2S               // ............*..........................................................................................................................................................................
        sub v18.4S, v0.4S, v18.4S                // ............*..........................................................................................................................................................................
        smull x15, w1, w9                        // ............*..........................................................................................................................................................................
        sub w1, w1, w29                          // ............*..........................................................................................................................................................................
        ext v20.16B, v4.16B, v5.16B, #8          // .............*.........................................................................................................................................................................
        smlsl2 v28.2D, v19.4S, v26.4S            // .............*.........................................................................................................................................................................
        smaddl x16, w2, w9, x16                  // .............*.........................................................................................................................................................................
        add v25.2D, v22.2D, v25.2D               // .............*.........................................................................................................................................................................
        smlal v29.2D, v2.2S, v5.2S               // ..............*........................................................................................................................................................................
        smaddl x15, w2, w8, x15                  // ..............*........................................................................................................................................................................
        add v27.2D, v24.2D, v30.2D               // ..............*........................................................................................................................................................................
        smlal2 v29.2D, v2.4S, v4.4S              // ..............*........................................................................................................................................................................
        smull x17, w2, w10                       // ...............*.......................................................................................................................................................................
        sub w10, w10, w13                        // ...............*.......................................................................................................................................................................
        sub v20.4S, v3.4S, v20.4S                // ...............*.......................................................................................................................................................................
        smull v21.2D, v0.2S, v3.2S               // ...............*.......................................................................................................................................................................
        smaddl x16, w4, w8, x16                  // ................*......................................................................................................................................................................
        sub w2, w2, w6                           // ................*......................................................................................................................................................................
        sub w8, w8, w11                          // ................*......................................................................................................................................................................
        smlsl2 v27.2D, v18.4S, v26.4S            // ................*......................................................................................................................................................................
        smaddl x17, w4, w9, x17                  // .................*.....................................................................................................................................................................
        stp x14, x15, [x5, #0]                   // .................*..................................................................................................................................................................... // @slothy:writes=["raw5_0", "raw5_1"]
        sub w9, w9, w12                          // .................*.....................................................................................................................................................................
        smlsl2 v27.2D, v19.4S, v20.4S            // .................*.....................................................................................................................................................................
        smaddl x17, w29, w11, x17                // ..................*....................................................................................................................................................................
        ext v19.16B, v19.16B, v18.16B, #8        // ..................*....................................................................................................................................................................
        sub w4, w4, w7                           // ..................*....................................................................................................................................................................
        smlal2 v23.2D, v0.4S, v3.4S              // ..................*....................................................................................................................................................................
        smaddl x27, w7, w12, x27                 // ...................*...................................................................................................................................................................
        ldp w12, w13, [x3, #88]                  // ...................*...................................................................................................................................................................
        add x19, x15, x19                        // ...................*...................................................................................................................................................................
        add v24.2D, v21.2D, v24.2D               // ...................*...................................................................................................................................................................
        smsubl x24, w4, w10, x24                 // ....................*..................................................................................................................................................................
        smull2 v26.2D, v19.4S, v26.4S            // ....................*..................................................................................................................................................................
        stp q21, q22, [x0, #0]                   // ....................*.................................................................................................................................................................. // @slothy:writes=["raw0_0", "raw0_1"]
        add x20, x16, x26                        // ....................*..................................................................................................................................................................
        smlal v23.2D, v1.2S, v3.2S               // .....................*.................................................................................................................................................................
        smsubl x19, w1, w9, x19                  // .....................*.................................................................................................................................................................
        add x21, x17, x27                        // .....................*.................................................................................................................................................................
        add x17, x14, x17                        // .....................*.................................................................................................................................................................
        smlsl v24.2D, v18.2S, v20.2S             // ......................*................................................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ......................*................................................................................................................................................................
        smsubl x19, w2, w8, x19                  // ......................*................................................................................................................................................................
        ldp w6, w7, [x3, #80]                    // ......................*................................................................................................................................................................
        smsubl x21, w2, w10, x21                 // .......................*...............................................................................................................................................................
        smull v22.2D, v6.2S, v9.2S               // .......................*...............................................................................................................................................................
        smlsl v25.2D, v18.2S, v20.2S             // .......................*...............................................................................................................................................................
        sub v26.2D, v29.2D, v26.2D               // .......................*...............................................................................................................................................................
        smsubl x20, w1, w10, x20                 // ........................*..............................................................................................................................................................
        smlsl2 v25.2D, v18.4S, v20.4S            // ........................*..............................................................................................................................................................
        ldp w10, w11, [x3, #72]                  // ........................*..............................................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ........................*..............................................................................................................................................................
        smsubl x20, w4, w8, x20                  // .........................*.............................................................................................................................................................
        add v26.2D, v23.2D, v26.2D               // .........................*.............................................................................................................................................................
        smull v21.2D, v6.2S, v10.2S              // .........................*.............................................................................................................................................................
        smsubl x20, w2, w9, x20                  // .........................*.............................................................................................................................................................
        stp q23, q24, [x0, #32]                  // ..........................*............................................................................................................................................................ // @slothy:writes=["raw0_2", "raw0_3"]
        smsubl x21, w4, w9, x21                  // ..........................*............................................................................................................................................................
        smsubl x17, w1, w8, x17                  // ..........................*............................................................................................................................................................
        ldp w8, w9, [x3, #56]                    // ..........................*............................................................................................................................................................
        smlsl v26.2D, v19.2S, v20.2S             // ...........................*...........................................................................................................................................................
        ldp w1, w2, [x3, #48]                    // ...........................*...........................................................................................................................................................
        stp x19, x20, [x5, #32]                  // ...........................*........................................................................................................................................................... // @slothy:writes=["raw5_4", "raw5_5"]
        smull x19, w6, w13                       // ...........................*...........................................................................................................................................................
        smlsl2 v26.2D, v18.4S, v20.4S            // ............................*..........................................................................................................................................................
        ext v18.16B, v6.16B, v6.16B, #8          // ............................*..........................................................................................................................................................
        smull x20, w7, w13                       // ............................*..........................................................................................................................................................
        ext v20.16B, v8.16B, v8.16B, #8          // ............................*..........................................................................................................................................................
        smull2 v24.2D, v7.4S, v11.4S             // .............................*.........................................................................................................................................................
        ldp w4, w29, [x3, #64]                   // .............................*.........................................................................................................................................................
        add v27.2D, v27.2D, v22.2D               // .............................*.........................................................................................................................................................
        stp x16, x17, [x5, #16]                  // .............................*......................................................................................................................................................... // @slothy:writes=["raw5_2", "raw5_3"]
        smaddl x19, w7, w12, x19                 // ..............................*........................................................................................................................................................
        smull2 v23.2D, v18.4S, v9.4S             // ..............................*........................................................................................................................................................
        smull x16, w1, w9                        // ..............................*........................................................................................................................................................
        add v30.2D, v30.2D, v22.2D               // ..............................*........................................................................................................................................................
        smull v22.2D, v18.2S, v10.2S             // ...............................*.......................................................................................................................................................
        smull x15, w1, w8                        // ...............................*.......................................................................................................................................................
        stp q25, q26, [x0, #64]                  // ...............................*....................................................................................................................................................... // @slothy:writes=["raw0_4", "raw0_5"]
        ext v19.16B, v7.16B, v7.16B, #8          // ...............................*.......................................................................................................................................................
        smull2 v25.2D, v20.4S, v11.4S            // ................................*......................................................................................................................................................
        smaddl x16, w2, w8, x16                  // ................................*......................................................................................................................................................
        smlal v24.2D, v8.2S, v11.2S              // ................................*......................................................................................................................................................
        add x27, x27, x15                        // ................................*......................................................................................................................................................
        add x21, x21, x15                        // .................................*.....................................................................................................................................................
        smull x15, w2, w10                       // .................................*.....................................................................................................................................................
        smlal v23.2D, v18.2S, v9.2S              // .................................*.....................................................................................................................................................
        add x28, x28, x16                        // .................................*.....................................................................................................................................................
        add x24, x24, x16                        // ..................................*....................................................................................................................................................
        smull x16, w4, w10                       // ..................................*....................................................................................................................................................
        smlal2 v22.2D, v19.4S, v9.4S             // ..................................*....................................................................................................................................................
        ext v18.16B, v7.16B, v8.16B, #8          // ..................................*....................................................................................................................................................
        smaddl x15, w4, w9, x15                  // ...................................*...................................................................................................................................................
        stp x21, x24, [x5, #144]                 // ...................................*................................................................................................................................................... // @slothy:writes=["raw5_18", "raw5_19"]
        smlal2 v22.2D, v7.4S, v10.4S             // ...................................*...................................................................................................................................................
        smlal2 v24.2D, v8.4S, v10.4S             // ...................................*...................................................................................................................................................
        smaddl x16, w29, w12, x16                // ....................................*..................................................................................................................................................
        sub v18.4S, v6.4S, v18.4S                // ....................................*..................................................................................................................................................
        smaddl x16, w6, w11, x16                 // ....................................*..................................................................................................................................................
        smlal2 v21.2D, v6.4S, v9.4S              // ....................................*..................................................................................................................................................
        add v31.2D, v31.2D, v23.2D               // .....................................*.................................................................................................................................................
        smaddl x15, w29, w11, x15                // .....................................*.................................................................................................................................................
        add v28.2D, v28.2D, v23.2D               // .....................................*.................................................................................................................................................
        smull v23.2D, v7.2S, v10.2S              // .....................................*.................................................................................................................................................
        add v30.2D, v30.2D, v22.2D               // ......................................*................................................................................................................................................
        add x28, x28, x16                        // ......................................*................................................................................................................................................
        smull x14, w1, w10                       // ......................................*................................................................................................................................................
        smlal v21.2D, v7.2S, v9.2S               // ......................................*................................................................................................................................................
        add x16, x16, x20                        // .......................................*...............................................................................................................................................
        smull x17, w29, w13                      // .......................................*...............................................................................................................................................
        smlal v25.2D, v20.2S, v11.2S             // .......................................*...............................................................................................................................................
        add x27, x27, x15                        // .......................................*...............................................................................................................................................
        smaddl x14, w2, w9, x14                  // ........................................*..............................................................................................................................................
        smlal v23.2D, v19.2S, v11.2S             // ........................................*..............................................................................................................................................
        sub w9, w9, w12                          // ........................................*..............................................................................................................................................
        add x15, x15, x19                        // ........................................*..............................................................................................................................................
        smaddl x14, w4, w8, x14                  // .........................................*.............................................................................................................................................
        smlal2 v23.2D, v20.4S, v10.4S            // .........................................*.............................................................................................................................................
        ext v20.16B, v10.16B, v11.16B, #8        // .........................................*.............................................................................................................................................
        smaddl x17, w6, w12, x17                 // .........................................*.............................................................................................................................................
        add v29.2D, v29.2D, v21.2D               // ..........................................*............................................................................................................................................
        sub w8, w8, w11                          // ..........................................*............................................................................................................................................
        sub w10, w10, w13                        // ..........................................*............................................................................................................................................
        sub w1, w1, w29                          // ..........................................*............................................................................................................................................
        smaddl x17, w7, w11, x17                 // ...........................................*...........................................................................................................................................
        sub v20.4S, v9.4S, v20.4S                // ...........................................*...........................................................................................................................................
        add v22.2D, v22.2D, v25.2D               // ...........................................*...........................................................................................................................................
        add x26, x26, x14                        // ...........................................*...........................................................................................................................................
        smsubl x27, w1, w8, x27                  // ............................................*..........................................................................................................................................
        sub v19.4S, v19.4S, v8.4S                // ............................................*..........................................................................................................................................
        add v21.2D, v21.2D, v24.2D               // ............................................*..........................................................................................................................................
        sub w2, w2, w6                           // ............................................*..........................................................................................................................................
        add x14, x14, x17                        // .............................................*.........................................................................................................................................
        smlsl v30.2D, v18.2S, v20.2S             // .............................................*.........................................................................................................................................
        smsubl x28, w1, w9, x28                  // .............................................*.........................................................................................................................................
        smlsl2 v22.2D, v19.4S, v20.4S            // .............................................*.........................................................................................................................................
        ext v19.16B, v19.16B, v18.16B, #8        // ..............................................*........................................................................................................................................
        smlsl2 v21.2D, v18.4S, v20.4S            // ..............................................*........................................................................................................................................
        add v31.2D, v31.2D, v23.2D               // ..............................................*........................................................................................................................................
        smsubl x14, w2, w9, x14                  // ..............................................*........................................................................................................................................
        sub w4, w4, w7                           // ...............................................*.......................................................................................................................................
        smlsl v21.2D, v19.2S, v20.2S             // ...............................................*.......................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ...............................................*.......................................................................................................................................
        ldp w6, w7, [x3, #128]                   // ...............................................*.......................................................................................................................................
        smsubl x15, w4, w9, x15                  // ................................................*......................................................................................................................................
        smsubl x15, w2, w10, x15                 // ................................................*......................................................................................................................................
        stp q29, q30, [x0, #320]                 // ................................................*...................................................................................................................................... // @slothy:writes=["raw0_20", "raw0_21"]
        stp x26, x27, [x5, #160]                 // ................................................*...................................................................................................................................... // @slothy:writes=["raw5_20", "raw5_21"]
        smull2 v26.2D, v8.4S, v11.4S             // .................................................*.....................................................................................................................................
        smlsl v31.2D, v18.2S, v20.2S             // .................................................*.....................................................................................................................................
        ldp w12, w13, [x3, #136]                 // .................................................*.....................................................................................................................................
        stp q27, q28, [x0, #288]                 // .................................................*..................................................................................................................................... // @slothy:writes=["raw0_18", "raw0_19"]
        smsubl x14, w4, w8, x14                  // ..................................................*....................................................................................................................................
        smsubl x14, w1, w10, x14                 // ..................................................*....................................................................................................................................
        smlsl2 v31.2D, v18.4S, v20.4S            // ..................................................*....................................................................................................................................
        ext v20.16B, v10.16B, v10.16B, #8        // ..................................................*....................................................................................................................................
        smlal v24.2D, v12.2S, v16.2S             // ...................................................*...................................................................................................................................
        smsubl x28, w2, w8, x28                  // ...................................................*...................................................................................................................................
        ldp x1, x2, [x5, #32]                    // ...................................................*................................................................................................................................... // @slothy:reads=["raw5_4", "raw5_5"]
        sub v20.4S, v20.4S, v11.4S               // ...................................................*...................................................................................................................................
        smsubl x16, w4, w10, x16                 // ....................................................*..................................................................................................................................
        smlal2 v24.2D, v12.4S, v15.4S            // ....................................................*..................................................................................................................................
        ldp w4, w29, [x3, #112]                  // ....................................................*..................................................................................................................................
        smlal v24.2D, v13.2S, v15.2S             // ....................................................*..................................................................................................................................
        stp x28, x14, [x5, #176]                 // .....................................................*................................................................................................................................. // @slothy:writes=["raw5_22", "raw5_23"]
        ldp w10, w11, [x3, #120]                 // .....................................................*.................................................................................................................................
        add v23.2D, v23.2D, v26.2D               // .....................................................*.................................................................................................................................
        smlsl2 v21.2D, v19.4S, v20.4S            // .....................................................*.................................................................................................................................
        ldp w8, w9, [x3, #104]                   // ......................................................*................................................................................................................................
        smlsl2 v22.2D, v18.4S, v20.4S            // ......................................................*................................................................................................................................
        ext v20.16B, v20.16B, v20.16B, #8        // ......................................................*................................................................................................................................
        add x28, x28, x1                         // ......................................................*................................................................................................................................
        add x14, x14, x2                         // .......................................................*...............................................................................................................................
        smlal v22.2D, v12.2S, v15.2S             // .......................................................*...............................................................................................................................
        ldp x1, x2, [x5, #16]                    // .......................................................*............................................................................................................................... // @slothy:reads=["raw5_2", "raw5_3"]
        stp x28, x14, [x5, #80]                  // .......................................................*............................................................................................................................... // @slothy:writes=["raw5_10", "raw5_11"]
        smlsl v23.2D, v19.2S, v20.2S             // ........................................................*..............................................................................................................................
        ldp q18, q19, [x0, #32]                  // ........................................................*.............................................................................................................................. // @slothy:reads=["raw0_2", "raw0_3"]
        smull x28, w6, w13                       // ........................................................*..............................................................................................................................
        ext v20.16B, v14.16B, v14.16B, #8        // ........................................................*..............................................................................................................................
        stp q31, q21, [x0, #352]                 // .........................................................*............................................................................................................................. // @slothy:writes=["raw0_22", "raw0_23"]
        smlal v26.2D, v12.2S, v17.2S             // .........................................................*.............................................................................................................................
        smull x14, w7, w13                       // .........................................................*.............................................................................................................................
        smlal2 v26.2D, v12.4S, v16.4S            // .........................................................*.............................................................................................................................
        smaddl x28, w7, w12, x28                 // ..........................................................*............................................................................................................................
        add x26, x26, x1                         // ..........................................................*............................................................................................................................
        str x14, [x5, #272]                      // ..........................................................*............................................................................................................................ // @slothy:writes=["raw5_34"]
        add x27, x27, x2                         // ..........................................................*............................................................................................................................
        ldp x1, x2, [x5, #0]                     // ...........................................................*........................................................................................................................... // @slothy:reads=["raw5_0", "raw5_1"]
        add v29.2D, v29.2D, v18.2D               // ...........................................................*...........................................................................................................................
        stp x26, x27, [x5, #64]                  // ...........................................................*........................................................................................................................... // @slothy:writes=["raw5_8", "raw5_9"]
        add v30.2D, v30.2D, v19.2D               // ...........................................................*...........................................................................................................................
        ldp q18, q19, [x0, #0]                   // ............................................................*.......................................................................................................................... // @slothy:reads=["raw0_0", "raw0_1"]
        smlal v26.2D, v13.2S, v16.2S             // ............................................................*..........................................................................................................................
        smull x27, w29, w13                      // ............................................................*..........................................................................................................................
        smlal2 v26.2D, v13.4S, v15.4S            // ............................................................*..........................................................................................................................
        add x24, x24, x2                         // .............................................................*.........................................................................................................................
        add x21, x21, x1                         // .............................................................*.........................................................................................................................
        smull x26, w4, w13                       // .............................................................*.........................................................................................................................
        stp q29, q30, [x0, #128]                 // .............................................................*......................................................................................................................... // @slothy:writes=["raw0_8", "raw0_9"]
        smlal v26.2D, v14.2S, v15.2S             // ..............................................................*........................................................................................................................
        ldp w1, w2, [x3, #96]                    // ..............................................................*........................................................................................................................
        smaddl x27, w6, w12, x27                 // ..............................................................*........................................................................................................................
        stp x21, x24, [x5, #48]                  // ..............................................................*........................................................................................................................ // @slothy:writes=["raw5_6", "raw5_7"]
        smull2 v30.2D, v13.4S, v17.4S            // ...............................................................*.......................................................................................................................
        sub v0.4S, v0.4S, v6.4S                  // ...............................................................*.......................................................................................................................
        add v28.2D, v28.2D, v19.2D               // ...............................................................*.......................................................................................................................
        ext v19.16B, v13.16B, v13.16B, #8        // ...............................................................*.......................................................................................................................
        smaddl x26, w29, w12, x26                // ................................................................*......................................................................................................................
        add v27.2D, v27.2D, v18.2D               // ................................................................*......................................................................................................................
        ext v18.16B, v12.16B, v12.16B, #8        // ................................................................*......................................................................................................................
        smaddl x27, w7, w11, x27                 // ................................................................*......................................................................................................................
        smull2 v29.2D, v19.4S, v17.4S            // .................................................................*.....................................................................................................................
        smaddl x26, w6, w11, x26                 // .................................................................*.....................................................................................................................
        stp q27, q28, [x0, #96]                  // .................................................................*..................................................................................................................... // @slothy:writes=["raw0_6", "raw0_7"]
        smlal2 v25.2D, v18.4S, v16.4S            // .................................................................*.....................................................................................................................
        smaddl x26, w7, w10, x26                 // ..................................................................*....................................................................................................................
        stp x27, x28, [x5, #256]                 // ..................................................................*.................................................................................................................... // @slothy:writes=["raw5_32", "raw5_33"]
        smlal2 v23.2D, v18.4S, v15.4S            // ..................................................................*....................................................................................................................
        smull x24, w2, w13                       // ..................................................................*....................................................................................................................
        sub v1.4S, v1.4S, v7.4S                  // ...................................................................*...................................................................................................................
        smull2 v27.2D, v18.4S, v17.4S            // ...................................................................*...................................................................................................................
        smaddl x20, w1, w12, x20                 // ...................................................................*...................................................................................................................
        sub v2.4S, v2.4S, v8.4S                  // ...................................................................*...................................................................................................................
        smlal v29.2D, v19.2S, v17.2S             // ....................................................................*..................................................................................................................
        smaddl x24, w4, w12, x24                 // ....................................................................*..................................................................................................................
        sub v3.4S, v3.4S, v9.4S                  // ....................................................................*..................................................................................................................
        smlal v25.2D, v18.2S, v16.2S             // ....................................................................*..................................................................................................................
        smull x21, w1, w13                       // .....................................................................*.................................................................................................................
        sub v4.4S, v4.4S, v10.4S                 // .....................................................................*.................................................................................................................
        smlal2 v25.2D, v19.4S, v15.4S            // .....................................................................*.................................................................................................................
        smaddl x16, w1, w9, x16                  // .....................................................................*.................................................................................................................
        sub v5.4S, v5.4S, v11.4S                 // ......................................................................*................................................................................................................
        smlal v27.2D, v18.2S, v17.2S             // ......................................................................*................................................................................................................
        smaddl x16, w2, w8, x16                  // ......................................................................*................................................................................................................
        smlal2 v27.2D, v19.4S, v16.4S            // ......................................................................*................................................................................................................
        smaddl x15, w1, w8, x15                  // .......................................................................*...............................................................................................................
        smaddl x20, w2, w11, x20                 // .......................................................................*...............................................................................................................
        smlal v27.2D, v19.2S, v16.2S             // .......................................................................*...............................................................................................................
        smlal v23.2D, v18.2S, v15.2S             // .......................................................................*...............................................................................................................
        smaddl x17, w1, w10, x17                 // ........................................................................*..............................................................................................................
        smlal v25.2D, v19.2S, v15.2S             // ........................................................................*..............................................................................................................
        smaddl x17, w2, w9, x17                  // ........................................................................*..............................................................................................................
        ldp q18, q19, [x0, #96]                  // ........................................................................*.............................................................................................................. // @slothy:reads=["raw0_6", "raw0_7"]
        smull2 v28.2D, v12.4S, v17.4S            // .........................................................................*.............................................................................................................
        smaddl x19, w1, w11, x19                 // .........................................................................*.............................................................................................................
        sub v12.4S, v6.4S, v12.4S                // .........................................................................*.............................................................................................................
        smlal2 v29.2D, v20.4S, v16.4S            // .........................................................................*.............................................................................................................
        smaddl x19, w2, w10, x19                 // ..........................................................................*............................................................................................................
        smaddl x21, w2, w12, x21                 // ..........................................................................*............................................................................................................
        smlal v29.2D, v20.2S, v16.2S             // ..........................................................................*............................................................................................................
        ldp x1, x2, [x5, #64]                    // ..........................................................................*............................................................................................................ // @slothy:reads=["raw5_8", "raw5_9"]
        smlal v30.2D, v14.2S, v17.2S             // ...........................................................................*...........................................................................................................
        smaddl x19, w4, w9, x19                  // ...........................................................................*...........................................................................................................
        add v19.2D, v19.2D, v23.2D               // ...........................................................................*...........................................................................................................
        smaddl x17, w4, w8, x17                  // ...........................................................................*...........................................................................................................
        add v18.2D, v18.2D, v22.2D               // ............................................................................*..........................................................................................................
        smlal v28.2D, v13.2S, v17.2S             // ............................................................................*..........................................................................................................
        smaddl x19, w29, w8, x19                 // ............................................................................*..........................................................................................................
        stp q18, q19, [x0, #192]                 // ............................................................................*.......................................................................................................... // @slothy:writes=["raw0_12", "raw0_13"]
        add x1, x1, x17                          // .............................................................................*.........................................................................................................
        ldp q18, q19, [x0, #128]                 // .............................................................................*......................................................................................................... // @slothy:reads=["raw0_8", "raw0_9"]
        smaddl x21, w4, w11, x21                 // .............................................................................*.........................................................................................................
        smlal2 v28.2D, v13.4S, v16.4S            // .............................................................................*.........................................................................................................
        sub v13.4S, v7.4S, v13.4S                // ..............................................................................*........................................................................................................
        smaddl x21, w29, w10, x21                // ..............................................................................*........................................................................................................
        add x2, x2, x19                          // ..............................................................................*........................................................................................................
        smaddl x20, w4, w10, x20                 // ..............................................................................*........................................................................................................
        smlal v28.2D, v14.2S, v16.2S             // ...............................................................................*.......................................................................................................
        stp x1, x2, [x5, #112]                   // ...............................................................................*....................................................................................................... // @slothy:writes=["raw5_14", "raw5_15"]
        smaddl x24, w29, w11, x24                // ...............................................................................*.......................................................................................................
        ldp x1, x2, [x5, #48]                    // ...............................................................................*....................................................................................................... // @slothy:reads=["raw5_6", "raw5_7"]
        add v18.2D, v18.2D, v24.2D               // ................................................................................*......................................................................................................
        add v19.2D, v19.2D, v25.2D               // ................................................................................*......................................................................................................
        add x17, x17, x27                        // ................................................................................*......................................................................................................
        add x19, x19, x28                        // ................................................................................*......................................................................................................
        ldp w27, w28, [x3, #72]                  // .................................................................................*.....................................................................................................
        smaddl x24, w6, w10, x24                 // .................................................................................*.....................................................................................................
        smlal2 v28.2D, v14.4S, v15.4S            // .................................................................................*.....................................................................................................
        stp q18, q19, [x0, #224]                 // .................................................................................*..................................................................................................... // @slothy:writes=["raw0_14", "raw0_15"]
        ldp q18, q19, [x0, #64]                  // ..................................................................................*.................................................................................................... // @slothy:reads=["raw0_4", "raw0_5"]
        smaddl x24, w7, w9, x24                  // ..................................................................................*....................................................................................................
        smaddl x21, w6, w9, x21                  // ..................................................................................*....................................................................................................
        add v23.2D, v23.2D, v29.2D               // ..................................................................................*....................................................................................................
        smlal2 v30.2D, v14.4S, v16.4S            // ...................................................................................*...................................................................................................
        add x2, x2, x16                          // ...................................................................................*...................................................................................................
        smaddl x21, w7, w8, x21                  // ...................................................................................*...................................................................................................
        add x1, x1, x15                          // ...................................................................................*...................................................................................................
        stp x24, x26, [x5, #240]                 // ....................................................................................*.................................................................................................. // @slothy:writes=["raw5_30", "raw5_31"]
        stp x1, x2, [x5, #96]                    // ....................................................................................*.................................................................................................. // @slothy:writes=["raw5_12", "raw5_13"]
        ldp x1, x2, [x5, #144]                   // ....................................................................................*.................................................................................................. // @slothy:reads=["raw5_18", "raw5_19"]
        sub w10, w27, w10                        // ....................................................................................*..................................................................................................
        sub v16.4S, v10.4S, v16.4S               // .....................................................................................*.................................................................................................
        sub w11, w28, w11                        // .....................................................................................*.................................................................................................
        add v31.2D, v31.2D, v18.2D               // .....................................................................................*.................................................................................................
        add v21.2D, v21.2D, v19.2D               // .....................................................................................*.................................................................................................
        add x16, x16, x26                        // ......................................................................................*................................................................................................
        ldp q18, q19, [x0, #288]                 // ......................................................................................*................................................................................................ // @slothy:reads=["raw0_18", "raw0_19"]
        add x15, x15, x24                        // ......................................................................................*................................................................................................
        stp q31, q21, [x0, #160]                 // ......................................................................................*................................................................................................ // @slothy:writes=["raw0_10", "raw0_11"]
        add x1, x1, x15                          // .......................................................................................*...............................................................................................
        add x2, x2, x16                          // .......................................................................................*...............................................................................................
        ldp w27, w28, [x3, #64]                  // .......................................................................................*...............................................................................................
        smull2 v31.2D, v20.4S, v17.4S            // .......................................................................................*...............................................................................................
        add v22.2D, v22.2D, v28.2D               // ........................................................................................*..............................................................................................
        smlal2 v27.2D, v20.4S, v15.4S            // ........................................................................................*..............................................................................................
        stp x1, x2, [x5, #144]                   // ........................................................................................*.............................................................................................. // @slothy:writes=["raw5_18", "raw5_19"]
        ldp x1, x2, [x5, #80]                    // ........................................................................................*.............................................................................................. // @slothy:reads=["raw5_10", "raw5_11"]
        smaddl x20, w29, w9, x20                 // .........................................................................................*.............................................................................................
        smlal v27.2D, v20.2S, v15.2S             // .........................................................................................*.............................................................................................
        smaddl x20, w6, w8, x20                  // .........................................................................................*.............................................................................................
        add v19.2D, v19.2D, v23.2D               // .........................................................................................*.............................................................................................
        add v18.2D, v18.2D, v22.2D               // ..........................................................................................*............................................................................................
        sub w29, w28, w29                        // ..........................................................................................*............................................................................................
        sub w4, w27, w4                          // ..........................................................................................*............................................................................................
        smlal v31.2D, v20.2S, v17.2S             // ..........................................................................................*............................................................................................
        ldp w27, w28, [x3, #80]                  // ...........................................................................................*...........................................................................................
        add x1, x1, x20                          // ...........................................................................................*...........................................................................................
        stp q18, q19, [x0, #288]                 // ...........................................................................................*........................................................................................... // @slothy:writes=["raw0_18", "raw0_19"]
        ldp q18, q19, [x0, #320]                 // ...........................................................................................*........................................................................................... // @slothy:reads=["raw0_20", "raw0_21"]
        add x2, x2, x21                          // ............................................................................................*..........................................................................................
        smull2 v21.2D, v14.4S, v17.4S            // ............................................................................................*..........................................................................................
        sub v17.4S, v11.4S, v17.4S               // ............................................................................................*..........................................................................................
        stp x1, x2, [x5, #128]                   // ............................................................................................*.......................................................................................... // @slothy:writes=["raw5_16", "raw5_17"]
        add v24.2D, v24.2D, v30.2D               // .............................................................................................*.........................................................................................
        ldp x1, x2, [x5, #160]                   // .............................................................................................*......................................................................................... // @slothy:reads=["raw5_20", "raw5_21"]
        add x20, x20, x14                        // .............................................................................................*.........................................................................................
        sub w7, w28, w7                          // .............................................................................................*.........................................................................................
        sub w6, w27, w6                          // ..............................................................................................*........................................................................................
        ldp w27, w28, [x3, #88]                  // ..............................................................................................*........................................................................................
        stp q28, q29, [x0, #480]                 // ..............................................................................................*........................................................................................ // @slothy:writes=["raw0_30", "raw0_31"]
        sub v15.4S, v9.4S, v15.4S                // ..............................................................................................*........................................................................................
        smlsl2 v22.2D, v12.4S, v17.4S            // ...............................................................................................*.......................................................................................
        add v25.2D, v25.2D, v31.2D               // ...............................................................................................*.......................................................................................
        stp q30, q31, [x0, #512]                 // ...............................................................................................*....................................................................................... // @slothy:writes=["raw0_32", "raw0_33"]
        smlsl v22.2D, v13.2S, v17.2S             // ...............................................................................................*.......................................................................................
        str q21, [x0, #544]                      // ................................................................................................*...................................................................................... // @slothy:writes=["raw0_34"]
        add x2, x2, x19                          // ................................................................................................*......................................................................................
        sub v14.4S, v8.4S, v14.4S                // ................................................................................................*......................................................................................
        add x1, x1, x17                          // ................................................................................................*......................................................................................
        add v18.2D, v18.2D, v24.2D               // .................................................................................................*.....................................................................................
        sub w13, w28, w13                        // .................................................................................................*.....................................................................................
        stp x1, x2, [x5, #160]                   // .................................................................................................*..................................................................................... // @slothy:writes=["raw5_20", "raw5_21"]
        str x21, [x5, #232]                      // .................................................................................................*..................................................................................... // @slothy:writes=["raw5_29"]
        sub w12, w27, w12                        // ..................................................................................................*....................................................................................
        smsubl x16, w4, w13, x16                 // ..................................................................................................*....................................................................................
        ldp x1, x2, [x5, #176]                   // ..................................................................................................*.................................................................................... // @slothy:reads=["raw5_22", "raw5_23"]
        ext v20.16B, v14.16B, v14.16B, #8        // ..................................................................................................*....................................................................................
        add v19.2D, v19.2D, v25.2D               // ...................................................................................................*...................................................................................
        smlsl2 v22.2D, v13.4S, v16.4S            // ...................................................................................................*...................................................................................
        add v7.4S, v1.4S, v13.4S                 // ...................................................................................................*...................................................................................
        ldp w27, w28, [x3, #48]                  // ...................................................................................................*...................................................................................
        smsubl x17, w29, w13, x17                // ....................................................................................................*..................................................................................
        smsubl x16, w29, w12, x16                // ....................................................................................................*..................................................................................
        add v6.4S, v0.4S, v12.4S                 // ....................................................................................................*..................................................................................
        add x1, x1, x20                          // ....................................................................................................*..................................................................................
        stp q18, q19, [x0, #320]                 // .....................................................................................................*................................................................................. // @slothy:writes=["raw0_20", "raw0_21"]
        ldp q18, q19, [x0, #160]                 // .....................................................................................................*................................................................................. // @slothy:reads=["raw0_10", "raw0_11"]
        smsubl x16, w6, w11, x16                 // .....................................................................................................*.................................................................................
        smlsl2 v24.2D, v13.4S, v17.4S            // .....................................................................................................*.................................................................................
        str q27, [x0, #464]                      // ......................................................................................................*................................................................................ // @slothy:writes=["raw0_29"]
        smsubl x17, w6, w12, x17                 // ......................................................................................................*................................................................................
        smlsl v22.2D, v14.2S, v16.2S             // ......................................................................................................*................................................................................
        add x2, x2, x21                          // ......................................................................................................*................................................................................
        add v11.4S, v5.4S, v17.4S                // .......................................................................................................*...............................................................................
        smlsl v24.2D, v14.2S, v17.2S             // .......................................................................................................*...............................................................................
        smsubl x17, w7, w11, x17                 // .......................................................................................................*...............................................................................
        stp x1, x2, [x5, #176]                   // .......................................................................................................*............................................................................... // @slothy:writes=["raw5_22", "raw5_23"]
        ldp w1, w2, [x3, #96]                    // ........................................................................................................*..............................................................................
        add v8.4S, v2.4S, v14.4S                 // ........................................................................................................*..............................................................................
        ldp x21, x24, [x5, #144]                 // ........................................................................................................*.............................................................................. // @slothy:reads=["raw5_18", "raw5_19"]
        smlsl2 v22.2D, v14.4S, v15.4S            // ........................................................................................................*..............................................................................
        smsubl x19, w6, w13, x19                 // .........................................................................................................*.............................................................................
        smlsl2 v25.2D, v20.4S, v17.4S            // .........................................................................................................*.............................................................................
        add v19.2D, v19.2D, v27.2D               // .........................................................................................................*.............................................................................
        ldp q29, q30, [x0, #320]                 // .........................................................................................................*............................................................................. // @slothy:reads=["raw0_20", "raw0_21"]
        smsubl x16, w7, w10, x16                 // ..........................................................................................................*............................................................................
        add v18.2D, v18.2D, v26.2D               // ..........................................................................................................*............................................................................
        smlsl v25.2D, v20.2S, v17.2S             // ..........................................................................................................*............................................................................
        smsubl x20, w7, w13, x20                 // ..........................................................................................................*............................................................................
        sub w1, w27, w1                          // ...........................................................................................................*...........................................................................
        sub w2, w28, w2                          // ...........................................................................................................*...........................................................................
        ldp w27, w28, [x3, #56]                  // ...........................................................................................................*...........................................................................
        smsubl x19, w7, w12, x19                 // ...........................................................................................................*...........................................................................
        add v26.2D, v26.2D, v21.2D               // ............................................................................................................*..........................................................................
        stp x16, x17, [x5, #200]                 // ............................................................................................................*.......................................................................... // @slothy:writes=["raw5_25", "raw5_26"]
        smlsl2 v24.2D, v14.4S, v16.4S            // ............................................................................................................*..........................................................................
        smsubl x15, w2, w13, x15                 // ............................................................................................................*..........................................................................
        stp q18, q19, [x0, #256]                 // .............................................................................................................*......................................................................... // @slothy:writes=["raw0_16", "raw0_17"]
        ldp q18, q19, [x0, #352]                 // .............................................................................................................*......................................................................... // @slothy:reads=["raw0_22", "raw0_23"]
        add v10.4S, v4.4S, v16.4S                // .............................................................................................................*.........................................................................
        smsubl x15, w4, w12, x15                 // .............................................................................................................*.........................................................................
        stp x19, x20, [x5, #216]                 // ..............................................................................................................*........................................................................ // @slothy:writes=["raw5_27", "raw5_28"]
        smlsl v29.2D, v12.2S, v16.2S             // ..............................................................................................................*........................................................................
        add v9.4S, v3.4S, v15.4S                 // ..............................................................................................................*........................................................................
        smsubl x15, w29, w11, x15                // ..............................................................................................................*........................................................................
        sub w8, w27, w8                          // ...............................................................................................................*.......................................................................
        sub w9, w28, w9                          // ...............................................................................................................*.......................................................................
        ldp x28, x14, [x5, #176]                 // ...............................................................................................................*....................................................................... // @slothy:reads=["raw5_22", "raw5_23"]
        smsubl x15, w6, w10, x15                 // ...............................................................................................................*.......................................................................
        ldp x26, x27, [x5, #160]                 // ................................................................................................................*...................................................................... // @slothy:reads=["raw5_20", "raw5_21"]
        smlsl2 v29.2D, v12.4S, v15.4S            // ................................................................................................................*......................................................................
        smsubl x24, w1, w9, x24                  // ................................................................................................................*......................................................................
        add v19.2D, v19.2D, v27.2D               // ................................................................................................................*......................................................................
        ldp q27, q28, [x0, #288]                 // .................................................................................................................*..................................................................... // @slothy:reads=["raw0_18", "raw0_19"]
        smlsl v29.2D, v13.2S, v15.2S             // .................................................................................................................*.....................................................................
        add v18.2D, v18.2D, v26.2D               // .................................................................................................................*.....................................................................
        smsubl x21, w1, w8, x21                  // .................................................................................................................*.....................................................................
        ldp w17, w19, [x3, #136]                 // ..................................................................................................................*....................................................................
        smlsl2 v26.2D, v14.4S, v17.4S            // ..................................................................................................................*....................................................................
        smsubl x24, w2, w8, x24                  // ..................................................................................................................*....................................................................
        smlsl2 v29.2D, v7.4S, v11.4S             // ..................................................................................................................*....................................................................
        stp q18, q19, [x0, #352]                 // ...................................................................................................................*................................................................... // @slothy:writes=["raw0_22", "raw0_23"]
        ext v19.16B, v13.16B, v13.16B, #8        // ...................................................................................................................*...................................................................
        smsubl x14, w1, w13, x14                 // ...................................................................................................................*...................................................................
        smlsl v29.2D, v8.2S, v11.2S              // ...................................................................................................................*...................................................................
        ext v18.16B, v12.16B, v12.16B, #8        // ....................................................................................................................*..................................................................
        smsubl x14, w2, w12, x14                 // ....................................................................................................................*..................................................................
        smlsl v27.2D, v12.2S, v15.2S             // ....................................................................................................................*..................................................................
        smlsl2 v23.2D, v19.4S, v17.4S            // ....................................................................................................................*..................................................................
        smsubl x28, w1, w12, x28                 // .....................................................................................................................*.................................................................
        ldp w12, w13, [x3, #40]                  // .....................................................................................................................*.................................................................
        stp q25, q26, [x0, #432]                 // .....................................................................................................................*................................................................. // @slothy:writes=["raw0_27", "raw0_28"]
        smlsl v23.2D, v19.2S, v17.2S             // .....................................................................................................................*.................................................................
        smsubl x27, w1, w11, x27                 // ......................................................................................................................*................................................................
        ldp q25, q26, [x0, #256]                 // ......................................................................................................................*................................................................ // @slothy:reads=["raw0_16", "raw0_17"]
        ldp q31, q21, [x0, #352]                 // ......................................................................................................................*................................................................ // @slothy:reads=["raw0_22", "raw0_23"]
        smsubl x26, w1, w10, x26                 // ......................................................................................................................*................................................................
        smlsl2 v30.2D, v18.4S, v16.4S            // .......................................................................................................................*...............................................................
        smsubl x27, w2, w10, x27                 // .......................................................................................................................*...............................................................
        sub w12, w12, w17                        // .......................................................................................................................*...............................................................
        smlsl v30.2D, v18.2S, v16.2S             // .......................................................................................................................*...............................................................
        sub w13, w13, w19                        // ........................................................................................................................*..............................................................
        smsubl x28, w2, w11, x28                 // ........................................................................................................................*..............................................................
        smlsl2 v30.2D, v19.4S, v15.4S            // ........................................................................................................................*..............................................................
        ldp w17, w19, [x3, #96]                  // ........................................................................................................................*..............................................................
        smsubl x28, w4, w10, x28                 // .........................................................................................................................*.............................................................
        smlsl v30.2D, v19.2S, v15.2S             // .........................................................................................................................*.............................................................
        smsubl x14, w4, w11, x14                 // .........................................................................................................................*.............................................................
        smsubl x26, w2, w9, x26                  // .........................................................................................................................*.............................................................
        ldp w1, w2, [x3, #0]                     // ..........................................................................................................................*............................................................
        smlsl2 v21.2D, v18.4S, v17.4S            // ..........................................................................................................................*............................................................
        smlsl v31.2D, v12.2S, v17.2S             // ..........................................................................................................................*............................................................
        smsubl x28, w29, w9, x28                 // ..........................................................................................................................*............................................................
        smlsl v21.2D, v18.2S, v17.2S             // ...........................................................................................................................*...........................................................
        smsubl x27, w4, w9, x27                  // ...........................................................................................................................*...........................................................
        smsubl x27, w29, w8, x27                 // ...........................................................................................................................*...........................................................
        smlsl2 v31.2D, v12.4S, v16.4S            // ...........................................................................................................................*...........................................................
        sub w2, w2, w19                          // ............................................................................................................................*..........................................................
        sub w1, w1, w17                          // ............................................................................................................................*..........................................................
        smlsl v31.2D, v13.2S, v16.2S             // ............................................................................................................................*..........................................................
        ldp w17, w19, [x3, #112]                 // ............................................................................................................................*..........................................................
        smlsl2 v23.2D, v20.4S, v16.4S            // .............................................................................................................................*.........................................................
        smsubl x28, w6, w8, x28                  // .............................................................................................................................*.........................................................
        smlsl v23.2D, v20.2S, v16.2S             // .............................................................................................................................*.........................................................
        smlsl2 v31.2D, v13.4S, v15.4S            // .............................................................................................................................*.........................................................
        smsubl x14, w29, w10, x14                // ..............................................................................................................................*........................................................
        smlsl2 v28.2D, v18.4S, v15.4S            // ..............................................................................................................................*........................................................
        smsubl x26, w4, w8, x26                  // ..............................................................................................................................*........................................................
        ldp w4, w29, [x3, #16]                   // ..............................................................................................................................*........................................................
        smlsl v28.2D, v18.2S, v15.2S             // ...............................................................................................................................*.......................................................
        ext v18.16B, v6.16B, v6.16B, #8          // ...............................................................................................................................*.......................................................
        smsubl x14, w6, w9, x14                  // ...............................................................................................................................*.......................................................
        stp q23, q24, [x0, #400]                 // ...............................................................................................................................*....................................................... // @slothy:writes=["raw0_25", "raw0_26"]
        ldp q23, q24, [x0, #224]                 // ................................................................................................................................*...................................................... // @slothy:reads=["raw0_14", "raw0_15"]
        smsubl x15, w7, w9, x15                  // ................................................................................................................................*......................................................
        smlsl v31.2D, v14.2S, v15.2S             // ................................................................................................................................*......................................................
        smlsl2 v26.2D, v18.4S, v11.4S            // ................................................................................................................................*......................................................
        smsubl x14, w7, w8, x14                  // .................................................................................................................................*.....................................................
        ldp w8, w9, [x3, #8]                     // .................................................................................................................................*.....................................................
        smsubl x21, w2, w13, x21                 // .................................................................................................................................*.....................................................
        sub w29, w29, w19                        // .................................................................................................................................*.....................................................
        sub w4, w4, w17                          // ..................................................................................................................................*....................................................
        ldp w17, w19, [x3, #104]                 // ..................................................................................................................................*....................................................
        smlsl v25.2D, v6.2S, v11.2S              // ..................................................................................................................................*....................................................
        ldp w6, w7, [x3, #32]                    // ..................................................................................................................................*....................................................
        stp x14, x15, [x5, #184]                 // ...................................................................................................................................*................................................... // @slothy:writes=["raw5_23", "raw5_24"]
        smsubl x21, w4, w12, x21                 // ...................................................................................................................................*...................................................
        smlsl2 v24.2D, v18.4S, v10.4S            // ...................................................................................................................................*...................................................
        ldp x14, x15, [x5, #96]                  // ...................................................................................................................................*................................................... // @slothy:reads=["raw5_12", "raw5_13"]
        smsubl x24, w4, w13, x24                 // ....................................................................................................................................*..................................................
        sub w9, w9, w19                          // ....................................................................................................................................*..................................................
        smsubl x26, w29, w13, x26                // ....................................................................................................................................*..................................................
        sub w8, w8, w17                          // ....................................................................................................................................*..................................................
        ldp w17, w19, [x3, #128]                 // .....................................................................................................................................*.................................................
        smsubl x15, w1, w9, x15                  // .....................................................................................................................................*.................................................
        smlsl2 v21.2D, v19.4S, v16.4S            // .....................................................................................................................................*.................................................
        ldp w10, w11, [x3, #24]                  // .....................................................................................................................................*.................................................
        smsubl x15, w2, w8, x15                  // ......................................................................................................................................*................................................
        smlsl v21.2D, v19.2S, v16.2S             // ......................................................................................................................................*................................................
        ext v19.16B, v7.16B, v7.16B, #8          // ......................................................................................................................................*................................................
        smsubl x14, w1, w8, x14                  // ......................................................................................................................................*................................................
        smlsl v23.2D, v6.2S, v10.2S              // .......................................................................................................................................*...............................................
        sub w6, w6, w17                          // .......................................................................................................................................*...............................................
        smsubl x24, w29, w12, x24                // .......................................................................................................................................*...............................................
        sub w7, w7, w19                          // .......................................................................................................................................*...............................................
        ldp w17, w19, [x3, #120]                 // ........................................................................................................................................*..............................................
        smlsl2 v21.2D, v20.4S, v15.4S            // ........................................................................................................................................*..............................................
        smsubl x27, w6, w13, x27                 // ........................................................................................................................................*..............................................
        smsubl x27, w7, w12, x27                 // ........................................................................................................................................*..............................................
        smlsl2 v27.2D, v6.4S, v11.4S             // .........................................................................................................................................*.............................................
        smsubl x28, w7, w13, x28                 // .........................................................................................................................................*.............................................
        smlsl v21.2D, v20.2S, v15.2S             // .........................................................................................................................................*.............................................
        sub w10, w10, w17                        // .........................................................................................................................................*.............................................
        ldp x16, x17, [x5, #112]                 // ..........................................................................................................................................*............................................ // @slothy:reads=["raw5_14", "raw5_15"]
        smsubl x26, w6, w12, x26                 // ..........................................................................................................................................*............................................
        sub w11, w11, w19                        // ..........................................................................................................................................*............................................
        smlsl2 v25.2D, v6.4S, v10.4S             // ..........................................................................................................................................*............................................
        smsubl x21, w29, w11, x21                // ...........................................................................................................................................*...........................................
        ldp x19, x20, [x5, #128]                 // ...........................................................................................................................................*........................................... // @slothy:reads=["raw5_16", "raw5_17"]
        ext v20.16B, v8.16B, v8.16B, #8          // ...........................................................................................................................................*...........................................
        stp x27, x28, [x5, #168]                 // ...........................................................................................................................................*........................................... // @slothy:writes=["raw5_21", "raw5_22"]
        smsubl x24, w6, w11, x24                 // ............................................................................................................................................*..........................................
        smlsl v25.2D, v7.2S, v10.2S              // ............................................................................................................................................*..........................................
        stp q21, q22, [x0, #368]                 // ............................................................................................................................................*.......................................... // @slothy:writes=["raw0_23", "raw0_24"]
        ldp q21, q22, [x0, #192]                 // ............................................................................................................................................*.......................................... // @slothy:reads=["raw0_12", "raw0_13"]
        smlsl v24.2D, v18.2S, v10.2S             // .............................................................................................................................................*.........................................
        smsubl x26, w7, w11, x26                 // .............................................................................................................................................*.........................................
        smlsl2 v25.2D, v7.4S, v9.4S              // .............................................................................................................................................*.........................................
        smsubl x17, w1, w11, x17                 // .............................................................................................................................................*.........................................
        smlsl v25.2D, v8.2S, v9.2S               // ..............................................................................................................................................*........................................
        smsubl x19, w1, w12, x19                 // ..............................................................................................................................................*........................................
        smlsl v26.2D, v18.2S, v11.2S             // ..............................................................................................................................................*........................................
        smsubl x20, w1, w13, x20                 // ..............................................................................................................................................*........................................
        smsubl x24, w7, w10, x24                 // ...............................................................................................................................................*.......................................
        smlsl2 v28.2D, v19.4S, v11.4S            // ...............................................................................................................................................*.......................................
        smsubl x17, w2, w10, x17                 // ...............................................................................................................................................*.......................................
        smlsl2 v29.2D, v8.4S, v10.4S             // ...............................................................................................................................................*.......................................
        stp x24, x26, [x5, #152]                 // ................................................................................................................................................*...................................... // @slothy:writes=["raw5_19", "raw5_20"]
        smsubl x16, w1, w10, x16                 // ................................................................................................................................................*......................................
        smlsl v28.2D, v19.2S, v11.2S             // ................................................................................................................................................*......................................
        ldp w26, w27, [x3, #88]                  // ................................................................................................................................................*......................................
        smlsl2 v28.2D, v20.4S, v10.4S            // .................................................................................................................................................*.....................................
        smsubl x16, w2, w9, x16                  // .................................................................................................................................................*.....................................
        smlsl v28.2D, v20.2S, v10.2S             // .................................................................................................................................................*.....................................
        smsubl x20, w2, w12, x20                 // .................................................................................................................................................*.....................................
        ldp w12, w13, [x3, #40]                  // ..................................................................................................................................................*....................................
        smlsl2 v26.2D, v19.4S, v10.4S            // ..................................................................................................................................................*....................................
        smsubl x20, w4, w11, x20                 // ..................................................................................................................................................*....................................
        smlsl2 v22.2D, v18.4S, v9.4S             // ..................................................................................................................................................*....................................
        smsubl x20, w29, w10, x20                // ...................................................................................................................................................*...................................
        smlsl v22.2D, v18.2S, v9.2S              // ...................................................................................................................................................*...................................
        smsubl x19, w2, w11, x19                 // ...................................................................................................................................................*...................................
        ext v18.16B, v0.16B, v0.16B, #8          // ...................................................................................................................................................*...................................
        ldp w1, w2, [x3, #0]                     // ....................................................................................................................................................*..................................
        smlsl v26.2D, v19.2S, v10.2S             // ....................................................................................................................................................*..................................
        sub w12, w12, w26                        // ....................................................................................................................................................*..................................
        sub w13, w13, w27                        // ....................................................................................................................................................*..................................
        smsubl x19, w4, w10, x19                 // .....................................................................................................................................................*.................................
        smlsl2 v24.2D, v19.4S, v9.4S             // .....................................................................................................................................................*.................................
        ldp w26, w27, [x3, #48]                  // .....................................................................................................................................................*.................................
        stp q28, q29, [x0, #304]                 // .....................................................................................................................................................*................................. // @slothy:writes=["raw0_19", "raw0_20"]
        smsubl x19, w29, w9, x19                 // ......................................................................................................................................................*................................
        smlsl2 v26.2D, v20.4S, v9.4S             // ......................................................................................................................................................*................................
        ldp q28, q29, [x0, #128]                 // ......................................................................................................................................................*................................ // @slothy:reads=["raw0_8", "raw0_9"]
        smsubl x19, w6, w8, x19                  // ......................................................................................................................................................*................................
        smlsl v27.2D, v7.2S, v11.2S              // .......................................................................................................................................................*...............................
        smsubl x21, w6, w10, x21                 // .......................................................................................................................................................*...............................
        ldp w10, w11, [x3, #24]                  // .......................................................................................................................................................*...............................
        smsubl x20, w6, w9, x20                  // .......................................................................................................................................................*...............................
        smlsl2 v27.2D, v7.4S, v10.4S             // ........................................................................................................................................................*..............................
        smsubl x21, w7, w9, x21                  // ........................................................................................................................................................*..............................
        sub w2, w2, w27                          // ........................................................................................................................................................*..............................
        sub w1, w1, w26                          // ........................................................................................................................................................*..............................
        smlsl v21.2D, v6.2S, v9.2S               // .........................................................................................................................................................*.............................
        ldp w26, w27, [x3, #72]                  // .........................................................................................................................................................*.............................
        smsubl x16, w4, w8, x16                  // .........................................................................................................................................................*.............................
        smlsl v27.2D, v8.2S, v10.2S              // .........................................................................................................................................................*.............................
        smsubl x17, w4, w9, x17                  // ..........................................................................................................................................................*............................
        smlsl v28.2D, v0.2S, v4.2S               // ..........................................................................................................................................................*............................
        smsubl x17, w29, w8, x17                 // ..........................................................................................................................................................*............................
        ldp w4, w29, [x3, #16]                   // ..........................................................................................................................................................*............................
        smlsl2 v29.2D, v18.4S, v4.4S             // ...........................................................................................................................................................*...........................
        smsubl x20, w7, w8, x20                  // ...........................................................................................................................................................*...........................
        ldp w6, w7, [x3, #32]                    // ...........................................................................................................................................................*...........................
        smlsl2 v27.2D, v8.4S, v9.4S              // ...........................................................................................................................................................*...........................
        ldp w8, w9, [x3, #8]                     // ............................................................................................................................................................*..........................
        sub w10, w10, w26                        // ............................................................................................................................................................*..........................
        sub w11, w11, w27                        // ............................................................................................................................................................*..........................
        ldp w26, w27, [x3, #64]                  // ............................................................................................................................................................*..........................
        smlsl2 v28.2D, v0.4S, v3.4S              // .............................................................................................................................................................*.........................
        smsubl x14, w2, w13, x14                 // .............................................................................................................................................................*.........................
        stp x20, x21, [x5, #136]                 // .............................................................................................................................................................*......................... // @slothy:writes=["raw5_17", "raw5_18"]
        ldp x20, x21, [x5, #48]                  // .............................................................................................................................................................*......................... // @slothy:reads=["raw5_6", "raw5_7"]
        smlsl v26.2D, v20.2S, v9.2S              // ..............................................................................................................................................................*........................
        smlsl2 v21.2D, v0.4S, v5.4S              // ..............................................................................................................................................................*........................
        smlsl2 v31.2D, v8.4S, v11.4S             // ..............................................................................................................................................................*........................
        sub w4, w4, w26                          // ..............................................................................................................................................................*........................
        sub w29, w29, w27                        // ...............................................................................................................................................................*.......................
        ldp w26, w27, [x3, #80]                  // ...............................................................................................................................................................*.......................
        smlsl2 v30.2D, v20.4S, v11.4S            // ...............................................................................................................................................................*.......................
        smsubl x14, w4, w12, x14                 // ...............................................................................................................................................................*.......................
        smlsl v30.2D, v20.2S, v11.2S             // ................................................................................................................................................................*......................
        ext v20.16B, v2.16B, v2.16B, #8          // ................................................................................................................................................................*......................
        stp q26, q27, [x0, #272]                 // ................................................................................................................................................................*...................... // @slothy:writes=["raw0_17", "raw0_18"]
        smsubl x15, w4, w13, x15                 // ................................................................................................................................................................*......................
        ldp q26, q27, [x0, #96]                  // .................................................................................................................................................................*..................... // @slothy:reads=["raw0_6", "raw0_7"]
        smlsl v28.2D, v1.2S, v3.2S               // .................................................................................................................................................................*.....................
        smlsl v29.2D, v18.2S, v4.2S              // .................................................................................................................................................................*.....................
        smsubl x14, w29, w11, x14                // .................................................................................................................................................................*.....................
        sub w6, w6, w26                          // ..................................................................................................................................................................*....................
        sub w7, w7, w27                          // ..................................................................................................................................................................*....................
        ldp w26, w27, [x3, #56]                  // ..................................................................................................................................................................*....................
        smlsl2 v23.2D, v6.4S, v9.4S              // ..................................................................................................................................................................*....................
        smsubl x15, w29, w12, x15                // ...................................................................................................................................................................*...................
        stp q30, q31, [x0, #336]                 // ...................................................................................................................................................................*................... // @slothy:writes=["raw0_21", "raw0_22"]
        ldp q30, q31, [x0, #160]                 // ...................................................................................................................................................................*................... // @slothy:reads=["raw0_10", "raw0_11"]
        smlsl v24.2D, v19.2S, v9.2S              // ...................................................................................................................................................................*...................
        ext v19.16B, v1.16B, v1.16B, #8          // ....................................................................................................................................................................*..................
        smlsl v26.2D, v0.2S, v3.2S               // ....................................................................................................................................................................*..................
        smsubl x16, w29, w13, x16                // ....................................................................................................................................................................*..................
        smlsl2 v27.2D, v18.4S, v3.4S             // ....................................................................................................................................................................*..................
        smsubl x14, w6, w10, x14                 // .....................................................................................................................................................................*.................
        sub w8, w8, w26                          // .....................................................................................................................................................................*.................
        ldp x24, x26, [x5, #64]                  // .....................................................................................................................................................................*................. // @slothy:reads=["raw5_8", "raw5_9"]
        smlsl v27.2D, v18.2S, v3.2S              // .....................................................................................................................................................................*.................
        smsubl x15, w6, w11, x15                 // ......................................................................................................................................................................*................
        sub w9, w9, w27                          // ......................................................................................................................................................................*................
        smsubl x20, w1, w8, x20                  // ......................................................................................................................................................................*................
        ldp x27, x28, [x5, #80]                  // ......................................................................................................................................................................*................ // @slothy:reads=["raw5_10", "raw5_11"]
        smlsl v23.2D, v7.2S, v9.2S               // .......................................................................................................................................................................*...............
        smsubl x21, w1, w9, x21                  // .......................................................................................................................................................................*...............
        smlsl v30.2D, v0.2S, v5.2S               // .......................................................................................................................................................................*...............
        smsubl x21, w2, w8, x21                  // .......................................................................................................................................................................*...............
        smlsl2 v31.2D, v18.4S, v5.4S             // ........................................................................................................................................................................*..............
        smsubl x24, w1, w10, x24                 // ........................................................................................................................................................................*..............
        smlsl2 v30.2D, v0.4S, v4.4S              // ........................................................................................................................................................................*..............
        stp q26, q27, [x0, #96]                  // ........................................................................................................................................................................*.............. // @slothy:writes=["raw0_6", "raw0_7"]
        smsubl x26, w1, w11, x26                 // .........................................................................................................................................................................*.............
        smlsl v31.2D, v18.2S, v5.2S              // .........................................................................................................................................................................*.............
        stp x20, x21, [x5, #48]                  // .........................................................................................................................................................................*............. // @slothy:writes=["raw5_6", "raw5_7"]
        smsubl x27, w1, w12, x27                 // .........................................................................................................................................................................*.............
        smlsl2 v29.2D, v19.4S, v3.4S             // ..........................................................................................................................................................................*............
        smsubl x28, w1, w13, x28                 // ..........................................................................................................................................................................*............
        smlsl v30.2D, v1.2S, v4.2S               // ..........................................................................................................................................................................*............
        smsubl x24, w2, w9, x24                  // ..........................................................................................................................................................................*............
        smlsl2 v31.2D, v19.4S, v4.4S             // ...........................................................................................................................................................................*...........
        smsubl x26, w2, w10, x26                 // ...........................................................................................................................................................................*...........
        smlsl v21.2D, v1.2S, v5.2S               // ...........................................................................................................................................................................*...........
        smsubl x27, w2, w11, x27                 // ...........................................................................................................................................................................*...........
        smlsl2 v22.2D, v19.4S, v5.4S             // ............................................................................................................................................................................*..........
        smsubl x28, w2, w12, x28                 // ............................................................................................................................................................................*..........
        smlsl v29.2D, v19.2S, v3.2S              // ............................................................................................................................................................................*..........
        smsubl x24, w4, w8, x24                  // ............................................................................................................................................................................*..........
        smlsl2 v30.2D, v1.4S, v3.4S              // .............................................................................................................................................................................*.........
        smsubl x26, w4, w9, x26                  // .............................................................................................................................................................................*.........
        smlsl v31.2D, v19.2S, v4.2S              // .............................................................................................................................................................................*.........
        smsubl x27, w4, w10, x27                 // .............................................................................................................................................................................*.........
        smlsl2 v21.2D, v1.4S, v4.4S              // ..............................................................................................................................................................................*........
        smsubl x28, w4, w11, x28                 // ..............................................................................................................................................................................*........
        smlsl v22.2D, v19.2S, v5.2S              // ..............................................................................................................................................................................*........
        stp q28, q29, [x0, #128]                 // ..............................................................................................................................................................................*........ // @slothy:writes=["raw0_8", "raw0_9"]
        smsubl x26, w29, w8, x26                 // ...............................................................................................................................................................................*.......
        smlsl2 v23.2D, v1.4S, v5.4S              // ...............................................................................................................................................................................*.......
        smsubl x27, w29, w9, x27                 // ...............................................................................................................................................................................*.......
        smlsl v30.2D, v2.2S, v3.2S               // ...............................................................................................................................................................................*.......
        smsubl x28, w29, w10, x28                // ................................................................................................................................................................................*......
        smlsl2 v31.2D, v20.4S, v3.4S             // ................................................................................................................................................................................*......
        stp x24, x26, [x5, #64]                  // ................................................................................................................................................................................*...... // @slothy:writes=["raw5_8", "raw5_9"]
        smsubl x27, w6, w8, x27                  // ................................................................................................................................................................................*......
        smlsl v21.2D, v2.2S, v4.2S               // .................................................................................................................................................................................*.....
        smsubl x28, w6, w9, x28                  // .................................................................................................................................................................................*.....
        smlsl2 v22.2D, v20.4S, v4.4S             // .................................................................................................................................................................................*.....
        smlsl v23.2D, v2.2S, v5.2S               // .................................................................................................................................................................................*.....
        smsubl x16, w6, w12, x16                 // ..................................................................................................................................................................................*....
        smlsl2 v24.2D, v20.4S, v5.4S             // ..................................................................................................................................................................................*....
        smsubl x17, w6, w13, x17                 // ..................................................................................................................................................................................*....
        smlsl v31.2D, v20.2S, v3.2S              // ..................................................................................................................................................................................*....
        smsubl x28, w7, w8, x28                  // ...................................................................................................................................................................................*...
        smlsl2 v21.2D, v2.4S, v3.4S              // ...................................................................................................................................................................................*...
        smsubl x14, w7, w9, x14                  // ...................................................................................................................................................................................*...
        smlsl v22.2D, v20.2S, v4.2S              // ...................................................................................................................................................................................*...
        smsubl x15, w7, w10, x15                 // ....................................................................................................................................................................................*..
        stp x27, x28, [x5, #80]                  // ....................................................................................................................................................................................*.. // @slothy:writes=["raw5_10", "raw5_11"]
        smlsl2 v23.2D, v2.4S, v4.4S              // ....................................................................................................................................................................................*..
        smsubl x16, w7, w11, x16                 // ....................................................................................................................................................................................*..
        smlsl v24.2D, v20.2S, v5.2S              // .....................................................................................................................................................................................*.
        smsubl x17, w7, w12, x17                 // .....................................................................................................................................................................................*.
        stp q30, q31, [x0, #160]                 // .....................................................................................................................................................................................*. // @slothy:writes=["raw0_10", "raw0_11"]
        stp x14, x15, [x5, #96]                  // .....................................................................................................................................................................................*. // @slothy:writes=["raw5_12", "raw5_13"]
        smlsl2 v25.2D, v2.4S, v5.4S              // ......................................................................................................................................................................................*
        smsubl x19, w7, w13, x19                 // ......................................................................................................................................................................................*
        stp q21, q22, [x0, #192]                 // ......................................................................................................................................................................................* // @slothy:writes=["raw0_12", "raw0_13"]
        stp x16, x17, [x5, #112]                 // ......................................................................................................................................................................................* // @slothy:writes=["raw5_14", "raw5_15"]
        str x19, [x5, #128]                      // .......................................................................................................................................................................................* // @slothy:writes=["raw5_16"]
        stp q23, q24, [x0, #224]                 // .......................................................................................................................................................................................* // @slothy:writes=["raw0_14", "raw0_15"]
        str q25, [x0, #256]                      // .......................................................................................................................................................................................* // @slothy:writes=["raw0_16"]

                                                  // ---------------------------------------------------------------------------------- cycle (expected) ----------------------------------------------------------------------------------->
                                                  // 0                        25                       50                       75                       100                      125                      150                      175
                                                  // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|--------
        // ldp q0, q1, [x1, #0]                   // *.......................................................................................................................................................................................
        // ldp q2, q6, [x1, #32]                  // ..*.....................................................................................................................................................................................
        // ldp q7, q8, [x1, #64]                  // ...*....................................................................................................................................................................................
        // ldp q12, q13, [x1, #96]                // ....*...................................................................................................................................................................................
        // ldr q14, [x1, #128]                    // .....*..................................................................................................................................................................................
        // ldp q3, q4, [x2, #0]                   // *.......................................................................................................................................................................................
        // ldp q5, q9, [x2, #32]                  // *.......................................................................................................................................................................................
        // ldp q10, q11, [x2, #64]                // .....*..................................................................................................................................................................................
        // ldp q15, q16, [x2, #96]                // .......*................................................................................................................................................................................
        // ldr q17, [x2, #128]                    // ....*...................................................................................................................................................................................
        // add x5, x0, #560                       // *.......................................................................................................................................................................................
        // ldp w1, w2, [x3, #0]                   // .......*................................................................................................................................................................................
        // ldp w8, w9, [x3, #8]                   // ........*...............................................................................................................................................................................
        // ldp w4, w29, [x3, #16]                 // .*......................................................................................................................................................................................
        // ldp w10, w11, [x3, #24]                // .*......................................................................................................................................................................................
        // ldp w6, w7, [x3, #32]                  // .*......................................................................................................................................................................................
        // ldp w12, w13, [x3, #40]                // .*......................................................................................................................................................................................
        // ext v18.16b, v0.16b, v0.16b, #8        // ..*.....................................................................................................................................................................................
        // ext v19.16b, v1.16b, v1.16b, #8        // ..*.....................................................................................................................................................................................
        // ext v20.16b, v2.16b, v2.16b, #8        // .....*..................................................................................................................................................................................
        // smull v21.2d, v0.2s, v3.2s             // ...............*........................................................................................................................................................................
        // smull x14, w1, w8                      // ...........*............................................................................................................................................................................
        // smull2 v22.2d, v18.4s, v3.4s           // ...*....................................................................................................................................................................................
        // smull x15, w1, w9                      // ............*...........................................................................................................................................................................
        // smull v23.2d, v0.2s, v4.2s             // ............*...........................................................................................................................................................................
        // smull x16, w1, w10                     // ...........*............................................................................................................................................................................
        // smlal v22.2d, v18.2s, v3.2s            // ..........*.............................................................................................................................................................................
        // smaddl x15, w2, w8, x15                // ..............*.........................................................................................................................................................................
        // smlal2 v23.2d, v0.4s, v3.4s            // ..................*.....................................................................................................................................................................
        // smaddl x16, w2, w9, x16                // .............*..........................................................................................................................................................................
        // smull v24.2d, v18.2s, v4.2s            // .....*..................................................................................................................................................................................
        // smull x17, w2, w10                     // ...............*........................................................................................................................................................................
        // smlal v23.2d, v1.2s, v3.2s             // .....................*..................................................................................................................................................................
        // smaddl x16, w4, w8, x16                // ................*.......................................................................................................................................................................
        // smlal2 v24.2d, v19.4s, v3.4s           // .........*..............................................................................................................................................................................
        // smaddl x17, w4, w9, x17                // .................*......................................................................................................................................................................
        // smull v25.2d, v1.2s, v4.2s             // ..*.....................................................................................................................................................................................
        // smull x19, w4, w10                     // ...*....................................................................................................................................................................................
        // smlal2 v24.2d, v1.4s, v4.4s            // ..........*.............................................................................................................................................................................
        // smaddl x17, w29, w11, x17              // ..................*.....................................................................................................................................................................
        // smlal v25.2d, v19.2s, v5.2s            // ....*...................................................................................................................................................................................
        // smaddl x19, w29, w12, x19              // ......*.................................................................................................................................................................................
        // smull2 v29.2d, v1.4s, v5.4s            // ...*....................................................................................................................................................................................
        // smull x26, w29, w13                    // ....*...................................................................................................................................................................................
        // smlal2 v25.2d, v20.4s, v4.4s           // ........*...............................................................................................................................................................................
        // smaddl x19, w6, w11, x19               // ......*.................................................................................................................................................................................
        // smlal v29.2d, v2.2s, v5.2s             // ..............*.........................................................................................................................................................................
        // smaddl x26, w6, w12, x26               // ........*...............................................................................................................................................................................
        // smull2 v30.2d, v20.4s, v5.4s           // .......*................................................................................................................................................................................
        // smull x27, w6, w13                     // ..........*.............................................................................................................................................................................
        // smlal2 v29.2d, v2.4s, v4.4s            // ..............*.........................................................................................................................................................................
        // smaddl x26, w7, w11, x26               // .........*..............................................................................................................................................................................
        // smlal v30.2d, v20.2s, v5.2s            // ...........*............................................................................................................................................................................
        // smaddl x27, w7, w12, x27               // ...................*....................................................................................................................................................................
        // smull2 v31.2d, v2.4s, v5.4s            // ......*.................................................................................................................................................................................
        // smull x28, w7, w13                     // .......*................................................................................................................................................................................
        // ext v18.16b, v1.16b, v2.16b, #8        // ..........*.............................................................................................................................................................................
        // ext v20.16b, v4.16b, v5.16b, #8        // .............*..........................................................................................................................................................................
        // sub v18.4s, v0.4s, v18.4s              // ............*...........................................................................................................................................................................
        // sub v20.4s, v3.4s, v20.4s              // ...............*........................................................................................................................................................................
        // sub v19.4s, v19.4s, v2.4s              // .........*..............................................................................................................................................................................
        // ext v26.16b, v4.16b, v4.16b, #8        // ......*.................................................................................................................................................................................
        // sub v26.4s, v26.4s, v5.4s              // ........*...............................................................................................................................................................................
        // sub w1, w1, w29                        // ............*...........................................................................................................................................................................
        // sub w2, w2, w6                         // ................*.......................................................................................................................................................................
        // sub w4, w4, w7                         // ..................*.....................................................................................................................................................................
        // sub w8, w8, w11                        // ................*.......................................................................................................................................................................
        // sub w9, w9, w12                        // .................*......................................................................................................................................................................
        // sub w10, w10, w13                      // ...............*........................................................................................................................................................................
        // add v28.2d, v25.2d, v31.2d             // ...........*............................................................................................................................................................................
        // add x24, x19, x28                      // .........*..............................................................................................................................................................................
        // add v27.2d, v24.2d, v30.2d             // ..............*.........................................................................................................................................................................
        // add x21, x17, x27                      // .....................*..................................................................................................................................................................
        // smlsl2 v28.2d, v19.4s, v26.4s          // .............*..........................................................................................................................................................................
        // smsubl x24, w4, w10, x24               // ....................*...................................................................................................................................................................
        // smlsl2 v27.2d, v18.4s, v26.4s          // ................*.......................................................................................................................................................................
        // smsubl x21, w2, w10, x21               // .......................*................................................................................................................................................................
        // smlsl2 v27.2d, v19.4s, v20.4s          // .................*......................................................................................................................................................................
        // smsubl x21, w4, w9, x21                // ..........................*.............................................................................................................................................................
        // ext v19.16b, v19.16b, v18.16b, #8      // ..................*.....................................................................................................................................................................
        // add v24.2d, v21.2d, v24.2d             // ...................*....................................................................................................................................................................
        // add x17, x14, x17                      // .....................*..................................................................................................................................................................
        // add v25.2d, v22.2d, v25.2d             // .............*..........................................................................................................................................................................
        // add x19, x15, x19                      // ...................*....................................................................................................................................................................
        // smlsl v24.2d, v18.2s, v20.2s           // ......................*.................................................................................................................................................................
        // smsubl x17, w1, w8, x17                // ..........................*.............................................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ......................*.................................................................................................................................................................
        // smlsl v25.2d, v18.2s, v20.2s           // .......................*................................................................................................................................................................
        // smsubl x19, w1, w9, x19                // .....................*..................................................................................................................................................................
        // smlsl2 v25.2d, v18.4s, v20.4s          // ........................*...............................................................................................................................................................
        // smsubl x19, w2, w8, x19                // ......................*.................................................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ........................*...............................................................................................................................................................
        // smull2 v26.2d, v19.4s, v26.4s          // ....................*...................................................................................................................................................................
        // add x20, x16, x26                      // ....................*...................................................................................................................................................................
        // sub v26.2d, v29.2d, v26.2d             // .......................*................................................................................................................................................................
        // smsubl x20, w1, w10, x20               // ........................*...............................................................................................................................................................
        // add v26.2d, v23.2d, v26.2d             // .........................*..............................................................................................................................................................
        // smlsl v26.2d, v19.2s, v20.2s           // ...........................*............................................................................................................................................................
        // smsubl x20, w4, w8, x20                // .........................*..............................................................................................................................................................
        // smlsl2 v26.2d, v18.4s, v20.4s          // ............................*...........................................................................................................................................................
        // smsubl x20, w2, w9, x20                // .........................*..............................................................................................................................................................
        // stp q21, q22, [x0, #0]                 // ....................*...................................................................................................................................................................
        // stp x14, x15, [x5, #0]                 // .................*......................................................................................................................................................................
        // stp q23, q24, [x0, #32]                // ..........................*.............................................................................................................................................................
        // stp x16, x17, [x5, #16]                // .............................*..........................................................................................................................................................
        // stp q25, q26, [x0, #64]                // ...............................*........................................................................................................................................................
        // stp x19, x20, [x5, #32]                // ...........................*............................................................................................................................................................
        // ldp w1, w2, [x3, #48]                  // ...........................*............................................................................................................................................................
        // ldp w8, w9, [x3, #56]                  // ..........................*.............................................................................................................................................................
        // ldp w4, w29, [x3, #64]                 // .............................*..........................................................................................................................................................
        // ldp w10, w11, [x3, #72]                // ........................*...............................................................................................................................................................
        // ldp w6, w7, [x3, #80]                  // ......................*.................................................................................................................................................................
        // ldp w12, w13, [x3, #88]                // ...................*....................................................................................................................................................................
        // ext v18.16b, v6.16b, v6.16b, #8        // ............................*...........................................................................................................................................................
        // ext v19.16b, v7.16b, v7.16b, #8        // ...............................*........................................................................................................................................................
        // ext v20.16b, v8.16b, v8.16b, #8        // ............................*...........................................................................................................................................................
        // smull v22.2d, v6.2s, v9.2s             // .......................*................................................................................................................................................................
        // smull x15, w1, w8                      // ...............................*........................................................................................................................................................
        // add v27.2d, v27.2d, v22.2d             // .............................*..........................................................................................................................................................
        // add x21, x21, x15                      // .................................*......................................................................................................................................................
        // add v30.2d, v30.2d, v22.2d             // ..............................*.........................................................................................................................................................
        // add x27, x27, x15                      // ................................*.......................................................................................................................................................
        // smull2 v23.2d, v18.4s, v9.4s           // ..............................*.........................................................................................................................................................
        // smull x16, w1, w9                      // ..............................*.........................................................................................................................................................
        // smlal v23.2d, v18.2s, v9.2s            // .................................*......................................................................................................................................................
        // smaddl x16, w2, w8, x16                // ................................*.......................................................................................................................................................
        // add v28.2d, v28.2d, v23.2d             // .....................................*..................................................................................................................................................
        // add x24, x24, x16                      // ..................................*.....................................................................................................................................................
        // add v31.2d, v31.2d, v23.2d             // .....................................*..................................................................................................................................................
        // add x28, x28, x16                      // .................................*......................................................................................................................................................
        // smull v21.2d, v6.2s, v10.2s            // .........................*..............................................................................................................................................................
        // smull x14, w1, w10                     // ......................................*.................................................................................................................................................
        // smlal2 v21.2d, v6.4s, v9.4s            // ....................................*...................................................................................................................................................
        // smaddl x14, w2, w9, x14                // ........................................*...............................................................................................................................................
        // smlal v21.2d, v7.2s, v9.2s             // ......................................*.................................................................................................................................................
        // smaddl x14, w4, w8, x14                // .........................................*..............................................................................................................................................
        // add v29.2d, v29.2d, v21.2d             // ..........................................*.............................................................................................................................................
        // add x26, x26, x14                      // ...........................................*............................................................................................................................................
        // smull v22.2d, v18.2s, v10.2s           // ...............................*........................................................................................................................................................
        // smull x15, w2, w10                     // .................................*......................................................................................................................................................
        // smlal2 v22.2d, v19.4s, v9.4s           // ..................................*.....................................................................................................................................................
        // smaddl x15, w4, w9, x15                // ...................................*....................................................................................................................................................
        // smlal2 v22.2d, v7.4s, v10.4s           // ...................................*....................................................................................................................................................
        // smaddl x15, w29, w11, x15              // .....................................*..................................................................................................................................................
        // add v30.2d, v30.2d, v22.2d             // ......................................*.................................................................................................................................................
        // add x27, x27, x15                      // .......................................*................................................................................................................................................
        // smull v23.2d, v7.2s, v10.2s            // .....................................*..................................................................................................................................................
        // smull x16, w4, w10                     // ..................................*.....................................................................................................................................................
        // smlal v23.2d, v19.2s, v11.2s           // ........................................*...............................................................................................................................................
        // smaddl x16, w29, w12, x16              // ....................................*...................................................................................................................................................
        // smlal2 v23.2d, v20.4s, v10.4s          // .........................................*..............................................................................................................................................
        // smaddl x16, w6, w11, x16               // ....................................*...................................................................................................................................................
        // add v31.2d, v31.2d, v23.2d             // ..............................................*.........................................................................................................................................
        // add x28, x28, x16                      // ......................................*.................................................................................................................................................
        // smull2 v24.2d, v7.4s, v11.4s           // .............................*..........................................................................................................................................................
        // smull x17, w29, w13                    // .......................................*................................................................................................................................................
        // smlal v24.2d, v8.2s, v11.2s            // ................................*.......................................................................................................................................................
        // smaddl x17, w6, w12, x17               // .........................................*..............................................................................................................................................
        // smlal2 v24.2d, v8.4s, v10.4s           // ...................................*....................................................................................................................................................
        // smaddl x17, w7, w11, x17               // ...........................................*............................................................................................................................................
        // add v21.2d, v21.2d, v24.2d             // ............................................*...........................................................................................................................................
        // add x14, x14, x17                      // .............................................*..........................................................................................................................................
        // smull2 v25.2d, v20.4s, v11.4s          // ................................*.......................................................................................................................................................
        // smull x19, w6, w13                     // ...........................*............................................................................................................................................................
        // smlal v25.2d, v20.2s, v11.2s           // .......................................*................................................................................................................................................
        // smaddl x19, w7, w12, x19               // ..............................*.........................................................................................................................................................
        // add v22.2d, v22.2d, v25.2d             // ...........................................*............................................................................................................................................
        // add x15, x15, x19                      // ........................................*...............................................................................................................................................
        // smull2 v26.2d, v8.4s, v11.4s           // .................................................*......................................................................................................................................
        // smull x20, w7, w13                     // ............................*...........................................................................................................................................................
        // add v23.2d, v23.2d, v26.2d             // .....................................................*..................................................................................................................................
        // add x16, x16, x20                      // .......................................*................................................................................................................................................
        // ext v18.16b, v7.16b, v8.16b, #8        // ..................................*.....................................................................................................................................................
        // ext v20.16b, v10.16b, v11.16b, #8      // .........................................*..............................................................................................................................................
        // sub v18.4s, v6.4s, v18.4s              // ....................................*...................................................................................................................................................
        // sub v20.4s, v9.4s, v20.4s              // ...........................................*............................................................................................................................................
        // sub v19.4s, v19.4s, v8.4s              // ............................................*...........................................................................................................................................
        // sub w1, w1, w29                        // ..........................................*.............................................................................................................................................
        // sub w2, w2, w6                         // ............................................*...........................................................................................................................................
        // sub w4, w4, w7                         // ...............................................*........................................................................................................................................
        // sub w8, w8, w11                        // ..........................................*.............................................................................................................................................
        // sub w9, w9, w12                        // ........................................*...............................................................................................................................................
        // sub w10, w10, w13                      // ..........................................*.............................................................................................................................................
        // smlsl v30.2d, v18.2s, v20.2s           // .............................................*..........................................................................................................................................
        // smsubl x27, w1, w8, x27                // ............................................*...........................................................................................................................................
        // smlsl2 v21.2d, v18.4s, v20.4s          // ..............................................*.........................................................................................................................................
        // smsubl x14, w2, w9, x14                // ..............................................*.........................................................................................................................................
        // smlsl2 v22.2d, v19.4s, v20.4s          // .............................................*..........................................................................................................................................
        // smsubl x15, w4, w9, x15                // ................................................*.......................................................................................................................................
        // ext v19.16b, v19.16b, v18.16b, #8      // ..............................................*.........................................................................................................................................
        // smlsl v21.2d, v19.2s, v20.2s           // ...............................................*........................................................................................................................................
        // smsubl x14, w4, w8, x14                // ..................................................*.....................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ...............................................*........................................................................................................................................
        // smlsl v31.2d, v18.2s, v20.2s           // .................................................*......................................................................................................................................
        // smsubl x28, w1, w9, x28                // .............................................*..........................................................................................................................................
        // smlsl2 v31.2d, v18.4s, v20.4s          // ..................................................*.....................................................................................................................................
        // smsubl x28, w2, w8, x28                // ...................................................*....................................................................................................................................
        // ext v20.16b, v10.16b, v10.16b, #8      // ..................................................*.....................................................................................................................................
        // sub v20.4s, v20.4s, v11.4s             // ...................................................*....................................................................................................................................
        // smlsl2 v21.2d, v19.4s, v20.4s          // .....................................................*..................................................................................................................................
        // smsubl x14, w1, w10, x14               // ..................................................*.....................................................................................................................................
        // smlsl2 v22.2d, v18.4s, v20.4s          // ......................................................*.................................................................................................................................
        // smsubl x15, w2, w10, x15               // ................................................*.......................................................................................................................................
        // ext v20.16b, v20.16b, v20.16b, #8      // ......................................................*.................................................................................................................................
        // smlsl v23.2d, v19.2s, v20.2s           // ........................................................*...............................................................................................................................
        // smsubl x16, w4, w10, x16               // ....................................................*...................................................................................................................................
        // stp q27, q28, [x0, #288]               // .................................................*......................................................................................................................................
        // stp x21, x24, [x5, #144]               // ...................................*....................................................................................................................................................
        // stp q29, q30, [x0, #320]               // ................................................*.......................................................................................................................................
        // stp x26, x27, [x5, #160]               // ................................................*.......................................................................................................................................
        // stp q31, q21, [x0, #352]               // .........................................................*..............................................................................................................................
        // stp x28, x14, [x5, #176]               // .....................................................*..................................................................................................................................
        // ldp q18, q19, [x0, #0]                 // ............................................................*...........................................................................................................................
        // ldp x1, x2, [x5, #0]                   // ...........................................................*............................................................................................................................
        // add v27.2d, v27.2d, v18.2d             // ................................................................*.......................................................................................................................
        // add x21, x21, x1                       // .............................................................*..........................................................................................................................
        // add v28.2d, v28.2d, v19.2d             // ...............................................................*........................................................................................................................
        // add x24, x24, x2                       // .............................................................*..........................................................................................................................
        // ldp q18, q19, [x0, #32]                // ........................................................*...............................................................................................................................
        // ldp x1, x2, [x5, #16]                  // .......................................................*................................................................................................................................
        // add v29.2d, v29.2d, v18.2d             // ...........................................................*............................................................................................................................
        // add x26, x26, x1                       // ..........................................................*.............................................................................................................................
        // add v30.2d, v30.2d, v19.2d             // ...........................................................*............................................................................................................................
        // add x27, x27, x2                       // ..........................................................*.............................................................................................................................
        // ldp q18, q19, [x0, #64]                // ..................................................................................*.....................................................................................................
        // ldp x1, x2, [x5, #32]                  // ...................................................*....................................................................................................................................
        // add v31.2d, v31.2d, v18.2d             // .....................................................................................*..................................................................................................
        // add x28, x28, x1                       // ......................................................*.................................................................................................................................
        // add v21.2d, v21.2d, v19.2d             // .....................................................................................*..................................................................................................
        // add x14, x14, x2                       // .......................................................*................................................................................................................................
        // stp q27, q28, [x0, #96]                // .................................................................*......................................................................................................................
        // stp x21, x24, [x5, #48]                // ..............................................................*.........................................................................................................................
        // stp q29, q30, [x0, #128]               // .............................................................*..........................................................................................................................
        // stp x26, x27, [x5, #64]                // ...........................................................*............................................................................................................................
        // stp q31, q21, [x0, #160]               // ......................................................................................*.................................................................................................
        // stp x28, x14, [x5, #80]                // .......................................................*................................................................................................................................
        // ldp w1, w2, [x3, #96]                  // ..............................................................*.........................................................................................................................
        // ldp w8, w9, [x3, #104]                 // ......................................................*.................................................................................................................................
        // ldp w4, w29, [x3, #112]                // ....................................................*...................................................................................................................................
        // ldp w10, w11, [x3, #120]               // .....................................................*..................................................................................................................................
        // ldp w6, w7, [x3, #128]                 // ...............................................*........................................................................................................................................
        // ldp w12, w13, [x3, #136]               // .................................................*......................................................................................................................................
        // ext v18.16b, v12.16b, v12.16b, #8      // ................................................................*.......................................................................................................................
        // ext v19.16b, v13.16b, v13.16b, #8      // ...............................................................*........................................................................................................................
        // ext v20.16b, v14.16b, v14.16b, #8      // ........................................................*...............................................................................................................................
        // smlal v22.2d, v12.2s, v15.2s           // .......................................................*................................................................................................................................
        // smaddl x15, w1, w8, x15                // .......................................................................*................................................................................................................
        // smlal2 v23.2d, v18.4s, v15.4s          // ..................................................................*.....................................................................................................................
        // smaddl x16, w1, w9, x16                // .....................................................................*..................................................................................................................
        // smlal v24.2d, v12.2s, v16.2s           // ...................................................*....................................................................................................................................
        // smaddl x17, w1, w10, x17               // ........................................................................*...............................................................................................................
        // smlal2 v25.2d, v18.4s, v16.4s          // .................................................................*......................................................................................................................
        // smaddl x19, w1, w11, x19               // .........................................................................*..............................................................................................................
        // smlal v26.2d, v12.2s, v17.2s           // .........................................................*..............................................................................................................................
        // smaddl x20, w1, w12, x20               // ...................................................................*....................................................................................................................
        // smull2 v27.2d, v18.4s, v17.4s          // ...................................................................*....................................................................................................................
        // smull x21, w1, w13                     // .....................................................................*..................................................................................................................
        // smlal v23.2d, v18.2s, v15.2s           // .......................................................................*................................................................................................................
        // smaddl x16, w2, w8, x16                // ......................................................................*.................................................................................................................
        // smlal2 v24.2d, v12.4s, v15.4s          // ....................................................*...................................................................................................................................
        // smaddl x17, w2, w9, x17                // ........................................................................*...............................................................................................................
        // smlal v25.2d, v18.2s, v16.2s           // ....................................................................*...................................................................................................................
        // smaddl x19, w2, w10, x19               // ..........................................................................*.............................................................................................................
        // smlal2 v26.2d, v12.4s, v16.4s          // .........................................................*..............................................................................................................................
        // smaddl x20, w2, w11, x20               // .......................................................................*................................................................................................................
        // smlal v27.2d, v18.2s, v17.2s           // ......................................................................*.................................................................................................................
        // smaddl x21, w2, w12, x21               // ..........................................................................*.............................................................................................................
        // smull2 v28.2d, v12.4s, v17.4s          // .........................................................................*..............................................................................................................
        // smull x24, w2, w13                     // ..................................................................*.....................................................................................................................
        // smlal v24.2d, v13.2s, v15.2s           // ....................................................*...................................................................................................................................
        // smaddl x17, w4, w8, x17                // ...........................................................................*............................................................................................................
        // smlal2 v25.2d, v19.4s, v15.4s          // .....................................................................*..................................................................................................................
        // smaddl x19, w4, w9, x19                // ...........................................................................*............................................................................................................
        // smlal v26.2d, v13.2s, v16.2s           // ............................................................*...........................................................................................................................
        // smaddl x20, w4, w10, x20               // ..............................................................................*.........................................................................................................
        // smlal2 v27.2d, v19.4s, v16.4s          // ......................................................................*.................................................................................................................
        // smaddl x21, w4, w11, x21               // .............................................................................*..........................................................................................................
        // smlal v28.2d, v13.2s, v17.2s           // ............................................................................*...........................................................................................................
        // smaddl x24, w4, w12, x24               // ....................................................................*...................................................................................................................
        // smull2 v29.2d, v19.4s, v17.4s          // .................................................................*......................................................................................................................
        // smull x26, w4, w13                     // .............................................................*..........................................................................................................................
        // smlal v25.2d, v19.2s, v15.2s           // ........................................................................*...............................................................................................................
        // smaddl x19, w29, w8, x19               // ............................................................................*...........................................................................................................
        // smlal2 v26.2d, v13.4s, v15.4s          // ............................................................*...........................................................................................................................
        // smaddl x20, w29, w9, x20               // .........................................................................................*..............................................................................................
        // smlal v27.2d, v19.2s, v16.2s           // .......................................................................*................................................................................................................
        // smaddl x21, w29, w10, x21              // ..............................................................................*.........................................................................................................
        // smlal2 v28.2d, v13.4s, v16.4s          // .............................................................................*..........................................................................................................
        // smaddl x24, w29, w11, x24              // ...............................................................................*........................................................................................................
        // smlal v29.2d, v19.2s, v17.2s           // ....................................................................*...................................................................................................................
        // smaddl x26, w29, w12, x26              // ................................................................*.......................................................................................................................
        // smull2 v30.2d, v13.4s, v17.4s          // ...............................................................*........................................................................................................................
        // smull x27, w29, w13                    // ............................................................*...........................................................................................................................
        // smlal v26.2d, v14.2s, v15.2s           // ..............................................................*.........................................................................................................................
        // smaddl x20, w6, w8, x20                // .........................................................................................*..............................................................................................
        // smlal2 v27.2d, v20.4s, v15.4s          // ........................................................................................*...............................................................................................
        // smaddl x21, w6, w9, x21                // ..................................................................................*.....................................................................................................
        // smlal v28.2d, v14.2s, v16.2s           // ...............................................................................*........................................................................................................
        // smaddl x24, w6, w10, x24               // .................................................................................*......................................................................................................
        // smlal2 v29.2d, v20.4s, v16.4s          // .........................................................................*..............................................................................................................
        // smaddl x26, w6, w11, x26               // .................................................................*......................................................................................................................
        // smlal v30.2d, v14.2s, v17.2s           // ...........................................................................*............................................................................................................
        // smaddl x27, w6, w12, x27               // ..............................................................*.........................................................................................................................
        // smull2 v31.2d, v20.4s, v17.4s          // .......................................................................................*................................................................................................
        // smull x28, w6, w13                     // ........................................................*...............................................................................................................................
        // smlal v27.2d, v20.2s, v15.2s           // .........................................................................................*..............................................................................................
        // smaddl x21, w7, w8, x21                // ...................................................................................*....................................................................................................
        // smlal2 v28.2d, v14.4s, v15.4s          // .................................................................................*......................................................................................................
        // smaddl x24, w7, w9, x24                // ..................................................................................*.....................................................................................................
        // smlal v29.2d, v20.2s, v16.2s           // ..........................................................................*.............................................................................................................
        // smaddl x26, w7, w10, x26               // ..................................................................*.....................................................................................................................
        // smlal2 v30.2d, v14.4s, v16.4s          // ...................................................................................*....................................................................................................
        // smaddl x27, w7, w11, x27               // ................................................................*.......................................................................................................................
        // smlal v31.2d, v20.2s, v17.2s           // ..........................................................................................*.............................................................................................
        // smaddl x28, w7, w12, x28               // ..........................................................*.............................................................................................................................
        // smull2 v21.2d, v14.4s, v17.4s          // ............................................................................................*...........................................................................................
        // smull x14, w7, w13                     // .........................................................*..............................................................................................................................
        // stp q28, q29, [x0, #480]               // ..............................................................................................*.........................................................................................
        // stp x24, x26, [x5, #240]               // ....................................................................................*...................................................................................................
        // stp q30, q31, [x0, #512]               // ...............................................................................................*........................................................................................
        // stp x27, x28, [x5, #256]               // ..................................................................*.....................................................................................................................
        // str q21, [x0, #544]                    // ................................................................................................*.......................................................................................
        // str x14, [x5, #272]                    // ..........................................................*.............................................................................................................................
        // ldp q18, q19, [x0, #96]                // ........................................................................*...............................................................................................................
        // ldp x1, x2, [x5, #48]                  // ...............................................................................*........................................................................................................
        // add v18.2d, v18.2d, v22.2d             // ............................................................................*...........................................................................................................
        // add x1, x1, x15                        // ...................................................................................*....................................................................................................
        // add v22.2d, v22.2d, v28.2d             // ........................................................................................*...............................................................................................
        // add x15, x15, x24                      // ......................................................................................*.................................................................................................
        // add v19.2d, v19.2d, v23.2d             // ...........................................................................*............................................................................................................
        // add x2, x2, x16                        // ...................................................................................*....................................................................................................
        // add v23.2d, v23.2d, v29.2d             // ..................................................................................*.....................................................................................................
        // add x16, x16, x26                      // ......................................................................................*.................................................................................................
        // stp q18, q19, [x0, #192]               // ............................................................................*...........................................................................................................
        // stp x1, x2, [x5, #96]                  // ....................................................................................*...................................................................................................
        // ldp q18, q19, [x0, #288]               // ......................................................................................*.................................................................................................
        // ldp x1, x2, [x5, #144]                 // ....................................................................................*...................................................................................................
        // add v18.2d, v18.2d, v22.2d             // ..........................................................................................*.............................................................................................
        // add x1, x1, x15                        // .......................................................................................*................................................................................................
        // add v19.2d, v19.2d, v23.2d             // .........................................................................................*..............................................................................................
        // add x2, x2, x16                        // .......................................................................................*................................................................................................
        // stp q18, q19, [x0, #288]               // ...........................................................................................*............................................................................................
        // stp x1, x2, [x5, #144]                 // ........................................................................................*...............................................................................................
        // ldp q18, q19, [x0, #128]               // .............................................................................*..........................................................................................................
        // ldp x1, x2, [x5, #64]                  // ..........................................................................*.............................................................................................................
        // add v18.2d, v18.2d, v24.2d             // ................................................................................*.......................................................................................................
        // add x1, x1, x17                        // .............................................................................*..........................................................................................................
        // add v24.2d, v24.2d, v30.2d             // .............................................................................................*..........................................................................................
        // add x17, x17, x27                      // ................................................................................*.......................................................................................................
        // add v19.2d, v19.2d, v25.2d             // ................................................................................*.......................................................................................................
        // add x2, x2, x19                        // ..............................................................................*.........................................................................................................
        // add v25.2d, v25.2d, v31.2d             // ...............................................................................................*........................................................................................
        // add x19, x19, x28                      // ................................................................................*.......................................................................................................
        // stp q18, q19, [x0, #224]               // .................................................................................*......................................................................................................
        // stp x1, x2, [x5, #112]                 // ...............................................................................*........................................................................................................
        // ldp q18, q19, [x0, #320]               // ...........................................................................................*............................................................................................
        // ldp x1, x2, [x5, #160]                 // .............................................................................................*..........................................................................................
        // add v18.2d, v18.2d, v24.2d             // .................................................................................................*......................................................................................
        // add x1, x1, x17                        // ................................................................................................*.......................................................................................
        // add v19.2d, v19.2d, v25.2d             // ...................................................................................................*....................................................................................
        // add x2, x2, x19                        // ................................................................................................*.......................................................................................
        // stp q18, q19, [x0, #320]               // .....................................................................................................*..................................................................................
        // stp x1, x2, [x5, #160]                 // .................................................................................................*......................................................................................
        // ldp q18, q19, [x0, #160]               // .....................................................................................................*..................................................................................
        // ldp x1, x2, [x5, #80]                  // ........................................................................................*...............................................................................................
        // add v18.2d, v18.2d, v26.2d             // ..........................................................................................................*.............................................................................
        // add x1, x1, x20                        // ...........................................................................................*............................................................................................
        // add v26.2d, v26.2d, v21.2d             // ............................................................................................................*...........................................................................
        // add x20, x20, x14                      // .............................................................................................*..........................................................................................
        // add v19.2d, v19.2d, v27.2d             // .........................................................................................................*..............................................................................
        // add x2, x2, x21                        // ............................................................................................*...........................................................................................
        // stp q18, q19, [x0, #256]               // .............................................................................................................*..........................................................................
        // stp x1, x2, [x5, #128]                 // ............................................................................................*...........................................................................................
        // ldp q18, q19, [x0, #352]               // .............................................................................................................*..........................................................................
        // ldp x1, x2, [x5, #176]                 // ..................................................................................................*.....................................................................................
        // add v18.2d, v18.2d, v26.2d             // .................................................................................................................*......................................................................
        // add x1, x1, x20                        // ....................................................................................................*...................................................................................
        // add v19.2d, v19.2d, v27.2d             // ................................................................................................................*.......................................................................
        // add x2, x2, x21                        // ......................................................................................................*.................................................................................
        // stp q18, q19, [x0, #352]               // ...................................................................................................................*....................................................................
        // stp x1, x2, [x5, #176]                 // .......................................................................................................*................................................................................
        // str q27, [x0, #464]                    // ......................................................................................................*.................................................................................
        // str x21, [x5, #232]                    // .................................................................................................*......................................................................................
        // sub v0.4s, v0.4s, v6.4s                // ...............................................................*........................................................................................................................
        // sub v12.4s, v6.4s, v12.4s              // .........................................................................*..............................................................................................................
        // sub v1.4s, v1.4s, v7.4s                // ...................................................................*....................................................................................................................
        // sub v13.4s, v7.4s, v13.4s              // ..............................................................................*.........................................................................................................
        // sub v2.4s, v2.4s, v8.4s                // ...................................................................*....................................................................................................................
        // sub v14.4s, v8.4s, v14.4s              // ................................................................................................*.......................................................................................
        // sub v3.4s, v3.4s, v9.4s                // ....................................................................*...................................................................................................................
        // sub v15.4s, v9.4s, v15.4s              // ..............................................................................................*.........................................................................................
        // sub v4.4s, v4.4s, v10.4s               // .....................................................................*..................................................................................................................
        // sub v16.4s, v10.4s, v16.4s             // .....................................................................................*..................................................................................................
        // sub v5.4s, v5.4s, v11.4s               // ......................................................................*.................................................................................................................
        // sub v17.4s, v11.4s, v17.4s             // ............................................................................................*...........................................................................................
        // ldp w1, w2, [x3, #96]                  // ........................................................................................................*...............................................................................
        // ldp w27, w28, [x3, #48]                // ...................................................................................................*....................................................................................
        // sub w1, w27, w1                        // ...........................................................................................................*............................................................................
        // sub w2, w28, w2                        // ...........................................................................................................*............................................................................
        // ldp w27, w28, [x3, #56]                // ...........................................................................................................*............................................................................
        // sub w8, w27, w8                        // ...............................................................................................................*........................................................................
        // sub w9, w28, w9                        // ...............................................................................................................*........................................................................
        // ldp w27, w28, [x3, #64]                // .......................................................................................*................................................................................................
        // sub w4, w27, w4                        // ..........................................................................................*.............................................................................................
        // sub w29, w28, w29                      // ..........................................................................................*.............................................................................................
        // ldp w27, w28, [x3, #72]                // .................................................................................*......................................................................................................
        // sub w10, w27, w10                      // ....................................................................................*...................................................................................................
        // sub w11, w28, w11                      // .....................................................................................*..................................................................................................
        // ldp w27, w28, [x3, #80]                // ...........................................................................................*............................................................................................
        // sub w6, w27, w6                        // ..............................................................................................*.........................................................................................
        // sub w7, w28, w7                        // .............................................................................................*..........................................................................................
        // ldp w27, w28, [x3, #88]                // ..............................................................................................*.........................................................................................
        // sub w12, w27, w12                      // ..................................................................................................*.....................................................................................
        // sub w13, w28, w13                      // .................................................................................................*......................................................................................
        // ldp q27, q28, [x0, #288]               // .................................................................................................................*......................................................................
        // ldp x21, x24, [x5, #144]               // ........................................................................................................*...............................................................................
        // ldp q29, q30, [x0, #320]               // .........................................................................................................*..............................................................................
        // ldp x26, x27, [x5, #160]               // ................................................................................................................*.......................................................................
        // ldp q31, q21, [x0, #352]               // ......................................................................................................................*.................................................................
        // ldp x28, x14, [x5, #176]               // ...............................................................................................................*........................................................................
        // ext v18.16b, v12.16b, v12.16b, #8      // ....................................................................................................................*...................................................................
        // ext v19.16b, v13.16b, v13.16b, #8      // ...................................................................................................................*....................................................................
        // ext v20.16b, v14.16b, v14.16b, #8      // ..................................................................................................*.....................................................................................
        // smlsl v27.2d, v12.2s, v15.2s           // ....................................................................................................................*...................................................................
        // smsubl x21, w1, w8, x21                // .................................................................................................................*......................................................................
        // smlsl2 v28.2d, v18.4s, v15.4s          // ..............................................................................................................................*.........................................................
        // smsubl x24, w1, w9, x24                // ................................................................................................................*.......................................................................
        // smlsl v29.2d, v12.2s, v16.2s           // ..............................................................................................................*.........................................................................
        // smsubl x26, w1, w10, x26               // ......................................................................................................................*.................................................................
        // smlsl2 v30.2d, v18.4s, v16.4s          // .......................................................................................................................*................................................................
        // smsubl x27, w1, w11, x27               // ......................................................................................................................*.................................................................
        // smlsl v31.2d, v12.2s, v17.2s           // ..........................................................................................................................*.............................................................
        // smsubl x28, w1, w12, x28               // .....................................................................................................................*..................................................................
        // smlsl2 v21.2d, v18.4s, v17.4s          // ..........................................................................................................................*.............................................................
        // smsubl x14, w1, w13, x14               // ...................................................................................................................*....................................................................
        // smlsl v28.2d, v18.2s, v15.2s           // ...............................................................................................................................*........................................................
        // smsubl x24, w2, w8, x24                // ..................................................................................................................*.....................................................................
        // smlsl2 v29.2d, v12.4s, v15.4s          // ................................................................................................................*.......................................................................
        // smsubl x26, w2, w9, x26                // .........................................................................................................................*..............................................................
        // smlsl v30.2d, v18.2s, v16.2s           // .......................................................................................................................*................................................................
        // smsubl x27, w2, w10, x27               // .......................................................................................................................*................................................................
        // smlsl2 v31.2d, v12.4s, v16.4s          // ...........................................................................................................................*............................................................
        // smsubl x28, w2, w11, x28               // ........................................................................................................................*...............................................................
        // smlsl v21.2d, v18.2s, v17.2s           // ...........................................................................................................................*............................................................
        // smsubl x14, w2, w12, x14               // ....................................................................................................................*...................................................................
        // smlsl2 v22.2d, v12.4s, v17.4s          // ...............................................................................................*........................................................................................
        // smsubl x15, w2, w13, x15               // ............................................................................................................*...........................................................................
        // smlsl v29.2d, v13.2s, v15.2s           // .................................................................................................................*......................................................................
        // smsubl x26, w4, w8, x26                // ..............................................................................................................................*.........................................................
        // smlsl2 v30.2d, v19.4s, v15.4s          // ........................................................................................................................*...............................................................
        // smsubl x27, w4, w9, x27                // ...........................................................................................................................*............................................................
        // smlsl v31.2d, v13.2s, v16.2s           // ............................................................................................................................*...........................................................
        // smsubl x28, w4, w10, x28               // .........................................................................................................................*..............................................................
        // smlsl2 v21.2d, v19.4s, v16.4s          // .....................................................................................................................................*..................................................
        // smsubl x14, w4, w11, x14               // .........................................................................................................................*..............................................................
        // smlsl v22.2d, v13.2s, v17.2s           // ...............................................................................................*........................................................................................
        // smsubl x15, w4, w12, x15               // .............................................................................................................*..........................................................................
        // smlsl2 v23.2d, v19.4s, v17.4s          // ....................................................................................................................*...................................................................
        // smsubl x16, w4, w13, x16               // ..................................................................................................*.....................................................................................
        // smlsl v30.2d, v19.2s, v15.2s           // .........................................................................................................................*..............................................................
        // smsubl x27, w29, w8, x27               // ...........................................................................................................................*............................................................
        // smlsl2 v31.2d, v13.4s, v15.4s          // .............................................................................................................................*..........................................................
        // smsubl x28, w29, w9, x28               // ..........................................................................................................................*.............................................................
        // smlsl v21.2d, v19.2s, v16.2s           // ......................................................................................................................................*.................................................
        // smsubl x14, w29, w10, x14              // ..............................................................................................................................*.........................................................
        // smlsl2 v22.2d, v13.4s, v16.4s          // ...................................................................................................*....................................................................................
        // smsubl x15, w29, w11, x15              // ..............................................................................................................*.........................................................................
        // smlsl v23.2d, v19.2s, v17.2s           // .....................................................................................................................*..................................................................
        // smsubl x16, w29, w12, x16              // ....................................................................................................*...................................................................................
        // smlsl2 v24.2d, v13.4s, v17.4s          // .....................................................................................................*..................................................................................
        // smsubl x17, w29, w13, x17              // ....................................................................................................*...................................................................................
        // smlsl v31.2d, v14.2s, v15.2s           // ................................................................................................................................*.......................................................
        // smsubl x28, w6, w8, x28                // .............................................................................................................................*..........................................................
        // smlsl2 v21.2d, v20.4s, v15.4s          // ........................................................................................................................................*...............................................
        // smsubl x14, w6, w9, x14                // ...............................................................................................................................*........................................................
        // smlsl v22.2d, v14.2s, v16.2s           // ......................................................................................................*.................................................................................
        // smsubl x15, w6, w10, x15               // ...............................................................................................................*........................................................................
        // smlsl2 v23.2d, v20.4s, v16.4s          // .............................................................................................................................*..........................................................
        // smsubl x16, w6, w11, x16               // .....................................................................................................*..................................................................................
        // smlsl v24.2d, v14.2s, v17.2s           // .......................................................................................................*................................................................................
        // smsubl x17, w6, w12, x17               // ......................................................................................................*.................................................................................
        // smlsl2 v25.2d, v20.4s, v17.4s          // .........................................................................................................*..............................................................................
        // smsubl x19, w6, w13, x19               // .........................................................................................................*..............................................................................
        // smlsl v21.2d, v20.2s, v15.2s           // .........................................................................................................................................*..............................................
        // smsubl x14, w7, w8, x14                // .................................................................................................................................*......................................................
        // smlsl2 v22.2d, v14.4s, v15.4s          // ........................................................................................................*...............................................................................
        // smsubl x15, w7, w9, x15                // ................................................................................................................................*.......................................................
        // smlsl v23.2d, v20.2s, v16.2s           // .............................................................................................................................*..........................................................
        // smsubl x16, w7, w10, x16               // ..........................................................................................................*.............................................................................
        // smlsl2 v24.2d, v14.4s, v16.4s          // ............................................................................................................*...........................................................................
        // smsubl x17, w7, w11, x17               // .......................................................................................................*................................................................................
        // smlsl v25.2d, v20.2s, v17.2s           // ..........................................................................................................*.............................................................................
        // smsubl x19, w7, w12, x19               // ...........................................................................................................*............................................................................
        // smlsl2 v26.2d, v14.4s, v17.4s          // ..................................................................................................................*.....................................................................
        // smsubl x20, w7, w13, x20               // ..........................................................................................................*.............................................................................
        // stp q21, q22, [x0, #368]               // ............................................................................................................................................*...........................................
        // stp x14, x15, [x5, #184]               // ...................................................................................................................................*....................................................
        // stp q23, q24, [x0, #400]               // ...............................................................................................................................*........................................................
        // stp x16, x17, [x5, #200]               // ............................................................................................................*...........................................................................
        // stp q25, q26, [x0, #432]               // .....................................................................................................................*..................................................................
        // stp x19, x20, [x5, #216]               // ..............................................................................................................*.........................................................................
        // add v6.4s, v0.4s, v12.4s               // ....................................................................................................*...................................................................................
        // add v7.4s, v1.4s, v13.4s               // ...................................................................................................*....................................................................................
        // add v8.4s, v2.4s, v14.4s               // ........................................................................................................*...............................................................................
        // add v9.4s, v3.4s, v15.4s               // ..............................................................................................................*.........................................................................
        // add v10.4s, v4.4s, v16.4s              // .............................................................................................................*..........................................................................
        // add v11.4s, v5.4s, v17.4s              // .......................................................................................................*................................................................................
        // ldp w1, w2, [x3, #0]                   // ..........................................................................................................................*.............................................................
        // ldp w17, w19, [x3, #96]                // ........................................................................................................................*...............................................................
        // sub w1, w1, w17                        // ............................................................................................................................*...........................................................
        // sub w2, w2, w19                        // ............................................................................................................................*...........................................................
        // ldp w8, w9, [x3, #8]                   // .................................................................................................................................*......................................................
        // ldp w17, w19, [x3, #104]               // ..................................................................................................................................*.....................................................
        // sub w8, w8, w17                        // ....................................................................................................................................*...................................................
        // sub w9, w9, w19                        // ....................................................................................................................................*...................................................
        // ldp w4, w29, [x3, #16]                 // ..............................................................................................................................*.........................................................
        // ldp w17, w19, [x3, #112]               // ............................................................................................................................*...........................................................
        // sub w4, w4, w17                        // ..................................................................................................................................*.....................................................
        // sub w29, w29, w19                      // .................................................................................................................................*......................................................
        // ldp w10, w11, [x3, #24]                // .....................................................................................................................................*..................................................
        // ldp w17, w19, [x3, #120]               // ........................................................................................................................................*...............................................
        // sub w10, w10, w17                      // .........................................................................................................................................*..............................................
        // sub w11, w11, w19                      // ..........................................................................................................................................*.............................................
        // ldp w6, w7, [x3, #32]                  // ..................................................................................................................................*.....................................................
        // ldp w17, w19, [x3, #128]               // .....................................................................................................................................*..................................................
        // sub w6, w6, w17                        // .......................................................................................................................................*................................................
        // sub w7, w7, w19                        // .......................................................................................................................................*................................................
        // ldp w12, w13, [x3, #40]                // .....................................................................................................................*..................................................................
        // ldp w17, w19, [x3, #136]               // ..................................................................................................................*.....................................................................
        // sub w12, w12, w17                      // .......................................................................................................................*................................................................
        // sub w13, w13, w19                      // ........................................................................................................................*...............................................................
        // ldp q21, q22, [x0, #192]               // ............................................................................................................................................*...........................................
        // ldp x14, x15, [x5, #96]                // ...................................................................................................................................*....................................................
        // ldp q23, q24, [x0, #224]               // ................................................................................................................................*.......................................................
        // ldp x16, x17, [x5, #112]               // ..........................................................................................................................................*.............................................
        // ldp q25, q26, [x0, #256]               // ......................................................................................................................*.................................................................
        // ldp x19, x20, [x5, #128]               // ...........................................................................................................................................*............................................
        // ext v18.16b, v6.16b, v6.16b, #8        // ...............................................................................................................................*........................................................
        // ext v19.16b, v7.16b, v7.16b, #8        // ......................................................................................................................................*.................................................
        // ext v20.16b, v8.16b, v8.16b, #8        // ...........................................................................................................................................*............................................
        // smlsl v21.2d, v6.2s, v9.2s             // .........................................................................................................................................................*..............................
        // smsubl x14, w1, w8, x14                // ......................................................................................................................................*.................................................
        // smlsl2 v22.2d, v18.4s, v9.4s           // ..................................................................................................................................................*.....................................
        // smsubl x15, w1, w9, x15                // .....................................................................................................................................*..................................................
        // smlsl v23.2d, v6.2s, v10.2s            // .......................................................................................................................................*................................................
        // smsubl x16, w1, w10, x16               // ................................................................................................................................................*.......................................
        // smlsl2 v24.2d, v18.4s, v10.4s          // ...................................................................................................................................*....................................................
        // smsubl x17, w1, w11, x17               // .............................................................................................................................................*..........................................
        // smlsl v25.2d, v6.2s, v11.2s            // ..................................................................................................................................*.....................................................
        // smsubl x19, w1, w12, x19               // ..............................................................................................................................................*.........................................
        // smlsl2 v26.2d, v18.4s, v11.4s          // ................................................................................................................................*.......................................................
        // smsubl x20, w1, w13, x20               // ..............................................................................................................................................*.........................................
        // smlsl v22.2d, v18.2s, v9.2s            // ...................................................................................................................................................*....................................
        // smsubl x15, w2, w8, x15                // ......................................................................................................................................*.................................................
        // smlsl2 v23.2d, v6.4s, v9.4s            // ..................................................................................................................................................................*.....................
        // smsubl x16, w2, w9, x16                // .................................................................................................................................................*......................................
        // smlsl v24.2d, v18.2s, v10.2s           // .............................................................................................................................................*..........................................
        // smsubl x17, w2, w10, x17               // ...............................................................................................................................................*........................................
        // smlsl2 v25.2d, v6.4s, v10.4s           // ..........................................................................................................................................*.............................................
        // smsubl x19, w2, w11, x19               // ...................................................................................................................................................*....................................
        // smlsl v26.2d, v18.2s, v11.2s           // ..............................................................................................................................................*.........................................
        // smsubl x20, w2, w12, x20               // .................................................................................................................................................*......................................
        // smlsl2 v27.2d, v6.4s, v11.4s           // .........................................................................................................................................*..............................................
        // smsubl x21, w2, w13, x21               // .................................................................................................................................*......................................................
        // smlsl v23.2d, v7.2s, v9.2s             // .......................................................................................................................................................................*................
        // smsubl x16, w4, w8, x16                // .........................................................................................................................................................*..............................
        // smlsl2 v24.2d, v19.4s, v9.4s           // .....................................................................................................................................................*..................................
        // smsubl x17, w4, w9, x17                // ..........................................................................................................................................................*.............................
        // smlsl v25.2d, v7.2s, v10.2s            // ............................................................................................................................................*...........................................
        // smsubl x19, w4, w10, x19               // .....................................................................................................................................................*..................................
        // smlsl2 v26.2d, v19.4s, v10.4s          // ..................................................................................................................................................*.....................................
        // smsubl x20, w4, w11, x20               // ..................................................................................................................................................*.....................................
        // smlsl v27.2d, v7.2s, v11.2s            // .......................................................................................................................................................*................................
        // smsubl x21, w4, w12, x21               // ...................................................................................................................................*....................................................
        // smlsl2 v28.2d, v19.4s, v11.4s          // ...............................................................................................................................................*........................................
        // smsubl x24, w4, w13, x24               // ....................................................................................................................................*...................................................
        // smlsl v24.2d, v19.2s, v9.2s            // ...................................................................................................................................................................*....................
        // smsubl x17, w29, w8, x17               // ..........................................................................................................................................................*.............................
        // smlsl2 v25.2d, v7.4s, v9.4s            // .............................................................................................................................................*..........................................
        // smsubl x19, w29, w9, x19               // ......................................................................................................................................................*.................................
        // smlsl v26.2d, v19.2s, v10.2s           // ....................................................................................................................................................*...................................
        // smsubl x20, w29, w10, x20              // ...................................................................................................................................................*....................................
        // smlsl2 v27.2d, v7.4s, v10.4s           // ........................................................................................................................................................*...............................
        // smsubl x21, w29, w11, x21              // ...........................................................................................................................................*............................................
        // smlsl v28.2d, v19.2s, v11.2s           // ................................................................................................................................................*.......................................
        // smsubl x24, w29, w12, x24              // .......................................................................................................................................*................................................
        // smlsl2 v29.2d, v7.4s, v11.4s           // ..................................................................................................................*.....................................................................
        // smsubl x26, w29, w13, x26              // ....................................................................................................................................*...................................................
        // smlsl v25.2d, v8.2s, v9.2s             // ..............................................................................................................................................*.........................................
        // smsubl x19, w6, w8, x19                // ......................................................................................................................................................*.................................
        // smlsl2 v26.2d, v20.4s, v9.4s           // ......................................................................................................................................................*.................................
        // smsubl x20, w6, w9, x20                // .......................................................................................................................................................*................................
        // smlsl v27.2d, v8.2s, v10.2s            // .........................................................................................................................................................*..............................
        // smsubl x21, w6, w10, x21               // .......................................................................................................................................................*................................
        // smlsl2 v28.2d, v20.4s, v10.4s          // .................................................................................................................................................*......................................
        // smsubl x24, w6, w11, x24               // ............................................................................................................................................*...........................................
        // smlsl v29.2d, v8.2s, v11.2s            // ...................................................................................................................*....................................................................
        // smsubl x26, w6, w12, x26               // ..........................................................................................................................................*.............................................
        // smlsl2 v30.2d, v20.4s, v11.4s          // ...............................................................................................................................................................*........................
        // smsubl x27, w6, w13, x27               // ........................................................................................................................................*...............................................
        // smlsl v26.2d, v20.2s, v9.2s            // ..............................................................................................................................................................*.........................
        // smsubl x20, w7, w8, x20                // ...........................................................................................................................................................*............................
        // smlsl2 v27.2d, v8.4s, v9.4s            // ...........................................................................................................................................................*............................
        // smsubl x21, w7, w9, x21                // ........................................................................................................................................................*...............................
        // smlsl v28.2d, v20.2s, v10.2s           // .................................................................................................................................................*......................................
        // smsubl x24, w7, w10, x24               // ...............................................................................................................................................*........................................
        // smlsl2 v29.2d, v8.4s, v10.4s           // ...............................................................................................................................................*........................................
        // smsubl x26, w7, w11, x26               // .............................................................................................................................................*..........................................
        // smlsl v30.2d, v20.2s, v11.2s           // ................................................................................................................................................................*.......................
        // smsubl x27, w7, w12, x27               // ........................................................................................................................................*...............................................
        // smlsl2 v31.2d, v8.4s, v11.4s           // ..............................................................................................................................................................*.........................
        // smsubl x28, w7, w13, x28               // .........................................................................................................................................*..............................................
        // stp q26, q27, [x0, #272]               // ................................................................................................................................................................*.......................
        // stp x20, x21, [x5, #136]               // .............................................................................................................................................................*..........................
        // stp q28, q29, [x0, #304]               // .....................................................................................................................................................*..................................
        // stp x24, x26, [x5, #152]               // ................................................................................................................................................*.......................................
        // stp q30, q31, [x0, #336]               // ...................................................................................................................................................................*....................
        // stp x27, x28, [x5, #168]               // ...........................................................................................................................................*............................................
        // ldp w1, w2, [x3, #0]                   // ....................................................................................................................................................*...................................
        // ldp w26, w27, [x3, #48]                // .....................................................................................................................................................*..................................
        // sub w1, w1, w26                        // ........................................................................................................................................................*...............................
        // sub w2, w2, w27                        // ........................................................................................................................................................*...............................
        // ldp w8, w9, [x3, #8]                   // ............................................................................................................................................................*...........................
        // ldp w26, w27, [x3, #56]                // ..................................................................................................................................................................*.....................
        // sub w8, w8, w26                        // .....................................................................................................................................................................*..................
        // sub w9, w9, w27                        // ......................................................................................................................................................................*.................
        // ldp w4, w29, [x3, #16]                 // ..........................................................................................................................................................*.............................
        // ldp w26, w27, [x3, #64]                // ............................................................................................................................................................*...........................
        // sub w4, w4, w26                        // ..............................................................................................................................................................*.........................
        // sub w29, w29, w27                      // ...............................................................................................................................................................*........................
        // ldp w10, w11, [x3, #24]                // .......................................................................................................................................................*................................
        // ldp w26, w27, [x3, #72]                // .........................................................................................................................................................*..............................
        // sub w10, w10, w26                      // ............................................................................................................................................................*...........................
        // sub w11, w11, w27                      // ............................................................................................................................................................*...........................
        // ldp w6, w7, [x3, #32]                  // ...........................................................................................................................................................*............................
        // ldp w26, w27, [x3, #80]                // ...............................................................................................................................................................*........................
        // sub w6, w6, w26                        // ..................................................................................................................................................................*.....................
        // sub w7, w7, w27                        // ..................................................................................................................................................................*.....................
        // ldp w12, w13, [x3, #40]                // ..................................................................................................................................................*.....................................
        // ldp w26, w27, [x3, #88]                // ................................................................................................................................................*.......................................
        // sub w12, w12, w26                      // ....................................................................................................................................................*...................................
        // sub w13, w13, w27                      // ....................................................................................................................................................*...................................
        // ldp q26, q27, [x0, #96]                // .................................................................................................................................................................*......................
        // ldp x20, x21, [x5, #48]                // .............................................................................................................................................................*..........................
        // ldp q28, q29, [x0, #128]               // ......................................................................................................................................................*.................................
        // ldp x24, x26, [x5, #64]                // .....................................................................................................................................................................*..................
        // ldp q30, q31, [x0, #160]               // ...................................................................................................................................................................*....................
        // ldp x27, x28, [x5, #80]                // ......................................................................................................................................................................*.................
        // ext v18.16b, v0.16b, v0.16b, #8        // ...................................................................................................................................................*....................................
        // ext v19.16b, v1.16b, v1.16b, #8        // ....................................................................................................................................................................*...................
        // ext v20.16b, v2.16b, v2.16b, #8        // ................................................................................................................................................................*.......................
        // smlsl v26.2d, v0.2s, v3.2s             // ....................................................................................................................................................................*...................
        // smsubl x20, w1, w8, x20                // ......................................................................................................................................................................*.................
        // smlsl2 v27.2d, v18.4s, v3.4s           // ....................................................................................................................................................................*...................
        // smsubl x21, w1, w9, x21                // .......................................................................................................................................................................*................
        // smlsl v28.2d, v0.2s, v4.2s             // ..........................................................................................................................................................*.............................
        // smsubl x24, w1, w10, x24               // ........................................................................................................................................................................*...............
        // smlsl2 v29.2d, v18.4s, v4.4s           // ...........................................................................................................................................................*............................
        // smsubl x26, w1, w11, x26               // .........................................................................................................................................................................*..............
        // smlsl v30.2d, v0.2s, v5.2s             // .......................................................................................................................................................................*................
        // smsubl x27, w1, w12, x27               // .........................................................................................................................................................................*..............
        // smlsl2 v31.2d, v18.4s, v5.4s           // ........................................................................................................................................................................*...............
        // smsubl x28, w1, w13, x28               // ..........................................................................................................................................................................*.............
        // smlsl v27.2d, v18.2s, v3.2s            // .....................................................................................................................................................................*..................
        // smsubl x21, w2, w8, x21                // .......................................................................................................................................................................*................
        // smlsl2 v28.2d, v0.4s, v3.4s            // .............................................................................................................................................................*..........................
        // smsubl x24, w2, w9, x24                // ..........................................................................................................................................................................*.............
        // smlsl v29.2d, v18.2s, v4.2s            // .................................................................................................................................................................*......................
        // smsubl x26, w2, w10, x26               // ...........................................................................................................................................................................*............
        // smlsl2 v30.2d, v0.4s, v4.4s            // ........................................................................................................................................................................*...............
        // smsubl x27, w2, w11, x27               // ...........................................................................................................................................................................*............
        // smlsl v31.2d, v18.2s, v5.2s            // .........................................................................................................................................................................*..............
        // smsubl x28, w2, w12, x28               // ............................................................................................................................................................................*...........
        // smlsl2 v21.2d, v0.4s, v5.4s            // ..............................................................................................................................................................*.........................
        // smsubl x14, w2, w13, x14               // .............................................................................................................................................................*..........................
        // smlsl v28.2d, v1.2s, v3.2s             // .................................................................................................................................................................*......................
        // smsubl x24, w4, w8, x24                // ............................................................................................................................................................................*...........
        // smlsl2 v29.2d, v19.4s, v3.4s           // ..........................................................................................................................................................................*.............
        // smsubl x26, w4, w9, x26                // .............................................................................................................................................................................*..........
        // smlsl v30.2d, v1.2s, v4.2s             // ..........................................................................................................................................................................*.............
        // smsubl x27, w4, w10, x27               // .............................................................................................................................................................................*..........
        // smlsl2 v31.2d, v19.4s, v4.4s           // ...........................................................................................................................................................................*............
        // smsubl x28, w4, w11, x28               // ..............................................................................................................................................................................*.........
        // smlsl v21.2d, v1.2s, v5.2s             // ...........................................................................................................................................................................*............
        // smsubl x14, w4, w12, x14               // ...............................................................................................................................................................*........................
        // smlsl2 v22.2d, v19.4s, v5.4s           // ............................................................................................................................................................................*...........
        // smsubl x15, w4, w13, x15               // ................................................................................................................................................................*.......................
        // smlsl v29.2d, v19.2s, v3.2s            // ............................................................................................................................................................................*...........
        // smsubl x26, w29, w8, x26               // ...............................................................................................................................................................................*........
        // smlsl2 v30.2d, v1.4s, v3.4s            // .............................................................................................................................................................................*..........
        // smsubl x27, w29, w9, x27               // ...............................................................................................................................................................................*........
        // smlsl v31.2d, v19.2s, v4.2s            // .............................................................................................................................................................................*..........
        // smsubl x28, w29, w10, x28              // ................................................................................................................................................................................*.......
        // smlsl2 v21.2d, v1.4s, v4.4s            // ..............................................................................................................................................................................*.........
        // smsubl x14, w29, w11, x14              // .................................................................................................................................................................*......................
        // smlsl v22.2d, v19.2s, v5.2s            // ..............................................................................................................................................................................*.........
        // smsubl x15, w29, w12, x15              // ...................................................................................................................................................................*....................
        // smlsl2 v23.2d, v1.4s, v5.4s            // ...............................................................................................................................................................................*........
        // smsubl x16, w29, w13, x16              // ....................................................................................................................................................................*...................
        // smlsl v30.2d, v2.2s, v3.2s             // ...............................................................................................................................................................................*........
        // smsubl x27, w6, w8, x27                // ................................................................................................................................................................................*.......
        // smlsl2 v31.2d, v20.4s, v3.4s           // ................................................................................................................................................................................*.......
        // smsubl x28, w6, w9, x28                // .................................................................................................................................................................................*......
        // smlsl v21.2d, v2.2s, v4.2s             // .................................................................................................................................................................................*......
        // smsubl x14, w6, w10, x14               // .....................................................................................................................................................................*..................
        // smlsl2 v22.2d, v20.4s, v4.4s           // .................................................................................................................................................................................*......
        // smsubl x15, w6, w11, x15               // ......................................................................................................................................................................*.................
        // smlsl v23.2d, v2.2s, v5.2s             // .................................................................................................................................................................................*......
        // smsubl x16, w6, w12, x16               // ..................................................................................................................................................................................*.....
        // smlsl2 v24.2d, v20.4s, v5.4s           // ..................................................................................................................................................................................*.....
        // smsubl x17, w6, w13, x17               // ..................................................................................................................................................................................*.....
        // smlsl v31.2d, v20.2s, v3.2s            // ..................................................................................................................................................................................*.....
        // smsubl x28, w7, w8, x28                // ...................................................................................................................................................................................*....
        // smlsl2 v21.2d, v2.4s, v3.4s            // ...................................................................................................................................................................................*....
        // smsubl x14, w7, w9, x14                // ...................................................................................................................................................................................*....
        // smlsl v22.2d, v20.2s, v4.2s            // ...................................................................................................................................................................................*....
        // smsubl x15, w7, w10, x15               // ....................................................................................................................................................................................*...
        // smlsl2 v23.2d, v2.4s, v4.4s            // ....................................................................................................................................................................................*...
        // smsubl x16, w7, w11, x16               // ....................................................................................................................................................................................*...
        // smlsl v24.2d, v20.2s, v5.2s            // .....................................................................................................................................................................................*..
        // smsubl x17, w7, w12, x17               // .....................................................................................................................................................................................*..
        // smlsl2 v25.2d, v2.4s, v5.4s            // ......................................................................................................................................................................................*.
        // smsubl x19, w7, w13, x19               // ......................................................................................................................................................................................*.
        // stp q26, q27, [x0, #96]                // ........................................................................................................................................................................*...............
        // stp x20, x21, [x5, #48]                // .........................................................................................................................................................................*..............
        // stp q28, q29, [x0, #128]               // ..............................................................................................................................................................................*.........
        // stp x24, x26, [x5, #64]                // ................................................................................................................................................................................*.......
        // stp q30, q31, [x0, #160]               // .....................................................................................................................................................................................*..
        // stp x27, x28, [x5, #80]                // ....................................................................................................................................................................................*...
        // stp q21, q22, [x0, #192]               // ......................................................................................................................................................................................*.
        // stp x14, x15, [x5, #96]                // .....................................................................................................................................................................................*..
        // stp q23, q24, [x0, #224]               // .......................................................................................................................................................................................*
        // stp x16, x17, [x5, #112]               // ......................................................................................................................................................................................*.
        // str q25, [x0, #256]                    // .......................................................................................................................................................................................*
        // str x19, [x5, #128]                    // .......................................................................................................................................................................................*

slothy_zone40_end:
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
.text
.p2align 5
.Lwk_local_difference_pack:
    stp x19, x20, [sp, #-32]!
    str x21, [sp, #16]
    mov x19, x4
    mov x20, x3
    adr x21, .Lwk_difference_radix
    mov x4, #0
    ldp q30, q31, [x21]
    mov x9, #0
    mov x10, #0
    movi v0.4s, #0
    mov x12, #0
    ldr q16, [x20, #128]
    sub x29, x1, #1, lsl #12
    sub x29, x29, #3536
    ldp x6, x11, [x29, #0]
    ldr x5, [x29, #560]
    ldr q17, [x19, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v17.4s
    sub x8, x5, x11
    srshl v1.4s, v16.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q16, [x20, #272]
    ldr q17, [x19, #272]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    sub v16.4s, v16.4s, v17.4s
    ldr x5, [x29, #568]
    sub x5, x5, x6
    srshl v2.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ldr q16, [x20, #416]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q17, [x19, #416]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v17.4s
    add x14, x6, x8, asr #28
    srshl v3.4s, v16.4s, v30.4s
    ldp x6, x11, [x29, #32]
    ldr x5, [x29, #576]
    movi v4.4s, #0
    sub x5, x5, x6
    ldr q16, [x19, #704]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q17, [x20, #704]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v17.4s
    srshl v5.4s, v16.4s, v30.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #48]
    ldr q16, [x19, #848]
    ldr x5, [x29, #584]
    ldr q17, [x20, #848]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v16.4s, v17.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    srshl v6.4s, v16.4s, v30.4s
    add x6, x6, x5, lsl #29
    ldr q16, [x19, #992]
    add x16, x6, x8, asr #28
    ldr q17, [x20, #992]
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    sub v16.4s, v16.4s, v17.4s
    add x10, x14, x10, asr #57
    srshl v7.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q16, [x20, #0]
    ubfx x4, x10, #7, #50
    ldr q24, [x19, #0]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #50
    sub v16.4s, v16.4s, v24.4s
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    srshl v8.4s, v16.4s, v30.4s
    add x10, x16, x10, asr #57
    ext v25.16b, v0.16b, v8.16b, #12
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    add v0.4s, v16.4s, v25.4s
    ubfx x4, x10, #21, #36
    mls v0.4s, v8.4s, v31.4s
    ldp x6, x11, [x29, #64]
    ldr x5, [x29, #592]
    str q0, [x20, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q17, [x20, #144]
    sub x8, x5, x11
    ldr q24, [x19, #144]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v17.4s, v17.4s, v24.4s
    add x13, x6, x9, asr #28
    srshl v9.4s, v17.4s, v30.4s
    ldp x6, x12, [x29, #80]
    ext v25.16b, v1.16b, v9.16b, #12
    ldr x5, [x29, #600]
    sub x5, x5, x6
    add v1.4s, v17.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v1.4s, v9.4s, v31.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    str q1, [x20, #144]
    add x6, x6, x5, lsl #29
    ldr q18, [x20, #288]
    add x14, x6, x8, asr #28
    ldr q24, [x19, #288]
    ldp x6, x11, [x29, #96]
    ldr x5, [x29, #608]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v2.4s, v18.4s, v25.4s
    mls v2.4s, v10.4s, v31.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #112]
    str q2, [x20, #288]
    ldr x5, [x29, #616]
    sub x5, x5, x6
    ldr q19, [x20, #432]
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #432]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v11.4s, v19.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    add v3.4s, v19.4s, v25.4s
    str x4, [x0, #24]
    mls v3.4s, v11.4s, v31.4s
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    str q3, [x20, #432]
    orr x4, x4, x10, lsl #29
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    sub v22.4s, v3.4s, v2.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    sub v23.4s, v2.4s, v0.4s
    str x4, [x0, #40]
    sub v24.4s, v3.4s, v1.4s
    ubfx x4, x10, #42, #15
    add x10, x16, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    str q21, [x20, #1152]
    ubfx x4, x10, #49, #8
    str q22, [x20, #1296]
    ldp x6, x11, [x29, #128]
    ldr x5, [x29, #624]
    str q23, [x20, #1440]
    sub x5, x5, x6
    str q24, [x20, #1584]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q25, [x20, #1728]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q16, [x19, #576]
    ldr q24, [x20, #576]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #144]
    sub v16.4s, v16.4s, v24.4s
    ldr x5, [x29, #632]
    srshl v12.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v4.16b, v12.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v16.4s, v12.4s, v31.4s
    add x14, x6, x8, asr #28
    str q16, [x20, #576]
    ldp x6, x11, [x29, #160]
    ldr x5, [x29, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    addp v0.4s, v0.4s, v16.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #176]
    str q0, [x25, #0]
    ldr x5, [x29, #648]
    ldr q17, [x19, #720]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #720]
    sub x9, x5, x12
    sub v17.4s, v17.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    add x10, x13, x10, asr #57
    add v17.4s, v17.4s, v25.4s
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    mls v17.4s, v13.4s, v31.4s
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    str q17, [x20, #720]
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    addp v1.4s, v1.4s, v17.4s
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    str q1, [x25, #144]
    ldp x6, x11, [x29, #192]
    ldr x5, [x29, #656]
    ldr q18, [x19, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #864]
    sub x8, x5, x11
    sub v18.4s, v18.4s, v24.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #208]
    add v18.4s, v18.4s, v25.4s
    ldr x5, [x29, #664]
    sub x5, x5, x6
    mls v18.4s, v14.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q18, [x20, #864]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x29, #224]
    ldr x5, [x29, #672]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x25, #288]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q19, [x19, #1008]
    ldr q24, [x20, #1008]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #240]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x29, #680]
    srshl v15.4s, v19.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v7.16b, v15.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v19.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v19.4s, v15.4s, v31.4s
    add x16, x6, x8, asr #28
    str q19, [x20, #1008]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    addp v3.4s, v3.4s, v19.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q3, [x25, #432]
    str x4, [x0, #96]
    sub v21.4s, v17.4s, v16.4s
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #23
    sub v23.4s, v18.4s, v16.4s
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    sub v24.4s, v19.4s, v17.4s
    ldp x6, x11, [x29, #256]
    ldr x5, [x29, #688]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x20, #1872]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q22, [x20, #2016]
    and x5, x8, #0xfffffff
    str q23, [x20, #2160]
    add x6, x6, x5, lsl #29
    str q24, [x20, #2304]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x29, #272]
    str q25, [x20, #2448]
    ldr x5, [x29, #696]
    sub v21.4s, v1.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #576]
    add x14, x6, x8, asr #28
    sub v21.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q21, [x25, #720]
    and x5, x8, #0xfffffff
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #152]
    str q21, [x25, #864]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q21, [x25, #1008]
    add x10, x13, x10, asr #57
    ldr q16, [x20, #16]
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ldr q24, [x19, #16]
    ubfx x4, x10, #48, #9
    sub v16.4s, v16.4s, v24.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #9
    srshl v0.4s, v16.4s, v30.4s
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    ext v25.16b, v8.16b, v0.16b, #12
    add x10, x15, x10, asr #57
    add v8.4s, v16.4s, v25.4s
    bfi x4, x10, #2, #57
    add x10, x16, x10, asr #57
    mls v8.4s, v0.4s, v31.4s
    orr x4, x4, x10, lsl #59
    str q8, [x20, #16]
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldr q17, [x20, #160]
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #160]
    ldr q24, [x19, #160]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    srshl v1.4s, v17.4s, v30.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v25.16b, v9.16b, v1.16b, #12
    add v9.4s, v17.4s, v25.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    mls v9.4s, v1.4s, v31.4s
    ldr x5, [x2, #168]
    str q9, [x20, #160]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q18, [x20, #304]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q24, [x19, #304]
    add x6, x6, x5, lsl #29
    sub v18.4s, v18.4s, v24.4s
    add x14, x6, x8, asr #28
    srshl v2.4s, v18.4s, v30.4s
    ldp x6, x11, [x1, #352]
    ext v25.16b, v10.16b, v2.16b, #12
    ldr x5, [x2, #176]
    sub x5, x5, x6
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    mls v10.4s, v2.4s, v31.4s
    and x5, x8, #0xfffffff
    str q10, [x20, #304]
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #448]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    ldr q24, [x19, #448]
    ldr x5, [x2, #184]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v3.4s, v19.4s, v30.4s
    sub x9, x5, x12
    ext v25.16b, v11.16b, v3.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v11.4s, v19.4s, v25.4s
    add x16, x6, x8, asr #28
    mls v11.4s, v3.4s, v31.4s
    add x10, x13, x10, asr #57
    str q11, [x20, #448]
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    sub v21.4s, v9.4s, v8.4s
    ubfx x4, x10, #12, #45
    add x10, x14, x10, asr #57
    sub v22.4s, v11.4s, v10.4s
    orr x4, x4, x10, lsl #45
    sub v23.4s, v10.4s, v8.4s
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    sub v24.4s, v11.4s, v9.4s
    add x10, x15, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    str q21, [x20, #1168]
    ubfx x4, x10, #26, #31
    add x10, x16, x10, asr #57
    str q22, [x20, #1312]
    orr x4, x4, x10, lsl #31
    str q23, [x20, #1456]
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    str q24, [x20, #1600]
    ldp x6, x11, [x1, #384]
    str q25, [x20, #1744]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    ldr q16, [x19, #592]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #592]
    and x5, x8, #0xfffffff
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v4.4s, v16.4s, v30.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    ext v25.16b, v12.16b, v4.16b, #12
    ldr x5, [x2, #200]
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v16.4s, v4.4s, v31.4s
    sub x9, x5, x12
    str q16, [x20, #592]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    addp v8.4s, v8.4s, v16.4s
    ldr x5, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q8, [x25, #16]
    add x6, x6, x5, lsl #29
    ldr q17, [x19, #736]
    add x15, x6, x9, asr #28
    ldr q24, [x20, #736]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #216]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x9, x5, x12
    ext v25.16b, v13.16b, v5.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    mls v17.4s, v5.4s, v31.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q17, [x20, #736]
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v9.4s, v9.4s, v17.4s
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    str q9, [x25, #160]
    ubfx x4, x10, #54, #3
    ldr q18, [x19, #880]
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    ldr q24, [x20, #880]
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v6.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v14.16b, v6.16b, #12
    and x5, x8, #0xfffffff
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v18.4s, v6.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    str q18, [x20, #880]
    ldr x5, [x2, #232]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    addp v10.4s, v10.4s, v18.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    str q10, [x25, #304]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    ldr q19, [x19, #1024]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #1024]
    and x5, x8, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    add x15, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #248]
    add v19.4s, v19.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v19.4s, v7.4s, v31.4s
    sub x9, x5, x12
    str q19, [x20, #1024]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    addp v11.4s, v11.4s, v19.4s
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q11, [x25, #448]
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    sub v21.4s, v17.4s, v16.4s
    add x10, x15, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #46
    str x4, [x0, #208]
    sub v23.4s, v18.4s, v16.4s
    ubfx x4, x10, #18, #39
    sub v24.4s, v19.4s, v17.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v25.4s, v22.4s, v21.4s
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    str q21, [x20, #1888]
    add x1, x1, #512
    str q22, [x20, #2032]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    str q23, [x20, #2176]
    sub x5, x5, x6
    str q24, [x20, #2320]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q25, [x20, #2464]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v9.4s, v8.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    str q21, [x25, #592]
    add x6, x6, x11, lsl #1
    sub v21.4s, v11.4s, v10.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    str q21, [x25, #736]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    sub v21.4s, v10.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #880]
    sub v21.4s, v11.4s, v9.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    str q21, [x25, #1024]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ldr q16, [x20, #32]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #32]
    add x16, x6, x8, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x13, x10, asr #57
    srshl v8.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ext v25.16b, v0.16b, v8.16b, #12
    ubfx x4, x10, #32, #25
    add x10, x14, x10, asr #57
    add v0.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #25
    mls v0.4s, v8.4s, v31.4s
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    str q0, [x20, #32]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #18
    ldr q17, [x20, #176]
    str x4, [x0, #240]
    ldr q24, [x19, #176]
    ubfx x4, x10, #46, #11
    add x10, x16, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #11
    srshl v9.4s, v17.4s, v30.4s
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q1, [x20, #176]
    and x5, x8, #0xfffffff
    ldr q18, [x20, #320]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #320]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #296]
    srshl v10.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v2.16b, v10.16b, #12
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add v2.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v2.4s, v10.4s, v31.4s
    add x14, x6, x8, asr #28
    str q2, [x20, #320]
    ldp x6, x11, [x1, #96]
    ldr q19, [x20, #464]
    ldr x5, [x2, #304]
    sub x5, x5, x6
    ldr q24, [x19, #464]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v19.4s, v19.4s, v24.4s
    and x5, x8, #0xfffffff
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v3.16b, v11.16b, #12
    add x15, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    mls v3.4s, v11.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q3, [x20, #464]
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x16, x6, x8, asr #28
    sub v23.4s, v2.4s, v0.4s
    add x10, x13, x10, asr #57
    sub v24.4s, v3.4s, v1.4s
    bfi x4, x10, #4, #57
    add x10, x14, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #61
    str q21, [x20, #1184]
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    str q22, [x20, #1328]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #54
    str q23, [x20, #1472]
    str x4, [x0, #264]
    str q24, [x20, #1616]
    ubfx x4, x10, #10, #47
    add x10, x16, x10, asr #57
    str q25, [x20, #1760]
    orr x4, x4, x10, lsl #47
    ldr q16, [x19, #608]
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldr q24, [x20, #608]
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #320]
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x6
    srshl v12.4s, v16.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v4.16b, v12.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v16.4s, v16.4s, v25.4s
    mls v16.4s, v12.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    str q16, [x20, #608]
    ldr x5, [x2, #328]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    addp v0.4s, v0.4s, v16.4s
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    str q0, [x25, #32]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    ldr q17, [x19, #752]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ldr q24, [x20, #752]
    and x5, x8, #0xfffffff
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    ext v25.16b, v5.16b, v13.16b, #12
    ldr x5, [x2, #344]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v17.4s, v13.4s, v31.4s
    sub x9, x5, x12
    str q17, [x20, #752]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    addp v1.4s, v1.4s, v17.4s
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    str q1, [x25, #176]
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    ldr q18, [x19, #896]
    add x10, x15, x10, asr #57
    ldr q24, [x20, #896]
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #38, #19
    add x10, x16, x10, asr #57
    srshl v14.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #19
    ext v25.16b, v6.16b, v14.16b, #12
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    add v18.4s, v18.4s, v25.4s
    ldp x6, x11, [x1, #192]
    mls v18.4s, v14.4s, v31.4s
    ldr x5, [x2, #352]
    sub x5, x5, x6
    str q18, [x20, #896]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    addp v2.4s, v2.4s, v18.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q2, [x25, #320]
    sub x9, x5, x12
    ldr q19, [x19, #1040]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #1040]
    add x14, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    ldp x6, x11, [x1, #224]
    srshl v15.4s, v19.4s, v30.4s
    ldr x5, [x2, #368]
    sub x5, x5, x6
    ext v25.16b, v7.16b, v15.16b, #12
    add x6, x6, x12, lsl #1
    add v19.4s, v19.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q19, [x20, #1040]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x25, #464]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v21.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    sub v22.4s, v19.4s, v18.4s
    ubfx x4, x10, #52, #5
    sub v23.4s, v18.4s, v16.4s
    add x10, x14, x10, asr #57
    bfi x4, x10, #5, #57
    sub v24.4s, v19.4s, v17.4s
    add x10, x15, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    str q21, [x20, #1904]
    ubfx x4, x10, #2, #55
    add x10, x16, x10, asr #57
    str q22, [x20, #2048]
    orr x4, x4, x10, lsl #55
    str q23, [x20, #2192]
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    str q24, [x20, #2336]
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #384]
    str q25, [x20, #2480]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #608]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub v21.4s, v3.4s, v2.4s
    ldr x5, [x2, #392]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x25, #752]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v2.4s, v0.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    str q21, [x25, #896]
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    sub v21.4s, v3.4s, v1.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1040]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #408]
    ldr q16, [x20, #48]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #48]
    sub x9, x5, x12
    sub v16.4s, v16.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    add v8.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    mls v8.4s, v0.4s, v31.4s
    ubfx x4, x10, #16, #41
    str q8, [x20, #48]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q17, [x20, #192]
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldr q24, [x19, #192]
    add x10, x15, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    srshl v1.4s, v17.4s, v30.4s
    ubfx x4, x10, #30, #27
    ext v25.16b, v9.16b, v1.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #27
    add v9.4s, v17.4s, v25.4s
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    mls v9.4s, v1.4s, v31.4s
    ldp x6, x11, [x1, #320]
    str q9, [x20, #192]
    ldr x5, [x2, #416]
    sub x5, x5, x6
    ldr q18, [x20, #336]
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #336]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v2.4s, v18.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v10.16b, v2.16b, #12
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #424]
    add v10.4s, v18.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v10.4s, v2.4s, v31.4s
    sub x9, x5, x12
    str q10, [x20, #336]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #480]
    ldr q24, [x19, #480]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #432]
    sub x5, x5, x6
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x12, lsl #1
    ext v25.16b, v11.16b, v3.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v11.4s, v3.4s, v31.4s
    add x15, x6, x9, asr #28
    str q11, [x20, #480]
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #440]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    sub v22.4s, v11.4s, v10.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v10.4s, v8.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v24.4s, v11.4s, v9.4s
    sub v25.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x20, #1200]
    orr x4, x4, x10, lsl #20
    str q22, [x20, #1344]
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    str q23, [x20, #1488]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    str q24, [x20, #1632]
    str x4, [x0, #376]
    str q25, [x20, #1776]
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    ldr q16, [x19, #624]
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    ldr q24, [x20, #624]
    orr x4, x4, x10, lsl #63
    sub v16.4s, v16.4s, v24.4s
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    srshl v4.4s, v16.4s, v30.4s
    ldp x6, x11, [x1, #384]
    ext v25.16b, v12.16b, v4.16b, #12
    ldr x5, [x2, #448]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    mls v16.4s, v4.4s, v31.4s
    and x5, x8, #0xfffffff
    str q16, [x20, #624]
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #456]
    addp v8.4s, v8.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q8, [x25, #48]
    add x14, x6, x8, asr #28
    ldr q17, [x19, #768]
    ldp x6, x11, [x1, #416]
    ldr q24, [x20, #768]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v25.16b, v13.16b, v5.16b, #12
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    add x15, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #472]
    str q17, [x20, #768]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    addp v9.4s, v9.4s, v17.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    str q9, [x25, #192]
    ubfx x4, x10, #8, #49
    ldr q18, [x19, #912]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldr q24, [x20, #912]
    str x4, [x0, #400]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #15, #42
    add x10, x15, x10, asr #57
    srshl v6.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ext v25.16b, v14.16b, v6.16b, #12
    ubfx x4, x10, #22, #35
    add v18.4s, v18.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #35
    mls v18.4s, v6.4s, v31.4s
    str x4, [x0, #416]
    str q18, [x20, #912]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v10.4s, v10.4s, v18.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q10, [x25, #336]
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #488]
    ldr q19, [x19, #1056]
    sub x5, x5, x6
    ldr q24, [x20, #1056]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v19.4s, v19.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    ext v25.16b, v15.16b, v7.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    add v19.4s, v19.4s, v25.4s
    ldr x5, [x2, #496]
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1056]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q11, [x25, #480]
    and x5, x9, #0xfffffff
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v19.4s, v18.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v23.4s, v18.4s, v16.4s
    orr x4, x4, x10, lsl #28
    sub v24.4s, v19.4s, v17.4s
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    sub v25.4s, v22.4s, v21.4s
    add x10, x14, x10, asr #57
    str q21, [x20, #1920]
    orr x4, x4, x10, lsl #21
    str x4, [x0, #432]
    str q22, [x20, #2064]
    ubfx x4, x10, #43, #14
    add x10, x15, x10, asr #57
    str q23, [x20, #2208]
    orr x4, x4, x10, lsl #14
    str q24, [x20, #2352]
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    str q25, [x20, #2496]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #7
    sub v21.4s, v9.4s, v8.4s
    str x4, [x0, #448]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q21, [x25, #624]
    ldr x5, [x2, #512]
    sub x5, x5, x6
    sub v21.4s, v11.4s, v10.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #768]
    add x13, x6, x9, asr #28
    sub v21.4s, v10.4s, v8.4s
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x25, #912]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v21.4s, v11.4s, v9.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    str q21, [x25, #1056]
    ldr x5, [x2, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #64]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x19, #64]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #536]
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v0.4s, v16.4s, v25.4s
    sub x9, x5, x12
    mls v0.4s, v8.4s, v31.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q0, [x20, #64]
    ldr q17, [x20, #208]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q24, [x19, #208]
    bfi x4, x10, #0, #57
    add x10, x14, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #57
    srshl v9.4s, v17.4s, v30.4s
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ext v25.16b, v1.16b, v9.16b, #12
    add x10, x15, x10, asr #57
    add v1.4s, v17.4s, v25.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    mls v1.4s, v9.4s, v31.4s
    ubfx x4, x10, #14, #43
    add x10, x16, x10, asr #57
    str q1, [x20, #208]
    orr x4, x4, x10, lsl #43
    ldr q18, [x20, #352]
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldr q24, [x19, #352]
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #544]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    and x5, x8, #0xfffffff
    add v2.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v2.4s, v10.4s, v31.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    str q2, [x20, #352]
    ldr x5, [x2, #552]
    ldr q19, [x20, #496]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #496]
    sub x9, x5, x12
    sub v19.4s, v19.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v11.4s, v19.4s, v30.4s
    add x14, x6, x8, asr #28
    ext v25.16b, v3.16b, v11.16b, #12
    ldp x6, x11, [x1, #96]
    add v3.4s, v19.4s, v25.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q3, [x20, #496]
    and x5, x8, #0xfffffff
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x15, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #568]
    sub v24.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x9, x5, x12
    str q21, [x20, #1216]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q22, [x20, #1360]
    str q23, [x20, #1504]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q24, [x20, #1648]
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    str q25, [x20, #1792]
    ubfx x4, x10, #28, #29
    ldr q16, [x19, #640]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldr q24, [x20, #640]
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    sub v16.4s, v16.4s, v24.4s
    add x10, x15, x10, asr #57
    srshl v12.4s, v16.4s, v30.4s
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ext v25.16b, v4.16b, v12.16b, #12
    ubfx x4, x10, #42, #15
    add v16.4s, v16.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    mls v16.4s, v12.4s, v31.4s
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    str q16, [x20, #640]
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #576]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v0.4s, v0.4s, v16.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q0, [x25, #64]
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #584]
    ldr q17, [x19, #784]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #784]
    sub x9, x5, x12
    sub v17.4s, v17.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    ext v25.16b, v5.16b, v13.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    add v17.4s, v17.4s, v25.4s
    ldr x5, [x2, #592]
    sub x5, x5, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q17, [x20, #784]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #600]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x25, #208]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q18, [x19, #928]
    ldr q24, [x20, #928]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v18.4s, v18.4s, v24.4s
    orr x4, x4, x10, lsl #8
    srshl v14.4s, v18.4s, v30.4s
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ext v25.16b, v6.16b, v14.16b, #12
    add x10, x14, x10, asr #57
    bfi x4, x10, #1, #57
    add v18.4s, v18.4s, v25.4s
    add x10, x15, x10, asr #57
    mls v18.4s, v14.4s, v31.4s
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    str q18, [x20, #928]
    ubfx x4, x10, #6, #51
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #608]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    str q2, [x25, #352]
    and x5, x8, #0xfffffff
    ldr q19, [x19, #1072]
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #1072]
    add x13, x6, x9, asr #28
    sub v19.4s, v19.4s, v24.4s
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #616]
    srshl v15.4s, v19.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v7.16b, v15.16b, #12
    sub x9, x5, x12
    add v19.4s, v19.4s, v25.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    mls v19.4s, v15.4s, v31.4s
    str q19, [x20, #1072]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    str q3, [x25, #496]
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #632]
    sub v21.4s, v17.4s, v16.4s
    sub x5, x5, x6
    sub v22.4s, v19.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v18.4s, v16.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v24.4s, v19.4s, v17.4s
    sub v25.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x20, #1936]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    str q22, [x20, #2080]
    ubfx x4, x10, #20, #37
    str q23, [x20, #2224]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q24, [x20, #2368]
    str x4, [x0, #544]
    str q25, [x20, #2512]
    ubfx x4, x10, #27, #30
    add x10, x15, x10, asr #57
    sub v21.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q21, [x25, #640]
    str x4, [x0, #560]
    sub v21.4s, v3.4s, v2.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x25, #784]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #648]
    str q21, [x25, #928]
    sub x5, x5, x6
    sub v21.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1072]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldr q16, [x20, #80]
    ldr x5, [x2, #656]
    ldr q24, [x19, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v8.16b, v0.16b, #12
    add x15, x6, x9, asr #28
    add v8.4s, v16.4s, v25.4s
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #664]
    mls v8.4s, v0.4s, v31.4s
    sub x5, x5, x6
    str q8, [x20, #80]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q17, [x20, #224]
    and x5, x9, #0xfffffff
    ldr q24, [x19, #224]
    add x6, x6, x5, lsl #29
    sub v17.4s, v17.4s, v24.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    srshl v1.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #16
    ext v25.16b, v9.16b, v1.16b, #12
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    add v9.4s, v17.4s, v25.4s
    add x10, x14, x10, asr #57
    mls v9.4s, v1.4s, v31.4s
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    str q9, [x20, #224]
    ubfx x4, x10, #55, #2
    add x10, x15, x10, asr #57
    ldr q18, [x20, #368]
    bfi x4, x10, #2, #57
    ldr q24, [x19, #368]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #59
    sub v18.4s, v18.4s, v24.4s
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    srshl v2.4s, v18.4s, v30.4s
    ldp x6, x11, [x1, #320]
    ext v25.16b, v10.16b, v2.16b, #12
    ldr x5, [x2, #672]
    sub x5, x5, x6
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x12, lsl #1
    mls v10.4s, v2.4s, v31.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q10, [x20, #368]
    add x6, x6, x5, lsl #29
    ldr q19, [x20, #512]
    add x13, x6, x9, asr #28
    ldr q24, [x19, #512]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #680]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x6
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v11.16b, v3.16b, #12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add v11.4s, v19.4s, v25.4s
    mls v11.4s, v3.4s, v31.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    str q11, [x20, #512]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v11.4s, v10.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v23.4s, v10.4s, v8.4s
    add x6, x6, x5, lsl #29
    sub v24.4s, v11.4s, v9.4s
    add x15, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #696]
    str q21, [x20, #1232]
    sub x5, x5, x6
    str q22, [x20, #1376]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q23, [x20, #1520]
    and x5, x9, #0xfffffff
    str q24, [x20, #1664]
    add x6, x6, x5, lsl #29
    str q25, [x20, #1808]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q16, [x19, #656]
    orr x4, x4, x10, lsl #52
    ldr q24, [x20, #656]
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    sub v16.4s, v16.4s, v24.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #45
    srshl v4.4s, v16.4s, v30.4s
    str x4, [x0, #600]
    ext v25.16b, v12.16b, v4.16b, #12
    ubfx x4, x10, #19, #38
    add x10, x15, x10, asr #57
    add v16.4s, v16.4s, v25.4s
    orr x4, x4, x10, lsl #38
    mls v16.4s, v4.4s, v31.4s
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    str q16, [x20, #656]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    addp v8.4s, v8.4s, v16.4s
    ldr x5, [x2, #704]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q8, [x25, #80]
    add x6, x6, x5, lsl #29
    ldr q17, [x19, #800]
    add x13, x6, x9, asr #28
    ldr q24, [x20, #800]
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #712]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    srshl v5.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v13.16b, v5.16b, #12
    and x5, x9, #0xfffffff
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v17.4s, v5.4s, v31.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    str q17, [x20, #800]
    ldr x5, [x2, #720]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x5, lsl #29
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    str q9, [x25, #224]
    ldr x5, [x2, #728]
    sub x5, x5, x6
    ldr q18, [x19, #944]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x20, #944]
    and x5, x9, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v6.4s, v18.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v14.16b, v6.16b, #12
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #24
    add v18.4s, v18.4s, v25.4s
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    mls v18.4s, v6.4s, v31.4s
    add x10, x14, x10, asr #57
    str q18, [x20, #944]
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #10
    addp v10.4s, v10.4s, v18.4s
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    str q10, [x25, #368]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    ldr q19, [x19, #1088]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #1088]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v7.4s, v19.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    add v19.4s, v19.4s, v25.4s
    sub x5, x5, x6
    mls v19.4s, v7.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q19, [x20, #1088]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    addp v11.4s, v11.4s, v19.4s
    ldr x5, [x2, #752]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q11, [x25, #512]
    add x6, x6, x5, lsl #29
    sub v21.4s, v17.4s, v16.4s
    add x15, x6, x9, asr #28
    sub v22.4s, v19.4s, v18.4s
    ldp x6, x12, [x1, #496]
    sub v23.4s, v18.4s, v16.4s
    ldr x5, [x2, #760]
    sub x5, x5, x6
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v25.4s, v22.4s, v21.4s
    and x5, x9, #0xfffffff
    str q21, [x20, #1952]
    add x6, x6, x5, lsl #29
    str q22, [x20, #2096]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q23, [x20, #2240]
    orr x4, x4, x10, lsl #60
    str q24, [x20, #2384]
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    str q25, [x20, #2528]
    add x10, x14, x10, asr #57
    sub v21.4s, v9.4s, v8.4s
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q21, [x25, #656]
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    sub v21.4s, v11.4s, v10.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q21, [x25, #800]
    ldp x6, x11, [x1, #0]
    sub v21.4s, v10.4s, v8.4s
    ldr x5, [x2, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q21, [x25, #944]
    add x6, x6, x5, lsl #29
    sub v21.4s, v11.4s, v9.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #776]
    str q21, [x25, #1088]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q16, [x20, #96]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #96]
    sub v16.4s, v16.4s, v24.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    srshl v8.4s, v16.4s, v30.4s
    ldr x5, [x2, #784]
    sub x5, x5, x6
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x12, lsl #1
    add v0.4s, v16.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q0, [x20, #96]
    add x15, x6, x9, asr #28
    ldr q17, [x20, #240]
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #792]
    ldr q24, [x19, #240]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    srshl v9.4s, v17.4s, v30.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    ext v25.16b, v1.16b, v9.16b, #12
    add v1.4s, v17.4s, v25.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    mls v1.4s, v9.4s, v31.4s
    orr x4, x4, x10, lsl #32
    str q1, [x20, #240]
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    ldr q18, [x20, #384]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #25
    ldr q24, [x19, #384]
    str x4, [x0, #688]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #39, #18
    add x10, x15, x10, asr #57
    srshl v10.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ext v25.16b, v2.16b, v10.16b, #12
    ubfx x4, x10, #46, #11
    add v2.4s, v18.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #11
    mls v2.4s, v10.4s, v31.4s
    str x4, [x0, #704]
    str q2, [x20, #384]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr q19, [x20, #528]
    ldr x5, [x2, #800]
    sub x5, x5, x6
    ldr q24, [x19, #528]
    add x6, x6, x12, lsl #1
    sub v19.4s, v19.4s, v24.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x5, lsl #29
    ext v25.16b, v3.16b, v11.16b, #12
    add x13, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #808]
    mls v3.4s, v11.4s, v31.4s
    sub x5, x5, x6
    str q3, [x20, #528]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v1.4s, v0.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    sub v23.4s, v2.4s, v0.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v24.4s, v3.4s, v1.4s
    ldr x5, [x2, #816]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x20, #1248]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q22, [x20, #1392]
    add x6, x6, x5, lsl #29
    str q23, [x20, #1536]
    add x15, x6, x9, asr #28
    str q24, [x20, #1680]
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #824]
    str q25, [x20, #1824]
    sub x5, x5, x6
    ldr q16, [x19, #672]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x20, #672]
    and x5, x9, #0xfffffff
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v12.4s, v16.4s, v30.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ext v25.16b, v4.16b, v12.16b, #12
    bfi x4, x10, #4, #57
    add v16.4s, v16.4s, v25.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #61
    mls v16.4s, v12.4s, v31.4s
    str x4, [x0, #712]
    str q16, [x20, #672]
    ubfx x4, x10, #3, #54
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    addp v0.4s, v0.4s, v16.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    str q0, [x25, #96]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    ldr q17, [x19, #816]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #816]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v13.4s, v17.4s, v30.4s
    add x13, x6, x9, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #840]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q17, [x20, #816]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    addp v1.4s, v1.4s, v17.4s
    ldr x5, [x2, #848]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q1, [x25, #240]
    add x6, x6, x5, lsl #29
    ldr q18, [x19, #960]
    add x15, x6, x9, asr #28
    ldr q24, [x20, #960]
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #856]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v14.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ext v25.16b, v6.16b, v14.16b, #12
    and x5, x9, #0xfffffff
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v18.4s, v14.4s, v31.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q18, [x20, #960]
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    addp v2.4s, v2.4s, v18.4s
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #26
    str q2, [x25, #384]
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    ldr q19, [x19, #1104]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #19
    ldr q24, [x20, #1104]
    str x4, [x0, #760]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    srshl v15.4s, v19.4s, v30.4s
    ldr x5, [x2, #864]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v19.4s, v19.4s, v25.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q19, [x20, #1104]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #872]
    sub x5, x5, x6
    addp v3.4s, v3.4s, v19.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q3, [x25, #528]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    sub v21.4s, v17.4s, v16.4s
    ldr x5, [x2, #880]
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v23.4s, v18.4s, v16.4s
    sub x8, x5, x11
    sub v24.4s, v19.4s, v17.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x15, x6, x9, asr #28
    str q21, [x20, #1968]
    ldp x6, x12, [x1, #240]
    str q22, [x20, #2112]
    ldr x5, [x2, #888]
    sub x5, x5, x6
    str q23, [x20, #2256]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q24, [x20, #2400]
    and x5, x9, #0xfffffff
    str q25, [x20, #2544]
    add x6, x6, x5, lsl #29
    sub v21.4s, v1.4s, v0.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    str q21, [x25, #672]
    add x10, x14, x10, asr #57
    sub v21.4s, v3.4s, v2.4s
    bfi x4, x10, #5, #57
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    str q21, [x25, #816]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v21.4s, v2.4s, v0.4s
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    str q21, [x25, #960]
    add x6, x6, x12, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q21, [x25, #1104]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #904]
    ldr q16, [x20, #112]
    sub x5, x5, x6
    ldr q24, [x19, #112]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v16.4s, v16.4s, v24.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    srshl v0.4s, v16.4s, v30.4s
    ext v25.16b, v8.16b, v0.16b, #12
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    add v8.4s, v16.4s, v25.4s
    ldr x5, [x2, #912]
    mls v8.4s, v0.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q8, [x20, #112]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q17, [x20, #256]
    add x6, x6, x5, lsl #29
    ldr q24, [x19, #256]
    add x15, x6, x9, asr #28
    sub v17.4s, v17.4s, v24.4s
    ldp x6, x12, [x1, #304]
    srshl v1.4s, v17.4s, v30.4s
    ldr x5, [x2, #920]
    sub x5, x5, x6
    ext v25.16b, v9.16b, v1.16b, #12
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    add v9.4s, v17.4s, v25.4s
    and x5, x9, #0xfffffff
    mls v9.4s, v1.4s, v31.4s
    add x6, x6, x5, lsl #29
    str q9, [x20, #256]
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    ldr q18, [x20, #400]
    orr x4, x4, x10, lsl #48
    ldr q24, [x19, #400]
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    sub v18.4s, v18.4s, v24.4s
    add x10, x14, x10, asr #57
    srshl v2.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #41
    str x4, [x0, #800]
    ext v25.16b, v10.16b, v2.16b, #12
    ubfx x4, x10, #23, #34
    add x10, x15, x10, asr #57
    add v10.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #34
    mls v10.4s, v2.4s, v31.4s
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    str q10, [x20, #400]
    add x10, x16, x10, asr #57
    ldr q19, [x20, #544]
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ldr q24, [x19, #544]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #928]
    srshl v3.4s, v19.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v11.16b, v3.16b, #12
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x5, lsl #29
    mls v11.4s, v3.4s, v31.4s
    add x13, x6, x9, asr #28
    str q11, [x20, #544]
    ldp x6, x12, [x1, #336]
    sub v21.4s, v9.4s, v8.4s
    ldr x5, [x2, #936]
    sub x5, x5, x6
    sub v22.4s, v11.4s, v10.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v10.4s, v8.4s
    and x5, x9, #0xfffffff
    sub v24.4s, v11.4s, v9.4s
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x14, x6, x8, asr #28
    str q21, [x20, #1264]
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
    str q22, [x20, #1408]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x20, #1552]
    sub x8, x5, x11
    str q24, [x20, #1696]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q25, [x20, #1840]
    add x15, x6, x9, asr #28
    ldr q16, [x19, #688]
    ldp x6, x12, [x1, #368]
    ldr q24, [x20, #688]
    ldr x5, [x2, #952]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x11, lsl #1
    srshl v4.4s, v16.4s, v30.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    ext v25.16b, v12.16b, v4.16b, #12
    add x6, x6, x5, lsl #29
    add v16.4s, v16.4s, v25.4s
    add x16, x6, x8, asr #28
    mls v16.4s, v4.4s, v31.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #20
    str q16, [x20, #688]
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    addp v8.4s, v8.4s, v16.4s
    ubfx x4, x10, #51, #6
    add x10, x15, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #63
    str q8, [x25, #112]
    str x4, [x0, #840]
    ldr q17, [x19, #832]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr q24, [x20, #832]
    ldr x5, [x2, #960]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ext v25.16b, v13.16b, v5.16b, #12
    add x6, x6, x5, lsl #29
    add v17.4s, v17.4s, v25.4s
    add x13, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    ldp x6, x12, [x1, #400]
    str q17, [x20, #832]
    ldr x5, [x2, #968]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x5, lsl #29
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    str q9, [x25, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q18, [x19, #976]
    sub x8, x5, x11
    ldr q24, [x20, #976]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    sub v18.4s, v18.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v6.4s, v18.4s, v30.4s
    ldp x6, x12, [x1, #432]
    ext v25.16b, v14.16b, v6.16b, #12
    ldr x5, [x2, #984]
    sub x5, x5, x6
    add v18.4s, v18.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v18.4s, v6.4s, v31.4s
    and x5, x9, #0xfffffff
    str q18, [x20, #976]
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    addp v10.4s, v10.4s, v18.4s
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    str q10, [x25, #400]
    ubfx x4, x10, #15, #42
    ldr q19, [x19, #1120]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #42
    ldr q24, [x20, #1120]
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    sub v19.4s, v19.4s, v24.4s
    add x10, x16, x10, asr #57
    srshl v7.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ext v25.16b, v15.16b, v7.16b, #12
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    add v19.4s, v19.4s, v25.4s
    ldr x5, [x2, #992]
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1120]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q11, [x25, #544]
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v19.4s, v18.4s
    add x14, x6, x8, asr #28
    sub v23.4s, v18.4s, v16.4s
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    sub v24.4s, v19.4s, v17.4s
    ldr x5, [x29, #416]
    sub x5, x5, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x12, lsl #1
    str q21, [x20, #1984]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    str q22, [x20, #2128]
    add x6, x6, x5, lsl #29
    str q23, [x20, #2272]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x29, #16]
    str q24, [x20, #2416]
    ldr x5, [x29, #424]
    sub x5, x5, x6
    str q25, [x20, #2560]
    add x6, x6, x11, lsl #1
    sub v21.4s, v9.4s, v8.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q21, [x25, #688]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v21.4s, v11.4s, v10.4s
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    str q21, [x25, #832]
    ubfx x4, x10, #43, #14
    sub v21.4s, v10.4s, v8.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    add x10, x16, x10, asr #57
    str q21, [x25, #976]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    sub v21.4s, v11.4s, v9.4s
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    str q21, [x25, #1120]
    ldr x5, [x29, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #128]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x19, #128]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x13, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    ldp x6, x12, [x29, #48]
    ldr x5, [x29, #440]
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x6
    add v0.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v0.4s, v8.4s, v31.4s
    and x5, x9, #0xfffffff
    str q0, [x20, #128]
    add x6, x6, x5, lsl #29
    ldr q17, [x20, #272]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #64]
    ldr q24, [x19, #272]
    ldr x5, [x29, #448]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v9.4s, v17.4s, v30.4s
    sub x8, x5, x11
    ext v25.16b, v1.16b, v9.16b, #12
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add v1.4s, v17.4s, v25.4s
    add x15, x6, x9, asr #28
    mls v1.4s, v9.4s, v31.4s
    ldp x6, x12, [x29, #80]
    str q1, [x20, #272]
    ldr x5, [x29, #456]
    sub x5, x5, x6
    ldr q18, [x20, #416]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    ldr q24, [x19, #416]
    and x5, x9, #0xfffffff
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x5, lsl #29
    srshl v10.4s, v18.4s, v30.4s
    add x16, x6, x8, asr #28
    ext v25.16b, v2.16b, v10.16b, #12
    add x10, x13, x10, asr #57
    bfi x4, x10, #0, #57
    add v2.4s, v18.4s, v25.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #57
    mls v2.4s, v10.4s, v31.4s
    str x4, [x0, #912]
    str q2, [x20, #416]
    ubfx x4, x10, #7, #50
    add x10, x15, x10, asr #57
    ldr q19, [x20, #560]
    orr x4, x4, x10, lsl #50
    ldr q24, [x19, #560]
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    sub v19.4s, v19.4s, v24.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    srshl v11.4s, v19.4s, v30.4s
    str x4, [x0, #928]
    ext v25.16b, v3.16b, v11.16b, #12
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x29, #96]
    add v3.4s, v19.4s, v25.4s
    ldr x5, [x29, #464]
    sub x5, x5, x6
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q3, [x20, #560]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x5, lsl #29
    sub v22.4s, v3.4s, v2.4s
    add x13, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    ldp x6, x12, [x29, #112]
    ldr x5, [x29, #472]
    sub v24.4s, v3.4s, v1.4s
    sub x5, x5, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q21, [x20, #1280]
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    str q22, [x20, #1424]
    str q23, [x20, #1568]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #128]
    str q24, [x20, #1712]
    ldr x5, [x29, #480]
    str q25, [x20, #1856]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x19, #704]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    ldr q24, [x20, #704]
    add x6, x6, x5, lsl #29
    sub v16.4s, v16.4s, v24.4s
    add x15, x6, x9, asr #28
    srshl v12.4s, v16.4s, v30.4s
    ldp x6, x12, [x29, #144]
    ext v25.16b, v4.16b, v12.16b, #12
    ldr x5, [x29, #488]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    mls v16.4s, v12.4s, v31.4s
    and x5, x9, #0xfffffff
    str q16, [x20, #704]
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    addp v0.4s, v0.4s, v16.4s
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    str q0, [x25, #128]
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    ldr q17, [x19, #848]
    orr x4, x4, x10, lsl #22
    ldr q24, [x20, #848]
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    sub v17.4s, v17.4s, v24.4s
    add x10, x16, x10, asr #57
    srshl v13.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #160]
    add v17.4s, v17.4s, v25.4s
    ldr x5, [x29, #496]
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x20, #848]
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    ldp x6, x12, [x29, #176]
    ldr x5, [x29, #504]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    str q1, [x25, #272]
    and x5, x9, #0xfffffff
    ldr q18, [x19, #992]
    add x6, x6, x5, lsl #29
    ldr q24, [x20, #992]
    add x14, x6, x8, asr #28
    sub v18.4s, v18.4s, v24.4s
    ldp x6, x11, [x29, #192]
    ldr x5, [x29, #512]
    srshl v14.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v6.16b, v14.16b, #12
    sub x8, x5, x11
    add v18.4s, v18.4s, v25.4s
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    mls v18.4s, v14.4s, v31.4s
    add x15, x6, x9, asr #28
    str q18, [x20, #992]
    ldp x6, x12, [x29, #208]
    ldr x5, [x29, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    addp v2.4s, v2.4s, v18.4s
    sub x9, x5, x12
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    str q2, [x25, #416]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #8
    ldr q19, [x19, #1136]
    str x4, [x0, #968]
    ldr q24, [x20, #1136]
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    srshl v15.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #58
    ext v25.16b, v7.16b, v15.16b, #12
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    add v19.4s, v19.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    mls v19.4s, v15.4s, v31.4s
    str x4, [x0, #984]
    str q19, [x20, #1136]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #224]
    ldr x5, [x29, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x8, x5, x11
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    add x13, x6, x9, asr #28
    str q3, [x25, #560]
    ldp x6, x12, [x29, #240]
    sub v21.4s, v17.4s, v16.4s
    ldr x5, [x29, #536]
    sub x5, x5, x6
    sub v22.4s, v19.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v23.4s, v18.4s, v16.4s
    and x5, x9, #0xfffffff
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x5, lsl #29
    sub v25.4s, v22.4s, v21.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x29, #256]
    str q21, [x20, #2000]
    ldr x5, [x29, #544]
    str q22, [x20, #2144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x20, #2288]
    sub x8, x5, x11
    str q24, [x20, #2432]
    and x5, x8, #0xfffffff
    add x6, x6, x5, lsl #29
    str q25, [x20, #2576]
    add x15, x6, x9, asr #28
    sub v21.4s, v1.4s, v0.4s
    mov x6, xzr
    mov x12, xzr
    ldr x5, [x29, #552]
    sub x5, x5, x6
    str q21, [x25, #704]
    add x6, x6, x11, lsl #1
    sub x9, x5, x12
    sub v21.4s, v3.4s, v2.4s
    and x5, x9, #0xfffffff
    add x6, x6, x5, lsl #29
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q21, [x25, #848]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    sub v21.4s, v2.4s, v0.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    str q21, [x25, #992]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v21.4s, v3.4s, v1.4s
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    add x10, x16, x10, asr #57
    str q21, [x25, #1136]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
