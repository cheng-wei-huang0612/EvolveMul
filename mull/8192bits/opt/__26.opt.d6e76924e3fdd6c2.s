// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-mid-campaign/8192/trial-0022/__26.sym.s; SHA-256: d0daa984fda19e5e503e447b19b053d60ffaf923bc596aebc326683367d5b72c
// SLOTHY version: 0.2.2; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/mov_xzr_a76.py; SHA-256: 532a3a988937a7f447acca4617b7b7d5cf66730115278daee433935da01652a8
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"reuse": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 1, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "reused", "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": null}, {"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 18.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.045, "target_window_instructions": 48}}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "reuse_unchanged_regions": {"archive": "mull/8192bits/opt/__25.opt.cb0eea5242b6e37f.s", "archive_sha256": "cb0eea5242b6e37ff685c138dde14eae841394fec22f015ece8f5c0d45140640", "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"]], "slothy_tree_sha256": "a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44", "symbolic_parent": "mull/8192bits/sym/__25.sym.s", "symbolic_parent_sha256": "6f11115ea2bb3a6dfbd0e4797d69ccfcf93f559b8e5f05301005ab99077172f2"}, "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__26", "note": "Schedule the private resident short9 leaf with its existing physical registers.", "parent": "mull_8192bits__25", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 4.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 18.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.045, "target_window_instructions": 48}, "workers": 2}
// Solved regions passed SLOTHY selfcheck. Reused regions retain the archive's selfcheck. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__26
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule
// @parent: mull_8192bits__25
// @note: Schedule the private resident short9 leaf with its existing physical registers.
// @wide-recipe: wide-karatsuba prepared-short9-fixed-schedule __25.sym.s 6f11115ea2bb3a6dfbd0e4797d69ccfcf93f559b8e5f05301005ab99077172f2
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x17
// Source parent: mull/8192bits/sym/__25.sym.s; SHA-256: 6f11115ea2bb3a6dfbd0e4797d69ccfcf93f559b8e5f05301005ab99077172f2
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
    stp x25, x29, [sp, #-16]!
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
    sub sp, sp, #2304
    mov x23, sp
    add x25, x23, #3, lsl #12
    add x25, x25, #2416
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
    add sp, sp, #2304
    add sp, sp, #1392
    add sp, sp, #3, lsl #12
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x25, x29, [sp], #16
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
    add x2, x0, #1024
    add x3, x0, #1536
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x17, #512
.Ldifference_prepare_loop:
slothy_zone30_begin:
                                       // Instructions:    18
                                       // Expected cycles: 23
                                       // Expected IPC:    0.78
                                       //
                                       // Cycle bound:     23.0
                                       // IPC bound:       0.78
                                       //
                                       // Wall time:     0.05s
                                       // User time:     0.05s
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x4, #1                     // *.............................
        ldp x7, x8, [x1, #0]           // *.............................
        ldp x15, x16, [x2, #0]         // .*............................
        ldp x11, x12, [x1, #32]        // ..*...........................
        ldp x13, x14, [x1, #48]        // ...*..........................
        ldp x9, x10, [x1, #16]         // ....*.........................
        adcs x7, x7, x15               // .....*........................
        adcs x8, x8, x16               // ......*.......................
        ldp x15, x16, [x2, #16]        // ......*.......................
        adcs x9, x9, x15               // ..........*...................
        adcs x10, x10, x16             // ...........*..................
        ldp x15, x16, [x2, #32]        // ...........*..................
        adcs x11, x11, x15             // ...............*..............
        adcs x12, x12, x16             // ................*.............
        ldp x15, x16, [x2, #48]        // ................*.............
        adcs x13, x13, x15             // ....................*.........
        adcs x14, x14, x16             // .....................*........
        cset x4, cs                    // ......................*.......

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // cmp x4, #1                   // *..............................
        // ldp x7, x8, [x1, #0]         // *..............................
        // ldp x15, x16, [x2, #0]       // .*.............................
        // adcs x7, x7, x15             // .....*.........................
        // adcs x8, x8, x16             // ......*........................
        // ldp x9, x10, [x1, #16]       // ....*..........................
        // ldp x15, x16, [x2, #16]      // ......*........................
        // adcs x9, x9, x15             // ..........*....................
        // adcs x10, x10, x16           // ...........*...................
        // ldp x11, x12, [x1, #32]      // ..*............................
        // ldp x15, x16, [x2, #32]      // ...........*...................
        // adcs x11, x11, x15           // ...............*...............
        // adcs x12, x12, x16           // ................*..............
        // ldp x13, x14, [x1, #48]      // ...*...........................
        // ldp x15, x16, [x2, #48]      // ................*..............
        // adcs x13, x13, x15           // ....................*..........
        // adcs x14, x14, x16           // .....................*.........
        // cset x4, cs                  // ......................*........

slothy_zone30_end:
slothy_zone31_begin:
                                       // Instructions:    36
                                       // Expected cycles: 49
                                       // Expected IPC:    0.73
                                       //
                                       // Cycle bound:     49.0
                                       // IPC bound:       0.73
                                       //
                                       // Wall time:     0.26s
                                       // User time:     0.26s
                                       //
                                       // --------------- cycle (expected) --------------->
                                       // 0                        25
                                       // |------------------------|-----------------------
        cmp x5, #1                     // *................................................
        ldp x15, x16, [x0, #0]         // *................................................
        adcs x15, x15, x7              // ....*............................................
        adcs x16, x16, x8              // .....*...........................................
        stp x15, x16, [x1, #0]         // ......*..........................................
        ldp x15, x16, [x0, #16]        // ......*..........................................
        adcs x15, x15, x9              // ..........*......................................
        adcs x16, x16, x10             // ...........*.....................................
        stp x15, x16, [x1, #16]        // ............*....................................
        ldp x15, x16, [x0, #32]        // ............*....................................
        adcs x15, x15, x11             // ................*................................
        adcs x16, x16, x12             // .................*...............................
        stp x15, x16, [x1, #32]        // ..................*..............................
        ldp x15, x16, [x0, #48]        // ..................*..............................
        adcs x15, x15, x13             // ......................*..........................
        adcs x16, x16, x14             // .......................*.........................
        stp x15, x16, [x1, #48]        // ........................*........................
        cset x5, cs                    // ........................*........................
        cmp x6, #1                     // ........................*........................
        ldp x15, x16, [x3, #0]         // ........................*........................
        adcs x15, x15, x7              // ............................*....................
        adcs x16, x16, x8              // .............................*...................
        stp x15, x16, [x2, #0]         // ..............................*..................
        ldp x15, x16, [x3, #16]        // ..............................*..................
        adcs x15, x15, x9              // ..................................*..............
        adcs x16, x16, x10             // ...................................*.............
        stp x15, x16, [x2, #16]        // ....................................*............
        ldp x15, x16, [x3, #32]        // ....................................*............
        adcs x15, x15, x11             // ........................................*........
        adcs x16, x16, x12             // .........................................*.......
        stp x15, x16, [x2, #32]        // ..........................................*......
        ldp x15, x16, [x3, #48]        // ..........................................*......
        adcs x15, x15, x13             // ..............................................*..
        adcs x16, x16, x14             // ...............................................*.
        stp x15, x16, [x2, #48]        // ................................................*
        cset x6, cs                    // ................................................*

                                        // --------------- cycle (expected) --------------->
                                        // 0                        25
                                        // |------------------------|-----------------------
        // cmp x5, #1                   // *................................................
        // ldp x15, x16, [x0, #0]       // *................................................
        // adcs x15, x15, x7            // ....*............................................
        // adcs x16, x16, x8            // .....*...........................................
        // stp x15, x16, [x1, #0]       // ......*..........................................
        // ldp x15, x16, [x0, #16]      // ......*..........................................
        // adcs x15, x15, x9            // ..........*......................................
        // adcs x16, x16, x10           // ...........*.....................................
        // stp x15, x16, [x1, #16]      // ............*....................................
        // ldp x15, x16, [x0, #32]      // ............*....................................
        // adcs x15, x15, x11           // ................*................................
        // adcs x16, x16, x12           // .................*...............................
        // stp x15, x16, [x1, #32]      // ..................*..............................
        // ldp x15, x16, [x0, #48]      // ..................*..............................
        // adcs x15, x15, x13           // ......................*..........................
        // adcs x16, x16, x14           // .......................*.........................
        // stp x15, x16, [x1, #48]      // ........................*........................
        // cset x5, cs                  // ........................*........................
        // cmp x6, #1                   // ........................*........................
        // ldp x15, x16, [x3, #0]       // ........................*........................
        // adcs x15, x15, x7            // ............................*....................
        // adcs x16, x16, x8            // .............................*...................
        // stp x15, x16, [x2, #0]       // ..............................*..................
        // ldp x15, x16, [x3, #16]      // ..............................*..................
        // adcs x15, x15, x9            // ..................................*..............
        // adcs x16, x16, x10           // ...................................*.............
        // stp x15, x16, [x2, #16]      // ....................................*............
        // ldp x15, x16, [x3, #32]      // ....................................*............
        // adcs x15, x15, x11           // ........................................*........
        // adcs x16, x16, x12           // .........................................*.......
        // stp x15, x16, [x2, #32]      // ..........................................*......
        // ldp x15, x16, [x3, #48]      // ..........................................*......
        // adcs x15, x15, x13           // ..............................................*..
        // adcs x16, x16, x14           // ...............................................*.
        // stp x15, x16, [x2, #48]      // ................................................*
        // cset x6, cs                  // ................................................*

slothy_zone31_end:
    add x0, x0, #64
    add x1, x1, #64
    add x2, x2, #64
    add x3, x3, #64
    sub x17, x17, #64
    cbnz x17, .Ldifference_prepare_loop
    add x0, x4, x5
    add x1, x4, x6
    ret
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
.p2align 5
.Lwk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x22, x0
    mov x23, x1
    add x1, x23, #0
    add x2, x23, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    sub x3, x25, #1008
    bl .Lwk_fused_short9
    add x1, x23, #144
    add x2, x23, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    sub x3, x25, #720
    bl .Lwk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    add x3, x25, #144
    bl .Lwk_fused_short9
    add x1, x23, #288
    add x2, x23, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    sub x3, x25, #432
    bl .Lwk_fused_short9
    add x1, x23, #432
    add x2, x23, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    sub x3, x25, #144
    bl .Lwk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    add x3, x25, #432
    bl .Lwk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    add x3, x25, #720
    bl .Lwk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    add x3, x25, #1008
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
    add x2, x22, #3, lsl #12
    add x2, x2, #240
    add x3, x22, #3152
    bl .Lwk_project_joint
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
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
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-1024]
    ldur d16, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #144]
    str q5, [x8, #144]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-736]
    ldur d16, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #288]
    str q6, [x8, #288]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-448]
    ldur d16, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #432]
    str q7, [x8, #432]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-160]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #128]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #416]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #704]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    stp q21, q22, [x25, #992]
    ldur d16, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #16]
    str q4, [x8, #16]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-992]
    ldur d16, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #160]
    str q5, [x8, #160]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-704]
    ldur d16, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #304]
    str q6, [x8, #304]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-416]
    ldur d16, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #448]
    str q7, [x8, #448]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-128]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #160]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #448]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #736]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1024]
    str q22, [x25, #1040]
    ldur d16, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #32]
    str q4, [x8, #32]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-960]
    ldur d16, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #176]
    str q5, [x8, #176]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-672]
    ldur d16, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #320]
    str q6, [x8, #320]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-384]
    ldur d16, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #464]
    str q7, [x8, #464]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-96]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #192]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #480]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #768]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1056]
    str q22, [x25, #1072]
    ldur d16, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #48]
    str q4, [x8, #48]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-928]
    ldur d16, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #192]
    str q5, [x8, #192]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-640]
    ldur d16, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #336]
    str q6, [x8, #336]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-352]
    ldur d16, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #480]
    str q7, [x8, #480]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-64]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #224]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #512]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #800]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1088]
    str q22, [x25, #1104]
    ldur d16, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #64]
    str q4, [x8, #64]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-896]
    ldur d16, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #208]
    str q5, [x8, #208]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-608]
    ldur d16, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #352]
    str q6, [x8, #352]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-320]
    ldur d16, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #496]
    str q7, [x8, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-32]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #256]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #544]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #832]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1120]
    str q22, [x25, #1136]
    ldur d16, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #80]
    str q4, [x8, #80]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-864]
    ldur d16, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #224]
    str q5, [x8, #224]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-576]
    ldur d16, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #368]
    str q6, [x8, #368]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-288]
    ldur d16, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #512]
    str q7, [x8, #512]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #0]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #288]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #576]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1152]
    str q22, [x25, #1168]
    ldur d16, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #96]
    str q4, [x8, #96]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-832]
    ldur d16, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #240]
    str q5, [x8, #240]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-544]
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
    ldur d17, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #384]
    str q6, [x8, #384]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-256]
    ldur d16, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #528]
    str q7, [x8, #528]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #32]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #320]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #608]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1184]
    str q22, [x25, #1200]
    ldur d16, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #112]
    str q4, [x8, #112]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-800]
    ldur d16, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #256]
    str q5, [x8, #256]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-512]
    ldur d16, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #400]
    str q6, [x8, #400]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-224]
    ldur d16, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #544]
    str q7, [x8, #544]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #64]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #352]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #640]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1216]
    str q22, [x25, #1232]
    ldur d16, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #128]
    str q4, [x8, #128]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-768]
    ldur d16, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #272]
    str q5, [x8, #272]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-480]
    ldur d16, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #416]
    str q6, [x8, #416]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-192]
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
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #96]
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #384]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #672]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1248]
    str q22, [x25, #1264]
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add x23, x14, #256
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    adr x24, .Lwk_round_shifts
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q31, [x24]
    ldp x6, x12, [x29, #16]
    ldr x5, [x29, #568]
    fmov d28, x17
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ins v28.d[1], x19
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    shl v28.2d, v28.2d, #24
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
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
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v17.2d, #26
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q4, [x20, #0]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-1024]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x13, #128]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #128]
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x12, [x29, #80]
    ldr x5, [x29, #600]
    shl v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v16.2d, #27
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #135]
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldur d30, [x14, #135]
    ldp x6, x11, [x29, #96]
    ldr x5, [x29, #608]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #28
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x29, #112]
    ldr x5, [x29, #616]
    str q1, [x3, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q5, [x20, #144]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-736]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d16, [x22, #0]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x23, #0]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ushr v29.2d, v16.2d, #1
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #128]
    ldr x5, [x29, #624]
    ushr v30.2d, v16.2d, #29
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x22, #7]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #7]
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x29, #144]
    ldr x5, [x29, #632]
    ushr v29.2d, v17.2d, #2
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    bfi x4, x10, #1, #57
    ldp x6, x11, [x29, #160]
    zip2 v6.2d, v16.2d, v17.2d
    ldr x5, [x29, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q2, [x3, #288]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q6, [x20, #288]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-448]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x22, #128]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #128]
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x29, #176]
    ushr v29.2d, v16.2d, #3
    ldr x5, [x29, #648]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v16.2d, #31
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x22, #135]
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ldur d30, [x23, #135]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x29, #656]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v29.2d, v17.2d, #4
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v17.2d, #32
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    zip1 v3.2d, v16.2d, v17.2d
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x29, #208]
    zip2 v7.2d, v16.2d, v17.2d
    ldr x5, [x29, #664]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q3, [x3, #432]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q7, [x20, #432]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-160]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v17.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    sub v18.4s, v2.4s, v0.4s
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x29, #224]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x29, #672]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q16, [x21, #0]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x21, #144]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q18, [x21, #288]
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    str q19, [x21, #432]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x29, #240]
    str q20, [x21, #576]
    ldr x5, [x29, #680]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q18, [x15, #288]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q19, [x15, #432]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q20, [x15, #576]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #128]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #416]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #704]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    stp q21, q22, [x25, #992]
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ldur d16, [x13, #14]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x29, #272]
    ldur d30, [x14, #14]
    ldr x5, [x29, #696]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    shl v29.2d, v16.2d, #1
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v16.2d, #27
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldur d17, [x13, #21]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    ldur d30, [x14, #21]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #152]
    sub x5, x5, x6
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v4.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q0, [x3, #16]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q4, [x20, #16]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-992]
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ldur d16, [x13, #142]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldur d30, [x14, #142]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #29
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldur d17, [x13, #149]
    ldr x5, [x2, #168]
    sub x5, x5, x6
    ldur d30, [x14, #149]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #30
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #176]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip2 v5.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q1, [x3, #160]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #160]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-704]
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ldur d16, [x22, #14]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldur d30, [x23, #14]
    ldr x5, [x2, #184]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v16.2d, #3
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldur d17, [x22, #21]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    ldur d30, [x23, #21]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #4
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #200]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #304]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #304]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-416]
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ldur d16, [x22, #142]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldur d30, [x23, #142]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #5
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x22, #143]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #143]
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ushr v30.2d, v16.2d, #25
    ldr x5, [x2, #216]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #150]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x23, #150]
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #224]
    sub x5, x5, x6
    shl v29.2d, v17.2d, #2
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #26
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    zip1 v3.2d, v16.2d, v17.2d
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    zip2 v7.2d, v16.2d, v17.2d
    ldr x5, [x2, #232]
    sub x5, x5, x6
    str q3, [x3, #448]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q7, [x20, #448]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-128]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v1.4s, v0.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v17.4s, v3.4s, v2.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    sub v18.4s, v2.4s, v0.4s
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x2, #240]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q16, [x21, #16]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x21, #160]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q18, [x21, #304]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q19, [x21, #448]
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    str q20, [x21, #592]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v6.4s, v4.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x15, #448]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x15, #592]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #160]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #448]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #736]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1024]
    str q22, [x25, #1040]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #28]
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldur d30, [x14, #28]
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldur d17, [x13, #35]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    ldur d30, [x14, #35]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v17.2d, #2
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #30
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    zip1 v0.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q0, [x3, #32]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q4, [x20, #32]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-960]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #156]
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ldur d30, [x14, #156]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v29.2d, v16.2d, #3
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #31
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ldur d17, [x13, #163]
    ldr x5, [x2, #296]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x14, #163]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #4
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v1.2d, v16.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip2 v5.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q1, [x3, #176]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #176]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-672]
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ldur d16, [x22, #28]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldur d30, [x23, #28]
    ldr x5, [x2, #312]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #5
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d16, [x22, #29]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #29]
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ushr v30.2d, v16.2d, #25
    ldr x5, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x22, #36]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #36]
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    shl v29.2d, v17.2d, #2
    ldr x5, [x2, #328]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    str q2, [x3, #320]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    str q6, [x20, #320]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-384]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x22, #157]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x23, #157]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    shl v29.2d, v16.2d, #1
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #344]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x22, #164]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #164]
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #352]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v7.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    str q3, [x3, #464]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    str q7, [x20, #464]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-96]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v3.4s, v2.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v3.4s, v1.4s
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    sub v20.4s, v17.4s, v16.4s
    ldr x5, [x2, #368]
    sub x5, x5, x6
    str q16, [x21, #32]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x21, #176]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x21, #320]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q19, [x21, #464]
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    str q20, [x21, #608]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub v16.4s, v5.4s, v4.4s
    ldr x5, [x2, #376]
    sub x5, x5, x6
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v6.4s, v4.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v19.4s, v7.4s, v5.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q19, [x15, #464]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x15, #608]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #192]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #480]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #768]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1056]
    str q22, [x25, #1072]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #42]
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ldur d30, [x14, #42]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x2, #392]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #3
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v16.2d, #31
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ldur d17, [x13, #49]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldur d30, [x14, #49]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v17.2d, #4
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #32
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    zip1 v0.2d, v16.2d, v17.2d
    ldr x5, [x2, #408]
    sub x5, x5, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x3, #48]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q4, [x20, #48]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-928]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #170]
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ldur d30, [x14, #170]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x2, #416]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #5
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x13, #171]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #171]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ushr v30.2d, v16.2d, #25
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #424]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x13, #178]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #178]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    shl v29.2d, v17.2d, #2
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ushr v30.2d, v17.2d, #26
    ldr x5, [x2, #432]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v1.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    str q1, [x3, #192]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    str q5, [x20, #192]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-640]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #43]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #43]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    shl v29.2d, v16.2d, #1
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #448]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #50]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x23, #50]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #456]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v17.4s, v17.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v2.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip2 v6.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str q2, [x3, #336]
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    str q6, [x20, #336]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-352]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    ldur d16, [x22, #171]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x23, #171]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ushr v29.2d, v16.2d, #1
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    ushr v30.2d, v16.2d, #29
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #472]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x22, #178]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #178]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    ushr v29.2d, v17.2d, #2
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ushr v30.2d, v17.2d, #30
    ldr x5, [x2, #480]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v3.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v7.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str q3, [x3, #480]
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    str q7, [x20, #480]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-64]
    ldr x5, [x2, #488]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v2.4s, v0.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v3.4s, v1.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    str q16, [x21, #48]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #496]
    sub x5, x5, x6
    str q17, [x21, #192]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q18, [x21, #336]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q19, [x21, #480]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q20, [x21, #624]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v16.4s, v5.4s, v4.4s
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    sub v17.4s, v7.4s, v6.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    sub x5, x5, x6
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v7.4s, v5.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v20.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x15, #48]
    add x10, x6, x10, asr #57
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #224]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #512]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #800]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1088]
    str q22, [x25, #1104]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x13, #56]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x14, #56]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ushr v29.2d, v16.2d, #5
    ldr x5, [x2, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d16, [x13, #57]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #57]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #25
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d17, [x13, #64]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x14, #64]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    shl v29.2d, v17.2d, #2
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ushr v30.2d, v17.2d, #26
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #536]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v0.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q0, [x3, #64]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    str q4, [x20, #64]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-896]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldur d16, [x13, #185]
    ldr x5, [x2, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d30, [x14, #185]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    shl v29.2d, v16.2d, #1
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #27
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #552]
    sub x5, x5, x6
    ldur d17, [x13, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #192]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #28
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    trn1 v17.4s, v17.4s, v30.4s
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip2 v5.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q1, [x3, #208]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #208]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-608]
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ldur d16, [x22, #57]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldur d30, [x23, #57]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #1
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v16.2d, #29
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldur d17, [x22, #64]
    ldr x5, [x2, #576]
    sub x5, x5, x6
    ldur d30, [x23, #64]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v17.2d, #2
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #30
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #584]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip2 v6.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q2, [x3, #352]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #352]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-320]
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldur d16, [x22, #185]
    ldr x5, [x2, #592]
    sub x5, x5, x6
    ldur d30, [x23, #185]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #3
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #31
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #600]
    sub x5, x5, x6
    ldur d17, [x22, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x23, #192]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v17.2d, v17.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v17.2d, #4
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ushr v30.2d, v17.2d, #32
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #608]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q3, [x3, #496]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    str q7, [x20, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #-32]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v16.4s, v1.4s, v0.4s
    ldr x5, [x2, #616]
    sub x5, x5, x6
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v20.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    str q16, [x21, #64]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    str q17, [x21, #208]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    str q18, [x21, #352]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x21, #496]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x21, #640]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    sub v17.4s, v7.4s, v6.4s
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v18.4s, v6.4s, v4.4s
    ldr x5, [x2, #632]
    sub x5, x5, x6
    sub v19.4s, v7.4s, v5.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x15, #64]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #256]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #544]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #832]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1120]
    str q22, [x25, #1136]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x13, #71]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #71]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    shl v29.2d, v16.2d, #1
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #648]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x13, #78]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #78]
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #656]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    str q0, [x3, #80]
    ldr x5, [x2, #664]
    sub x5, x5, x6
    str q4, [x20, #80]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-864]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x13, #199]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #199]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    ushr v29.2d, v16.2d, #1
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ushr v30.2d, v16.2d, #29
    ldr x5, [x2, #672]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x13, #206]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x14, #206]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ushr v29.2d, v17.2d, #2
    ldr x5, [x2, #680]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v1.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    zip2 v5.2d, v16.2d, v17.2d
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    str q1, [x3, #224]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    str q5, [x20, #224]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-576]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #71]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #71]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushr v29.2d, v16.2d, #3
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ushr v30.2d, v16.2d, #31
    ldr x5, [x2, #696]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #78]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x23, #78]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #704]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #32
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v2.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    zip2 v6.2d, v16.2d, v17.2d
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    str q2, [x3, #368]
    ldr x5, [x2, #712]
    sub x5, x5, x6
    str q6, [x20, #368]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-288]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #199]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #199]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    ushr v29.2d, v16.2d, #5
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldur d16, [x22, #200]
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    sub x5, x5, x6
    ldur d30, [x23, #200]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #25
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldur d17, [x22, #207]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #728]
    sub x5, x5, x6
    ldur d30, [x23, #207]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v17.2d, #26
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    trn1 v17.4s, v29.4s, v30.4s
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #736]
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q3, [x3, #512]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str q7, [x20, #512]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #0]
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q16, [x21, #80]
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    str q17, [x21, #224]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #752]
    str q18, [x21, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x21, #512]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x21, #656]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v5.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    sub v17.4s, v7.4s, v6.4s
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    sub v18.4s, v6.4s, v4.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #760]
    sub v19.4s, v7.4s, v5.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x15, #80]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x15, #224]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q18, [x15, #368]
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    str q19, [x15, #512]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q20, [x15, #656]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #288]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #576]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #864]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1152]
    str q22, [x25, #1168]
    ldr x5, [x2, #768]
    sub x5, x5, x6
    ldur d16, [x13, #85]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x14, #85]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #1
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ushr v30.2d, v16.2d, #29
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #776]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x13, #92]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x14, #92]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ushr v30.2d, v17.2d, #30
    ldr x5, [x2, #784]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v4.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    str q0, [x3, #96]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    str q4, [x20, #96]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-832]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    ldur d16, [x13, #213]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #213]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #3
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ushr v30.2d, v16.2d, #31
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #800]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d17, [x13, #220]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x14, #220]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #808]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #32
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    str q1, [x3, #240]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    str q5, [x20, #240]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-544]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #85]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x23, #85]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ushr v29.2d, v16.2d, #5
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldur d16, [x22, #86]
    ldr x5, [x2, #824]
    sub x5, x5, x6
    ldur d30, [x23, #86]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #25
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldur d17, [x22, #93]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    ldur d30, [x23, #93]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #26
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #840]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #384]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #384]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-256]
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ldur d16, [x22, #214]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldur d30, [x23, #214]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    shl v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldur d17, [x22, #221]
    ldr x5, [x2, #856]
    sub x5, x5, x6
    ldur d30, [x23, #221]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #28
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    zip1 v3.2d, v16.2d, v17.2d
    ldr x5, [x2, #864]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #528]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #528]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #32]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub v18.4s, v2.4s, v0.4s
    ldr x5, [x2, #872]
    sub x5, x5, x6
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #96]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #240]
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    str q18, [x21, #384]
    ldr x5, [x2, #880]
    sub x5, x5, x6
    str q19, [x21, #528]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q20, [x21, #672]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v5.4s, v4.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v17.4s, v7.4s, v6.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    sub v18.4s, v6.4s, v4.4s
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub v19.4s, v7.4s, v5.4s
    ldr x5, [x2, #888]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q16, [x15, #96]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x15, #240]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q18, [x15, #384]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q19, [x15, #528]
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q20, [x15, #672]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #320]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #608]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #896]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1184]
    str q22, [x25, #1200]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    ldur d16, [x13, #99]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x14, #99]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ushr v29.2d, v16.2d, #3
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    ushr v30.2d, v16.2d, #31
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #904]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x13, #106]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #106]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    ushr v29.2d, v17.2d, #4
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ushr v30.2d, v17.2d, #32
    ldr x5, [x2, #912]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str q0, [x3, #112]
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    str q4, [x20, #112]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-800]
    ldr x5, [x2, #920]
    sub x5, x5, x6
    ldur d16, [x13, #227]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x14, #227]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v29.2d, v16.2d, #5
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    ldur d16, [x13, #228]
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldur d30, [x14, #228]
    ldr x5, [x2, #928]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #25
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    ldur d17, [x13, #235]
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldur d30, [x14, #235]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #936]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v17.2d, #2
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #26
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    zip1 v1.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
    sub x5, x5, x6
    zip2 v5.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x3, #256]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q5, [x20, #256]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-512]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d16, [x22, #100]
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldur d30, [x23, #100]
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #952]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v16.2d, #1
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldur d17, [x22, #107]
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #960]
    ldur d30, [x23, #107]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #28
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v17.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    zip1 v2.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #968]
    zip2 v6.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q2, [x3, #400]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q6, [x20, #400]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-224]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d16, [x22, #228]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldur d30, [x23, #228]
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #29
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    ldur d17, [x22, #235]
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldur d30, [x23, #235]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #984]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v17.2d, #2
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #30
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #992]
    zip2 v7.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q3, [x3, #544]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #544]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #64]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #112]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #256]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str q18, [x21, #400]
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    str q19, [x21, #544]
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    ldr x5, [x29, #416]
    str q20, [x21, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v18.4s, v6.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x12, [x29, #16]
    ldr x5, [x29, #424]
    str q16, [x15, #112]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q17, [x15, #256]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x15, #400]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x15, #544]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q20, [x15, #688]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #352]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #640]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #928]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1216]
    str q22, [x25, #1232]
    str x4, [x0, #904]
    mov x4, #0
    ldur d16, [x13, #113]
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    ldur d30, [x14, #113]
    ldr x5, [x29, #432]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v16.2d, #5
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x13, #114]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #114]
    bfi x4, x10, #0, #57
    ldp x6, x12, [x29, #48]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x29, #440]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #25
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v16.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #121]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ldur d30, [x14, #121]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x29, #64]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x29, #448]
    sub x5, x5, x6
    shl v29.2d, v17.2d, #2
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #26
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    zip1 v0.2d, v16.2d, v17.2d
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x29, #80]
    zip2 v4.2d, v16.2d, v17.2d
    ldr x5, [x29, #456]
    sub x5, x5, x6
    str q0, [x3, #128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q4, [x20, #128]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    stp q8, q12, [x25, #-768]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x13, #242]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #242]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x29, #96]
    shl v29.2d, v16.2d, #1
    ldr x5, [x29, #464]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #27
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #249]
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ldur d30, [x14, #249]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x29, #112]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x29, #472]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #28
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v17.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x29, #128]
    str q1, [x3, #272]
    ldr x5, [x29, #480]
    sub x5, x5, x6
    str q5, [x20, #272]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    stp q9, q13, [x25, #-480]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #114]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #114]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ushr v29.2d, v16.2d, #1
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x29, #144]
    ushr v30.2d, v16.2d, #29
    ldr x5, [x29, #488]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #121]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #121]
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x29, #160]
    ushr v29.2d, v17.2d, #2
    ldr x5, [x29, #496]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x29, #176]
    str q2, [x3, #416]
    ldr x5, [x29, #504]
    sub x5, x5, x6
    str q6, [x20, #416]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    stp q10, q14, [x25, #-192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #242]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #242]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x29, #192]
    ushr v29.2d, v16.2d, #3
    ldr x5, [x29, #512]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #31
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d17, [x22, #248]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    ldur d30, [x23, #248]
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x29, #208]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x29, #520]
    sub x5, x5, x6
    ushr v29.2d, v17.2d, #12
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v17.2d, #40
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    orr v30.16b, v30.16b, v28.16b
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q3, [x3, #560]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #560]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x25, #96]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x29, #240]
    sub v18.4s, v2.4s, v0.4s
    ldr x5, [x29, #536]
    sub x5, x5, x6
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #128]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #272]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q18, [x21, #416]
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x29, #256]
    str q19, [x21, #560]
    ldr x5, [x29, #544]
    sub x5, x5, x6
    str q20, [x21, #704]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v16.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v18.4s, v6.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    mov x6, xzr
    mov x12, xzr
    sub v20.4s, v17.4s, v16.4s
    ldr x5, [x29, #552]
    sub x5, x5, x6
    str q16, [x15, #128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q17, [x15, #272]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x15, #416]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x15, #560]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q20, [x15, #704]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    stp q21, q22, [x25, #384]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x25, #672]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x25, #960]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x25, #1248]
    str q22, [x25, #1264]
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_project_joint:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    mov x4, #8
.Ljoint_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #288]
    add x5, x3, #0
    ldr q2, [x1, #848]
    add x6, x5, #848
    ldr q3, [x1, #1136]
    add x7, x6, #848
    ldr q4, [x1, #1696]
    ldp x8, x9, [x5, #0]
    ldr q5, [x1, #1984]
    ldp x10, x11, [x5, #144]
    add v1.2d, v1.2d, v2.2d
    ldp x12, x13, [x6, #0]
    add v2.2d, v1.2d, v0.2d
    ldp x14, x15, [x6, #144]
    add v1.2d, v1.2d, v3.2d
    sub v4.2d, v2.2d, v4.2d
    ldp x16, x17, [x7, #0]
    sub v5.2d, v1.2d, v5.2d
    ldp x19, x20, [x7, #144]
    add x10, x10, x12
    str q4, [x0, #288]
    add x11, x11, x13
    ldr q1, [x1, #2544]
    add x12, x10, x8
    ldr q2, [x1, #2832]
    add x13, x11, x9
    ldr q6, [x1, #3392]
    add x10, x10, x14
    ldr q7, [x1, #3680]
    add x11, x11, x15
    ldr q16, [x1, #4240]
    ldr q17, [x1, #4528]
    sub x16, x12, x16
    add v2.2d, v2.2d, v6.2d
    sub x17, x13, x17
    add v6.2d, v2.2d, v1.2d
    sub x19, x10, x19
    add v2.2d, v2.2d, v7.2d
    sub x20, x11, x20
    sub v16.2d, v6.2d, v16.2d
    sub v17.2d, v2.2d, v17.2d
    stp x16, x17, [x2, #144]
    str q17, [x0, #1728]
    add x5, x3, #2544
    add v5.2d, v5.2d, v1.2d
    add v0.2d, v5.2d, v0.2d
    add x6, x5, #848
    add v5.2d, v5.2d, v17.2d
    add x7, x6, #848
    ldp x10, x11, [x5, #0]
    add v3.2d, v3.2d, v16.2d
    ldp x12, x13, [x5, #144]
    add v4.2d, v3.2d, v4.2d
    ldp x21, x22, [x6, #0]
    add v3.2d, v3.2d, v7.2d
    ldp x23, x24, [x6, #144]
    ldr q1, [x1, #5088]
    ldp x25, x26, [x7, #0]
    ldr q2, [x1, #5376]
    ldp x27, x28, [x7, #144]
    ldr q6, [x1, #5936]
    ldr q7, [x1, #6224]
    add x12, x12, x21
    ldr q16, [x1, #6784]
    add x13, x13, x22
    ldr q17, [x1, #7072]
    add x21, x12, x10
    add v2.2d, v2.2d, v6.2d
    add x22, x13, x11
    add v6.2d, v2.2d, v1.2d
    add x12, x12, x23
    add v2.2d, v2.2d, v7.2d
    add x13, x13, x24
    sub v16.2d, v6.2d, v16.2d
    sub x25, x21, x25
    sub v17.2d, v2.2d, v17.2d
    sub v0.2d, v0.2d, v1.2d
    sub x26, x22, x26
    str q0, [x0, #576]
    sub x27, x12, x27
    sub v4.2d, v4.2d, v16.2d
    sub x28, x13, x28
    str q4, [x0, #864]
    add x5, x2, #864
    sub v5.2d, v5.2d, v17.2d
    stp x27, x28, [x5]
    str q5, [x0, #1152]
    add x19, x19, x10
    sub v3.2d, v3.2d, v7.2d
    add x20, x20, x11
    str q3, [x0, #1440]
    add x8, x19, x8
    ldr q0, [x1, #16]
    ldr q1, [x1, #304]
    add x9, x20, x9
    ldr q2, [x1, #864]
    add x19, x19, x27
    ldr q3, [x1, #1152]
    add x20, x20, x28
    ldr q4, [x1, #1712]
    ldr q5, [x1, #2000]
    add v1.2d, v1.2d, v2.2d
    add x14, x14, x25
    add v2.2d, v1.2d, v0.2d
    add x15, x15, x26
    add v1.2d, v1.2d, v3.2d
    sub v4.2d, v2.2d, v4.2d
    add x16, x14, x16
    sub v5.2d, v1.2d, v5.2d
    add x17, x15, x17
    add x14, x14, x23
    str q4, [x0, #304]
    add x15, x15, x24
    ldr q1, [x1, #2560]
    add x5, x3, #1, lsl #12
    ldr q2, [x1, #2848]
    add x5, x5, #992
    ldr q6, [x1, #3408]
    add x6, x5, #848
    ldr q7, [x1, #3696]
    add x7, x6, #848
    ldr q16, [x1, #4256]
    ldr q17, [x1, #4544]
    ldp x10, x11, [x5, #0]
    add v2.2d, v2.2d, v6.2d
    ldp x12, x13, [x5, #144]
    add v6.2d, v2.2d, v1.2d
    ldp x21, x22, [x6, #0]
    add v2.2d, v2.2d, v7.2d
    ldp x23, x24, [x6, #144]
    sub v16.2d, v6.2d, v16.2d
    ldp x25, x26, [x7, #0]
    sub v17.2d, v2.2d, v17.2d
    ldp x27, x28, [x7, #144]
    str q17, [x0, #1744]
    add x12, x12, x21
    add v5.2d, v5.2d, v1.2d
    add v0.2d, v5.2d, v0.2d
    add x13, x13, x22
    add v5.2d, v5.2d, v17.2d
    add x21, x12, x10
    add x22, x13, x11
    add v3.2d, v3.2d, v16.2d
    add x12, x12, x23
    add v4.2d, v3.2d, v4.2d
    add x13, x13, x24
    add v3.2d, v3.2d, v7.2d
    sub x25, x21, x25
    ldr q1, [x1, #5104]
    sub x26, x22, x26
    ldr q2, [x1, #5392]
    sub x27, x12, x27
    ldr q6, [x1, #5952]
    ldr q7, [x1, #6240]
    sub x28, x13, x28
    ldr q16, [x1, #6800]
    sub x8, x8, x10
    ldr q17, [x1, #7088]
    sub x9, x9, x11
    add v2.2d, v2.2d, v6.2d
    stp x8, x9, [x2, #288]
    add v6.2d, v2.2d, v1.2d
    sub x16, x16, x25
    add v2.2d, v2.2d, v7.2d
    sub x17, x17, x26
    sub v16.2d, v6.2d, v16.2d
    stp x16, x17, [x2, #432]
    sub v17.2d, v2.2d, v17.2d
    sub v0.2d, v0.2d, v1.2d
    sub x19, x19, x27
    str q0, [x0, #592]
    sub x20, x20, x28
    sub v4.2d, v4.2d, v16.2d
    add x5, x2, #576
    str q4, [x0, #880]
    stp x19, x20, [x5]
    sub v5.2d, v5.2d, v17.2d
    sub x14, x14, x23
    str q5, [x0, #1168]
    sub x15, x15, x24
    sub v3.2d, v3.2d, v7.2d
    add x5, x2, #720
    str q3, [x0, #1456]
    stp x14, x15, [x5]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #16
    add x3, x3, #16
    subs x4, x4, #1
    b.ne .Ljoint_loop
    ldr q21, [x1, #4240]
    add x5, x3, #0
    ldr q20, [x1, #1696]
    add x6, x5, #848
    ldr q22, [x1, #6784]
    add x7, x6, #848
    ldr q6, [x1, #848]
    ldp x8, x9, [x5, #0]
    ldr q23, [x1, #1984]
    ldp x10, x11, [x5, #144]
    ldr q18, [x1, #3680]
    ldp x12, x13, [x6, #0]
    ldr q16, [x1, #5936]
    ldp x14, x15, [x6, #144]
    ldr q3, [x1, #288]
    ldp x16, x17, [x7, #0]
    ldr q5, [x1, #5376]
    ldp x19, x20, [x7, #144]
    ldr q7, [x1, #3392]
    add x10, x10, x12
    ldr q4, [x1, #2832]
    add x11, x11, x13
    ldr q1, [x1, #2544]
    add x12, x10, x8
    add x13, x11, x9
    ldr q17, [x1, #1136]
    add x10, x10, x14
    ldr q0, [x1, #0]
    add x11, x11, x15
    ldr q2, [x1, #5088]
    sub x16, x12, x16
    ldr q19, [x1, #6224]
    sub x17, x13, x17
    ldr q24, [x1, #4528]
    sub x19, x10, x19
    add v5.2D, v5.2D, v16.2D
    sub x20, x11, x20
    add v3.2D, v3.2D, v6.2D
    ldr q25, [x1, #7072]
    stp x16, x17, [x2, #144]
    add v4.2D, v4.2D, v7.2D
    add x5, x3, #2544
    add v6.2D, v3.2D, v0.2D
    add x6, x5, #848
    add v16.2D, v5.2D, v2.2D
    add x7, x6, #848
    add v7.2D, v4.2D, v1.2D
    ldp x10, x11, [x5, #0]
    ldp x12, x13, [x5, #144]
    add v4.2D, v4.2D, v18.2D
    ldp x21, x22, [x6, #0]
    sub v16.2D, v16.2D, v22.2D
    ldp x23, x24, [x6, #144]
    add v5.2D, v5.2D, v19.2D
    ldp x25, x26, [x7, #0]
    sub v4.2D, v4.2D, v24.2D
    ldp x27, x28, [x7, #144]
    add v3.2D, v3.2D, v17.2D
    add x12, x12, x21
    sub v6.2D, v6.2D, v20.2D
    add x13, x13, x22
    sub v7.2D, v7.2D, v21.2D
    add x21, x12, x10
    add x22, x13, x11
    str q4, [x0, #1728]
    add x12, x12, x23
    sub v5.2D, v5.2D, v25.2D
    add x13, x13, x24
    sub v3.2D, v3.2D, v23.2D
    sub x25, x21, x25
    str q6, [x0, #288]
    sub x26, x22, x26
    sub x27, x12, x27
    add v1.2D, v3.2D, v1.2D
    sub x28, x13, x28
    add v3.2D, v1.2D, v0.2D
    add x5, x2, #864
    add v1.2D, v1.2D, v4.2D
    stp x27, x28, [x5]
    add v0.2D, v17.2D, v7.2D
    add x19, x19, x10
    sub v1.2D, v1.2D, v5.2D
    add x20, x20, x11
    sub v2.2D, v3.2D, v2.2D
    add x8, x19, x8
    str q1, [x0, #1152]
    add x9, x20, x9
    add v1.2D, v0.2D, v6.2D
    add x19, x19, x27
    add v0.2D, v0.2D, v18.2D
    add x20, x20, x28
    str q2, [x0, #576]
    sub v0.2D, v0.2D, v19.2D
    add x14, x14, x25
    add x15, x15, x26
    sub v1.2D, v1.2D, v16.2D
    add x16, x14, x16
    str q1, [x0, #864]
    add x17, x15, x17
    str q0, [x0, #1440]
    add x14, x14, x23
    add x0, x0, #16
    add x15, x15, x24
    add x1, x1, #16
    add x5, x3, #1, lsl #12
    ldr q0, [x1, #0]
    add x5, x5, #992
    ldr q1, [x1, #848]
    add x6, x5, #848
    ldr q2, [x1, #1696]
    add x7, x6, #848
    ldr q3, [x1, #2544]
    ldp x10, x11, [x5, #0]
    ldr q4, [x1, #3392]
    ldp x12, x13, [x5, #144]
    ldr q5, [x1, #4240]
    ldp x21, x22, [x6, #0]
    ldr q6, [x1, #5088]
    ldp x23, x24, [x6, #144]
    ldp x25, x26, [x7, #0]
    ldr q7, [x1, #5936]
    ldp x27, x28, [x7, #144]
    ldr q8, [x1, #6784]
    add x12, x12, x21
    add v18.2d, v0.2d, v1.2d
    add x13, x13, x22
    add v20.2d, v3.2d, v4.2d
    add x21, x12, x10
    add v21.2d, v6.2d, v7.2d
    add x22, x13, x11
    sub v2.2d, v18.2d, v2.2d
    add x12, x12, x23
    sub v5.2d, v20.2d, v5.2d
    add x13, x13, x24
    add v18.2d, v18.2d, v3.2d
    sub x25, x21, x25
    sub v6.2d, v18.2d, v6.2d
    sub x26, x22, x26
    add v20.2d, v20.2d, v1.2d
    sub x27, x12, x27
    sub v7.2d, v20.2d, v7.2d
    sub x28, x13, x28
    add v18.2d, v2.2d, v5.2d
    sub x8, x8, x10
    sub x9, x9, x11
    sub v18.2d, v18.2d, v21.2d
    stp x8, x9, [x2, #288]
    add v8.2d, v18.2d, v8.2d
    sub x16, x16, x25
    sub x17, x17, x26
    str q2, [x0, #288]
    stp x16, x17, [x2, #432]
    str q6, [x0, #576]
    sub x19, x19, x27
    str q8, [x0, #864]
    sub x20, x20, x28
    str q7, [x0, #1152]
    add x5, x2, #576
    str q5, [x0, #1440]
    stp x19, x20, [x5]
    str q4, [x0, #1728]
    sub x14, x14, x23
    movi v31.2d, #0
    sub x15, x15, x24
    add x5, x2, #720
    stp x14, x15, [x5]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x3, #32]
    ldp x5, x17, [x7, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x3, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    ldp x13, x15, [x0, #256]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    stp x13, x15, [x0, #272]
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x13, x13, x4
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    ldp x13, x15, [x0, #336]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    ldp x13, x15, [x0, #368]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x13, x13, x4
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x13, x13, x4
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    add x2, x2, #512
    ldp x5, x17, [x2, #0]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x15, x15, x4
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x13, x13, x4
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x15, x15, x4
    stp x13, x15, [x0, #464]
    ldp x13, x15, [x0, #480]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x13, x13, x4
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    stp x13, x15, [x16, #0]
    ldp x13, x15, [x16, #16]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x13, x13, x4
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    stp x13, x15, [x16, #16]
    ldp x13, x15, [x16, #32]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    stp x13, x15, [x16, #32]
    ldp x13, x15, [x16, #48]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x13, x13, x4
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x15, x15, x4
    stp x13, x15, [x16, #48]
    ldp x13, x15, [x16, #64]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x15, x15, x4
    stp x13, x15, [x16, #64]
    ldp x13, x15, [x16, #80]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x15, x15, x4
    stp x13, x15, [x16, #80]
    ldp x13, x15, [x16, #96]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x15, x15, x4
    stp x13, x15, [x16, #96]
    ldp x13, x15, [x16, #112]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x15, x15, x4
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x15, x15, x4
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x13, x13, x4
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x15, x15, x4
    stp x13, x15, [x16, #160]
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x13, x13, x4
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    stp x13, x15, [x16, #176]
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x13, x13, x4
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x15, x15, x4
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x13, x13, x4
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x15, x15, x4
    stp x13, x15, [x16, #208]
    ldp x13, x15, [x16, #224]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    ldp x13, x15, [x16, #240]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x15, x15, x4
    stp x13, x15, [x16, #240]
    ldp x13, x15, [x16, #256]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x13, x13, x4
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x15, x15, x4
    stp x13, x15, [x16, #256]
    ldp x13, x15, [x16, #272]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x13, x13, x4
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x15, x15, x4
    stp x13, x15, [x16, #272]
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x13, x13, x4
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x15, x15, x4
    stp x13, x15, [x16, #288]
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x13, x13, x4
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    ldp x13, x15, [x16, #320]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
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
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x15, x15, x4
    stp x13, x15, [x16, #320]
    ldp x13, x15, [x16, #336]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    ldp x13, x15, [x16, #352]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x15, x15, x4
    stp x13, x15, [x16, #352]
    ldp x13, x15, [x16, #368]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    add x3, x3, #3680
    add x7, x3, #416
    ldp x6, x11, [x3, #0]
    ldp x5, x17, [x7, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x13, x13, x4
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x16, #400]
    ldp x13, x15, [x16, #416]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x16, #416]
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x16, #432]
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    mov x6, xzr
    mov x12, xzr
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
.Lwk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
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
    add x5, x0, #560
        slothy_zone40_begin:
                                             // Instructions:    864
                                             // Expected cycles: 216
                                             // Expected IPC:    4.00
                                             //
                                             // -------------------------------------------------------------------------------------------------- cycle (expected) --------------------------------------------------------------------------------------------------->
                                             // 0                        25                       50                       75                       100                      125                      150                      175                      200
                                             // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|---------------
        ldp w19, w20, [x3, #24]              // *.......................................................................................................................................................................................................................
        mov x6, xzr                          // *.......................................................................................................................................................................................................................
        movi v18.2D, #0                      // *.......................................................................................................................................................................................................................
        ldp w7, w8, [x3, #-16]               // *.......................................................................................................................................................................................................................
        ldr q8, [x1, #0]                     // .*......................................................................................................................................................................................................................
        ldr q0, [x2, #0]                     // .*......................................................................................................................................................................................................................
        movi v17.2D, #0                      // .*......................................................................................................................................................................................................................
        mov x4, xzr                          // .*......................................................................................................................................................................................................................
        ldr q1, [x2, #16]                    // ..*.....................................................................................................................................................................................................................
        ldr d11, [x3, #8]                    // ..*.....................................................................................................................................................................................................................
        ldr q12, [x1, #16]                   // ..*.....................................................................................................................................................................................................................
        ldr q22, [x1, #96]                   // ..*.....................................................................................................................................................................................................................
        ldr q3, [x2, #48]                    // ...*....................................................................................................................................................................................................................
        ldr d10, [x3, #40]                   // ...*....................................................................................................................................................................................................................
        sub x21, x20, x19                    // ...*....................................................................................................................................................................................................................
        smull x10, w7, w19                   // ...*....................................................................................................................................................................................................................
        smull x6, w8, w20                    // ....*...................................................................................................................................................................................................................
        ldp w19, w20, [x3, #16]              // ....*...................................................................................................................................................................................................................
        ldr q4, [x2, #64]                    // ....*...................................................................................................................................................................................................................
        smull v28.2D, v8.2S, v0.2S           // ....*...................................................................................................................................................................................................................
        ldr q5, [x2, #80]                    // .....*..................................................................................................................................................................................................................
        ldr d9, [x3, #0]                     // .....*..................................................................................................................................................................................................................
        sub x9, x8, x7                       // .....*..................................................................................................................................................................................................................
        smull v26.2D, v8.2S, v1.2S           // .....*..................................................................................................................................................................................................................
        smull x11, w9, w21                   // ......*.................................................................................................................................................................................................................
        smull2 v23.2D, v8.4S, v0.4S          // ......*.................................................................................................................................................................................................................
        ldp w12, w13, [x3, #-8]              // ......*.................................................................................................................................................................................................................
        ldr q16, [x2, #128]                  // ......*.................................................................................................................................................................................................................
        smull2 v18.2D, v8.4S, v1.4S          // .......*................................................................................................................................................................................................................
        ldr d13, [x3, #32]                   // .......*................................................................................................................................................................................................................
        sub x21, x20, x19                    // .......*................................................................................................................................................................................................................
        ldr q7, [x2, #112]                   // .......*................................................................................................................................................................................................................
        smlal v26.2D, v12.2S, v0.2S          // ........*...............................................................................................................................................................................................................
        add v27.2D, v28.2D, v17.2D           // ........*...............................................................................................................................................................................................................
        ldr q2, [x2, #32]                    // ........*...............................................................................................................................................................................................................
        smull v25.2D, v9.2S, v10.2S          // ........*...............................................................................................................................................................................................................
        smull v24.2D, v9.2S, v11.2S          // .........*..............................................................................................................................................................................................................
        ldr q19, [x1, #32]                   // .........*..............................................................................................................................................................................................................
        smull x8, w8, w13                    // .........*..............................................................................................................................................................................................................
        smull x7, w7, w12                    // .........*..............................................................................................................................................................................................................
        ldr d14, [x3, #72]                   // ..........*.............................................................................................................................................................................................................
        smlal2 v18.2D, v12.4S, v0.4S         // ..........*.............................................................................................................................................................................................................
        add v28.2D, v28.2D, v23.2D           // ..........*.............................................................................................................................................................................................................
        add v23.2D, v26.2D, v23.2D           // ..........*.............................................................................................................................................................................................................
        ldr d15, [x3, #104]                  // ...........*............................................................................................................................................................................................................
        smaddl x6, w20, w13, x6              // ...........*............................................................................................................................................................................................................
        sub x14, x13, x12                    // ...........*............................................................................................................................................................................................................
        add x13, x7, x8                      // ...........*............................................................................................................................................................................................................
        smull x9, w9, w14                    // ............*...........................................................................................................................................................................................................
        sub v24.2D, v28.2D, v24.2D           // ............*...........................................................................................................................................................................................................
        smlal v25.2D, v13.2S, v11.2S         // ............*...........................................................................................................................................................................................................
        smull2 v17.2D, v8.4S, v3.4S          // ............*...........................................................................................................................................................................................................
        ldr q6, [x2, #96]                    // .............*..........................................................................................................................................................................................................
        ldr q20, [x1, #48]                   // .............*..........................................................................................................................................................................................................
        smaddl x10, w19, w12, x10            // .............*..........................................................................................................................................................................................................
        sub x9, x13, x9                      // .............*..........................................................................................................................................................................................................
        ldp w12, w13, [x3, #56]              // ..............*.........................................................................................................................................................................................................
        smaddl x11, w21, w14, x11            // ..............*.........................................................................................................................................................................................................
        add v26.2D, v26.2D, v18.2D           // ..............*.........................................................................................................................................................................................................
        stp q27, q24, [x0, #0]               // ..............*.........................................................................................................................................................................................................
        add x14, x7, x4                      // ...............*........................................................................................................................................................................................................
        add x7, x10, x8                      // ...............*........................................................................................................................................................................................................
        add x8, x10, x6                      // ...............*........................................................................................................................................................................................................
        sub v25.2D, v26.2D, v25.2D           // ...............*........................................................................................................................................................................................................
        smull v24.2D, v9.2S, v14.2S          // ................*.......................................................................................................................................................................................................
        sub x8, x8, x11                      // ................*.......................................................................................................................................................................................................
        ldp w10, w11, [x3, #88]              // ................*.......................................................................................................................................................................................................
        stp x7, x8, [x5, #16]                // ................*.......................................................................................................................................................................................................
        ldp w7, w8, [x3, #-16]               // .................*......................................................................................................................................................................................................
        stp q23, q25, [x0, #32]              // .................*......................................................................................................................................................................................................
        smull2 v23.2D, v8.4S, v2.4S          // .................*......................................................................................................................................................................................................
        stp x14, x9, [x5, #0]                // .................*......................................................................................................................................................................................................
        sub x14, x13, x12                    // ..................*.....................................................................................................................................................................................................
        smull v25.2D, v9.2S, v15.2S          // ..................*.....................................................................................................................................................................................................
        ldr q21, [x1, #80]                   // ..................*.....................................................................................................................................................................................................
        sub x17, x11, x10                    // ..................*.....................................................................................................................................................................................................
        sub x9, x8, x7                       // ...................*....................................................................................................................................................................................................
        smull x10, w7, w10                   // ...................*....................................................................................................................................................................................................
        smlal v25.2D, v13.2S, v14.2S         // ...................*....................................................................................................................................................................................................
        ldr d14, [x3, #64]                   // ...................*....................................................................................................................................................................................................
        smull x7, w7, w12                    // ....................*...................................................................................................................................................................................................
        smull v26.2D, v8.2S, v3.2S           // ....................*...................................................................................................................................................................................................
        smull x4, w8, w11                    // ....................*...................................................................................................................................................................................................
        ldp w16, w15, [x3, #48]              // ....................*...................................................................................................................................................................................................
        smull v28.2D, v8.2S, v2.2S           // .....................*..................................................................................................................................................................................................
        smull x8, w8, w13                    // .....................*..................................................................................................................................................................................................
        smaddl x4, w20, w13, x4              // .....................*..................................................................................................................................................................................................
        smlal v24.2D, v13.2S, v10.2S         // .....................*..................................................................................................................................................................................................
        smlal v25.2D, v14.2S, v10.2S         // ......................*.................................................................................................................................................................................................
        ldr d10, [x3, #96]                   // ......................*.................................................................................................................................................................................................
        smaddl x10, w19, w12, x10            // ......................*.................................................................................................................................................................................................
        ldp w12, w13, [x3, #24]              // ......................*.................................................................................................................................................................................................
        smull x11, w9, w17                   // .......................*................................................................................................................................................................................................
        sub x17, x15, x16                    // .......................*................................................................................................................................................................................................
        smlal v26.2D, v12.2S, v2.2S          // .......................*................................................................................................................................................................................................
        smlal v26.2D, v19.2S, v1.2S          // .......................*................................................................................................................................................................................................
        smull x9, w9, w14                    // ........................*...............................................................................................................................................................................................
        smlal v28.2D, v12.2S, v1.2S          // ........................*...............................................................................................................................................................................................
        smaddl x11, w21, w14, x11            // ........................*...............................................................................................................................................................................................
        smlal v25.2D, v10.2S, v11.2S         // ........................*...............................................................................................................................................................................................
        sub x14, x13, x12                    // .........................*..............................................................................................................................................................................................
        smaddl x7, w19, w12, x7              // .........................*..............................................................................................................................................................................................
        smlal2 v23.2D, v12.4S, v1.4S         // .........................*..............................................................................................................................................................................................
        smaddl x8, w20, w13, x8              // .........................*..............................................................................................................................................................................................
        smaddl x10, w16, w12, x10            // ..........................*.............................................................................................................................................................................................
        smlal2 v17.2D, v12.4S, v2.4S         // ..........................*.............................................................................................................................................................................................
        smlal2 v17.2D, v19.4S, v1.4S         // ..........................*.............................................................................................................................................................................................
        smaddl x4, w15, w13, x4              // ..........................*.............................................................................................................................................................................................
        ldp w12, w13, [x3, #-8]              // ...........................*............................................................................................................................................................................................
        smlal v28.2D, v19.2S, v0.2S          // ...........................*............................................................................................................................................................................................
        smaddl x9, w21, w14, x9              // ...........................*............................................................................................................................................................................................
        smlal2 v23.2D, v19.4S, v0.4S         // ...........................*............................................................................................................................................................................................
        smaddl x11, w17, w14, x11            // ............................*...........................................................................................................................................................................................
        smlal v24.2D, v14.2S, v11.2S         // ............................*...........................................................................................................................................................................................
        smlal v26.2D, v20.2S, v0.2S          // ............................*...........................................................................................................................................................................................
        smaddl x8, w15, w13, x8              // ............................*...........................................................................................................................................................................................
        smaddl x7, w16, w12, x7              // .............................*..........................................................................................................................................................................................
        smlal2 v17.2D, v20.4S, v0.4S         // .............................*..........................................................................................................................................................................................
        add v31.2D, v28.2D, v18.2D           // .............................*..........................................................................................................................................................................................
        sub x14, x13, x12                    // .............................*..........................................................................................................................................................................................
        ldp w15, w16, [x3, #80]              // ..............................*.........................................................................................................................................................................................
        smaddl x9, w17, w14, x9              // ..............................*.........................................................................................................................................................................................
        add v28.2D, v28.2D, v23.2D           // ..............................*.........................................................................................................................................................................................
        ldr d27, [x3, #136]                  // ..............................*.........................................................................................................................................................................................
        smull2 v18.2D, v8.4S, v5.4S          // ...............................*........................................................................................................................................................................................
        add v23.2D, v26.2D, v23.2D           // ...............................*........................................................................................................................................................................................
        sub v24.2D, v28.2D, v24.2D           // ...............................*........................................................................................................................................................................................
        add v28.2D, v26.2D, v17.2D           // ...............................*........................................................................................................................................................................................
        smaddl x10, w15, w12, x10            // ................................*.......................................................................................................................................................................................
        add x12, x7, x6                      // ................................*.......................................................................................................................................................................................
        add x7, x7, x8                       // ................................*.......................................................................................................................................................................................
        smaddl x4, w16, w13, x4              // ................................*.......................................................................................................................................................................................
        stp q31, q24, [x0, #64]              // .................................*......................................................................................................................................................................................
        sub x17, x16, x15                    // .................................*......................................................................................................................................................................................
        sub x7, x7, x9                       // .................................*......................................................................................................................................................................................
        sub v24.2D, v28.2D, v25.2D           // .................................*......................................................................................................................................................................................
        stp x12, x7, [x5, #32]               // ..................................*.....................................................................................................................................................................................
        add x7, x10, x8                      // ..................................*.....................................................................................................................................................................................
        smaddl x11, w17, w14, x11            // ..................................*.....................................................................................................................................................................................
        add x8, x10, x4                      // ..................................*.....................................................................................................................................................................................
        smull v28.2D, v8.2S, v4.2S           // ...................................*....................................................................................................................................................................................
        ldp w12, w13, [x3, #120]             // ...................................*....................................................................................................................................................................................
        ldr d25, [x3, #168]                  // ...................................*....................................................................................................................................................................................
        sub x8, x8, x11                      // ...................................*....................................................................................................................................................................................
        ldp w10, w11, [x3, #152]             // ....................................*...................................................................................................................................................................................
        smlal2 v18.2D, v12.4S, v4.4S         // ....................................*...................................................................................................................................................................................
        stp q23, q24, [x0, #96]              // ....................................*...................................................................................................................................................................................
        stp x7, x8, [x5, #48]                // ....................................*...................................................................................................................................................................................
        smull2 v23.2D, v8.4S, v4.4S          // .....................................*..................................................................................................................................................................................
        ldp w7, w17, [x3, #-16]              // .....................................*..................................................................................................................................................................................
        smull v26.2D, v8.2S, v5.2S           // .....................................*..................................................................................................................................................................................
        sub x14, x13, x12                    // .....................................*..................................................................................................................................................................................
        smull v25.2D, v9.2S, v25.2S          // ......................................*.................................................................................................................................................................................
        sub x16, x11, x10                    // ......................................*.................................................................................................................................................................................
        smull v24.2D, v9.2S, v27.2S          // ......................................*.................................................................................................................................................................................
        smull x6, w17, w11                   // ......................................*.................................................................................................................................................................................
        smull x8, w17, w13                   // .......................................*................................................................................................................................................................................
        ldr d30, [x3, #128]                  // .......................................*................................................................................................................................................................................
        smlal v25.2D, v13.2S, v27.2S         // .......................................*................................................................................................................................................................................
        ldr d27, [x3, #72]                   // .......................................*................................................................................................................................................................................
        smlal2 v18.2D, v19.4S, v3.4S         // ........................................*...............................................................................................................................................................................
        ldr q29, [x1, #64]                   // ........................................*...............................................................................................................................................................................
        sub x15, x17, x7                     // ........................................*...............................................................................................................................................................................
        smull x10, w7, w10                   // ........................................*...............................................................................................................................................................................
        smlal v25.2D, v14.2S, v15.2S         // .........................................*..............................................................................................................................................................................
        smull x7, w7, w12                    // .........................................*..............................................................................................................................................................................
        ldr d31, [x3, #40]                   // .........................................*..............................................................................................................................................................................
        smaddl x10, w19, w12, x10            // .........................................*..............................................................................................................................................................................
        smlal v24.2D, v13.2S, v15.2S         // ..........................................*.............................................................................................................................................................................
        smlal v25.2D, v10.2S, v27.2S         // ..........................................*.............................................................................................................................................................................
        smaddl x6, w20, w13, x6              // ..........................................*.............................................................................................................................................................................
        ldp w12, w13, [x3, #88]              // ..........................................*.............................................................................................................................................................................
        smlal v24.2D, v14.2S, v27.2S         // ...........................................*............................................................................................................................................................................
        smull x11, w15, w16                  // ...........................................*............................................................................................................................................................................
        smlal v24.2D, v10.2S, v31.2S         // ...........................................*............................................................................................................................................................................
        smull x9, w15, w14                   // ...........................................*............................................................................................................................................................................
        ldp w15, w16, [x3, #48]              // ............................................*...........................................................................................................................................................................
        smaddl x11, w21, w14, x11            // ............................................*...........................................................................................................................................................................
        smlal2 v23.2D, v12.4S, v3.4S         // ............................................*...........................................................................................................................................................................
        sub x14, x13, x12                    // ............................................*...........................................................................................................................................................................
        smaddl x8, w20, w13, x8              // .............................................*..........................................................................................................................................................................
        smlal2 v23.2D, v19.4S, v2.4S         // .............................................*..........................................................................................................................................................................
        smlal2 v23.2D, v20.4S, v1.4S         // .............................................*..........................................................................................................................................................................
        smaddl x7, w19, w12, x7              // .............................................*..........................................................................................................................................................................
        smaddl x10, w15, w12, x10            // ..............................................*.........................................................................................................................................................................
        sub x17, x16, x15                    // ..............................................*.........................................................................................................................................................................
        smlal v26.2D, v12.2S, v4.2S          // ..............................................*.........................................................................................................................................................................
        smlal v26.2D, v19.2S, v3.2S          // ..............................................*.........................................................................................................................................................................
        smaddl x6, w16, w13, x6              // ...............................................*........................................................................................................................................................................
        ldp w12, w13, [x3, #56]              // ...............................................*........................................................................................................................................................................
        smaddl x11, w17, w14, x11            // ...............................................*........................................................................................................................................................................
        smlal v26.2D, v20.2S, v2.2S          // ...............................................*........................................................................................................................................................................
        smaddl x9, w21, w14, x9              // ................................................*.......................................................................................................................................................................
        smlal v28.2D, v12.2S, v3.2S          // ................................................*.......................................................................................................................................................................
        smaddl x8, w16, w13, x8              // ................................................*.......................................................................................................................................................................
        smlal v26.2D, v29.2S, v1.2S          // ................................................*.......................................................................................................................................................................
        sub x14, x13, x12                    // .................................................*......................................................................................................................................................................
        smaddl x7, w15, w12, x7              // .................................................*......................................................................................................................................................................
        ldp w16, w15, [x3, #80]              // .................................................*......................................................................................................................................................................
        smlal2 v18.2D, v20.4S, v2.4S         // .................................................*......................................................................................................................................................................
        smlal2 v18.2D, v29.4S, v1.4S         // ..................................................*.....................................................................................................................................................................
        smaddl x9, w17, w14, x9              // ..................................................*.....................................................................................................................................................................
        smlal v28.2D, v19.2S, v2.2S          // ..................................................*.....................................................................................................................................................................
        smlal v28.2D, v20.2S, v1.2S          // ..................................................*.....................................................................................................................................................................
        smlal v28.2D, v29.2S, v0.2S          // ...................................................*....................................................................................................................................................................
        smaddl x6, w15, w13, x6              // ...................................................*....................................................................................................................................................................
        ldp w17, w13, [x3, #24]              // ...................................................*....................................................................................................................................................................
        smlal2 v23.2D, v29.4S, v0.4S         // ...................................................*....................................................................................................................................................................
        smaddl x12, w16, w12, x10            // ....................................................*...................................................................................................................................................................
        sub x10, x15, x16                    // ....................................................*...................................................................................................................................................................
        ldr d29, [x3, #160]                  // ....................................................*...................................................................................................................................................................
        smlal2 v18.2D, v21.4S, v0.4S         // ....................................................*...................................................................................................................................................................
        smaddl x11, w10, w14, x11            // .....................................................*..................................................................................................................................................................
        smlal v24.2D, v30.2S, v11.2S         // .....................................................*..................................................................................................................................................................
        smaddl x8, w15, w13, x8              // .....................................................*..................................................................................................................................................................
        smlal v25.2D, v30.2S, v31.2S         // .....................................................*..................................................................................................................................................................
        sub x14, x13, x17                    // ......................................................*.................................................................................................................................................................
        add v31.2D, v28.2D, v17.2D           // ......................................................*.................................................................................................................................................................
        smlal v25.2D, v29.2S, v11.2S         // ......................................................*.................................................................................................................................................................
        add v28.2D, v28.2D, v23.2D           // ......................................................*.................................................................................................................................................................
        smaddl x7, w16, w17, x7              // .......................................................*................................................................................................................................................................
        ldp w15, w16, [x3, #112]             // .......................................................*................................................................................................................................................................
        smaddl x9, w10, w14, x9              // .......................................................*................................................................................................................................................................
        smlal v26.2D, v21.2S, v0.2S          // .......................................................*................................................................................................................................................................
        sub v24.2D, v28.2D, v24.2D           // ........................................................*...............................................................................................................................................................
        smaddl x10, w15, w17, x12            // ........................................................*...............................................................................................................................................................
        sub x17, x16, x15                    // ........................................................*...............................................................................................................................................................
        add v23.2D, v26.2D, v23.2D           // ........................................................*...............................................................................................................................................................
        smaddl x6, w16, w13, x6              // .........................................................*..............................................................................................................................................................
        ldp w12, w13, [x3, #-8]              // .........................................................*..............................................................................................................................................................
        smaddl x11, w17, w14, x11            // .........................................................*..............................................................................................................................................................
        smaddl x8, w16, w13, x8              // .........................................................*..............................................................................................................................................................
        sub x14, x13, x12                    // ..........................................................*.............................................................................................................................................................
        smaddl x15, w15, w12, x7             // ..........................................................*.............................................................................................................................................................
        smull v28.2D, v8.2S, v6.2S           // ..........................................................*.............................................................................................................................................................
        ldr d27, [x3, #200]                  // ..........................................................*.............................................................................................................................................................
        stp q31, q24, [x0, #128]             // ...........................................................*............................................................................................................................................................
        smull2 v17.2D, v8.4S, v7.4S          // ...........................................................*............................................................................................................................................................
        smaddl x9, w17, w14, x9              // ...........................................................*............................................................................................................................................................
        ldp w17, w7, [x3, #144]              // ...........................................................*............................................................................................................................................................
        add v24.2D, v26.2D, v18.2D           // ............................................................*...........................................................................................................................................................
        add x16, x15, x4                     // ............................................................*...........................................................................................................................................................
        smull v26.2D, v8.2S, v7.2S           // ............................................................*...........................................................................................................................................................
        add x15, x15, x8                     // ............................................................*...........................................................................................................................................................
        sub x15, x15, x9                     // .............................................................*..........................................................................................................................................................
        sub v24.2D, v24.2D, v25.2D           // .............................................................*..........................................................................................................................................................
        ldr d25, [x3, #232]                  // .............................................................*..........................................................................................................................................................
        stp x16, x15, [x5, #64]              // .............................................................*..........................................................................................................................................................
        smaddl x10, w17, w12, x10            // ..............................................................*.........................................................................................................................................................
        smlal2 v17.2D, v12.4S, v6.4S         // ..............................................................*.........................................................................................................................................................
        sub x17, x7, x17                     // ..............................................................*.........................................................................................................................................................
        stp q23, q24, [x0, #160]             // ..............................................................*.........................................................................................................................................................
        smull v24.2D, v9.2S, v27.2S          // ...............................................................*........................................................................................................................................................
        smaddl x6, w7, w13, x6               // ...............................................................*........................................................................................................................................................
        add x7, x10, x8                      // ...............................................................*........................................................................................................................................................
        smaddl x11, w17, w14, x11            // ...............................................................*........................................................................................................................................................
        ldp w14, w9, [x3, #216]              // ................................................................*.......................................................................................................................................................
        smull v25.2D, v9.2S, v25.2S          // ................................................................*.......................................................................................................................................................
        smull2 v23.2D, v8.4S, v6.4S          // ................................................................*.......................................................................................................................................................
        add x8, x10, x6                      // ................................................................*.......................................................................................................................................................
        sub x8, x8, x11                      // .................................................................*......................................................................................................................................................
        ldp w17, w11, [x3, #184]             // .................................................................*......................................................................................................................................................
        smlal v26.2D, v12.2S, v6.2S          // .................................................................*......................................................................................................................................................
        stp x7, x8, [x5, #80]                // .................................................................*......................................................................................................................................................
        smlal v25.2D, v13.2S, v27.2S         // ..................................................................*.....................................................................................................................................................
        ldp w7, w8, [x3, #-16]               // ..................................................................*.....................................................................................................................................................
        sub x12, x9, x14                     // ..................................................................*.....................................................................................................................................................
        ldr d27, [x3, #168]                  // ..................................................................*.....................................................................................................................................................
        smull x4, w8, w9                     // ...................................................................*....................................................................................................................................................
        sub x10, x8, x7                      // ...................................................................*....................................................................................................................................................
        smull x8, w8, w11                    // ...................................................................*....................................................................................................................................................
        smull x13, w10, w12                  // ...................................................................*....................................................................................................................................................
        smaddl x4, w20, w11, x4              // ....................................................................*...................................................................................................................................................
        sub x12, x11, x17                    // ....................................................................*...................................................................................................................................................
        ldp w16, w15, [x3, #48]              // ....................................................................*...................................................................................................................................................
        ldr d30, [x3, #136]                  // ....................................................................*...................................................................................................................................................
        smlal v28.2D, v12.2S, v5.2S          // .....................................................................*..................................................................................................................................................
        smull x11, w7, w14                   // .....................................................................*..................................................................................................................................................
        smull x9, w10, w12                   // .....................................................................*..................................................................................................................................................
        smlal v24.2D, v13.2S, v27.2S         // .....................................................................*..................................................................................................................................................
        smaddl x10, w19, w17, x11            // ......................................................................*.................................................................................................................................................
        smlal v25.2D, v14.2S, v27.2S         // ......................................................................*.................................................................................................................................................
        smlal v25.2D, v10.2S, v30.2S         // ......................................................................*.................................................................................................................................................
        smaddl x11, w21, w12, x13            // ......................................................................*.................................................................................................................................................
        ldp w12, w13, [x3, #152]             // .......................................................................*................................................................................................................................................
        smlal v24.2D, v14.2S, v30.2S         // .......................................................................*................................................................................................................................................
        smull x7, w7, w17                    // .......................................................................*................................................................................................................................................
        smlal2 v17.2D, v19.4S, v5.4S         // .......................................................................*................................................................................................................................................
        smlal2 v17.2D, v20.4S, v4.4S         // ........................................................................*...............................................................................................................................................
        sub x14, x13, x12                    // ........................................................................*...............................................................................................................................................
        smaddl x7, w19, w12, x7              // ........................................................................*...............................................................................................................................................
        smlal v26.2D, v19.2S, v5.2S          // ........................................................................*...............................................................................................................................................
        smlal v26.2D, v20.2S, v4.2S          // .........................................................................*..............................................................................................................................................
        smaddl x12, w16, w12, x10            // .........................................................................*..............................................................................................................................................
        ldp w10, w17, [x3, #120]             // .........................................................................*..............................................................................................................................................
        smaddl x8, w20, w13, x8              // .........................................................................*..............................................................................................................................................
        smlal v24.2D, v10.2S, v15.2S         // ..........................................................................*.............................................................................................................................................
        smaddl x4, w15, w13, x4              // ..........................................................................*.............................................................................................................................................
        sub x13, x15, x16                    // ..........................................................................*.............................................................................................................................................
        smlal v28.2D, v19.2S, v4.2S          // ..........................................................................*.............................................................................................................................................
        smaddl x11, w13, w14, x11            // ...........................................................................*............................................................................................................................................
        smlal v28.2D, v20.2S, v3.2S          // ...........................................................................*............................................................................................................................................
        smaddl x8, w15, w17, x8              // ...........................................................................*............................................................................................................................................
        smlal2 v23.2D, v12.4S, v5.4S         // ...........................................................................*............................................................................................................................................
        smlal2 v23.2D, v19.4S, v4.4S         // ............................................................................*...........................................................................................................................................
        smaddl x7, w16, w10, x7              // ............................................................................*...........................................................................................................................................
        ldp w15, w16, [x3, #80]              // ............................................................................*...........................................................................................................................................
        smlal2 v23.2D, v20.4S, v3.4S         // ............................................................................*...........................................................................................................................................
        smaddl x9, w21, w14, x9              // .............................................................................*..........................................................................................................................................
        sub x14, x17, x10                    // .............................................................................*..........................................................................................................................................
        smaddl x9, w13, w14, x9              // .............................................................................*..........................................................................................................................................
        ldr d29, [x3, #192]                  // .............................................................................*..........................................................................................................................................
        smaddl x10, w15, w10, x12            // ..............................................................................*.........................................................................................................................................
        ldp w12, w13, [x3, #88]              // ..............................................................................*.........................................................................................................................................
        smaddl x4, w16, w17, x4              // ..............................................................................*.........................................................................................................................................
        sub x17, x16, x15                    // ..............................................................................*.........................................................................................................................................
        ldr d27, [x3, #40]                   // ...............................................................................*........................................................................................................................................
        ldr q10, [x1, #64]                   // ...............................................................................*........................................................................................................................................
        smaddl x11, w17, w14, x11            // ...............................................................................*........................................................................................................................................
        ldr d30, [x3, #128]                  // ...............................................................................*........................................................................................................................................
        ldr d31, [x3, #72]                   // ................................................................................*.......................................................................................................................................
        smaddl x8, w16, w13, x8              // ................................................................................*.......................................................................................................................................
        sub x14, x13, x12                    // ................................................................................*.......................................................................................................................................
        smaddl x7, w15, w12, x7              // ................................................................................*.......................................................................................................................................
        ldp w16, w15, [x3, #112]             // .................................................................................*......................................................................................................................................
        smlal v26.2D, v10.2S, v3.2S          // .................................................................................*......................................................................................................................................
        smlal v26.2D, v21.2S, v2.2S          // .................................................................................*......................................................................................................................................
        smaddl x9, w17, w14, x9              // .................................................................................*......................................................................................................................................
        smlal v25.2D, v30.2S, v15.2S         // ..................................................................................*.....................................................................................................................................
        ldr d15, [x3, #160]                  // ..................................................................................*.....................................................................................................................................
        smlal2 v17.2D, v10.4S, v3.4S         // ..................................................................................*.....................................................................................................................................
        smlal2 v17.2D, v21.4S, v2.4S         // ..................................................................................*.....................................................................................................................................
        smaddl x4, w15, w13, x4              // ...................................................................................*....................................................................................................................................
        ldp w13, w17, [x3, #56]              // ...................................................................................*....................................................................................................................................
        smlal v24.2D, v30.2S, v31.2S         // ...................................................................................*....................................................................................................................................
        smaddl x12, w16, w12, x10            // ...................................................................................*....................................................................................................................................
        sub x10, x15, x16                    // ....................................................................................*...................................................................................................................................
        smlal v24.2D, v15.2S, v27.2S         // ....................................................................................*...................................................................................................................................
        smaddl x11, w10, w14, x11            // ....................................................................................*...................................................................................................................................
        smlal v25.2D, v15.2S, v31.2S         // ....................................................................................*...................................................................................................................................
        smaddl x7, w16, w13, x7              // .....................................................................................*..................................................................................................................................
        sub x14, x17, x13                    // .....................................................................................*..................................................................................................................................
        smlal2 v23.2D, v10.4S, v2.4S         // .....................................................................................*..................................................................................................................................
        smlal2 v23.2D, v21.4S, v1.4S         // .....................................................................................*..................................................................................................................................
        smaddl x8, w15, w17, x8              // ......................................................................................*.................................................................................................................................
        ldp w15, w16, [x3, #144]             // ......................................................................................*.................................................................................................................................
        smaddl x9, w10, w14, x9              // ......................................................................................*.................................................................................................................................
        smlal v28.2D, v10.2S, v2.2S          // ......................................................................................*.................................................................................................................................
        smlal v28.2D, v21.2S, v1.2S          // .......................................................................................*................................................................................................................................
        smaddl x10, w15, w13, x12            // .......................................................................................*................................................................................................................................
        smlal v24.2D, v29.2S, v11.2S         // .......................................................................................*................................................................................................................................
        smaddl x4, w16, w17, x4              // .......................................................................................*................................................................................................................................
        ldp w12, w13, [x3, #24]              // ........................................................................................*...............................................................................................................................
        ldr q30, [x1, #112]                  // ........................................................................................*...............................................................................................................................
        sub x17, x16, x15                    // ........................................................................................*...............................................................................................................................
        smlal v28.2D, v22.2S, v0.2S          // ........................................................................................*...............................................................................................................................
        smlal2 v23.2D, v22.4S, v0.4S         // .........................................................................................*..............................................................................................................................
        smaddl x11, w17, w14, x11            // .........................................................................................*..............................................................................................................................
        smlal2 v17.2D, v22.4S, v1.4S         // .........................................................................................*..............................................................................................................................
        smlal2 v17.2D, v30.4S, v0.4S         // .........................................................................................*..............................................................................................................................
        smaddl x7, w15, w12, x7              // ..........................................................................................*.............................................................................................................................
        sub x14, x13, x12                    // ..........................................................................................*.............................................................................................................................
        smaddl x8, w16, w13, x8              // ..........................................................................................*.............................................................................................................................
        ldp w15, w16, [x3, #176]             // ..........................................................................................*.............................................................................................................................
        smlal v25.2D, v29.2S, v27.2S         // ...........................................................................................*............................................................................................................................
        add v27.2D, v28.2D, v18.2D           // ...........................................................................................*............................................................................................................................
        add v28.2D, v28.2D, v23.2D           // ...........................................................................................*............................................................................................................................
        smaddl x9, w17, w14, x9              // ...........................................................................................*............................................................................................................................
        smlal v26.2D, v22.2S, v1.2S          // ............................................................................................*...........................................................................................................................
        smlal v26.2D, v30.2S, v0.2S          // ............................................................................................*...........................................................................................................................
        sub v24.2D, v28.2D, v24.2D           // ............................................................................................*...........................................................................................................................
        smaddl x4, w16, w13, x4              // ............................................................................................*...........................................................................................................................
        sub x17, x16, x15                    // .............................................................................................*..........................................................................................................................
        stp q27, q24, [x0, #192]             // .............................................................................................*..........................................................................................................................
        smaddl x10, w15, w12, x10            // .............................................................................................*..........................................................................................................................
        ldr d27, [x3, #224]                  // .............................................................................................*..........................................................................................................................
        ldp w13, w12, [x3, #-8]              // ..............................................................................................*.........................................................................................................................
        add v23.2D, v26.2D, v23.2D           // ..............................................................................................*.........................................................................................................................
        add v24.2D, v26.2D, v17.2D           // ..............................................................................................*.........................................................................................................................
        smaddl x11, w17, w14, x11            // ..............................................................................................*.........................................................................................................................
        smaddl x14, w15, w13, x7             // ...............................................................................................*........................................................................................................................
        smlal v25.2D, v27.2S, v11.2S         // ...............................................................................................*........................................................................................................................
        ldp w15, w7, [x3, #208]              // ...............................................................................................*........................................................................................................................
        smaddl x8, w16, w12, x8              // ...............................................................................................*........................................................................................................................
        sub x16, x12, x13                    // ................................................................................................*.......................................................................................................................
        smaddl x9, w17, w16, x9              // ................................................................................................*.......................................................................................................................
        add x17, x14, x6                     // ................................................................................................*.......................................................................................................................
        add x14, x14, x8                     // ................................................................................................*.......................................................................................................................
        smaddl x10, w15, w13, x10            // .................................................................................................*......................................................................................................................
        sub v24.2D, v24.2D, v25.2D           // .................................................................................................*......................................................................................................................
        ldr d25, [x3, #264]                  // .................................................................................................*......................................................................................................................
        smaddl x4, w7, w12, x4               // .................................................................................................*......................................................................................................................
        sub x12, x7, x15                     // ..................................................................................................*.....................................................................................................................
        smaddl x11, w12, w16, x11            // ..................................................................................................*.....................................................................................................................
        sub x7, x14, x9                      // ..................................................................................................*.....................................................................................................................
        ldp w12, w16, [x3, #216]             // ..................................................................................................*.....................................................................................................................
        smull v26.2D, v8.2S, v16.2S          // ...................................................................................................*....................................................................................................................
        stp x17, x7, [x5, #96]               // ...................................................................................................*....................................................................................................................
        add x7, x10, x8                      // ...................................................................................................*....................................................................................................................
        add x8, x10, x4                      // ...................................................................................................*....................................................................................................................
        ldp w10, w14, [x3, #248]             // ....................................................................................................*...................................................................................................................
        sub x8, x8, x11                      // ....................................................................................................*...................................................................................................................
        stp q23, q24, [x0, #224]             // ....................................................................................................*...................................................................................................................
        smull2 v23.2D, v8.4S, v16.4S         // ....................................................................................................*...................................................................................................................
        ldr d8, [x3, #232]                   // .....................................................................................................*..................................................................................................................
        smull v24.2D, v9.2S, v25.2S          // .....................................................................................................*..................................................................................................................
        stp x7, x8, [x5, #112]               // .....................................................................................................*..................................................................................................................
        ldp w8, w7, [x3, #-16]               // .....................................................................................................*..................................................................................................................
        sub x17, x16, x12                    // ......................................................................................................*.................................................................................................................
        smull v25.2D, v13.2S, v25.2S         // ......................................................................................................*.................................................................................................................
        smull v29.2D, v12.2S, v16.2S         // ......................................................................................................*.................................................................................................................
        sub x15, x14, x10                    // ......................................................................................................*.................................................................................................................
        smull x6, w20, w14                   // .......................................................................................................*................................................................................................................
        smlal2 v23.2D, v12.4S, v7.4S         // .......................................................................................................*................................................................................................................
        smull x11, w21, w15                  // .......................................................................................................*................................................................................................................
        smlal v25.2D, v14.2S, v8.2S          // .......................................................................................................*................................................................................................................
        sub x9, x7, x8                       // ........................................................................................................*...............................................................................................................
        smull x13, w8, w10                   // ........................................................................................................*...............................................................................................................
        smlal v24.2D, v13.2S, v8.2S          // ........................................................................................................*...............................................................................................................
        smull x8, w7, w14                    // ........................................................................................................*...............................................................................................................
        smlal v29.2D, v19.2S, v7.2S          // .........................................................................................................*..............................................................................................................
        smaddl x7, w19, w12, x13             // .........................................................................................................*..............................................................................................................
        ldp w13, w14, [x3, #48]              // .........................................................................................................*..............................................................................................................
        smaddl x8, w20, w16, x8              // .........................................................................................................*..............................................................................................................
        smlal v26.2D, v12.2S, v7.2S          // ..........................................................................................................*.............................................................................................................
        smull x9, w9, w15                    // ..........................................................................................................*.............................................................................................................
        smull2 v18.2D, v12.4S, v16.4S        // ..........................................................................................................*.............................................................................................................
        smull x10, w19, w10                  // ..........................................................................................................*.............................................................................................................
        ldr d9, [x3, #200]                   // ...........................................................................................................*............................................................................................................
        smaddl x6, w14, w16, x6              // ...........................................................................................................*............................................................................................................
        ldp w19, w20, [x3, #184]             // ...........................................................................................................*............................................................................................................
        smlal2 v18.2D, v19.4S, v7.4S         // ...........................................................................................................*............................................................................................................
        smlal2 v18.2D, v20.4S, v6.4S         // ............................................................................................................*...........................................................................................................
        ldr d12, [x3, #96]                   // ............................................................................................................*...........................................................................................................
        smaddl x9, w21, w17, x9              // ............................................................................................................*...........................................................................................................
        sub x15, x14, x13                    // ............................................................................................................*...........................................................................................................
        smlal2 v18.2D, v10.4S, v5.4S         // .............................................................................................................*..........................................................................................................
        smaddl x11, w15, w17, x11            // .............................................................................................................*..........................................................................................................
        ldr d13, [x3, #168]                  // .............................................................................................................*..........................................................................................................
        ldr d28, [x3, #136]                  // .............................................................................................................*..........................................................................................................
        smaddl x10, w13, w12, x10            // ..............................................................................................................*.........................................................................................................
        smlal2 v23.2D, v19.4S, v6.4S         // ..............................................................................................................*.........................................................................................................
        smaddl x14, w14, w20, x8             // ..............................................................................................................*.........................................................................................................
        sub x21, x20, x19                    // ..............................................................................................................*.........................................................................................................
        smlal v24.2D, v14.2S, v9.2S          // ...............................................................................................................*........................................................................................................
        smaddl x7, w13, w19, x7              // ...............................................................................................................*........................................................................................................
        ldp w8, w13, [x3, #80]               // ...............................................................................................................*........................................................................................................
        smlal v25.2D, v12.2S, v9.2S          // ...............................................................................................................*........................................................................................................
        ldr d9, [x3, #128]                   // ................................................................................................................*.......................................................................................................
        smlal2 v23.2D, v20.4S, v5.4S         // ................................................................................................................*.......................................................................................................
        smaddl x9, w15, w21, x9              // ................................................................................................................*.......................................................................................................
        ldp w15, w16, [x3, #152]             // ................................................................................................................*.......................................................................................................
        smlal2 v23.2D, v10.4S, v4.4S         // .................................................................................................................*......................................................................................................
        smlal v24.2D, v12.2S, v13.2S         // .................................................................................................................*......................................................................................................
        smlal v24.2D, v9.2S, v28.2S          // .................................................................................................................*......................................................................................................
        smaddl x10, w8, w19, x10             // .................................................................................................................*......................................................................................................
        sub x12, x13, x8                     // ..................................................................................................................*.....................................................................................................
        smaddl x7, w8, w15, x7               // ..................................................................................................................*.....................................................................................................
        smlal v26.2D, v19.2S, v6.2S          // ..................................................................................................................*.....................................................................................................
        sub x17, x16, x15                    // ..................................................................................................................*.....................................................................................................
        smaddl x8, w13, w16, x14             // ...................................................................................................................*....................................................................................................
        smlal v26.2D, v20.2S, v5.2S          // ...................................................................................................................*....................................................................................................
        smaddl x6, w13, w20, x6              // ...................................................................................................................*....................................................................................................
        ldp w13, w14, [x3, #112]             // ...................................................................................................................*....................................................................................................
        smlal v26.2D, v10.2S, v4.2S          // ....................................................................................................................*...................................................................................................
        smaddl x9, w12, w17, x9              // ....................................................................................................................*...................................................................................................
        smlal v25.2D, v9.2S, v13.2S          // ....................................................................................................................*...................................................................................................
        smaddl x6, w14, w16, x6              // ....................................................................................................................*...................................................................................................
        smlal v25.2D, v15.2S, v28.2S         // .....................................................................................................................*..................................................................................................
        ldr d28, [x3, #72]                   // .....................................................................................................................*..................................................................................................
        ldr d31, [x3, #104]                  // .....................................................................................................................*..................................................................................................
        ldr d30, [x3, #192]                  // .....................................................................................................................*..................................................................................................
        smaddl x11, w12, w21, x11            // ......................................................................................................................*.................................................................................................
        ldp w12, w16, [x3, #120]             // ......................................................................................................................*.................................................................................................
        smlal v29.2D, v20.2S, v6.2S          // ......................................................................................................................*.................................................................................................
        ldr q27, [x1, #112]                  // ......................................................................................................................*.................................................................................................
        smlal v29.2D, v10.2S, v5.2S          // .......................................................................................................................*................................................................................................
        smaddl x10, w13, w15, x10            // .......................................................................................................................*................................................................................................
        sub x15, x14, x13                    // .......................................................................................................................*................................................................................................
        smaddl x11, w15, w17, x11            // .......................................................................................................................*................................................................................................
        smlal v29.2D, v21.2S, v4.2S          // ........................................................................................................................*...............................................................................................
        smlal v29.2D, v22.2S, v3.2S          // ........................................................................................................................*...............................................................................................
        smaddl x8, w14, w16, x8              // ........................................................................................................................*...............................................................................................
        sub x17, x16, x12                    // ........................................................................................................................*...............................................................................................
        smlal2 v23.2D, v21.4S, v3.4S         // .........................................................................................................................*..............................................................................................
        smlal2 v23.2D, v22.4S, v2.4S         // .........................................................................................................................*..............................................................................................
        smaddl x9, w15, w17, x9              // .........................................................................................................................*..............................................................................................
        ldp w14, w15, [x3, #144]             // .........................................................................................................................*..............................................................................................
        smaddl x7, w13, w12, x7              // ..........................................................................................................................*.............................................................................................
        smlal v25.2D, v30.2S, v31.2S         // ..........................................................................................................................*.............................................................................................
        smlal v24.2D, v15.2S, v31.2S         // ..........................................................................................................................*.............................................................................................
        smlal v26.2D, v21.2S, v3.2S          // ..........................................................................................................................*.............................................................................................
        smlal v26.2D, v22.2S, v2.2S          // ...........................................................................................................................*............................................................................................
        smaddl x12, w14, w12, x10            // ...........................................................................................................................*............................................................................................
        ldp w10, w13, [x3, #88]              // ...........................................................................................................................*............................................................................................
        smaddl x6, w15, w16, x6              // ...........................................................................................................................*............................................................................................
        sub x16, x15, x14                    // ............................................................................................................................*...........................................................................................
        smlal2 v18.2D, v21.4S, v4.4S         // ............................................................................................................................*...........................................................................................
        smlal2 v18.2D, v22.4S, v3.4S         // ............................................................................................................................*...........................................................................................
        smaddl x11, w16, w17, x11            // ............................................................................................................................*...........................................................................................
        smlal v24.2D, v30.2S, v28.2S         // .............................................................................................................................*..........................................................................................
        smaddl x8, w15, w13, x8              // .............................................................................................................................*..........................................................................................
        ldp w17, w15, [x3, #176]             // .............................................................................................................................*..........................................................................................
        smaddl x14, w14, w10, x7             // .............................................................................................................................*..........................................................................................
        sub x7, x13, x10                     // ..............................................................................................................................*.........................................................................................
        smlal v29.2D, v27.2S, v2.2S          // ..............................................................................................................................*.........................................................................................
        smaddl x10, w17, w10, x12            // ..............................................................................................................................*.........................................................................................
        ldr d30, [x3, #224]                  // ..............................................................................................................................*.........................................................................................
        ldr q31, [x1, #128]                  // ...............................................................................................................................*........................................................................................
        smaddl x9, w16, w7, x9               // ...............................................................................................................................*........................................................................................
        ldp w12, w16, [x3, #56]              // ...............................................................................................................................*........................................................................................
        smlal2 v23.2D, v27.4S, v1.4S         // ...............................................................................................................................*........................................................................................
        smaddl x6, w15, w13, x6              // ................................................................................................................................*.......................................................................................
        sub x13, x15, x17                    // ................................................................................................................................*.......................................................................................
        smlal2 v18.2D, v27.4S, v2.4S         // ................................................................................................................................*.......................................................................................
        smlal v26.2D, v27.2S, v1.2S          // ................................................................................................................................*.......................................................................................
        ldr d27, [x3, #256]                  // .................................................................................................................................*......................................................................................
        smaddl x11, w13, w7, x11             // .................................................................................................................................*......................................................................................
        smlal v25.2D, v30.2S, v28.2S         // .................................................................................................................................*......................................................................................
        ldr d28, [x3, #40]                   // .................................................................................................................................*......................................................................................
        smaddl x7, w17, w12, x14             // ..................................................................................................................................*.....................................................................................
        smlal v29.2D, v31.2S, v1.2S          // ..................................................................................................................................*.....................................................................................
        sub x17, x16, x12                    // ..................................................................................................................................*.....................................................................................
        smlal2 v18.2D, v31.4S, v1.4S         // ..................................................................................................................................*.....................................................................................
        smaddl x9, w13, w17, x9              // ...................................................................................................................................*....................................................................................
        ldp w13, w14, [x3, #208]             // ...................................................................................................................................*....................................................................................
        smaddl x8, w15, w16, x8              // ...................................................................................................................................*....................................................................................
        smlal v26.2D, v31.2S, v0.2S          // ...................................................................................................................................*....................................................................................
        smlal v24.2D, v30.2S, v28.2S         // ....................................................................................................................................*...................................................................................
        smlal v24.2D, v27.2S, v11.2S         // ....................................................................................................................................*...................................................................................
        smaddl x10, w13, w12, x10            // ....................................................................................................................................*...................................................................................
        smlal v25.2D, v27.2S, v28.2S         // ....................................................................................................................................*...................................................................................
        sub x15, x14, x13                    // .....................................................................................................................................*..................................................................................
        add v28.2D, v26.2D, v17.2D           // .....................................................................................................................................*..................................................................................
        smlal2 v23.2D, v31.4S, v0.4S         // .....................................................................................................................................*..................................................................................
        smaddl x6, w14, w16, x6              // .....................................................................................................................................*..................................................................................
        ldp w16, w12, [x3, #24]              // ......................................................................................................................................*.................................................................................
        smaddl x11, w15, w17, x11            // ......................................................................................................................................*.................................................................................
        add v30.2D, v26.2D, v23.2D           // ......................................................................................................................................*.................................................................................
        smaddl x14, w14, w12, x8             // ......................................................................................................................................*.................................................................................
        ldp w8, w17, [x3, #240]              // .......................................................................................................................................*................................................................................
        smaddl x7, w13, w16, x7              // .......................................................................................................................................*................................................................................
        sub x13, x12, x16                    // .......................................................................................................................................*................................................................................
        smaddl x9, w15, w13, x9              // .......................................................................................................................................*................................................................................
        sub v24.2D, v30.2D, v24.2D           // ........................................................................................................................................*...............................................................................
        smull2 v26.2D, v19.4S, v16.4S        // ........................................................................................................................................*...............................................................................
        smaddl x6, w17, w12, x6              // ........................................................................................................................................*...............................................................................
        ldp w12, w15, [x3, #-8]              // ........................................................................................................................................*...............................................................................
        smaddl x10, w8, w16, x10             // .........................................................................................................................................*..............................................................................
        sub x16, x17, x8                     // .........................................................................................................................................*..............................................................................
        add v23.2D, v29.2D, v23.2D           // .........................................................................................................................................*..............................................................................
        ldr d11, [x3, #264]                  // .........................................................................................................................................*..............................................................................
        stp q28, q24, [x0, #256]             // ..........................................................................................................................................*.............................................................................
        add v24.2D, v29.2D, v18.2D           // ..........................................................................................................................................*.............................................................................
        smull2 v17.2D, v20.4S, v16.4S        // ..........................................................................................................................................*.............................................................................
        smaddl x11, w16, w13, x11            // ..........................................................................................................................................*.............................................................................
        sub x13, x15, x12                    // ...........................................................................................................................................*............................................................................
        smlal2 v26.2D, v20.4S, v7.4S         // ...........................................................................................................................................*............................................................................
        sub v24.2D, v24.2D, v25.2D           // ...........................................................................................................................................*............................................................................
        smaddl x7, w8, w12, x7               // ...........................................................................................................................................*............................................................................
        smaddl x8, w17, w15, x14             // ............................................................................................................................................*...........................................................................
        smull v25.2D, v19.2S, v16.2S         // ............................................................................................................................................*...........................................................................
        add x12, x7, x4                      // ............................................................................................................................................*...........................................................................
        stp q23, q24, [x0, #288]             // ............................................................................................................................................*...........................................................................
        smull v24.2D, v12.2S, v11.2S         // .............................................................................................................................................*..........................................................................
        smaddl x13, w16, w13, x9             // .............................................................................................................................................*..........................................................................
        add x14, x7, x8                      // .............................................................................................................................................*..........................................................................
        add x7, x10, x8                      // .............................................................................................................................................*..........................................................................
        add x8, x10, x6                      // ..............................................................................................................................................*.........................................................................
        smull v23.2D, v14.2S, v11.2S         // ..............................................................................................................................................*.........................................................................
        sub x8, x8, x11                      // ..............................................................................................................................................*.........................................................................
        smlal v25.2D, v20.2S, v7.2S          // ..............................................................................................................................................*.........................................................................
        stp x7, x8, [x5, #144]               // ...............................................................................................................................................*........................................................................
        sub x7, x14, x13                     // ...............................................................................................................................................*........................................................................
        ldp w13, w14, [x3, #80]              // ...............................................................................................................................................*........................................................................
        stp x12, x7, [x5, #128]              // ...............................................................................................................................................*........................................................................
        smlal v23.2D, v12.2S, v8.2S          // ................................................................................................................................................*.......................................................................
        ldp w10, w12, [x3, #248]             // ................................................................................................................................................*.......................................................................
        ldp w17, w7, [x3, #48]               // ................................................................................................................................................*.......................................................................
        sub x15, x14, x13                    // ................................................................................................................................................*.......................................................................
        smull x4, w14, w12                   // .................................................................................................................................................*......................................................................
        sub x11, x12, x10                    // .................................................................................................................................................*......................................................................
        sub x9, x7, x17                      // .................................................................................................................................................*......................................................................
        smull x8, w7, w12                    // .................................................................................................................................................*......................................................................
        ldp w12, w16, [x3, #216]             // ..................................................................................................................................................*.....................................................................
        smull x9, w9, w11                    // ..................................................................................................................................................*.....................................................................
        smull v28.2D, v20.2S, v16.2S         // ..................................................................................................................................................*.....................................................................
        smull x7, w17, w10                   // ..................................................................................................................................................*.....................................................................
        smull x10, w13, w10                  // ...................................................................................................................................................*....................................................................
        smlal v24.2D, v9.2S, v8.2S           // ...................................................................................................................................................*....................................................................
        ldr d12, [x3, #200]                  // ...................................................................................................................................................*....................................................................
        sub x17, x16, x12                    // ...................................................................................................................................................*....................................................................
        smlal2 v17.2D, v10.4S, v7.4S         // ....................................................................................................................................................*...................................................................
        smaddl x7, w13, w12, x7              // ....................................................................................................................................................*...................................................................
        smaddl x8, w14, w16, x8              // ....................................................................................................................................................*...................................................................
        smlal v25.2D, v10.2S, v6.2S          // ....................................................................................................................................................*...................................................................
        ldp w13, w14, [x3, #112]             // .....................................................................................................................................................*..................................................................
        smlal2 v26.2D, v10.4S, v6.4S         // .....................................................................................................................................................*..................................................................
        smull x11, w15, w11                  // .....................................................................................................................................................*..................................................................
        smaddl x9, w15, w17, x9              // .....................................................................................................................................................*..................................................................
        smlal v28.2D, v10.2S, v7.2S          // ......................................................................................................................................................*.................................................................
        smlal v23.2D, v9.2S, v12.2S          // ......................................................................................................................................................*.................................................................
        sub x15, x14, x13                    // ......................................................................................................................................................*.................................................................
        smaddl x10, w13, w12, x10            // ......................................................................................................................................................*.................................................................
        smlal v23.2D, v15.2S, v13.2S         // .......................................................................................................................................................*................................................................
        smlal v25.2D, v21.2S, v5.2S          // .......................................................................................................................................................*................................................................
        smaddl x8, w14, w20, x8              // .......................................................................................................................................................*................................................................
        ldr d14, [x3, #192]                  // .......................................................................................................................................................*................................................................
        smaddl x4, w14, w16, x4              // ........................................................................................................................................................*...............................................................
        smlal v25.2D, v22.2S, v4.2S          // ........................................................................................................................................................*...............................................................
        ldr d31, [x3, #136]                  // ........................................................................................................................................................*...............................................................
        smaddl x7, w13, w19, x7              // ........................................................................................................................................................*...............................................................
        smlal2 v17.2D, v21.4S, v6.4S         // .........................................................................................................................................................*..............................................................
        ldp w12, w16, [x3, #152]             // .........................................................................................................................................................*..............................................................
        ldp w13, w14, [x3, #144]             // .........................................................................................................................................................*..............................................................
        smaddl x11, w15, w17, x11            // .........................................................................................................................................................*..............................................................
        smlal2 v26.2D, v21.4S, v5.4S         // ..........................................................................................................................................................*.............................................................
        smaddl x9, w15, w21, x9              // ..........................................................................................................................................................*.............................................................
        smlal v28.2D, v21.2S, v6.2S          // ..........................................................................................................................................................*.............................................................
        smlal v24.2D, v15.2S, v12.2S         // ..........................................................................................................................................................*.............................................................
        smaddl x10, w13, w19, x10            // ...........................................................................................................................................................*............................................................
        sub x17, x16, x12                    // ...........................................................................................................................................................*............................................................
        smaddl x4, w14, w20, x4              // ...........................................................................................................................................................*............................................................
        ldp w19, w20, [x3, #176]             // ...........................................................................................................................................................*............................................................
        smlal v24.2D, v14.2S, v13.2S         // ............................................................................................................................................................*...........................................................
        sub x15, x14, x13                    // ............................................................................................................................................................*...........................................................
        smlal v28.2D, v22.2S, v5.2S          // ............................................................................................................................................................*...........................................................
        ldr d30, [x3, #224]                  // ............................................................................................................................................................*...........................................................
        smaddl x7, w13, w12, x7              // .............................................................................................................................................................*..........................................................
        ldr q13, [x1, #112]                  // .............................................................................................................................................................*..........................................................
        smlal2 v17.2D, v22.4S, v5.4S         // .............................................................................................................................................................*..........................................................
        smlal2 v26.2D, v22.4S, v4.4S         // .............................................................................................................................................................*..........................................................
        smaddl x8, w14, w16, x8              // ..............................................................................................................................................................*.........................................................
        smaddl x10, w19, w12, x10            // ..............................................................................................................................................................*.........................................................
        smlal v23.2D, v14.2S, v31.2S         // ..............................................................................................................................................................*.........................................................
        ldr d29, [x3, #104]                  // ..............................................................................................................................................................*.........................................................
        smaddl x4, w20, w16, x4              // ...............................................................................................................................................................*........................................................
        ldp w12, w16, [x3, #120]             // ...............................................................................................................................................................*........................................................
        smlal v24.2D, v30.2S, v31.2S         // ...............................................................................................................................................................*........................................................
        ldp w13, w14, [x3, #208]             // ...............................................................................................................................................................*........................................................
        smaddl x9, w15, w17, x9              // ................................................................................................................................................................*.......................................................
        smlal v25.2D, v13.2S, v3.2S          // ................................................................................................................................................................*.......................................................
        ldr q27, [x1, #128]                  // ................................................................................................................................................................*.......................................................
        smaddl x11, w15, w21, x11            // ................................................................................................................................................................*.......................................................
        sub x21, x20, x19                    // .................................................................................................................................................................*......................................................
        smlal2 v26.2D, v13.4S, v3.4S         // .................................................................................................................................................................*......................................................
        smaddl x11, w21, w17, x11            // .................................................................................................................................................................*......................................................
        smlal v28.2D, v13.2S, v4.2S          // .................................................................................................................................................................*......................................................
        smlal2 v17.2D, v13.4S, v4.4S         // ..................................................................................................................................................................*.....................................................
        sub x15, x14, x13                    // ..................................................................................................................................................................*.....................................................
        smaddl x7, w19, w12, x7              // ..................................................................................................................................................................*.....................................................
        sub x17, x16, x12                    // ..................................................................................................................................................................*.....................................................
        smaddl x8, w20, w16, x8              // ...................................................................................................................................................................*....................................................
        smlal v23.2D, v30.2S, v29.2S         // ...................................................................................................................................................................*....................................................
        ldr d30, [x3, #72]                   // ...................................................................................................................................................................*....................................................
        ldr d31, [x3, #256]                  // ...................................................................................................................................................................*....................................................
        smaddl x10, w13, w12, x10            // ....................................................................................................................................................................*...................................................
        smlal2 v26.2D, v27.4S, v2.4S         // ....................................................................................................................................................................*...................................................
        smaddl x4, w14, w16, x4              // ....................................................................................................................................................................*...................................................
        ldp w12, w16, [x3, #88]              // ....................................................................................................................................................................*...................................................
        smaddl x9, w21, w17, x9              // .....................................................................................................................................................................*..................................................
        smaddl x8, w14, w16, x8              // .....................................................................................................................................................................*..................................................
        smlal v25.2D, v27.2S, v2.2S          // .....................................................................................................................................................................*..................................................
        smlal v28.2D, v27.2S, v3.2S          // .....................................................................................................................................................................*..................................................
        smaddl x11, w15, w17, x11            // ......................................................................................................................................................................*.................................................
        sub x17, x16, x12                    // ......................................................................................................................................................................*.................................................
        smaddl x9, w15, w17, x9              // ......................................................................................................................................................................*.................................................
        ldp w14, w15, [x3, #240]             // ......................................................................................................................................................................*.................................................
        smlal v23.2D, v31.2S, v30.2S         // .......................................................................................................................................................................*................................................
        smlal2 v17.2D, v27.4S, v3.4S         // .......................................................................................................................................................................*................................................
        smaddl x7, w13, w12, x7              // .......................................................................................................................................................................*................................................
        add v27.2D, v25.2D, v18.2D           // .......................................................................................................................................................................*................................................
        add v25.2D, v25.2D, v26.2D           // ........................................................................................................................................................................*...............................................
        smull2 v18.2D, v21.4S, v16.4S        // ........................................................................................................................................................................*...............................................
        sub v25.2D, v25.2D, v23.2D           // ........................................................................................................................................................................*...............................................
        smaddl x4, w15, w16, x4              // ........................................................................................................................................................................*...............................................
        ldp w16, w13, [x3, #56]              // .........................................................................................................................................................................*..............................................
        smlal v24.2D, v31.2S, v29.2S         // .........................................................................................................................................................................*..............................................
        smaddl x10, w14, w12, x10            // .........................................................................................................................................................................*..............................................
        add v23.2D, v28.2D, v26.2D           // .........................................................................................................................................................................*..............................................
        stp q27, q25, [x0, #320]             // ..........................................................................................................................................................................*.............................................
        add v25.2D, v28.2D, v17.2D           // ..........................................................................................................................................................................*.............................................
        smaddl x12, w14, w16, x7             // ..........................................................................................................................................................................*.............................................
        sub x16, x13, x16                    // ..........................................................................................................................................................................*.............................................
        sub v24.2D, v25.2D, v24.2D           // ...........................................................................................................................................................................*............................................
        smaddl x8, w15, w13, x8              // ...........................................................................................................................................................................*............................................
        sub x15, x15, x14                    // ...........................................................................................................................................................................*............................................
        ldp w13, w14, [x3, #144]             // ...........................................................................................................................................................................*............................................
        stp q23, q24, [x0, #352]             // ............................................................................................................................................................................*...........................................
        smull2 v23.2D, v10.4S, v16.4S        // ............................................................................................................................................................................*...........................................
        smaddl x9, w15, w16, x9              // ............................................................................................................................................................................*...........................................
        add x7, x12, x8                      // ............................................................................................................................................................................*...........................................
        smaddl x11, w15, w17, x11            // .............................................................................................................................................................................*..........................................
        add x12, x12, x6                     // .............................................................................................................................................................................*..........................................
        sub x7, x7, x9                       // .............................................................................................................................................................................*..........................................
        stp x12, x7, [x5, #160]              // .............................................................................................................................................................................*..........................................
        add x7, x10, x8                      // ..............................................................................................................................................................................*.........................................
        add x8, x10, x4                      // ..............................................................................................................................................................................*.........................................
        sub x8, x8, x11                      // ..............................................................................................................................................................................*.........................................
        ldp w12, w11, [x3, #248]             // ..............................................................................................................................................................................*.........................................
        smull v24.2D, v9.2S, v11.2S          // ...............................................................................................................................................................................*........................................
        ldr d9, [x3, #224]                   // ...............................................................................................................................................................................*........................................
        stp x7, x8, [x5, #176]               // ...............................................................................................................................................................................*........................................
        ldp w16, w8, [x3, #112]              // ...............................................................................................................................................................................*........................................
        ldr d29, [x3, #168]                  // ................................................................................................................................................................................*.......................................
        smull x6, w14, w11                   // ................................................................................................................................................................................*.......................................
        sub x15, x14, x13                    // ................................................................................................................................................................................*.......................................
        smull v26.2D, v10.2S, v16.2S         // ................................................................................................................................................................................*.......................................
        smull v25.2D, v15.2S, v11.2S         // .................................................................................................................................................................................*......................................
        smull x10, w13, w12                  // .................................................................................................................................................................................*......................................
        smull v28.2D, v21.2S, v16.2S         // .................................................................................................................................................................................*......................................
        smlal v26.2D, v21.2S, v7.2S          // .................................................................................................................................................................................*......................................
        smull x7, w16, w12                   // ..................................................................................................................................................................................*.....................................
        sub x12, x11, x12                    // ..................................................................................................................................................................................*.....................................
        sub x9, x8, x16                      // ..................................................................................................................................................................................*.....................................
        smull x9, w9, w12                    // ..................................................................................................................................................................................*.....................................
        smlal v26.2D, v22.2S, v6.2S          // ...................................................................................................................................................................................*....................................
        smull x8, w8, w11                    // ...................................................................................................................................................................................*....................................
        smlal v25.2D, v14.2S, v8.2S          // ...................................................................................................................................................................................*....................................
        smull x11, w15, w12                  // ...................................................................................................................................................................................*....................................
        ldp w12, w16, [x3, #216]             // ....................................................................................................................................................................................*...................................
        smlal v25.2D, v9.2S, v12.2S          // ....................................................................................................................................................................................*...................................
        smlal v28.2D, v22.2S, v7.2S          // ....................................................................................................................................................................................*...................................
        smlal2 v18.2D, v22.4S, v7.4S         // ....................................................................................................................................................................................*...................................
        smlal v26.2D, v13.2S, v5.2S          // .....................................................................................................................................................................................*..................................
        smaddl x7, w13, w12, x7              // .....................................................................................................................................................................................*..................................
        smlal2 v23.2D, v21.4S, v7.4S         // .....................................................................................................................................................................................*..................................
        smaddl x8, w14, w16, x8              // .....................................................................................................................................................................................*..................................
        ldp w13, w14, [x3, #208]             // ......................................................................................................................................................................................*.................................
        smlal v24.2D, v15.2S, v8.2S          // ......................................................................................................................................................................................*.................................
        sub x17, x16, x12                    // ......................................................................................................................................................................................*.................................
        smaddl x6, w20, w16, x6              // ......................................................................................................................................................................................*.................................
        smlal2 v23.2D, v22.4S, v6.4S         // .......................................................................................................................................................................................*................................
        smaddl x10, w19, w12, x10            // .......................................................................................................................................................................................*................................
        ldp w12, w16, [x3, #184]             // .......................................................................................................................................................................................*................................
        smlal2 v23.2D, v13.4S, v5.4S         // .......................................................................................................................................................................................*................................
        smaddl x11, w21, w17, x11            // ........................................................................................................................................................................................*...............................
        smaddl x9, w15, w17, x9              // ........................................................................................................................................................................................*...............................
        sub x15, x14, x13                    // ........................................................................................................................................................................................*...............................
        smaddl x10, w13, w12, x10            // ........................................................................................................................................................................................*...............................
        smlal v28.2D, v13.2S, v6.2S          // .........................................................................................................................................................................................*..............................
        ldr d15, [x3, #256]                  // .........................................................................................................................................................................................*..............................
        ldr q10, [x1, #128]                  // .........................................................................................................................................................................................*..............................
        smaddl x8, w20, w16, x8              // .........................................................................................................................................................................................*..............................
        smlal2 v18.2D, v13.4S, v6.4S         // ..........................................................................................................................................................................................*.............................
        sub x17, x16, x12                    // ..........................................................................................................................................................................................*.............................
        smaddl x6, w14, w16, x6              // ..........................................................................................................................................................................................*.............................
        smlal v24.2D, v14.2S, v12.2S         // ..........................................................................................................................................................................................*.............................
        smlal v24.2D, v9.2S, v29.2S          // ...........................................................................................................................................................................................*............................
        smaddl x7, w19, w12, x7              // ...........................................................................................................................................................................................*............................
        ldp w12, w16, [x3, #152]             // ...........................................................................................................................................................................................*............................
        smlal2 v18.2D, v10.4S, v5.4S         // ...........................................................................................................................................................................................*............................
        smaddl x9, w21, w17, x9              // ............................................................................................................................................................................................*...........................
        smlal v26.2D, v10.2S, v4.2S          // ............................................................................................................................................................................................*...........................
        smaddl x11, w15, w17, x11            // ............................................................................................................................................................................................*...........................
        smlal2 v23.2D, v10.4S, v4.4S         // ............................................................................................................................................................................................*...........................
        smaddl x8, w14, w16, x8              // .............................................................................................................................................................................................*..........................
        sub x17, x16, x12                    // .............................................................................................................................................................................................*..........................
        smlal v28.2D, v10.2S, v5.2S          // .............................................................................................................................................................................................*..........................
        smlal v25.2D, v15.2S, v29.2S         // .............................................................................................................................................................................................*..........................
        smaddl x7, w13, w12, x7              // ..............................................................................................................................................................................................*.........................
        ldp w13, w14, [x3, #240]             // ..............................................................................................................................................................................................*.........................
        ldr d29, [x3, #136]                  // ..............................................................................................................................................................................................*.........................
        smaddl x9, w15, w17, x9              // ..............................................................................................................................................................................................*.........................
        add v27.2D, v26.2D, v17.2D           // ...............................................................................................................................................................................................*........................
        add v26.2D, v26.2D, v23.2D           // ...............................................................................................................................................................................................*........................
        add v23.2D, v28.2D, v23.2D           // ...............................................................................................................................................................................................*........................
        add v31.2D, v28.2D, v18.2D           // ...............................................................................................................................................................................................*........................
        smaddl x10, w13, w12, x10            // ................................................................................................................................................................................................*.......................
        smlal v24.2D, v15.2S, v29.2S         // ................................................................................................................................................................................................*.......................
        sub x15, x14, x13                    // ................................................................................................................................................................................................*.......................
        smaddl x6, w14, w16, x6              // ................................................................................................................................................................................................*.......................
        ldp w12, w16, [x3, #120]             // .................................................................................................................................................................................................*......................
        smaddl x11, w15, w17, x11            // .................................................................................................................................................................................................*......................
        sub v29.2D, v26.2D, v24.2D           // .................................................................................................................................................................................................*......................
        sub v24.2D, v31.2D, v25.2D           // .................................................................................................................................................................................................*......................
        sub x17, x16, x12                    // ..................................................................................................................................................................................................*.....................
        smaddl x8, w14, w16, x8              // ..................................................................................................................................................................................................*.....................
        smull2 v26.2D, v22.4S, v16.4S        // ..................................................................................................................................................................................................*.....................
        stp q27, q29, [x0, #384]             // ..................................................................................................................................................................................................*.....................
        smaddl x7, w13, w12, x7              // ...................................................................................................................................................................................................*....................
        ldp w13, w14, [x3, #208]             // ...................................................................................................................................................................................................*....................
        smull2 v17.2D, v13.4S, v16.4S        // ...................................................................................................................................................................................................*....................
        stp q23, q24, [x0, #416]             // ...................................................................................................................................................................................................*....................
        smaddl x9, w15, w17, x9              // ....................................................................................................................................................................................................*...................
        add x12, x7, x4                      // ....................................................................................................................................................................................................*...................
        add x7, x7, x8                       // ....................................................................................................................................................................................................*...................
        smull v23.2D, v14.2S, v11.2S         // ....................................................................................................................................................................................................*...................
        sub x7, x7, x9                       // .....................................................................................................................................................................................................*..................
        smull v29.2D, v13.2S, v16.2S         // .....................................................................................................................................................................................................*..................
        stp x12, x7, [x5, #192]              // .....................................................................................................................................................................................................*..................
        add x7, x10, x8                      // .....................................................................................................................................................................................................*..................
        smlal2 v26.2D, v13.4S, v7.4S         // ......................................................................................................................................................................................................*.................
        add x8, x10, x6                      // ......................................................................................................................................................................................................*.................
        smlal v23.2D, v9.2S, v8.2S           // ......................................................................................................................................................................................................*.................
        sub x15, x14, x13                    // ......................................................................................................................................................................................................*.................
        sub x8, x8, x11                      // .......................................................................................................................................................................................................*................
        ldp w10, w11, [x3, #248]             // .......................................................................................................................................................................................................*................
        smlal v29.2D, v10.2S, v7.2S          // .......................................................................................................................................................................................................*................
        stp x7, x8, [x5, #208]               // .......................................................................................................................................................................................................*................
        smlal2 v17.2D, v10.4S, v7.4S         // ........................................................................................................................................................................................................*...............
        smlal2 v26.2D, v10.4S, v6.4S         // ........................................................................................................................................................................................................*...............
        smull x8, w20, w11                   // ........................................................................................................................................................................................................*...............
        smull v24.2D, v9.2S, v11.2S          // ........................................................................................................................................................................................................*...............
        smull v25.2D, v22.2S, v16.2S         // .........................................................................................................................................................................................................*..............
        smull x4, w14, w11                   // .........................................................................................................................................................................................................*..............
        sub x12, x11, x10                    // .........................................................................................................................................................................................................*..............
        smull x11, w15, w12                  // .........................................................................................................................................................................................................*..............
        smull x9, w21, w12                   // ..........................................................................................................................................................................................................*.............
        ldp w12, w16, [x3, #216]             // ..........................................................................................................................................................................................................*.............
        smlal v24.2D, v15.2S, v8.2S          // ..........................................................................................................................................................................................................*.............
        smlal v25.2D, v13.2S, v7.2S          // ..........................................................................................................................................................................................................*.............
        smull x7, w19, w10                   // ...........................................................................................................................................................................................................*............
        ldp w19, w20, [x3, #240]             // ...........................................................................................................................................................................................................*............
        smull x10, w13, w10                  // ...........................................................................................................................................................................................................*............
        smlal v25.2D, v10.2S, v6.2S          // ...........................................................................................................................................................................................................*............
        smaddl x4, w20, w16, x4              // ............................................................................................................................................................................................................*...........
        add v28.2D, v29.2D, v17.2D           // ............................................................................................................................................................................................................*...........
        add v29.2D, v29.2D, v26.2D           // ............................................................................................................................................................................................................*...........
        sub x17, x16, x12                    // ............................................................................................................................................................................................................*...........
        smaddl x8, w14, w16, x8              // .............................................................................................................................................................................................................*..........
        sub x21, x20, x19                    // .............................................................................................................................................................................................................*..........
        add v27.2D, v25.2D, v18.2D           // .............................................................................................................................................................................................................*..........
        smlal v23.2D, v15.2S, v12.2S         // .............................................................................................................................................................................................................*..........
        smaddl x10, w19, w12, x10            // ..............................................................................................................................................................................................................*.........
        add v30.2D, v25.2D, v26.2D           // ..............................................................................................................................................................................................................*.........
        smull v26.2D, v10.2S, v16.2S         // ..............................................................................................................................................................................................................*.........
        smaddl x7, w13, w12, x7              // ..............................................................................................................................................................................................................*.........
        ldp w12, w16, [x3, #184]             // ...............................................................................................................................................................................................................*........
        smull2 v18.2D, v10.4S, v16.4S        // ...............................................................................................................................................................................................................*........
        smaddl x9, w15, w17, x9              // ...............................................................................................................................................................................................................*........
        sub v24.2D, v28.2D, v24.2D           // ...............................................................................................................................................................................................................*........
        sub v23.2D, v30.2D, v23.2D           // ................................................................................................................................................................................................................*.......
        smaddl x11, w21, w17, x11            // ................................................................................................................................................................................................................*.......
        stp q29, q24, [x0, #480]             // ................................................................................................................................................................................................................*.......
        add v24.2D, v26.2D, v17.2D           // ................................................................................................................................................................................................................*.......
        add v25.2D, v26.2D, v18.2D           // .................................................................................................................................................................................................................*......
        stp q27, q23, [x0, #448]             // .................................................................................................................................................................................................................*......
        smaddl x7, w19, w12, x7              // .................................................................................................................................................................................................................*......
        smull v23.2D, v15.2S, v11.2S         // .................................................................................................................................................................................................................*......
        sub x17, x16, x12                    // ..................................................................................................................................................................................................................*.....
        smaddl x8, w20, w16, x8              // ..................................................................................................................................................................................................................*.....
        str q18, [x0, #544]                  // ..................................................................................................................................................................................................................*.....
        add x14, x7, x6                      // ..................................................................................................................................................................................................................*.....
        smaddl x9, w21, w17, x9              // ...................................................................................................................................................................................................................*....
        add x7, x7, x8                       // ...................................................................................................................................................................................................................*....
        sub v23.2D, v25.2D, v23.2D           // ...................................................................................................................................................................................................................*....
        sub x9, x7, x9                       // ...................................................................................................................................................................................................................*....
        add x7, x10, x8                      // ....................................................................................................................................................................................................................*...
        add x8, x10, x4                      // ....................................................................................................................................................................................................................*...
        stp x14, x9, [x5, #224]              // ....................................................................................................................................................................................................................*...
        sub x8, x8, x11                      // ....................................................................................................................................................................................................................*...
        ldp w10, w11, [x3, #248]             // .....................................................................................................................................................................................................................*..
        stp x7, x8, [x5, #240]               // .....................................................................................................................................................................................................................*..
        stp q24, q23, [x0, #512]             // .....................................................................................................................................................................................................................*..
        smull x7, w19, w10                   // .....................................................................................................................................................................................................................*..
        sub x12, x11, x10                    // ......................................................................................................................................................................................................................*.
        smull x6, w20, w11                   // ......................................................................................................................................................................................................................*.
        add x9, x7, x4                       // ......................................................................................................................................................................................................................*.
        smull x8, w21, w12                   // ......................................................................................................................................................................................................................*.
        str x6, [x5, #272]                   // .......................................................................................................................................................................................................................*
        add x7, x7, x6                       // .......................................................................................................................................................................................................................*
        sub x7, x7, x8                       // .......................................................................................................................................................................................................................*
        stp x9, x7, [x5, #256]               // .......................................................................................................................................................................................................................*

                                              // -------------------------------------------------------------------------------------------------- cycle (expected) --------------------------------------------------------------------------------------------------->
                                              // 0                        25                       50                       75                       100                      125                      150                      175                      200
                                              // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|---------------
        // mov x4, xzr                        // .*......................................................................................................................................................................................................................
        // mov x6, xzr                        // *.......................................................................................................................................................................................................................
        // movi v17.2d, #0                    // .*......................................................................................................................................................................................................................
        // movi v18.2d, #0                    // *.......................................................................................................................................................................................................................
        // ldr q0, [x2, #0]                   // .*......................................................................................................................................................................................................................
        // ldr q1, [x2, #16]                  // ..*.....................................................................................................................................................................................................................
        // ldr q2, [x2, #32]                  // ........*...............................................................................................................................................................................................................
        // ldr q19, [x1, #32]                 // .........*..............................................................................................................................................................................................................
        // ldr q20, [x1, #48]                 // .............*..........................................................................................................................................................................................................
        // ldr q3, [x2, #48]                  // ...*....................................................................................................................................................................................................................
        // ldr q4, [x2, #64]                  // ....*...................................................................................................................................................................................................................
        // ldr q5, [x2, #80]                  // .....*..................................................................................................................................................................................................................
        // ldr q21, [x1, #80]                 // ..................*.....................................................................................................................................................................................................
        // ldr q22, [x1, #96]                 // ..*.....................................................................................................................................................................................................................
        // ldr q6, [x2, #96]                  // .............*..........................................................................................................................................................................................................
        // ldr q16, [x2, #128]                // ......*.................................................................................................................................................................................................................
        // ldr q7, [x2, #112]                 // .......*................................................................................................................................................................................................................
        // ldr q8, [x1, #0]                   // .*......................................................................................................................................................................................................................
        // ldr d9, [x3, #0]                   // .....*..................................................................................................................................................................................................................
        // ldr d10, [x3, #40]                 // ...*....................................................................................................................................................................................................................
        // ldp w19, w20, [x3, #24]            // *.......................................................................................................................................................................................................................
        // ldp w7, w8, [x3, #-16]             // *.......................................................................................................................................................................................................................
        // smull v26.2d, v8.2s, v1.2s         // .....*..................................................................................................................................................................................................................
        // sub x21, x20, x19                  // ...*....................................................................................................................................................................................................................
        // smull2 v18.2d, v8.4s, v1.4s        // .......*................................................................................................................................................................................................................
        // sub x9, x8, x7                     // .....*..................................................................................................................................................................................................................
        // smull v25.2d, v9.2s, v10.2s        // ........*...............................................................................................................................................................................................................
        // smull x10, w7, w19                 // ...*....................................................................................................................................................................................................................
        // smull x6, w8, w20                  // ....*...................................................................................................................................................................................................................
        // smull x11, w9, w21                 // ......*.................................................................................................................................................................................................................
        // ldr d11, [x3, #8]                  // ..*.....................................................................................................................................................................................................................
        // ldp w12, w13, [x3, #-8]            // ......*.................................................................................................................................................................................................................
        // smull v28.2d, v8.2s, v0.2s         // ....*...................................................................................................................................................................................................................
        // smull2 v23.2d, v8.4s, v0.4s        // ......*.................................................................................................................................................................................................................
        // sub x14, x13, x12                  // ...........*............................................................................................................................................................................................................
        // smull v24.2d, v9.2s, v11.2s        // .........*..............................................................................................................................................................................................................
        // smull x7, w7, w12                  // .........*..............................................................................................................................................................................................................
        // smull x9, w9, w14                  // ............*...........................................................................................................................................................................................................
        // smull x8, w8, w13                  // .........*..............................................................................................................................................................................................................
        // ldr q12, [x1, #16]                 // ..*.....................................................................................................................................................................................................................
        // ldr d13, [x3, #32]                 // .......*................................................................................................................................................................................................................
        // ldp w19, w20, [x3, #16]            // ....*...................................................................................................................................................................................................................
        // smlal v26.2d, v12.2s, v0.2s        // ........*...............................................................................................................................................................................................................
        // smlal v25.2d, v13.2s, v11.2s       // ............*...........................................................................................................................................................................................................
        // add v27.2d, v28.2d, v17.2d         // ........*...............................................................................................................................................................................................................
        // add v28.2d, v28.2d, v23.2d         // ..........*.............................................................................................................................................................................................................
        // smlal2 v18.2d, v12.4s, v0.4s       // ..........*.............................................................................................................................................................................................................
        // sub x21, x20, x19                  // .......*................................................................................................................................................................................................................
        // smaddl x10, w19, w12, x10          // .............*..........................................................................................................................................................................................................
        // smaddl x11, w21, w14, x11          // ..............*.........................................................................................................................................................................................................
        // smaddl x6, w20, w13, x6            // ...........*............................................................................................................................................................................................................
        // sub v24.2d, v28.2d, v24.2d         // ............*...........................................................................................................................................................................................................
        // stp q27, q24, [x0, #0]             // ..............*.........................................................................................................................................................................................................
        // add x13, x7, x8                    // ...........*............................................................................................................................................................................................................
        // add v23.2d, v26.2d, v23.2d         // ..........*.............................................................................................................................................................................................................
        // add x14, x7, x4                    // ...............*........................................................................................................................................................................................................
        // add v26.2d, v26.2d, v18.2d         // ..............*.........................................................................................................................................................................................................
        // sub x9, x13, x9                    // .............*..........................................................................................................................................................................................................
        // add x7, x10, x8                    // ...............*........................................................................................................................................................................................................
        // add x8, x10, x6                    // ...............*........................................................................................................................................................................................................
        // sub v25.2d, v26.2d, v25.2d         // ...............*........................................................................................................................................................................................................
        // stp x14, x9, [x5, #0]              // .................*......................................................................................................................................................................................................
        // stp q23, q25, [x0, #32]            // .................*......................................................................................................................................................................................................
        // sub x8, x8, x11                    // ................*.......................................................................................................................................................................................................
        // stp x7, x8, [x5, #16]              // ................*.......................................................................................................................................................................................................
        // ldp w7, w8, [x3, #-16]             // .................*......................................................................................................................................................................................................
        // ldp w10, w11, [x3, #88]            // ................*.......................................................................................................................................................................................................
        // ldr d14, [x3, #72]                 // ..........*.............................................................................................................................................................................................................
        // ldp w12, w13, [x3, #56]            // ..............*.........................................................................................................................................................................................................
        // ldr d15, [x3, #104]                // ...........*............................................................................................................................................................................................................
        // smull v26.2d, v8.2s, v3.2s         // ....................*...................................................................................................................................................................................................
        // smull2 v17.2d, v8.4s, v3.4s        // ............*...........................................................................................................................................................................................................
        // sub x9, x8, x7                     // ...................*....................................................................................................................................................................................................
        // smull x4, w8, w11                  // ....................*...................................................................................................................................................................................................
        // smull v28.2d, v8.2s, v2.2s         // .....................*..................................................................................................................................................................................................
        // sub x17, x11, x10                  // ..................*.....................................................................................................................................................................................................
        // smull x10, w7, w10                 // ...................*....................................................................................................................................................................................................
        // sub x14, x13, x12                  // ..................*.....................................................................................................................................................................................................
        // smull v25.2d, v9.2s, v15.2s        // ..................*.....................................................................................................................................................................................................
        // smull x11, w9, w17                 // .......................*................................................................................................................................................................................................
        // smull2 v23.2d, v8.4s, v2.4s        // .................*......................................................................................................................................................................................................
        // smull v24.2d, v9.2s, v14.2s        // ................*.......................................................................................................................................................................................................
        // smull x7, w7, w12                  // ....................*...................................................................................................................................................................................................
        // smull x8, w8, w13                  // .....................*..................................................................................................................................................................................................
        // smull x9, w9, w14                  // ........................*...............................................................................................................................................................................................
        // smlal v25.2d, v13.2s, v14.2s       // ...................*....................................................................................................................................................................................................
        // smaddl x4, w20, w13, x4            // .....................*..................................................................................................................................................................................................
        // smlal2 v23.2d, v12.4s, v1.4s       // .........................*..............................................................................................................................................................................................
        // smaddl x10, w19, w12, x10          // ......................*.................................................................................................................................................................................................
        // ldp w12, w13, [x3, #24]            // ......................*.................................................................................................................................................................................................
        // smlal v28.2d, v12.2s, v1.2s        // ........................*...............................................................................................................................................................................................
        // smaddl x11, w21, w14, x11          // ........................*...............................................................................................................................................................................................
        // smlal v26.2d, v12.2s, v2.2s        // .......................*................................................................................................................................................................................................
        // smlal v24.2d, v13.2s, v10.2s       // .....................*..................................................................................................................................................................................................
        // smlal2 v17.2d, v12.4s, v2.4s       // ..........................*.............................................................................................................................................................................................
        // sub x14, x13, x12                  // .........................*..............................................................................................................................................................................................
        // smaddl x7, w19, w12, x7            // .........................*..............................................................................................................................................................................................
        // smaddl x8, w20, w13, x8            // .........................*..............................................................................................................................................................................................
        // smaddl x9, w21, w14, x9            // ...........................*............................................................................................................................................................................................
        // ldr d14, [x3, #64]                 // ...................*....................................................................................................................................................................................................
        // smlal v25.2d, v14.2s, v10.2s       // ......................*.................................................................................................................................................................................................
        // ldp w16, w15, [x3, #48]            // ....................*...................................................................................................................................................................................................
        // smlal2 v17.2d, v19.4s, v1.4s       // ..........................*.............................................................................................................................................................................................
        // smlal2 v23.2d, v19.4s, v0.4s       // ...........................*............................................................................................................................................................................................
        // smlal v26.2d, v19.2s, v1.2s        // .......................*................................................................................................................................................................................................
        // smaddl x10, w16, w12, x10          // ..........................*.............................................................................................................................................................................................
        // sub x17, x15, x16                  // .......................*................................................................................................................................................................................................
        // smlal v28.2d, v19.2s, v0.2s        // ...........................*............................................................................................................................................................................................
        // smlal v24.2d, v14.2s, v11.2s       // ............................*...........................................................................................................................................................................................
        // smaddl x4, w15, w13, x4            // ..........................*.............................................................................................................................................................................................
        // ldp w12, w13, [x3, #-8]            // ...........................*............................................................................................................................................................................................
        // smaddl x11, w17, w14, x11          // ............................*...........................................................................................................................................................................................
        // smaddl x8, w15, w13, x8            // ............................*...........................................................................................................................................................................................
        // sub x14, x13, x12                  // .............................*..........................................................................................................................................................................................
        // smaddl x7, w16, w12, x7            // .............................*..........................................................................................................................................................................................
        // smaddl x9, w17, w14, x9            // ..............................*.........................................................................................................................................................................................
        // ldr d10, [x3, #96]                 // ......................*.................................................................................................................................................................................................
        // ldp w15, w16, [x3, #80]            // ..............................*.........................................................................................................................................................................................
        // sub x17, x16, x15                  // .................................*......................................................................................................................................................................................
        // smlal v26.2d, v20.2s, v0.2s        // ............................*...........................................................................................................................................................................................
        // smlal2 v17.2d, v20.4s, v0.4s       // .............................*..........................................................................................................................................................................................
        // smaddl x10, w15, w12, x10          // ................................*.......................................................................................................................................................................................
        // smaddl x11, w17, w14, x11          // ..................................*.....................................................................................................................................................................................
        // add v31.2d, v28.2d, v18.2d         // .............................*..........................................................................................................................................................................................
        // add v28.2d, v28.2d, v23.2d         // ..............................*.........................................................................................................................................................................................
        // smlal v25.2d, v10.2s, v11.2s       // ........................*...............................................................................................................................................................................................
        // add x12, x7, x6                    // ................................*.......................................................................................................................................................................................
        // add x7, x7, x8                     // ................................*.......................................................................................................................................................................................
        // smaddl x4, w16, w13, x4            // ................................*.......................................................................................................................................................................................
        // sub v24.2d, v28.2d, v24.2d         // ...............................*........................................................................................................................................................................................
        // add v23.2d, v26.2d, v23.2d         // ...............................*........................................................................................................................................................................................
        // sub x7, x7, x9                     // .................................*......................................................................................................................................................................................
        // add v28.2d, v26.2d, v17.2d         // ...............................*........................................................................................................................................................................................
        // stp x12, x7, [x5, #32]             // ..................................*.....................................................................................................................................................................................
        // stp q31, q24, [x0, #64]            // .................................*......................................................................................................................................................................................
        // sub v24.2d, v28.2d, v25.2d         // .................................*......................................................................................................................................................................................
        // stp q23, q24, [x0, #96]            // ....................................*...................................................................................................................................................................................
        // add x7, x10, x8                    // ..................................*.....................................................................................................................................................................................
        // add x8, x10, x4                    // ..................................*.....................................................................................................................................................................................
        // sub x8, x8, x11                    // ...................................*....................................................................................................................................................................................
        // stp x7, x8, [x5, #48]              // ....................................*...................................................................................................................................................................................
        // ldp w12, w13, [x3, #120]           // ...................................*....................................................................................................................................................................................
        // ldp w7, w17, [x3, #-16]            // .....................................*..................................................................................................................................................................................
        // ldr d25, [x3, #168]                // ...................................*....................................................................................................................................................................................
        // ldp w10, w11, [x3, #152]           // ....................................*...................................................................................................................................................................................
        // smull2 v23.2d, v8.4s, v4.4s        // .....................................*..................................................................................................................................................................................
        // ldr d27, [x3, #136]                // ..............................*.........................................................................................................................................................................................
        // sub x14, x13, x12                  // .....................................*..................................................................................................................................................................................
        // smull2 v18.2d, v8.4s, v5.4s        // ...............................*........................................................................................................................................................................................
        // sub x15, x17, x7                   // ........................................*...............................................................................................................................................................................
        // smull x8, w17, w13                 // .......................................*................................................................................................................................................................................
        // smull x9, w15, w14                 // ...........................................*............................................................................................................................................................................
        // smull v26.2d, v8.2s, v5.2s         // .....................................*..................................................................................................................................................................................
        // smull v28.2d, v8.2s, v4.2s         // ...................................*....................................................................................................................................................................................
        // smull x6, w17, w11                 // ......................................*.................................................................................................................................................................................
        // sub x16, x11, x10                  // ......................................*.................................................................................................................................................................................
        // smull x11, w15, w16                // ...........................................*............................................................................................................................................................................
        // smull v25.2d, v9.2s, v25.2s        // ......................................*.................................................................................................................................................................................
        // smull v24.2d, v9.2s, v27.2s        // ......................................*.................................................................................................................................................................................
        // smull x10, w7, w10                 // ........................................*...............................................................................................................................................................................
        // smull x7, w7, w12                  // .........................................*..............................................................................................................................................................................
        // smlal v26.2d, v12.2s, v4.2s        // ..............................................*.........................................................................................................................................................................
        // smlal2 v18.2d, v12.4s, v4.4s       // ....................................*...................................................................................................................................................................................
        // smlal v25.2d, v13.2s, v27.2s       // .......................................*................................................................................................................................................................................
        // smaddl x10, w19, w12, x10          // .........................................*..............................................................................................................................................................................
        // smaddl x6, w20, w13, x6            // ..........................................*.............................................................................................................................................................................
        // ldp w12, w13, [x3, #88]            // ..........................................*.............................................................................................................................................................................
        // smlal2 v23.2d, v12.4s, v3.4s       // ............................................*...........................................................................................................................................................................
        // smaddl x11, w21, w14, x11          // ............................................*...........................................................................................................................................................................
        // smlal v28.2d, v12.2s, v3.2s        // ................................................*.......................................................................................................................................................................
        // smlal2 v18.2d, v19.4s, v3.4s       // ........................................*...............................................................................................................................................................................
        // ldr d27, [x3, #72]                 // .......................................*................................................................................................................................................................................
        // smlal v28.2d, v19.2s, v2.2s        // ..................................................*.....................................................................................................................................................................
        // sub x14, x13, x12                  // ............................................*...........................................................................................................................................................................
        // smlal v24.2d, v13.2s, v15.2s       // ..........................................*.............................................................................................................................................................................
        // smaddl x8, w20, w13, x8            // .............................................*..........................................................................................................................................................................
        // smlal v25.2d, v14.2s, v15.2s       // .........................................*..............................................................................................................................................................................
        // smaddl x7, w19, w12, x7            // .............................................*..........................................................................................................................................................................
        // ldp w15, w16, [x3, #48]            // ............................................*...........................................................................................................................................................................
        // smaddl x9, w21, w14, x9            // ................................................*.......................................................................................................................................................................
        // smlal v26.2d, v19.2s, v3.2s        // ..............................................*.........................................................................................................................................................................
        // smaddl x10, w15, w12, x10          // ..............................................*.........................................................................................................................................................................
        // sub x17, x16, x15                  // ..............................................*.........................................................................................................................................................................
        // smaddl x6, w16, w13, x6            // ...............................................*........................................................................................................................................................................
        // ldp w12, w13, [x3, #56]            // ...............................................*........................................................................................................................................................................
        // smaddl x11, w17, w14, x11          // ...............................................*........................................................................................................................................................................
        // sub x14, x13, x12                  // .................................................*......................................................................................................................................................................
        // smlal2 v23.2d, v19.4s, v2.4s       // .............................................*..........................................................................................................................................................................
        // smlal v24.2d, v14.2s, v27.2s       // ...........................................*............................................................................................................................................................................
        // smaddl x7, w15, w12, x7            // .................................................*......................................................................................................................................................................
        // smaddl x8, w16, w13, x8            // ................................................*.......................................................................................................................................................................
        // smaddl x9, w17, w14, x9            // ..................................................*.....................................................................................................................................................................
        // ldp w16, w15, [x3, #80]            // .................................................*......................................................................................................................................................................
        // ldr d31, [x3, #40]                 // .........................................*..............................................................................................................................................................................
        // smlal2 v23.2d, v20.4s, v1.4s       // .............................................*..........................................................................................................................................................................
        // ldr d30, [x3, #128]                // .......................................*................................................................................................................................................................................
        // smlal v25.2d, v10.2s, v27.2s       // ..........................................*.............................................................................................................................................................................
        // smlal v28.2d, v20.2s, v1.2s        // ..................................................*.....................................................................................................................................................................
        // smlal v26.2d, v20.2s, v2.2s        // ...............................................*........................................................................................................................................................................
        // smlal v24.2d, v10.2s, v31.2s       // ...........................................*............................................................................................................................................................................
        // ldr q29, [x1, #64]                 // ........................................*...............................................................................................................................................................................
        // smaddl x6, w15, w13, x6            // ...................................................*....................................................................................................................................................................
        // ldp w17, w13, [x3, #24]            // ...................................................*....................................................................................................................................................................
        // smaddl x12, w16, w12, x10          // ....................................................*...................................................................................................................................................................
        // sub x10, x15, x16                  // ....................................................*...................................................................................................................................................................
        // smlal2 v18.2d, v20.4s, v2.4s       // .................................................*......................................................................................................................................................................
        // smaddl x11, w10, w14, x11          // .....................................................*..................................................................................................................................................................
        // smlal v25.2d, v30.2s, v31.2s       // .....................................................*..................................................................................................................................................................
        // smaddl x7, w16, w17, x7            // .......................................................*................................................................................................................................................................
        // smlal v26.2d, v29.2s, v1.2s        // ................................................*.......................................................................................................................................................................
        // sub x14, x13, x17                  // ......................................................*.................................................................................................................................................................
        // smaddl x8, w15, w13, x8            // .....................................................*..................................................................................................................................................................
        // smlal2 v18.2d, v29.4s, v1.4s       // ..................................................*.....................................................................................................................................................................
        // ldp w15, w16, [x3, #112]           // .......................................................*................................................................................................................................................................
        // smaddl x9, w10, w14, x9            // .......................................................*................................................................................................................................................................
        // smaddl x10, w15, w17, x12          // ........................................................*...............................................................................................................................................................
        // sub x17, x16, x15                  // ........................................................*...............................................................................................................................................................
        // smaddl x6, w16, w13, x6            // .........................................................*..............................................................................................................................................................
        // smaddl x11, w17, w14, x11          // .........................................................*..............................................................................................................................................................
        // ldp w12, w13, [x3, #-8]            // .........................................................*..............................................................................................................................................................
        // sub x14, x13, x12                  // ..........................................................*.............................................................................................................................................................
        // smlal v28.2d, v29.2s, v0.2s        // ...................................................*....................................................................................................................................................................
        // smaddl x15, w15, w12, x7           // ..........................................................*.............................................................................................................................................................
        // add v31.2d, v28.2d, v17.2d         // ......................................................*.................................................................................................................................................................
        // smlal2 v23.2d, v29.4s, v0.4s       // ...................................................*....................................................................................................................................................................
        // ldr d29, [x3, #160]                // ....................................................*...................................................................................................................................................................
        // smaddl x9, w17, w14, x9            // ...........................................................*............................................................................................................................................................
        // ldp w17, w7, [x3, #144]            // ...........................................................*............................................................................................................................................................
        // smlal v26.2d, v21.2s, v0.2s        // .......................................................*................................................................................................................................................................
        // smaddl x8, w16, w13, x8            // .........................................................*..............................................................................................................................................................
        // smlal v24.2d, v30.2s, v11.2s       // .....................................................*..................................................................................................................................................................
        // add x16, x15, x4                   // ............................................................*...........................................................................................................................................................
        // smlal2 v18.2d, v21.4s, v0.4s       // ....................................................*...................................................................................................................................................................
        // smlal v25.2d, v29.2s, v11.2s       // ......................................................*.................................................................................................................................................................
        // add x15, x15, x8                   // ............................................................*...........................................................................................................................................................
        // add v28.2d, v28.2d, v23.2d         // ......................................................*.................................................................................................................................................................
        // sub x15, x15, x9                   // .............................................................*..........................................................................................................................................................
        // add v23.2d, v26.2d, v23.2d         // ........................................................*...............................................................................................................................................................
        // smaddl x10, w17, w12, x10          // ..............................................................*.........................................................................................................................................................
        // stp x16, x15, [x5, #64]            // .............................................................*..........................................................................................................................................................
        // sub v24.2d, v28.2d, v24.2d         // ........................................................*...............................................................................................................................................................
        // sub x17, x7, x17                   // ..............................................................*.........................................................................................................................................................
        // smaddl x6, w7, w13, x6             // ...............................................................*........................................................................................................................................................
        // smaddl x11, w17, w14, x11          // ...............................................................*........................................................................................................................................................
        // stp q31, q24, [x0, #128]           // ...........................................................*............................................................................................................................................................
        // add v24.2d, v26.2d, v18.2d         // ............................................................*...........................................................................................................................................................
        // sub v24.2d, v24.2d, v25.2d         // .............................................................*..........................................................................................................................................................
        // stp q23, q24, [x0, #160]           // ..............................................................*.........................................................................................................................................................
        // add x7, x10, x8                    // ...............................................................*........................................................................................................................................................
        // add x8, x10, x6                    // ................................................................*.......................................................................................................................................................
        // sub x8, x8, x11                    // .................................................................*......................................................................................................................................................
        // stp x7, x8, [x5, #80]              // .................................................................*......................................................................................................................................................
        // ldp w14, w9, [x3, #216]            // ................................................................*.......................................................................................................................................................
        // ldp w7, w8, [x3, #-16]             // ..................................................................*.....................................................................................................................................................
        // ldp w17, w11, [x3, #184]           // .................................................................*......................................................................................................................................................
        // ldr d25, [x3, #232]                // .............................................................*..........................................................................................................................................................
        // ldr d27, [x3, #200]                // ..........................................................*.............................................................................................................................................................
        // smull2 v17.2d, v8.4s, v7.4s        // ...........................................................*............................................................................................................................................................
        // smull2 v23.2d, v8.4s, v6.4s        // ................................................................*.......................................................................................................................................................
        // sub x10, x8, x7                    // ...................................................................*....................................................................................................................................................
        // smull x4, w8, w9                   // ...................................................................*....................................................................................................................................................
        // sub x12, x9, x14                   // ..................................................................*.....................................................................................................................................................
        // smull x13, w10, w12                // ...................................................................*....................................................................................................................................................
        // smull v26.2d, v8.2s, v7.2s         // ............................................................*...........................................................................................................................................................
        // sub x12, x11, x17                  // ....................................................................*...................................................................................................................................................
        // smull x9, w10, w12                 // .....................................................................*..................................................................................................................................................
        // smull v25.2d, v9.2s, v25.2s        // ................................................................*.......................................................................................................................................................
        // smlal2 v17.2d, v12.4s, v6.4s       // ..............................................................*.........................................................................................................................................................
        // smull x8, w8, w11                  // ...................................................................*....................................................................................................................................................
        // smaddl x4, w20, w11, x4            // ....................................................................*...................................................................................................................................................
        // smull v24.2d, v9.2s, v27.2s        // ...............................................................*........................................................................................................................................................
        // smlal v25.2d, v13.2s, v27.2s       // ..................................................................*.....................................................................................................................................................
        // smull x11, w7, w14                 // .....................................................................*..................................................................................................................................................
        // smull v28.2d, v8.2s, v6.2s         // ..........................................................*.............................................................................................................................................................
        // smull x7, w7, w17                  // .......................................................................*................................................................................................................................................
        // smaddl x10, w19, w17, x11          // ......................................................................*.................................................................................................................................................
        // smlal v26.2d, v12.2s, v6.2s        // .................................................................*......................................................................................................................................................
        // smaddl x11, w21, w12, x13          // ......................................................................*.................................................................................................................................................
        // ldr d27, [x3, #168]                // ..................................................................*.....................................................................................................................................................
        // ldp w12, w13, [x3, #152]           // .......................................................................*................................................................................................................................................
        // sub x14, x13, x12                  // ........................................................................*...............................................................................................................................................
        // smlal v28.2d, v12.2s, v5.2s        // .....................................................................*..................................................................................................................................................
        // smlal2 v23.2d, v12.4s, v5.4s       // ...........................................................................*............................................................................................................................................
        // smlal v24.2d, v13.2s, v27.2s       // .....................................................................*..................................................................................................................................................
        // smaddl x7, w19, w12, x7            // ........................................................................*...............................................................................................................................................
        // smaddl x8, w20, w13, x8            // .........................................................................*..............................................................................................................................................
        // ldp w16, w15, [x3, #48]            // ....................................................................*...................................................................................................................................................
        // smaddl x9, w21, w14, x9            // .............................................................................*..........................................................................................................................................
        // smlal v26.2d, v19.2s, v5.2s        // ........................................................................*...............................................................................................................................................
        // smlal2 v17.2d, v19.4s, v5.4s       // .......................................................................*................................................................................................................................................
        // ldr d30, [x3, #136]                // ....................................................................*...................................................................................................................................................
        // smlal v26.2d, v20.2s, v4.2s        // .........................................................................*..............................................................................................................................................
        // smlal2 v17.2d, v20.4s, v4.4s       // ........................................................................*...............................................................................................................................................
        // smaddl x12, w16, w12, x10          // .........................................................................*..............................................................................................................................................
        // ldp w10, w17, [x3, #120]           // .........................................................................*..............................................................................................................................................
        // smlal v25.2d, v14.2s, v27.2s       // ......................................................................*.................................................................................................................................................
        // smlal v25.2d, v10.2s, v30.2s       // ......................................................................*.................................................................................................................................................
        // smaddl x4, w15, w13, x4            // ..........................................................................*.............................................................................................................................................
        // sub x13, x15, x16                  // ..........................................................................*.............................................................................................................................................
        // smlal v24.2d, v14.2s, v30.2s       // .......................................................................*................................................................................................................................................
        // smaddl x11, w13, w14, x11          // ...........................................................................*............................................................................................................................................
        // smlal v28.2d, v19.2s, v4.2s        // ..........................................................................*.............................................................................................................................................
        // smlal2 v23.2d, v19.4s, v4.4s       // ............................................................................*...........................................................................................................................................
        // sub x14, x17, x10                  // .............................................................................*..........................................................................................................................................
        // smaddl x8, w15, w17, x8            // ...........................................................................*............................................................................................................................................
        // smaddl x7, w16, w10, x7            // ............................................................................*...........................................................................................................................................
        // ldp w15, w16, [x3, #80]            // ............................................................................*...........................................................................................................................................
        // smaddl x9, w13, w14, x9            // .............................................................................*..........................................................................................................................................
        // smaddl x10, w15, w10, x12          // ..............................................................................*.........................................................................................................................................
        // ldp w12, w13, [x3, #88]            // ..............................................................................*.........................................................................................................................................
        // smaddl x4, w16, w17, x4            // ..............................................................................*.........................................................................................................................................
        // sub x17, x16, x15                  // ..............................................................................*.........................................................................................................................................
        // smaddl x11, w17, w14, x11          // ...............................................................................*........................................................................................................................................
        // sub x14, x13, x12                  // ................................................................................*.......................................................................................................................................
        // smlal v28.2d, v20.2s, v3.2s        // ...........................................................................*............................................................................................................................................
        // smlal2 v23.2d, v20.4s, v3.4s       // ............................................................................*...........................................................................................................................................
        // smlal v24.2d, v10.2s, v15.2s       // ..........................................................................*.............................................................................................................................................
        // smaddl x7, w15, w12, x7            // ................................................................................*.......................................................................................................................................
        // smaddl x8, w16, w13, x8            // ................................................................................*.......................................................................................................................................
        // smaddl x9, w17, w14, x9            // .................................................................................*......................................................................................................................................
        // ldr q10, [x1, #64]                 // ...............................................................................*........................................................................................................................................
        // ldr d30, [x3, #128]                // ...............................................................................*........................................................................................................................................
        // ldp w16, w15, [x3, #112]           // .................................................................................*......................................................................................................................................
        // ldr d31, [x3, #72]                 // ................................................................................*.......................................................................................................................................
        // smlal2 v23.2d, v10.4s, v2.4s       // .....................................................................................*..................................................................................................................................
        // smlal2 v23.2d, v21.4s, v1.4s       // .....................................................................................*..................................................................................................................................
        // smlal v25.2d, v30.2s, v15.2s       // ..................................................................................*.....................................................................................................................................
        // ldr d27, [x3, #40]                 // ...............................................................................*........................................................................................................................................
        // smlal2 v17.2d, v10.4s, v3.4s       // ..................................................................................*.....................................................................................................................................
        // smaddl x4, w15, w13, x4            // ...................................................................................*....................................................................................................................................
        // ldp w13, w17, [x3, #56]            // ...................................................................................*....................................................................................................................................
        // smlal v28.2d, v10.2s, v2.2s        // ......................................................................................*.................................................................................................................................
        // smlal v26.2d, v10.2s, v3.2s        // .................................................................................*......................................................................................................................................
        // smaddl x12, w16, w12, x10          // ...................................................................................*....................................................................................................................................
        // sub x10, x15, x16                  // ....................................................................................*...................................................................................................................................
        // smlal v26.2d, v21.2s, v2.2s        // .................................................................................*......................................................................................................................................
        // smaddl x11, w10, w14, x11          // ....................................................................................*...................................................................................................................................
        // smlal2 v17.2d, v21.4s, v2.4s       // ..................................................................................*.....................................................................................................................................
        // sub x14, x17, x13                  // .....................................................................................*..................................................................................................................................
        // smlal v24.2d, v30.2s, v31.2s       // ...................................................................................*....................................................................................................................................
        // smaddl x7, w16, w13, x7            // .....................................................................................*..................................................................................................................................
        // ldr d15, [x3, #160]                // ..................................................................................*.....................................................................................................................................
        // smaddl x8, w15, w17, x8            // ......................................................................................*.................................................................................................................................
        // ldp w15, w16, [x3, #144]           // ......................................................................................*.................................................................................................................................
        // smaddl x9, w10, w14, x9            // ......................................................................................*.................................................................................................................................
        // smlal v24.2d, v15.2s, v27.2s       // ....................................................................................*...................................................................................................................................
        // smaddl x10, w15, w13, x12          // .......................................................................................*................................................................................................................................
        // ldp w12, w13, [x3, #24]            // ........................................................................................*...............................................................................................................................
        // smlal v25.2d, v15.2s, v31.2s       // ....................................................................................*...................................................................................................................................
        // smaddl x4, w16, w17, x4            // .......................................................................................*................................................................................................................................
        // sub x17, x16, x15                  // ........................................................................................*...............................................................................................................................
        // smaddl x11, w17, w14, x11          // .........................................................................................*..............................................................................................................................
        // sub x14, x13, x12                  // ..........................................................................................*.............................................................................................................................
        // smlal v28.2d, v21.2s, v1.2s        // .......................................................................................*................................................................................................................................
        // smaddl x7, w15, w12, x7            // ..........................................................................................*.............................................................................................................................
        // smaddl x8, w16, w13, x8            // ..........................................................................................*.............................................................................................................................
        // smaddl x9, w17, w14, x9            // ...........................................................................................*............................................................................................................................
        // ldr d29, [x3, #192]                // .............................................................................*..........................................................................................................................................
        // ldp w15, w16, [x3, #176]           // ..........................................................................................*.............................................................................................................................
        // sub x17, x16, x15                  // .............................................................................................*..........................................................................................................................
        // smlal v26.2d, v22.2s, v1.2s        // ............................................................................................*...........................................................................................................................
        // smaddl x10, w15, w12, x10          // .............................................................................................*..........................................................................................................................
        // smlal v25.2d, v29.2s, v27.2s       // ...........................................................................................*............................................................................................................................
        // ldr d27, [x3, #224]                // .............................................................................................*..........................................................................................................................
        // smaddl x4, w16, w13, x4            // ............................................................................................*...........................................................................................................................
        // ldr q30, [x1, #112]                // ........................................................................................*...............................................................................................................................
        // smlal v28.2d, v22.2s, v0.2s        // ........................................................................................*...............................................................................................................................
        // ldp w13, w12, [x3, #-8]            // ..............................................................................................*.........................................................................................................................
        // smlal2 v23.2d, v22.4s, v0.4s       // .........................................................................................*..............................................................................................................................
        // smaddl x11, w17, w14, x11          // ..............................................................................................*.........................................................................................................................
        // smlal2 v17.2d, v22.4s, v1.4s       // .........................................................................................*..............................................................................................................................
        // smlal v25.2d, v27.2s, v11.2s       // ...............................................................................................*........................................................................................................................
        // smaddl x14, w15, w13, x7           // ...............................................................................................*........................................................................................................................
        // ldp w15, w7, [x3, #208]            // ...............................................................................................*........................................................................................................................
        // add v27.2d, v28.2d, v18.2d         // ...........................................................................................*............................................................................................................................
        // smlal v24.2d, v29.2s, v11.2s       // .......................................................................................*................................................................................................................................
        // smaddl x8, w16, w12, x8            // ...............................................................................................*........................................................................................................................
        // smlal v26.2d, v30.2s, v0.2s        // ............................................................................................*...........................................................................................................................
        // add v28.2d, v28.2d, v23.2d         // ...........................................................................................*............................................................................................................................
        // smlal2 v17.2d, v30.4s, v0.4s       // .........................................................................................*..............................................................................................................................
        // sub x16, x12, x13                  // ................................................................................................*.......................................................................................................................
        // smaddl x9, w17, w16, x9            // ................................................................................................*.......................................................................................................................
        // add x17, x14, x6                   // ................................................................................................*.......................................................................................................................
        // smaddl x4, w7, w12, x4             // .................................................................................................*......................................................................................................................
        // sub x12, x7, x15                   // ..................................................................................................*.....................................................................................................................
        // sub v24.2d, v28.2d, v24.2d         // ............................................................................................*...........................................................................................................................
        // add x14, x14, x8                   // ................................................................................................*.......................................................................................................................
        // sub x7, x14, x9                    // ..................................................................................................*.....................................................................................................................
        // smaddl x11, w12, w16, x11          // ..................................................................................................*.....................................................................................................................
        // stp q27, q24, [x0, #192]           // .............................................................................................*..........................................................................................................................
        // smaddl x10, w15, w13, x10          // .................................................................................................*......................................................................................................................
        // stp x17, x7, [x5, #96]             // ...................................................................................................*....................................................................................................................
        // add v23.2d, v26.2d, v23.2d         // ..............................................................................................*.........................................................................................................................
        // add v24.2d, v26.2d, v17.2d         // ..............................................................................................*.........................................................................................................................
        // sub v24.2d, v24.2d, v25.2d         // .................................................................................................*......................................................................................................................
        // stp q23, q24, [x0, #224]           // ....................................................................................................*...................................................................................................................
        // add x7, x10, x8                    // ...................................................................................................*....................................................................................................................
        // add x8, x10, x4                    // ...................................................................................................*....................................................................................................................
        // sub x8, x8, x11                    // ....................................................................................................*...................................................................................................................
        // stp x7, x8, [x5, #112]             // .....................................................................................................*..................................................................................................................
        // ldp w10, w14, [x3, #248]           // ....................................................................................................*...................................................................................................................
        // ldp w8, w7, [x3, #-16]             // .....................................................................................................*..................................................................................................................
        // ldr d25, [x3, #264]                // .................................................................................................*......................................................................................................................
        // ldp w12, w16, [x3, #216]           // ..................................................................................................*.....................................................................................................................
        // smull v26.2d, v8.2s, v16.2s        // ...................................................................................................*....................................................................................................................
        // smull2 v23.2d, v8.4s, v16.4s       // ....................................................................................................*...................................................................................................................
        // smull x13, w8, w10                 // ........................................................................................................*...............................................................................................................
        // sub x9, x7, x8                     // ........................................................................................................*...............................................................................................................
        // ldr d8, [x3, #232]                 // .....................................................................................................*..................................................................................................................
        // smull v24.2d, v9.2s, v25.2s        // .....................................................................................................*..................................................................................................................
        // smull x8, w7, w14                  // ........................................................................................................*...............................................................................................................
        // smlal v26.2d, v12.2s, v7.2s        // ..........................................................................................................*.............................................................................................................
        // smaddl x7, w19, w12, x13           // .........................................................................................................*..............................................................................................................
        // smull v29.2d, v12.2s, v16.2s       // ......................................................................................................*.................................................................................................................
        // smaddl x8, w20, w16, x8            // .........................................................................................................*..............................................................................................................
        // smull v25.2d, v13.2s, v25.2s       // ......................................................................................................*.................................................................................................................
        // sub x15, x14, x10                  // ......................................................................................................*.................................................................................................................
        // smull x6, w20, w14                 // .......................................................................................................*................................................................................................................
        // ldp w13, w14, [x3, #48]            // .........................................................................................................*..............................................................................................................
        // smull x9, w9, w15                  // ..........................................................................................................*.............................................................................................................
        // smlal v24.2d, v13.2s, v8.2s        // ........................................................................................................*...............................................................................................................
        // smull x10, w19, w10                // ..........................................................................................................*.............................................................................................................
        // smull2 v18.2d, v12.4s, v16.4s      // ..........................................................................................................*.............................................................................................................
        // sub x17, x16, x12                  // ......................................................................................................*.................................................................................................................
        // smaddl x9, w21, w17, x9            // ............................................................................................................*...........................................................................................................
        // smlal2 v23.2d, v12.4s, v7.4s       // .......................................................................................................*................................................................................................................
        // smull x11, w21, w15                // .......................................................................................................*................................................................................................................
        // sub x15, x14, x13                  // ............................................................................................................*...........................................................................................................
        // smlal v29.2d, v19.2s, v7.2s        // .........................................................................................................*..............................................................................................................
        // smlal2 v18.2d, v19.4s, v7.4s       // ...........................................................................................................*............................................................................................................
        // smlal v25.2d, v14.2s, v8.2s        // .......................................................................................................*................................................................................................................
        // smaddl x10, w13, w12, x10          // ..............................................................................................................*.........................................................................................................
        // smaddl x6, w14, w16, x6            // ...........................................................................................................*............................................................................................................
        // smaddl x11, w15, w17, x11          // .............................................................................................................*..........................................................................................................
        // ldr d9, [x3, #200]                 // ...........................................................................................................*............................................................................................................
        // ldp w19, w20, [x3, #184]           // ...........................................................................................................*............................................................................................................
        // sub x21, x20, x19                  // ..............................................................................................................*.........................................................................................................
        // smaddl x14, w14, w20, x8           // ..............................................................................................................*.........................................................................................................
        // smlal v24.2d, v14.2s, v9.2s        // ...............................................................................................................*........................................................................................................
        // ldr d12, [x3, #96]                 // ............................................................................................................*...........................................................................................................
        // smaddl x7, w13, w19, x7            // ...............................................................................................................*........................................................................................................
        // ldp w8, w13, [x3, #80]             // ...............................................................................................................*........................................................................................................
        // smlal v29.2d, v20.2s, v6.2s        // ......................................................................................................................*.................................................................................................
        // ldr d13, [x3, #168]                // .............................................................................................................*..........................................................................................................
        // smaddl x9, w15, w21, x9            // ................................................................................................................*.......................................................................................................
        // smlal2 v18.2d, v20.4s, v6.4s       // ............................................................................................................*...........................................................................................................
        // smlal2 v23.2d, v19.4s, v6.4s       // ..............................................................................................................*.........................................................................................................
        // smlal v29.2d, v10.2s, v5.2s        // .......................................................................................................................*................................................................................................
        // smlal v25.2d, v12.2s, v9.2s        // ...............................................................................................................*........................................................................................................
        // ldr d28, [x3, #136]                // .............................................................................................................*..........................................................................................................
        // smaddl x6, w13, w20, x6            // ...................................................................................................................*....................................................................................................
        // ldp w15, w16, [x3, #152]           // ................................................................................................................*.......................................................................................................
        // smaddl x10, w8, w19, x10           // .................................................................................................................*......................................................................................................
        // smlal2 v18.2d, v10.4s, v5.4s       // .............................................................................................................*..........................................................................................................
        // smlal v26.2d, v19.2s, v6.2s        // ..................................................................................................................*.....................................................................................................
        // smlal v26.2d, v20.2s, v5.2s        // ...................................................................................................................*....................................................................................................
        // smlal v24.2d, v12.2s, v13.2s       // .................................................................................................................*......................................................................................................
        // smaddl x7, w8, w15, x7             // ..................................................................................................................*.....................................................................................................
        // ldr d9, [x3, #128]                 // ................................................................................................................*.......................................................................................................
        // smlal2 v23.2d, v20.4s, v5.4s       // ................................................................................................................*.......................................................................................................
        // sub x12, x13, x8                   // ..................................................................................................................*.....................................................................................................
        // smaddl x8, w13, w16, x14           // ...................................................................................................................*....................................................................................................
        // ldp w13, w14, [x3, #112]           // ...................................................................................................................*....................................................................................................
        // smaddl x11, w12, w21, x11          // ......................................................................................................................*.................................................................................................
        // sub x17, x16, x15                  // ..................................................................................................................*.....................................................................................................
        // smaddl x9, w12, w17, x9            // ....................................................................................................................*...................................................................................................
        // smlal v25.2d, v9.2s, v13.2s        // ....................................................................................................................*...................................................................................................
        // smaddl x10, w13, w15, x10          // .......................................................................................................................*................................................................................................
        // sub x15, x14, x13                  // .......................................................................................................................*................................................................................................
        // smaddl x6, w14, w16, x6            // ....................................................................................................................*...................................................................................................
        // smaddl x11, w15, w17, x11          // .......................................................................................................................*................................................................................................
        // ldp w12, w16, [x3, #120]           // ......................................................................................................................*.................................................................................................
        // sub x17, x16, x12                  // ........................................................................................................................*...............................................................................................
        // smlal v26.2d, v10.2s, v4.2s        // ....................................................................................................................*...................................................................................................
        // smlal2 v23.2d, v10.4s, v4.4s       // .................................................................................................................*......................................................................................................
        // smlal v24.2d, v9.2s, v28.2s        // .................................................................................................................*......................................................................................................
        // smaddl x7, w13, w12, x7            // ..........................................................................................................................*.............................................................................................
        // smaddl x8, w14, w16, x8            // ........................................................................................................................*...............................................................................................
        // smaddl x9, w15, w17, x9            // .........................................................................................................................*..............................................................................................
        // ldp w14, w15, [x3, #144]           // .........................................................................................................................*..............................................................................................
        // ldr d31, [x3, #104]                // .....................................................................................................................*..................................................................................................
        // smlal v26.2d, v21.2s, v3.2s        // ..........................................................................................................................*.............................................................................................
        // smlal v25.2d, v15.2s, v28.2s       // .....................................................................................................................*..................................................................................................
        // ldr d28, [x3, #72]                 // .....................................................................................................................*..................................................................................................
        // ldr d30, [x3, #192]                // .....................................................................................................................*..................................................................................................
        // smlal2 v18.2d, v21.4s, v4.4s       // ............................................................................................................................*...........................................................................................
        // smlal2 v18.2d, v22.4s, v3.4s       // ............................................................................................................................*...........................................................................................
        // smaddl x12, w14, w12, x10          // ...........................................................................................................................*............................................................................................
        // ldp w10, w13, [x3, #88]            // ...........................................................................................................................*............................................................................................
        // smlal v24.2d, v15.2s, v31.2s       // ..........................................................................................................................*.............................................................................................
        // ldr q27, [x1, #112]                // ......................................................................................................................*.................................................................................................
        // smaddl x6, w15, w16, x6            // ...........................................................................................................................*............................................................................................
        // smlal v24.2d, v30.2s, v28.2s       // .............................................................................................................................*..........................................................................................
        // sub x16, x15, x14                  // ............................................................................................................................*...........................................................................................
        // smaddl x11, w16, w17, x11          // ............................................................................................................................*...........................................................................................
        // smlal2 v23.2d, v21.4s, v3.4s       // .........................................................................................................................*..............................................................................................
        // smlal2 v23.2d, v22.4s, v2.4s       // .........................................................................................................................*..............................................................................................
        // smaddl x8, w15, w13, x8            // .............................................................................................................................*..........................................................................................
        // smlal v26.2d, v22.2s, v2.2s        // ...........................................................................................................................*............................................................................................
        // ldp w17, w15, [x3, #176]           // .............................................................................................................................*..........................................................................................
        // smaddl x14, w14, w10, x7           // .............................................................................................................................*..........................................................................................
        // sub x7, x13, x10                   // ..............................................................................................................................*.........................................................................................
        // smlal v29.2d, v21.2s, v4.2s        // ........................................................................................................................*...............................................................................................
        // smlal v29.2d, v22.2s, v3.2s        // ........................................................................................................................*...............................................................................................
        // smaddl x9, w16, w7, x9             // ...............................................................................................................................*........................................................................................
        // smlal v25.2d, v30.2s, v31.2s       // ..........................................................................................................................*.............................................................................................
        // smaddl x10, w17, w10, x12          // ..............................................................................................................................*.........................................................................................
        // ldp w12, w16, [x3, #56]            // ...............................................................................................................................*........................................................................................
        // smaddl x6, w15, w13, x6            // ................................................................................................................................*.......................................................................................
        // sub x13, x15, x17                  // ................................................................................................................................*.......................................................................................
        // smaddl x11, w13, w7, x11           // .................................................................................................................................*......................................................................................
        // smaddl x7, w17, w12, x14           // ..................................................................................................................................*.....................................................................................
        // sub x17, x16, x12                  // ..................................................................................................................................*.....................................................................................
        // smaddl x8, w15, w16, x8            // ...................................................................................................................................*....................................................................................
        // smaddl x9, w13, w17, x9            // ...................................................................................................................................*....................................................................................
        // ldr d30, [x3, #224]                // ..............................................................................................................................*.........................................................................................
        // ldp w13, w14, [x3, #208]           // ...................................................................................................................................*....................................................................................
        // sub x15, x14, x13                  // .....................................................................................................................................*..................................................................................
        // smlal v29.2d, v27.2s, v2.2s        // ..............................................................................................................................*.........................................................................................
        // smlal2 v18.2d, v27.4s, v2.4s       // ................................................................................................................................*.......................................................................................
        // smlal v25.2d, v30.2s, v28.2s       // .................................................................................................................................*......................................................................................
        // smaddl x10, w13, w12, x10          // ....................................................................................................................................*...................................................................................
        // smaddl x6, w14, w16, x6            // .....................................................................................................................................*..................................................................................
        // smaddl x11, w15, w17, x11          // ......................................................................................................................................*.................................................................................
        // ldp w16, w12, [x3, #24]            // ......................................................................................................................................*.................................................................................
        // smlal v26.2d, v27.2s, v1.2s        // ................................................................................................................................*.......................................................................................
        // ldr q31, [x1, #128]                // ...............................................................................................................................*........................................................................................
        // smlal2 v23.2d, v27.4s, v1.4s       // ...............................................................................................................................*........................................................................................
        // ldr d27, [x3, #256]                // .................................................................................................................................*......................................................................................
        // ldr d28, [x3, #40]                 // .................................................................................................................................*......................................................................................
        // smaddl x14, w14, w12, x8           // ......................................................................................................................................*.................................................................................
        // ldp w8, w17, [x3, #240]            // .......................................................................................................................................*................................................................................
        // smlal v26.2d, v31.2s, v0.2s        // ...................................................................................................................................*....................................................................................
        // smlal2 v23.2d, v31.4s, v0.4s       // .....................................................................................................................................*..................................................................................
        // smaddl x7, w13, w16, x7            // .......................................................................................................................................*................................................................................
        // sub x13, x12, x16                  // .......................................................................................................................................*................................................................................
        // smaddl x9, w15, w13, x9            // .......................................................................................................................................*................................................................................
        // smlal v24.2d, v30.2s, v28.2s       // ....................................................................................................................................*...................................................................................
        // smlal v25.2d, v27.2s, v28.2s       // ....................................................................................................................................*...................................................................................
        // add v28.2d, v26.2d, v17.2d         // .....................................................................................................................................*..................................................................................
        // smaddl x6, w17, w12, x6            // ........................................................................................................................................*...............................................................................
        // ldp w12, w15, [x3, #-8]            // ........................................................................................................................................*...............................................................................
        // smaddl x10, w8, w16, x10           // .........................................................................................................................................*..............................................................................
        // smlal2 v18.2d, v31.4s, v1.4s       // ..................................................................................................................................*.....................................................................................
        // sub x16, x17, x8                   // .........................................................................................................................................*..............................................................................
        // smaddl x11, w16, w13, x11          // ..........................................................................................................................................*.............................................................................
        // smlal v24.2d, v27.2s, v11.2s       // ....................................................................................................................................*...................................................................................
        // add v30.2d, v26.2d, v23.2d         // ......................................................................................................................................*.................................................................................
        // smlal v29.2d, v31.2s, v1.2s        // ..................................................................................................................................*.....................................................................................
        // smaddl x7, w8, w12, x7             // ...........................................................................................................................................*............................................................................
        // sub x13, x15, x12                  // ...........................................................................................................................................*............................................................................
        // smaddl x8, w17, w15, x14           // ............................................................................................................................................*...........................................................................
        // smaddl x13, w16, w13, x9           // .............................................................................................................................................*..........................................................................
        // sub v24.2d, v30.2d, v24.2d         // ........................................................................................................................................*...............................................................................
        // add x12, x7, x4                    // ............................................................................................................................................*...........................................................................
        // add x14, x7, x8                    // .............................................................................................................................................*..........................................................................
        // sub x7, x14, x13                   // ...............................................................................................................................................*........................................................................
        // stp q28, q24, [x0, #256]           // ..........................................................................................................................................*.............................................................................
        // stp x12, x7, [x5, #128]            // ...............................................................................................................................................*........................................................................
        // add v23.2d, v29.2d, v23.2d         // .........................................................................................................................................*..............................................................................
        // add v24.2d, v29.2d, v18.2d         // ..........................................................................................................................................*.............................................................................
        // sub v24.2d, v24.2d, v25.2d         // ...........................................................................................................................................*............................................................................
        // stp q23, q24, [x0, #288]           // ............................................................................................................................................*...........................................................................
        // add x7, x10, x8                    // .............................................................................................................................................*..........................................................................
        // add x8, x10, x6                    // ..............................................................................................................................................*.........................................................................
        // sub x8, x8, x11                    // ..............................................................................................................................................*.........................................................................
        // stp x7, x8, [x5, #144]             // ...............................................................................................................................................*........................................................................
        // ldp w17, w7, [x3, #48]             // ................................................................................................................................................*.......................................................................
        // smull v25.2d, v19.2s, v16.2s       // ............................................................................................................................................*...........................................................................
        // ldp w10, w12, [x3, #248]           // ................................................................................................................................................*.......................................................................
        // ldp w13, w14, [x3, #80]            // ...............................................................................................................................................*........................................................................
        // smull2 v17.2d, v20.4s, v16.4s      // ..........................................................................................................................................*.............................................................................
        // smull2 v26.2d, v19.4s, v16.4s      // ........................................................................................................................................*...............................................................................
        // smlal v25.2d, v20.2s, v7.2s        // ..............................................................................................................................................*.........................................................................
        // ldr d11, [x3, #264]                // .........................................................................................................................................*..............................................................................
        // smull x8, w7, w12                  // .................................................................................................................................................*......................................................................
        // sub x9, x7, x17                    // .................................................................................................................................................*......................................................................
        // sub x11, x12, x10                  // .................................................................................................................................................*......................................................................
        // smull v28.2d, v20.2s, v16.2s       // ..................................................................................................................................................*.....................................................................
        // sub x15, x14, x13                  // ................................................................................................................................................*.......................................................................
        // smull x7, w17, w10                 // ..................................................................................................................................................*.....................................................................
        // smlal2 v26.2d, v20.4s, v7.4s       // ...........................................................................................................................................*............................................................................
        // smull x4, w14, w12                 // .................................................................................................................................................*......................................................................
        // ldp w12, w16, [x3, #216]           // ..................................................................................................................................................*.....................................................................
        // smull v23.2d, v14.2s, v11.2s       // ..............................................................................................................................................*.........................................................................
        // smull x10, w13, w10                // ...................................................................................................................................................*....................................................................
        // smull v24.2d, v12.2s, v11.2s       // .............................................................................................................................................*..........................................................................
        // smull x9, w9, w11                  // ..................................................................................................................................................*.....................................................................
        // smull x11, w15, w11                // .....................................................................................................................................................*..................................................................
        // smlal v23.2d, v12.2s, v8.2s        // ................................................................................................................................................*.......................................................................
        // sub x17, x16, x12                  // ...................................................................................................................................................*....................................................................
        // smaddl x7, w13, w12, x7            // ....................................................................................................................................................*...................................................................
        // smaddl x8, w14, w16, x8            // ....................................................................................................................................................*...................................................................
        // smaddl x9, w15, w17, x9            // .....................................................................................................................................................*..................................................................
        // ldp w13, w14, [x3, #112]           // .....................................................................................................................................................*..................................................................
        // sub x15, x14, x13                  // ......................................................................................................................................................*.................................................................
        // smlal v28.2d, v10.2s, v7.2s        // ......................................................................................................................................................*.................................................................
        // smaddl x10, w13, w12, x10          // ......................................................................................................................................................*.................................................................
        // smlal v24.2d, v9.2s, v8.2s         // ...................................................................................................................................................*....................................................................
        // ldr d12, [x3, #200]                // ...................................................................................................................................................*....................................................................
        // smaddl x11, w15, w17, x11          // .........................................................................................................................................................*..............................................................
        // smlal2 v17.2d, v10.4s, v7.4s       // ....................................................................................................................................................*...................................................................
        // smlal2 v17.2d, v21.4s, v6.4s       // .........................................................................................................................................................*..............................................................
        // smaddl x4, w14, w16, x4            // ........................................................................................................................................................*...............................................................
        // smlal v25.2d, v10.2s, v6.2s        // ....................................................................................................................................................*...................................................................
        // smlal v25.2d, v21.2s, v5.2s        // .......................................................................................................................................................*................................................................
        // smaddl x8, w14, w20, x8            // .......................................................................................................................................................*................................................................
        // smlal2 v26.2d, v10.4s, v6.4s       // .....................................................................................................................................................*..................................................................
        // smaddl x7, w13, w19, x7            // ........................................................................................................................................................*...............................................................
        // ldp w13, w14, [x3, #144]           // .........................................................................................................................................................*..............................................................
        // smlal2 v26.2d, v21.4s, v5.4s       // ..........................................................................................................................................................*.............................................................
        // smlal v23.2d, v9.2s, v12.2s        // ......................................................................................................................................................*.................................................................
        // smlal v28.2d, v21.2s, v6.2s        // ..........................................................................................................................................................*.............................................................
        // smlal v24.2d, v15.2s, v12.2s       // ..........................................................................................................................................................*.............................................................
        // smaddl x10, w13, w19, x10          // ...........................................................................................................................................................*............................................................
        // smaddl x4, w14, w20, x4            // ...........................................................................................................................................................*............................................................
        // ldp w12, w16, [x3, #152]           // .........................................................................................................................................................*..............................................................
        // smaddl x9, w15, w21, x9            // ..........................................................................................................................................................*.............................................................
        // sub x15, x14, x13                  // ............................................................................................................................................................*...........................................................
        // smaddl x11, w15, w21, x11          // ................................................................................................................................................................*.......................................................
        // sub x17, x16, x12                  // ...........................................................................................................................................................*............................................................
        // smlal v23.2d, v15.2s, v13.2s       // .......................................................................................................................................................*................................................................
        // smaddl x7, w13, w12, x7            // .............................................................................................................................................................*..........................................................
        // smaddl x8, w14, w16, x8            // ..............................................................................................................................................................*.........................................................
        // smaddl x9, w15, w17, x9            // ................................................................................................................................................................*.......................................................
        // ldr d14, [x3, #192]                // .......................................................................................................................................................*................................................................
        // ldp w19, w20, [x3, #176]           // ...........................................................................................................................................................*............................................................
        // sub x21, x20, x19                  // .................................................................................................................................................................*......................................................
        // smaddl x10, w19, w12, x10          // ..............................................................................................................................................................*.........................................................
        // smlal v25.2d, v22.2s, v4.2s        // ........................................................................................................................................................*...............................................................
        // ldr d31, [x3, #136]                // ........................................................................................................................................................*...............................................................
        // ldr d30, [x3, #224]                // ............................................................................................................................................................*...........................................................
        // smaddl x4, w20, w16, x4            // ...............................................................................................................................................................*........................................................
        // ldp w12, w16, [x3, #120]           // ...............................................................................................................................................................*........................................................
        // smlal2 v26.2d, v22.4s, v4.4s       // .............................................................................................................................................................*..........................................................
        // smaddl x11, w21, w17, x11          // .................................................................................................................................................................*......................................................
        // smlal v24.2d, v14.2s, v13.2s       // ............................................................................................................................................................*...........................................................
        // smlal v28.2d, v22.2s, v5.2s        // ............................................................................................................................................................*...........................................................
        // smlal v24.2d, v30.2s, v31.2s       // ...............................................................................................................................................................*........................................................
        // smlal v23.2d, v14.2s, v31.2s       // ..............................................................................................................................................................*.........................................................
        // ldr q13, [x1, #112]                // .............................................................................................................................................................*..........................................................
        // smaddl x7, w19, w12, x7            // ..................................................................................................................................................................*.....................................................
        // sub x17, x16, x12                  // ..................................................................................................................................................................*.....................................................
        // smlal2 v17.2d, v22.4s, v5.4s       // .............................................................................................................................................................*..........................................................
        // smaddl x8, w20, w16, x8            // ...................................................................................................................................................................*....................................................
        // ldp w13, w14, [x3, #208]           // ...............................................................................................................................................................*........................................................
        // smaddl x9, w21, w17, x9            // .....................................................................................................................................................................*..................................................
        // smlal2 v17.2d, v13.4s, v4.4s       // ..................................................................................................................................................................*.....................................................
        // smaddl x10, w13, w12, x10          // ....................................................................................................................................................................*...................................................
        // sub x15, x14, x13                  // ..................................................................................................................................................................*.....................................................
        // smlal v28.2d, v13.2s, v4.2s        // .................................................................................................................................................................*......................................................
        // smaddl x11, w15, w17, x11          // ......................................................................................................................................................................*.................................................
        // ldr d29, [x3, #104]                // ..............................................................................................................................................................*.........................................................
        // smaddl x4, w14, w16, x4            // ....................................................................................................................................................................*...................................................
        // ldp w12, w16, [x3, #88]            // ....................................................................................................................................................................*...................................................
        // sub x17, x16, x12                  // ......................................................................................................................................................................*.................................................
        // smlal v25.2d, v13.2s, v3.2s        // ................................................................................................................................................................*.......................................................
        // smlal2 v26.2d, v13.4s, v3.4s       // .................................................................................................................................................................*......................................................
        // smlal v23.2d, v30.2s, v29.2s       // ...................................................................................................................................................................*....................................................
        // smaddl x7, w13, w12, x7            // .......................................................................................................................................................................*................................................
        // smaddl x8, w14, w16, x8            // .....................................................................................................................................................................*..................................................
        // smaddl x9, w15, w17, x9            // ......................................................................................................................................................................*.................................................
        // ldr q27, [x1, #128]                // ................................................................................................................................................................*.......................................................
        // ldp w14, w15, [x3, #240]           // ......................................................................................................................................................................*.................................................
        // ldr d30, [x3, #72]                 // ...................................................................................................................................................................*....................................................
        // ldr d31, [x3, #256]                // ...................................................................................................................................................................*....................................................
        // smaddl x4, w15, w16, x4            // ........................................................................................................................................................................*...............................................
        // ldp w16, w13, [x3, #56]            // .........................................................................................................................................................................*..............................................
        // smlal2 v26.2d, v27.4s, v2.4s       // ....................................................................................................................................................................*...................................................
        // smaddl x10, w14, w12, x10          // .........................................................................................................................................................................*..............................................
        // smlal v25.2d, v27.2s, v2.2s        // .....................................................................................................................................................................*..................................................
        // smlal v28.2d, v27.2s, v3.2s        // .....................................................................................................................................................................*..................................................
        // smlal v23.2d, v31.2s, v30.2s       // .......................................................................................................................................................................*................................................
        // smaddl x12, w14, w16, x7           // ..........................................................................................................................................................................*.............................................
        // sub x16, x13, x16                  // ..........................................................................................................................................................................*.............................................
        // smlal2 v17.2d, v27.4s, v3.4s       // .......................................................................................................................................................................*................................................
        // add v27.2d, v25.2d, v18.2d         // .......................................................................................................................................................................*................................................
        // add v25.2d, v25.2d, v26.2d         // ........................................................................................................................................................................*...............................................
        // smaddl x8, w15, w13, x8            // ...........................................................................................................................................................................*............................................
        // sub x15, x15, x14                  // ...........................................................................................................................................................................*............................................
        // smaddl x9, w15, w16, x9            // ............................................................................................................................................................................*...........................................
        // smlal v24.2d, v31.2s, v29.2s       // .........................................................................................................................................................................*..............................................
        // sub v25.2d, v25.2d, v23.2d         // ........................................................................................................................................................................*...............................................
        // add v23.2d, v28.2d, v26.2d         // .........................................................................................................................................................................*..............................................
        // add x7, x12, x8                    // ............................................................................................................................................................................*...........................................
        // sub x7, x7, x9                     // .............................................................................................................................................................................*..........................................
        // add x12, x12, x6                   // .............................................................................................................................................................................*..........................................
        // stp q27, q25, [x0, #320]           // ..........................................................................................................................................................................*.............................................
        // smaddl x11, w15, w17, x11          // .............................................................................................................................................................................*..........................................
        // stp x12, x7, [x5, #160]            // .............................................................................................................................................................................*..........................................
        // add v25.2d, v28.2d, v17.2d         // ..........................................................................................................................................................................*.............................................
        // sub v24.2d, v25.2d, v24.2d         // ...........................................................................................................................................................................*............................................
        // stp q23, q24, [x0, #352]           // ............................................................................................................................................................................*...........................................
        // add x7, x10, x8                    // ..............................................................................................................................................................................*.........................................
        // add x8, x10, x4                    // ..............................................................................................................................................................................*.........................................
        // sub x8, x8, x11                    // ..............................................................................................................................................................................*.........................................
        // stp x7, x8, [x5, #176]             // ...............................................................................................................................................................................*........................................
        // smull v28.2d, v21.2s, v16.2s       // .................................................................................................................................................................................*......................................
        // ldp w12, w11, [x3, #248]           // ..............................................................................................................................................................................*.........................................
        // ldp w13, w14, [x3, #144]           // ...........................................................................................................................................................................*............................................
        // ldp w16, w8, [x3, #112]            // ...............................................................................................................................................................................*........................................
        // smull2 v18.2d, v21.4s, v16.4s      // ........................................................................................................................................................................*...............................................
        // smull x10, w13, w12                // .................................................................................................................................................................................*......................................
        // sub x15, x14, x13                  // ................................................................................................................................................................................*.......................................
        // smull x7, w16, w12                 // ..................................................................................................................................................................................*.....................................
        // smull2 v23.2d, v10.4s, v16.4s      // ............................................................................................................................................................................*...........................................
        // sub x9, x8, x16                    // ..................................................................................................................................................................................*.....................................
        // sub x12, x11, x12                  // ..................................................................................................................................................................................*.....................................
        // smull x9, w9, w12                  // ..................................................................................................................................................................................*.....................................
        // smull v26.2d, v10.2s, v16.2s       // ................................................................................................................................................................................*.......................................
        // smull x8, w8, w11                  // ...................................................................................................................................................................................*....................................
        // smull v24.2d, v9.2s, v11.2s        // ...............................................................................................................................................................................*........................................
        // smull x6, w14, w11                 // ................................................................................................................................................................................*.......................................
        // smull v25.2d, v15.2s, v11.2s       // .................................................................................................................................................................................*......................................
        // smull x11, w15, w12                // ...................................................................................................................................................................................*....................................
        // ldp w12, w16, [x3, #216]           // ....................................................................................................................................................................................*...................................
        // sub x17, x16, x12                  // ......................................................................................................................................................................................*.................................
        // smlal v26.2d, v21.2s, v7.2s        // .................................................................................................................................................................................*......................................
        // smaddl x7, w13, w12, x7            // .....................................................................................................................................................................................*..................................
        // smlal2 v18.2d, v22.4s, v7.4s       // ....................................................................................................................................................................................*...................................
        // smlal v28.2d, v22.2s, v7.2s        // ....................................................................................................................................................................................*...................................
        // smaddl x8, w14, w16, x8            // .....................................................................................................................................................................................*..................................
        // smlal2 v23.2d, v21.4s, v7.4s       // .....................................................................................................................................................................................*..................................
        // smaddl x9, w15, w17, x9            // ........................................................................................................................................................................................*...............................
        // smlal v24.2d, v15.2s, v8.2s        // ......................................................................................................................................................................................*.................................
        // smlal v25.2d, v14.2s, v8.2s        // ...................................................................................................................................................................................*....................................
        // smaddl x6, w20, w16, x6            // ......................................................................................................................................................................................*.................................
        // smlal2 v23.2d, v22.4s, v6.4s       // .......................................................................................................................................................................................*................................
        // smaddl x10, w19, w12, x10          // .......................................................................................................................................................................................*................................
        // ldp w12, w16, [x3, #184]           // .......................................................................................................................................................................................*................................
        // smlal v26.2d, v22.2s, v6.2s        // ...................................................................................................................................................................................*....................................
        // smaddl x11, w21, w17, x11          // ........................................................................................................................................................................................*...............................
        // smlal v24.2d, v14.2s, v12.2s       // ..........................................................................................................................................................................................*.............................
        // sub x17, x16, x12                  // ..........................................................................................................................................................................................*.............................
        // smaddl x7, w19, w12, x7            // ...........................................................................................................................................................................................*............................
        // smaddl x8, w20, w16, x8            // .........................................................................................................................................................................................*..............................
        // smaddl x9, w21, w17, x9            // ............................................................................................................................................................................................*...........................
        // ldr d9, [x3, #224]                 // ...............................................................................................................................................................................*........................................
        // ldp w13, w14, [x3, #208]           // ......................................................................................................................................................................................*.................................
        // smaddl x10, w13, w12, x10          // ........................................................................................................................................................................................*...............................
        // smlal v25.2d, v9.2s, v12.2s        // ....................................................................................................................................................................................*...................................
        // ldr d29, [x3, #168]                // ................................................................................................................................................................................*.......................................
        // sub x15, x14, x13                  // ........................................................................................................................................................................................*...............................
        // smlal2 v23.2d, v13.4s, v5.4s       // .......................................................................................................................................................................................*................................
        // smaddl x6, w14, w16, x6            // ..........................................................................................................................................................................................*.............................
        // ldp w12, w16, [x3, #152]           // ...........................................................................................................................................................................................*............................
        // smlal v26.2d, v13.2s, v5.2s        // .....................................................................................................................................................................................*..................................
        // smaddl x11, w15, w17, x11          // ............................................................................................................................................................................................*...........................
        // smlal2 v18.2d, v13.4s, v6.4s       // ..........................................................................................................................................................................................*.............................
        // smlal v28.2d, v13.2s, v6.2s        // .........................................................................................................................................................................................*..............................
        // ldr q10, [x1, #128]                // .........................................................................................................................................................................................*..............................
        // smaddl x8, w14, w16, x8            // .............................................................................................................................................................................................*..........................
        // sub x17, x16, x12                  // .............................................................................................................................................................................................*..........................
        // smlal v24.2d, v9.2s, v29.2s        // ...........................................................................................................................................................................................*............................
        // ldr d15, [x3, #256]                // .........................................................................................................................................................................................*..............................
        // smaddl x7, w13, w12, x7            // ..............................................................................................................................................................................................*.........................
        // ldp w13, w14, [x3, #240]           // ..............................................................................................................................................................................................*.........................
        // smaddl x9, w15, w17, x9            // ..............................................................................................................................................................................................*.........................
        // sub x15, x14, x13                  // ................................................................................................................................................................................................*.......................
        // smlal v28.2d, v10.2s, v5.2s        // .............................................................................................................................................................................................*..........................
        // smlal2 v18.2d, v10.4s, v5.4s       // ...........................................................................................................................................................................................*............................
        // smlal v25.2d, v15.2s, v29.2s       // .............................................................................................................................................................................................*..........................
        // smaddl x10, w13, w12, x10          // ................................................................................................................................................................................................*.......................
        // smaddl x6, w14, w16, x6            // ................................................................................................................................................................................................*.......................
        // smaddl x11, w15, w17, x11          // .................................................................................................................................................................................................*......................
        // ldp w12, w16, [x3, #120]           // .................................................................................................................................................................................................*......................
        // ldr d29, [x3, #136]                // ..............................................................................................................................................................................................*.........................
        // smlal v26.2d, v10.2s, v4.2s        // ............................................................................................................................................................................................*...........................
        // add v31.2d, v28.2d, v18.2d         // ...............................................................................................................................................................................................*........................
        // smlal2 v23.2d, v10.4s, v4.4s       // ............................................................................................................................................................................................*...........................
        // sub x17, x16, x12                  // ..................................................................................................................................................................................................*.....................
        // smaddl x7, w13, w12, x7            // ...................................................................................................................................................................................................*....................
        // add v27.2d, v26.2d, v17.2d         // ...............................................................................................................................................................................................*........................
        // smlal v24.2d, v15.2s, v29.2s       // ................................................................................................................................................................................................*.......................
        // smaddl x9, w15, w17, x9            // ....................................................................................................................................................................................................*...................
        // add v26.2d, v26.2d, v23.2d         // ...............................................................................................................................................................................................*........................
        // add v23.2d, v28.2d, v23.2d         // ...............................................................................................................................................................................................*........................
        // smaddl x8, w14, w16, x8            // ..................................................................................................................................................................................................*.....................
        // add x12, x7, x4                    // ....................................................................................................................................................................................................*...................
        // sub v29.2d, v26.2d, v24.2d         // .................................................................................................................................................................................................*......................
        // sub v24.2d, v31.2d, v25.2d         // .................................................................................................................................................................................................*......................
        // add x7, x7, x8                     // ....................................................................................................................................................................................................*...................
        // sub x7, x7, x9                     // .....................................................................................................................................................................................................*..................
        // stp q27, q29, [x0, #384]           // ..................................................................................................................................................................................................*.....................
        // stp x12, x7, [x5, #192]            // .....................................................................................................................................................................................................*..................
        // stp q23, q24, [x0, #416]           // ...................................................................................................................................................................................................*....................
        // add x7, x10, x8                    // .....................................................................................................................................................................................................*..................
        // add x8, x10, x6                    // ......................................................................................................................................................................................................*.................
        // sub x8, x8, x11                    // .......................................................................................................................................................................................................*................
        // stp x7, x8, [x5, #208]             // .......................................................................................................................................................................................................*................
        // smull2 v26.2d, v22.4s, v16.4s      // ..................................................................................................................................................................................................*.....................
        // ldp w10, w11, [x3, #248]           // .......................................................................................................................................................................................................*................
        // smull v25.2d, v22.2s, v16.2s       // .........................................................................................................................................................................................................*..............
        // sub x12, x11, x10                  // .........................................................................................................................................................................................................*..............
        // smull x7, w19, w10                 // ...........................................................................................................................................................................................................*............
        // smull v23.2d, v14.2s, v11.2s       // ....................................................................................................................................................................................................*...................
        // smull x8, w20, w11                 // ........................................................................................................................................................................................................*...............
        // smull x9, w21, w12                 // ..........................................................................................................................................................................................................*.............
        // ldp w13, w14, [x3, #208]           // ...................................................................................................................................................................................................*....................
        // sub x15, x14, x13                  // ......................................................................................................................................................................................................*.................
        // smull x4, w14, w11                 // .........................................................................................................................................................................................................*..............
        // smlal v25.2d, v13.2s, v7.2s        // ..........................................................................................................................................................................................................*.............
        // smull v24.2d, v9.2s, v11.2s        // ........................................................................................................................................................................................................*...............
        // smull x11, w15, w12                // .........................................................................................................................................................................................................*..............
        // ldp w12, w16, [x3, #216]           // ..........................................................................................................................................................................................................*.............
        // smull2 v17.2d, v13.4s, v16.4s      // ...................................................................................................................................................................................................*....................
        // smull x10, w13, w10                // ...........................................................................................................................................................................................................*............
        // smull v29.2d, v13.2s, v16.2s       // .....................................................................................................................................................................................................*..................
        // smlal v23.2d, v9.2s, v8.2s         // ......................................................................................................................................................................................................*.................
        // smaddl x7, w13, w12, x7            // ..............................................................................................................................................................................................................*.........
        // sub x17, x16, x12                  // ............................................................................................................................................................................................................*...........
        // smlal2 v26.2d, v13.4s, v7.4s       // ......................................................................................................................................................................................................*.................
        // smaddl x8, w14, w16, x8            // .............................................................................................................................................................................................................*..........
        // smaddl x9, w15, w17, x9            // ...............................................................................................................................................................................................................*........
        // smlal v24.2d, v15.2s, v8.2s        // ..........................................................................................................................................................................................................*.............
        // ldp w19, w20, [x3, #240]           // ...........................................................................................................................................................................................................*............
        // smlal2 v17.2d, v10.4s, v7.4s       // ........................................................................................................................................................................................................*...............
        // smlal2 v26.2d, v10.4s, v6.4s       // ........................................................................................................................................................................................................*...............
        // smlal v29.2d, v10.2s, v7.2s        // .......................................................................................................................................................................................................*................
        // smaddl x10, w19, w12, x10          // ..............................................................................................................................................................................................................*.........
        // sub x21, x20, x19                  // .............................................................................................................................................................................................................*..........
        // smlal v25.2d, v10.2s, v6.2s        // ...........................................................................................................................................................................................................*............
        // smaddl x4, w20, w16, x4            // ............................................................................................................................................................................................................*...........
        // ldp w12, w16, [x3, #184]           // ...............................................................................................................................................................................................................*........
        // smaddl x11, w21, w17, x11          // ................................................................................................................................................................................................................*.......
        // sub x17, x16, x12                  // ..................................................................................................................................................................................................................*.....
        // smlal v23.2d, v15.2s, v12.2s       // .............................................................................................................................................................................................................*..........
        // smaddl x7, w19, w12, x7            // .................................................................................................................................................................................................................*......
        // smaddl x8, w20, w16, x8            // ..................................................................................................................................................................................................................*.....
        // smaddl x9, w21, w17, x9            // ...................................................................................................................................................................................................................*....
        // add x14, x7, x6                    // ..................................................................................................................................................................................................................*.....
        // add v30.2d, v25.2d, v26.2d         // ..............................................................................................................................................................................................................*.........
        // add x7, x7, x8                     // ...................................................................................................................................................................................................................*....
        // add v28.2d, v29.2d, v17.2d         // ............................................................................................................................................................................................................*...........
        // sub x9, x7, x9                     // ...................................................................................................................................................................................................................*....
        // add v29.2d, v29.2d, v26.2d         // ............................................................................................................................................................................................................*...........
        // add x7, x10, x8                    // ....................................................................................................................................................................................................................*...
        // add v27.2d, v25.2d, v18.2d         // .............................................................................................................................................................................................................*..........
        // stp x14, x9, [x5, #224]            // ....................................................................................................................................................................................................................*...
        // sub v24.2d, v28.2d, v24.2d         // ...............................................................................................................................................................................................................*........
        // sub v23.2d, v30.2d, v23.2d         // ................................................................................................................................................................................................................*.......
        // stp q29, q24, [x0, #480]           // ................................................................................................................................................................................................................*.......
        // stp q27, q23, [x0, #448]           // .................................................................................................................................................................................................................*......
        // add x8, x10, x4                    // ....................................................................................................................................................................................................................*...
        // sub x8, x8, x11                    // ....................................................................................................................................................................................................................*...
        // stp x7, x8, [x5, #240]             // .....................................................................................................................................................................................................................*..
        // ldp w10, w11, [x3, #248]           // .....................................................................................................................................................................................................................*..
        // smull v26.2d, v10.2s, v16.2s       // ..............................................................................................................................................................................................................*.........
        // smull2 v18.2d, v10.4s, v16.4s      // ...............................................................................................................................................................................................................*........
        // sub x12, x11, x10                  // ......................................................................................................................................................................................................................*.
        // smull v23.2d, v15.2s, v11.2s       // .................................................................................................................................................................................................................*......
        // smull x7, w19, w10                 // .....................................................................................................................................................................................................................*..
        // add v24.2d, v26.2d, v17.2d         // ................................................................................................................................................................................................................*.......
        // add v25.2d, v26.2d, v18.2d         // .................................................................................................................................................................................................................*......
        // smull x6, w20, w11                 // ......................................................................................................................................................................................................................*.
        // smull x8, w21, w12                 // ......................................................................................................................................................................................................................*.
        // sub v23.2d, v25.2d, v23.2d         // ...................................................................................................................................................................................................................*....
        // stp q24, q23, [x0, #512]           // .....................................................................................................................................................................................................................*..
        // add x9, x7, x4                     // ......................................................................................................................................................................................................................*.
        // add x7, x7, x6                     // .......................................................................................................................................................................................................................*
        // sub x7, x7, x8                     // .......................................................................................................................................................................................................................*
        // stp x9, x7, [x5, #256]             // .......................................................................................................................................................................................................................*
        // str q18, [x0, #544]                // ..................................................................................................................................................................................................................*.....
        // str x6, [x5, #272]                 // .......................................................................................................................................................................................................................*

        slothy_zone40_end:

    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
.text
.p2align 5
.Lwk_local_difference_pack:
    stp x19, x20, [sp, #-32]!
    str x21, [sp, #16]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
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
    sub x5, x5, x11
    srshl v1.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x20, #272]
    bfi x6, x8, #29, #28
    ldr q17, [x19, #272]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v17.4s
    bfi x4, x10, #0, #57
    ldp x6, x12, [x29, #16]
    srshl v2.4s, v16.4s, v30.4s
    ldr x5, [x29, #568]
    ldr q16, [x20, #416]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q17, [x19, #416]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v16.4s, v16.4s, v17.4s
    and x6, x6, #0x1fffffff
    srshl v3.4s, v16.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    movi v4.4s, #0
    add x10, x6, x10, asr #57
    ldr q16, [x19, #704]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q17, [x20, #704]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x29, #32]
    sub v16.4s, v16.4s, v17.4s
    ldr x5, [x29, #576]
    srshl v5.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x19, #848]
    sub x5, x5, x11
    ldr q17, [x20, #848]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v17.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v6.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
    ldr q16, [x19, #992]
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ldr q17, [x20, #992]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x29, #48]
    sub v16.4s, v16.4s, v17.4s
    ldr x5, [x29, #584]
    srshl v7.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q16, [x20, #0]
    sub x5, x5, x12
    ldr q24, [x19, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    srshl v8.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    ldr q24, [x19, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v17.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v9.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    ext v25.16b, v1.16b, v9.16b, #12
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    add v1.4s, v17.4s, v25.4s
    ubfx x4, x10, #28, #29
    mls v1.4s, v9.4s, v31.4s
    ldp x6, x12, [x29, #80]
    ldr x5, [x29, #600]
    str q1, [x20, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q18, [x20, #288]
    sub x5, x5, x12
    ldr q24, [x19, #288]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v18.4s, v24.4s
    bfi x6, x9, #29, #28
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v2.16b, v10.16b, #12
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    add v2.4s, v18.4s, v25.4s
    ubfx x4, x10, #35, #22
    mls v2.4s, v10.4s, v31.4s
    ldp x6, x11, [x29, #96]
    ldr x5, [x29, #608]
    str q2, [x20, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q19, [x20, #432]
    sub x5, x5, x11
    ldr q24, [x19, #432]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v19.4s, v24.4s
    bfi x6, x8, #29, #28
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v3.16b, v11.16b, #12
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    add v3.4s, v19.4s, v25.4s
    ubfx x4, x10, #42, #15
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x12, [x29, #112]
    ldr x5, [x29, #616]
    str q3, [x20, #432]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v2.4s, v0.4s
    bfi x6, x9, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q25, [x20, #1728]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x19, #576]
    bfi x6, x8, #29, #28
    ldr q24, [x20, #576]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v24.4s
    orr x4, x4, x10, lsl #8
    srshl v12.4s, v16.4s, v30.4s
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ext v25.16b, v4.16b, v12.16b, #12
    ldp x6, x12, [x29, #144]
    ldr x5, [x29, #632]
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x6
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q16, [x20, #576]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v0.2d, v16.2d
    bfi x6, x9, #29, #28
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    addp v0.4s, v0.4s, v16.4s
    bfi x4, x10, #1, #57
    sub v4.4s, v22.4s, v21.4s
    ldp x6, x11, [x29, #160]
    ldr x5, [x29, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp q0, q4, [x25, #-1024]
    sub x5, x5, x11
    ldr q17, [x19, #720]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #720]
    bfi x6, x8, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v13.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #6, #51
    add v17.4s, v17.4s, v25.4s
    ldp x6, x12, [x29, #176]
    ldr x5, [x29, #648]
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q17, [x20, #720]
    sub x5, x5, x12
    trn1 v21.2d, v1.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v1.2d, v17.2d
    bfi x6, x9, #29, #28
    addp v1.4s, v1.4s, v17.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v5.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    stp q1, q5, [x25, #-736]
    ldp x6, x11, [x29, #192]
    ldr x5, [x29, #656]
    ldr q18, [x19, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #864]
    sub x5, x5, x11
    sub v18.4s, v18.4s, v24.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v14.4s, v18.4s, v30.4s
    bfi x6, x8, #29, #28
    ext v25.16b, v6.16b, v14.16b, #12
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    mls v18.4s, v14.4s, v31.4s
    ubfx x4, x10, #20, #37
    str q18, [x20, #864]
    ldp x6, x12, [x29, #208]
    ldr x5, [x29, #664]
    trn1 v21.2d, v2.2d, v18.2d
    sub x5, x5, x6
    trn2 v22.2d, v2.2d, v18.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v2.4s, v2.4s, v18.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v6.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    stp q2, q6, [x25, #-448]
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ldr q19, [x19, #1008]
    ubfx x4, x10, #27, #30
    ldr q24, [x20, #1008]
    ldp x6, x11, [x29, #224]
    ldr x5, [x29, #672]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x6
    srshl v15.4s, v19.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v7.16b, v15.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v19.4s, v19.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q19, [x20, #1008]
    orr x4, x4, x10, lsl #30
    trn1 v21.2d, v3.2d, v19.2d
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    trn2 v22.2d, v3.2d, v19.2d
    ldp x6, x12, [x29, #240]
    ldr x5, [x29, #680]
    addp v3.4s, v3.4s, v19.4s
    sub x5, x5, x6
    sub v7.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q3, q7, [x25, #-160]
    bfi x6, x9, #29, #28
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q22, [x20, #2016]
    add x8, x5, x6, asr #29
    str q23, [x20, #2160]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q24, [x20, #2304]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q25, [x20, #2448]
    orr x4, x4, x10, lsl #16
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    sub v22.4s, v5.4s, v4.4s
    ldp x6, x12, [x29, #272]
    ldr x5, [x29, #696]
    sub x5, x5, x6
    stp q21, q22, [x25, #128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    sub v22.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    stp q21, q22, [x25, #416]
    orr x4, x4, x10, lsl #9
    sub v21.4s, v2.4s, v0.4s
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    sub v22.4s, v6.4s, v4.4s
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    stp q21, q22, [x25, #704]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v21.4s, v3.4s, v1.4s
    add x8, x5, x6, asr #29
    sub v22.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    stp q21, q22, [x25, #992]
    bfi x4, x10, #2, #57
    ldr q16, [x20, #16]
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #152]
    ldr q24, [x19, #16]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v0.4s, v16.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x9, #29, #28
    add v8.4s, v16.4s, v25.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    srshl v1.4s, v17.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v9.16b, v1.16b, #12
    bfi x6, x8, #29, #28
    add v9.4s, v17.4s, v25.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    mls v9.4s, v1.4s, v31.4s
    orr x4, x4, x10, lsl #52
    str q9, [x20, #160]
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldr q18, [x20, #304]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #168]
    ldr q24, [x19, #304]
    sub x5, x5, x6
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v2.4s, v18.4s, v30.4s
    add x9, x5, x6, asr #29
    ext v25.16b, v10.16b, v2.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    mls v10.4s, v2.4s, v31.4s
    orr x4, x4, x10, lsl #45
    str q10, [x20, #304]
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldr q19, [x20, #448]
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #176]
    ldr q24, [x19, #448]
    sub x5, x5, x6
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v3.4s, v19.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v11.16b, v3.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    mls v11.4s, v3.4s, v31.4s
    orr x4, x4, x10, lsl #38
    str q11, [x20, #448]
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    sub v21.4s, v9.4s, v8.4s
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #184]
    sub v22.4s, v11.4s, v10.4s
    sub x5, x5, x6
    sub v23.4s, v10.4s, v8.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v24.4s, v11.4s, v9.4s
    add x9, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x20, #1168]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    ldr q24, [x20, #592]
    add x8, x5, x6, asr #29
    sub v16.4s, v16.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v4.4s, v16.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v12.16b, v4.16b, #12
    orr x4, x4, x10, lsl #24
    add v16.4s, v16.4s, v25.4s
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    mls v16.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #400]
    str q16, [x20, #592]
    ldr x5, [x2, #200]
    sub x5, x5, x6
    trn1 v21.2d, v8.2d, v16.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v22.2d, v8.2d, v16.2d
    add x9, x5, x6, asr #29
    addp v8.4s, v8.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v12.4s, v22.4s, v21.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    stp q8, q12, [x25, #-992]
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldr q17, [x19, #736]
    ldp x6, x11, [x1, #416]
    ldr q24, [x20, #736]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v5.4s, v17.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v13.16b, v5.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str q17, [x20, #736]
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    trn1 v21.2d, v9.2d, v17.2d
    ldp x6, x12, [x1, #432]
    trn2 v22.2d, v9.2d, v17.2d
    ldr x5, [x2, #216]
    sub x5, x5, x6
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub v13.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q9, q13, [x25, #-704]
    add x6, x6, x8, asr #28
    ldr q18, [x19, #880]
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldr q24, [x20, #880]
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v6.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v14.16b, v6.16b, #12
    add x8, x5, x6, asr #29
    add v18.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v18.4s, v6.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q18, [x20, #880]
    orr x4, x4, x10, lsl #60
    trn1 v21.2d, v10.2d, v18.2d
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    trn2 v22.2d, v10.2d, v18.2d
    ldp x6, x12, [x1, #464]
    addp v10.4s, v10.4s, v18.4s
    ldr x5, [x2, #232]
    sub x5, x5, x6
    sub v14.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q10, q14, [x25, #-416]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q19, [x19, #1024]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x20, #1024]
    orr x4, x4, x10, lsl #53
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    srshl v7.4s, v19.4s, v30.4s
    ldp x6, x11, [x1, #480]
    ext v25.16b, v15.16b, v7.16b, #12
    ldr x5, [x2, #240]
    sub x5, x5, x6
    add v19.4s, v19.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v19.4s, v7.4s, v31.4s
    add x8, x5, x6, asr #29
    str q19, [x20, #1024]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v11.2d, v19.2d
    add x6, x6, x9, asr #28
    trn2 v22.2d, v11.2d, v19.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    addp v11.4s, v11.4s, v19.4s
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    sub v15.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    stp q11, q15, [x25, #-128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    sub v22.4s, v19.4s, v18.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v23.4s, v18.4s, v16.4s
    add x6, x6, x8, asr #28
    sub v24.4s, v19.4s, v17.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q25, [x20, #2464]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v9.4s, v8.4s
    bfi x6, x8, #29, #28
    sub v22.4s, v13.4s, v12.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    stp q21, q22, [x25, #160]
    ubfx x4, x10, #32, #25
    sub v21.4s, v11.4s, v10.4s
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    sub v22.4s, v15.4s, v14.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q21, q22, [x25, #448]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v10.4s, v8.4s
    bfi x6, x9, #29, #28
    sub v22.4s, v14.4s, v12.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    stp q21, q22, [x25, #736]
    ubfx x4, x10, #39, #18
    sub v21.4s, v11.4s, v9.4s
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    sub v22.4s, v15.4s, v13.4s
    sub x5, x5, x6
    str q21, [x25, #1024]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q22, [x25, #1040]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x20, #32]
    bfi x6, x8, #29, #28
    ldr q24, [x19, #32]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v24.4s
    orr x4, x4, x10, lsl #18
    srshl v8.4s, v16.4s, v30.4s
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ext v25.16b, v0.16b, v8.16b, #12
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    add v0.4s, v16.4s, v25.4s
    sub x5, x5, x6
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x20, #32]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q17, [x20, #176]
    bfi x6, x9, #29, #28
    ldr q24, [x19, #176]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    str q1, [x20, #176]
    add x8, x5, x6, asr #29
    ldr q18, [x20, #320]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x19, #320]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v18.4s, v18.4s, v24.4s
    bfi x4, x10, #4, #57
    srshl v10.4s, v18.4s, v30.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #296]
    ext v25.16b, v2.16b, v10.16b, #12
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v2.4s, v18.4s, v25.4s
    sub x5, x5, x12
    mls v2.4s, v10.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x20, #320]
    bfi x6, x9, #29, #28
    ldr q19, [x20, #464]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x19, #464]
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #3, #54
    srshl v11.4s, v19.4s, v30.4s
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #304]
    ext v25.16b, v3.16b, v11.16b, #12
    sub x5, x5, x6
    add v3.4s, v19.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v3.4s, v11.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q3, [x20, #464]
    bfi x6, x8, #29, #28
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v22.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    sub v23.4s, v2.4s, v0.4s
    ubfx x4, x10, #10, #47
    sub v24.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x20, #1184]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x20, #1328]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x20, #1472]
    bfi x6, x9, #29, #28
    str q24, [x20, #1616]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    ext v25.16b, v4.16b, v12.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v16.4s, v16.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q16, [x20, #608]
    orr x4, x4, x10, lsl #40
    trn1 v21.2d, v0.2d, v16.2d
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    trn2 v22.2d, v0.2d, v16.2d
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #328]
    addp v0.4s, v0.4s, v16.4s
    sub x5, x5, x6
    sub v4.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q0, q4, [x25, #-960]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q17, [x19, #752]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x20, #752]
    orr x4, x4, x10, lsl #33
    sub v17.4s, v17.4s, v24.4s
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    srshl v13.4s, v17.4s, v30.4s
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #336]
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x5, x6
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v17.4s, v13.4s, v31.4s
    add x8, x5, x6, asr #29
    str q17, [x20, #752]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v1.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn2 v22.2d, v1.2d, v17.2d
    orr x4, x4, x10, lsl #26
    addp v1.4s, v1.4s, v17.4s
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    sub v5.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #344]
    sub x5, x5, x6
    stp q1, q5, [x25, #-672]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q18, [x19, #896]
    add x9, x5, x6, asr #29
    ldr q24, [x20, #896]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    trn1 v21.2d, v2.2d, v18.2d
    add x8, x5, x6, asr #29
    trn2 v22.2d, v2.2d, v18.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v2.4s, v2.4s, v18.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v6.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    stp q2, q6, [x25, #-384]
    ldp x6, x12, [x1, #208]
    ldr q19, [x19, #1040]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    ldr q24, [x20, #1040]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v19.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v15.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v7.16b, v15.16b, #12
    add x6, x6, x8, asr #28
    add v19.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    mls v19.4s, v15.4s, v31.4s
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #368]
    str q19, [x20, #1040]
    sub x5, x5, x6
    trn1 v21.2d, v3.2d, v19.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn2 v22.2d, v3.2d, v19.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v3.4s, v3.4s, v19.4s
    bfi x6, x8, #29, #28
    sub v7.4s, v22.4s, v21.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    stp q3, q7, [x25, #-96]
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    sub v21.4s, v17.4s, v16.4s
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    sub v23.4s, v18.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v24.4s, v19.4s, v17.4s
    add x9, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x20, #1904]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    sub v22.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q21, q22, [x25, #192]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v21.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #48
    sub v22.4s, v7.4s, v6.4s
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    stp q21, q22, [x25, #480]
    ldr x5, [x2, #392]
    sub x5, x5, x6
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v6.4s, v4.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q21, q22, [x25, #768]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v21.4s, v3.4s, v1.4s
    orr x4, x4, x10, lsl #41
    sub v22.4s, v7.4s, v5.4s
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    str q21, [x25, #1056]
    ldp x6, x11, [x1, #288]
    str q22, [x25, #1072]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    ldr q16, [x20, #48]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x19, #48]
    add x8, x5, x6, asr #29
    sub v16.4s, v16.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v8.16b, v0.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    add v8.4s, v16.4s, v25.4s
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    mls v8.4s, v0.4s, v31.4s
    ldp x6, x12, [x1, #304]
    str q8, [x20, #48]
    ldr x5, [x2, #408]
    sub x5, x5, x6
    ldr q17, [x20, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q24, [x19, #192]
    add x9, x5, x6, asr #29
    sub v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v1.4s, v17.4s, v30.4s
    add x6, x6, x8, asr #28
    ext v25.16b, v9.16b, v1.16b, #12
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v18.4s, v18.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v2.4s, v18.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v10.16b, v2.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    add v10.4s, v18.4s, v25.4s
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    mls v10.4s, v2.4s, v31.4s
    ldp x6, x12, [x1, #336]
    str q10, [x20, #336]
    ldr x5, [x2, #424]
    sub x5, x5, x6
    ldr q19, [x20, #480]
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #480]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v19.4s, v19.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x8, asr #28
    ext v25.16b, v11.16b, v3.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    add v11.4s, v19.4s, v25.4s
    str x4, [x0, #376]
    mls v11.4s, v3.4s, v31.4s
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    str q11, [x20, #480]
    ldr x5, [x2, #432]
    sub x5, x5, x6
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v11.4s, v10.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v23.4s, v10.4s, v8.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v24.4s, v11.4s, v9.4s
    add x6, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    str q21, [x20, #1200]
    ldp x6, x12, [x1, #368]
    str q22, [x20, #1344]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    str q23, [x20, #1488]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x20, #1632]
    add x9, x5, x6, asr #29
    str q25, [x20, #1776]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q16, [x19, #624]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    mls v16.4s, v4.4s, v31.4s
    add x8, x5, x6, asr #29
    str q16, [x20, #624]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v8.2d, v16.2d
    add x6, x6, x9, asr #28
    trn2 v22.2d, v8.2d, v16.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    addp v8.4s, v8.4s, v16.4s
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    sub v12.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #456]
    sub x5, x5, x6
    stp q8, q12, [x25, #-928]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x19, #768]
    add x9, x5, x6, asr #29
    ldr q24, [x20, #768]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x8, asr #28
    srshl v5.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    ext v25.16b, v13.16b, v5.16b, #12
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    add v17.4s, v17.4s, v25.4s
    ldp x6, x11, [x1, #416]
    mls v17.4s, v5.4s, v31.4s
    ldr x5, [x2, #464]
    sub x5, x5, x6
    str q17, [x20, #768]
    add x6, x6, x12, lsl #1
    trn1 v21.2d, v9.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn2 v22.2d, v9.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x9, asr #28
    sub v13.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    stp q9, q13, [x25, #-640]
    ldp x6, x12, [x1, #432]
    ldr q18, [x19, #912]
    ldr x5, [x2, #472]
    sub x5, x5, x6
    ldr q24, [x20, #912]
    add x6, x6, x11, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v6.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v14.16b, v6.16b, #12
    add x6, x6, x8, asr #28
    add v18.4s, v18.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    mls v18.4s, v6.4s, v31.4s
    str x4, [x0, #416]
    str q18, [x20, #912]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    trn1 v21.2d, v10.2d, v18.2d
    ldr x5, [x2, #480]
    sub x5, x5, x6
    trn2 v22.2d, v10.2d, v18.2d
    add x6, x6, x12, lsl #1
    addp v10.4s, v10.4s, v18.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v14.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    stp q10, q14, [x25, #-352]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    ldr q19, [x19, #1056]
    str x4, [x0, #424]
    ldr q24, [x20, #1056]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #488]
    sub x5, x5, x6
    srshl v7.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v15.16b, v7.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v19.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v19.4s, v7.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x20, #1056]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    trn1 v21.2d, v11.2d, v19.2d
    str x4, [x0, #432]
    trn2 v22.2d, v11.2d, v19.2d
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    addp v11.4s, v11.4s, v19.4s
    ldr x5, [x2, #496]
    sub x5, x5, x6
    sub v15.4s, v22.4s, v21.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q11, q15, [x25, #-64]
    and x6, x6, #0x1fffffff
    sub v21.4s, v17.4s, v16.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v22.4s, v19.4s, v18.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v23.4s, v18.4s, v16.4s
    str x4, [x0, #440]
    sub v24.4s, v19.4s, v17.4s
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #504]
    str q21, [x20, #1920]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q22, [x20, #2064]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q23, [x20, #2208]
    and x6, x6, #0x1fffffff
    str q24, [x20, #2352]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q25, [x20, #2496]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    sub v21.4s, v9.4s, v8.4s
    str x4, [x0, #448]
    sub v22.4s, v13.4s, v12.4s
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    stp q21, q22, [x25, #224]
    ldr x5, [x2, #512]
    sub x5, x5, x6
    sub v21.4s, v11.4s, v10.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v15.4s, v14.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q21, q22, [x25, #512]
    add x6, x6, x9, asr #28
    sub v21.4s, v10.4s, v8.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    sub v22.4s, v14.4s, v12.4s
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #520]
    sub x5, x5, x6
    stp q21, q22, [x25, #800]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v11.4s, v9.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v15.4s, v13.4s
    bfi x6, x9, #29, #28
    str q21, [x25, #1088]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x25, #1104]
    orr x4, x4, x10, lsl #57
    ldr q16, [x20, #64]
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldr q24, [x19, #64]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #528]
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x6
    srshl v8.4s, v16.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v0.16b, v8.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v0.4s, v16.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q0, [x20, #64]
    orr x4, x4, x10, lsl #50
    ldr q17, [x20, #208]
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldr q24, [x19, #208]
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #536]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    srshl v9.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v1.16b, v9.16b, #12
    add x9, x5, x6, asr #29
    add v1.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    add x8, x5, x6, asr #29
    add v2.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v2.4s, v10.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q2, [x20, #352]
    orr x4, x4, x10, lsl #36
    ldr q19, [x20, #496]
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldr q24, [x19, #496]
    ldp x6, x12, [x1, #80]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #552]
    sub x5, x5, x6
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v3.16b, v11.16b, #12
    add x9, x5, x6, asr #29
    add v3.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q3, [x20, #496]
    orr x4, x4, x10, lsl #29
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    sub v22.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #96]
    sub v23.4s, v2.4s, v0.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v25.4s, v22.4s, v21.4s
    add x8, x5, x6, asr #29
    str q21, [x20, #1216]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q22, [x20, #1360]
    add x6, x6, x9, asr #28
    str q23, [x20, #1504]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str q24, [x20, #1648]
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    str q25, [x20, #1792]
    ldp x6, x12, [x1, #112]
    ldr q16, [x19, #640]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    ldr q24, [x20, #640]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v16.4s, v16.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v12.4s, v16.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v4.16b, v12.16b, #12
    add x6, x6, x8, asr #28
    add v16.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    mls v16.4s, v12.4s, v31.4s
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    str q16, [x20, #640]
    ldp x6, x11, [x1, #128]
    trn1 v21.2d, v0.2d, v16.2d
    ldr x5, [x2, #576]
    sub x5, x5, x6
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x12, lsl #1
    addp v0.4s, v0.4s, v16.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v4.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    stp q0, q4, [x25, #-896]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    ldr q17, [x19, #784]
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldr q24, [x20, #784]
    ldp x6, x12, [x1, #144]
    sub v17.4s, v17.4s, v24.4s
    ldr x5, [x2, #584]
    sub x5, x5, x6
    srshl v13.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v17.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x8, asr #28
    str q17, [x20, #784]
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    trn1 v21.2d, v1.2d, v17.2d
    ldp x6, x11, [x1, #160]
    trn2 v22.2d, v1.2d, v17.2d
    ldr x5, [x2, #592]
    sub x5, x5, x6
    addp v1.4s, v1.4s, v17.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v5.4s, v22.4s, v21.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q1, q5, [x25, #-608]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldr q18, [x19, #928]
    orr x4, x4, x10, lsl #58
    ldr q24, [x20, #928]
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    sub v18.4s, v18.4s, v24.4s
    ldp x6, x12, [x1, #176]
    srshl v14.4s, v18.4s, v30.4s
    ldr x5, [x2, #600]
    sub x5, x5, x6
    ext v25.16b, v6.16b, v14.16b, #12
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add v18.4s, v18.4s, v25.4s
    add x9, x5, x6, asr #29
    mls v18.4s, v14.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q18, [x20, #928]
    add x6, x6, x8, asr #28
    trn1 v21.2d, v2.2d, v18.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    trn2 v22.2d, v2.2d, v18.2d
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x1, #192]
    sub v6.4s, v22.4s, v21.4s
    ldr x5, [x2, #608]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    stp q2, q6, [x25, #-320]
    add x8, x5, x6, asr #29
    ldr q19, [x19, #1072]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x20, #1072]
    add x6, x6, x9, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    srshl v15.4s, v19.4s, v30.4s
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ext v25.16b, v7.16b, v15.16b, #12
    ldp x6, x12, [x1, #208]
    add v19.4s, v19.4s, v25.4s
    ldr x5, [x2, #616]
    sub x5, x5, x6
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q19, [x20, #1072]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v21.2d, v3.2d, v19.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn2 v22.2d, v3.2d, v19.2d
    add x6, x6, x8, asr #28
    addp v3.4s, v3.4s, v19.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v7.4s, v22.4s, v21.4s
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    stp q3, q7, [x25, #-32]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v23.4s, v18.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q21, [x20, #1936]
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    str q22, [x20, #2080]
    ldp x6, x12, [x1, #240]
    str q23, [x20, #2224]
    ldr x5, [x2, #632]
    sub x5, x5, x6
    str q24, [x20, #2368]
    add x6, x6, x11, lsl #1
    str q25, [x20, #2512]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v22.4s, v5.4s, v4.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    stp q21, q22, [x25, #256]
    str x4, [x0, #560]
    sub v21.4s, v3.4s, v2.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    sub v22.4s, v7.4s, v6.4s
    ldr x5, [x2, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp q21, q22, [x25, #544]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v21.4s, v2.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v22.4s, v6.4s, v4.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    stp q21, q22, [x25, #832]
    str x4, [x0, #568]
    sub v21.4s, v3.4s, v1.4s
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    sub v22.4s, v7.4s, v5.4s
    ldr x5, [x2, #648]
    sub x5, x5, x6
    str q21, [x25, #1120]
    add x6, x6, x11, lsl #1
    str q22, [x25, #1136]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q16, [x20, #80]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #80]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    srshl v0.4s, v16.4s, v30.4s
    str x4, [x0, #576]
    ext v25.16b, v8.16b, v0.16b, #12
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    add v8.4s, v16.4s, v25.4s
    ldr x5, [x2, #656]
    sub x5, x5, x6
    mls v8.4s, v0.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q8, [x20, #80]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q17, [x20, #224]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #224]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    srshl v1.4s, v17.4s, v30.4s
    ldp x6, x12, [x1, #304]
    ext v25.16b, v9.16b, v1.16b, #12
    ldr x5, [x2, #664]
    sub x5, x5, x6
    add v9.4s, v17.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v9.4s, v1.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q9, [x20, #224]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q18, [x20, #368]
    add x6, x6, x8, asr #28
    ldr q24, [x19, #368]
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q10, [x20, #368]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q19, [x20, #512]
    add x6, x6, x9, asr #28
    ldr q24, [x19, #512]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #592]
    srshl v3.4s, v19.4s, v30.4s
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ext v25.16b, v11.16b, v3.16b, #12
    ldr x5, [x2, #680]
    sub x5, x5, x6
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v11.4s, v3.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q11, [x20, #512]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x8, asr #28
    sub v22.4s, v11.4s, v10.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    sub v23.4s, v10.4s, v8.4s
    str x4, [x0, #600]
    sub v24.4s, v11.4s, v9.4s
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #688]
    sub x5, x5, x6
    str q21, [x20, #1232]
    add x6, x6, x12, lsl #1
    str q22, [x20, #1376]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x20, #1520]
    and x6, x6, #0x1fffffff
    str q24, [x20, #1664]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q25, [x20, #1808]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    ldr q16, [x19, #656]
    str x4, [x0, #608]
    ldr q24, [x20, #656]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub v16.4s, v16.4s, v24.4s
    ldr x5, [x2, #696]
    sub x5, x5, x6
    srshl v4.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v12.16b, v4.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v16.4s, v16.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v16.4s, v4.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x20, #656]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    trn1 v21.2d, v8.2d, v16.2d
    str x4, [x0, #616]
    trn2 v22.2d, v8.2d, v16.2d
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    addp v8.4s, v8.4s, v16.4s
    ldr x5, [x2, #704]
    sub v12.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q8, q12, [x25, #-864]
    and x6, x6, #0x1fffffff
    ldr q17, [x19, #800]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldr q24, [x20, #800]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    sub v17.4s, v17.4s, v24.4s
    str x4, [x0, #624]
    srshl v5.4s, v17.4s, v30.4s
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ext v25.16b, v13.16b, v5.16b, #12
    ldr x5, [x2, #712]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v17.4s, v5.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q17, [x20, #800]
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v9.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn2 v22.2d, v9.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v9.4s, v9.4s, v17.4s
    str x4, [x0, #632]
    sub v13.4s, v22.4s, v21.4s
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    stp q9, q13, [x25, #-576]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q18, [x19, #944]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x20, #944]
    and x6, x6, #0x1fffffff
    sub v18.4s, v18.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v6.4s, v18.4s, v30.4s
    add x10, x6, x10, asr #57
    ext v25.16b, v14.16b, v6.16b, #12
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    add v18.4s, v18.4s, v25.4s
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    mls v18.4s, v6.4s, v31.4s
    ldr x5, [x2, #728]
    str q18, [x20, #944]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn1 v21.2d, v10.2d, v18.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn2 v22.2d, v10.2d, v18.2d
    and x6, x6, #0x1fffffff
    addp v10.4s, v10.4s, v18.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v14.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    stp q10, q14, [x25, #-288]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    ldr q19, [x19, #1088]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #1088]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v19.4s, v19.4s, v24.4s
    and x6, x6, #0x1fffffff
    srshl v7.4s, v19.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #648]
    mls v19.4s, v7.4s, v31.4s
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    str q19, [x20, #1088]
    ldr x5, [x2, #744]
    sub x5, x5, x6
    trn1 v21.2d, v11.2d, v19.2d
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v11.2d, v19.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v11.4s, v11.4s, v19.4s
    and x6, x6, #0x1fffffff
    sub v15.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    stp q11, q15, [x25, #0]
    str x4, [x0, #656]
    sub v21.4s, v17.4s, v16.4s
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    sub v22.4s, v19.4s, v18.4s
    ldr x5, [x2, #752]
    sub v23.4s, v18.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v24.4s, v19.4s, v17.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    str q21, [x20, #1952]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q22, [x20, #2096]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q23, [x20, #2240]
    str x4, [x0, #664]
    str q24, [x20, #2384]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    str q25, [x20, #2528]
    ldr x5, [x2, #760]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q21, q22, [x25, #288]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v21.4s, v11.4s, v10.4s
    add x10, x6, x10, asr #57
    sub v22.4s, v15.4s, v14.4s
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    stp q21, q22, [x25, #576]
    ldp x6, x11, [x1, #0]
    sub v21.4s, v10.4s, v8.4s
    ldr x5, [x2, #768]
    sub x5, x5, x6
    sub v22.4s, v14.4s, v12.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q21, q22, [x25, #864]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v21.4s, v11.4s, v9.4s
    add x6, x6, x9, asr #28
    sub v22.4s, v15.4s, v13.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str q21, [x25, #1152]
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    str q22, [x25, #1168]
    ldp x6, x12, [x1, #16]
    ldr q16, [x20, #96]
    ldr x5, [x2, #776]
    sub x5, x5, x6
    ldr q24, [x19, #96]
    add x6, x6, x11, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v8.4s, v16.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x8, asr #28
    add v0.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    mls v0.4s, v8.4s, v31.4s
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    str q0, [x20, #96]
    ldp x6, x11, [x1, #32]
    ldr q17, [x20, #240]
    ldr x5, [x2, #784]
    sub x5, x5, x6
    ldr q24, [x19, #240]
    add x6, x6, x12, lsl #1
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v9.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v1.16b, v9.16b, #12
    add x6, x6, x9, asr #28
    add v1.4s, v17.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    mls v1.4s, v9.4s, v31.4s
    str x4, [x0, #696]
    str q1, [x20, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr q18, [x20, #384]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    ldr q24, [x19, #384]
    add x6, x6, x11, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v10.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v2.16b, v10.16b, #12
    add x6, x6, x8, asr #28
    add v2.4s, v18.4s, v25.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v11.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v3.16b, v11.16b, #12
    add x6, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x12, [x1, #80]
    str q3, [x20, #528]
    ldr x5, [x2, #808]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    sub v23.4s, v2.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x8, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str q21, [x20, #1248]
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    str q22, [x20, #1392]
    ldp x6, x11, [x1, #96]
    str q23, [x20, #1536]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    str q24, [x20, #1680]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q25, [x20, #1824]
    add x8, x5, x6, asr #29
    ldr q16, [x19, #672]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x20, #672]
    add x6, x6, x9, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    srshl v12.4s, v16.4s, v30.4s
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ext v25.16b, v4.16b, v12.16b, #12
    ldp x6, x12, [x1, #112]
    add v16.4s, v16.4s, v25.4s
    ldr x5, [x2, #824]
    sub x5, x5, x6
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q16, [x20, #672]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v21.2d, v0.2d, v16.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x8, asr #28
    addp v0.4s, v0.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    sub v4.4s, v22.4s, v21.4s
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    stp q0, q4, [x25, #-832]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    ldr q17, [x19, #816]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #816]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v13.4s, v17.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    add v17.4s, v17.4s, v25.4s
    str x4, [x0, #736]
    mls v17.4s, v13.4s, v31.4s
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    str q17, [x20, #816]
    ldr x5, [x2, #840]
    sub x5, x5, x6
    trn1 v21.2d, v1.2d, v17.2d
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v1.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v1.4s, v1.4s, v17.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v5.4s, v22.4s, v21.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    stp q1, q5, [x25, #-544]
    str x4, [x0, #744]
    ldr q18, [x19, #960]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr q24, [x20, #960]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x12, lsl #1
    srshl v14.4s, v18.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v6.16b, v14.16b, #12
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    mls v18.4s, v14.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str q18, [x20, #960]
    str x4, [x0, #752]
    trn1 v21.2d, v2.2d, v18.2d
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    trn2 v22.2d, v2.2d, v18.2d
    ldr x5, [x2, #856]
    sub x5, x5, x6
    addp v2.4s, v2.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub v6.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q2, q6, [x25, #-256]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q19, [x19, #1104]
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v19.4s, v15.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q19, [x20, #1104]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v3.2d, v19.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    trn2 v22.2d, v3.2d, v19.2d
    str x4, [x0, #768]
    addp v3.4s, v3.4s, v19.4s
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub v7.4s, v22.4s, v21.4s
    ldr x5, [x2, #872]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q3, q7, [x25, #32]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    sub v22.4s, v19.4s, v18.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v23.4s, v18.4s, v16.4s
    add x10, x6, x10, asr #57
    sub v24.4s, v19.4s, v17.4s
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #880]
    sub x5, x5, x6
    str q21, [x20, #1968]
    add x6, x6, x12, lsl #1
    str q22, [x20, #2112]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x20, #2256]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q24, [x20, #2400]
    add x6, x6, x9, asr #28
    str q25, [x20, #2544]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #776]
    sub v22.4s, v5.4s, v4.4s
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #888]
    sub x5, x5, x6
    stp q21, q22, [x25, #320]
    add x6, x6, x11, lsl #1
    sub v21.4s, v3.4s, v2.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v22.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    stp q21, q22, [x25, #608]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v21.4s, v2.4s, v0.4s
    str x4, [x0, #784]
    sub v22.4s, v6.4s, v4.4s
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    stp q21, q22, [x25, #896]
    add x6, x6, x12, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v22.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    str q21, [x25, #1184]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q22, [x25, #1200]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    ldr q16, [x20, #112]
    str x4, [x0, #792]
    ldr q24, [x19, #112]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub v16.4s, v16.4s, v24.4s
    ldr x5, [x2, #904]
    sub x5, x5, x6
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v8.16b, v0.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v8.4s, v16.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v8.4s, v0.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q8, [x20, #112]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q17, [x20, #256]
    str x4, [x0, #800]
    ldr q24, [x19, #256]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    sub v17.4s, v17.4s, v24.4s
    ldr x5, [x2, #912]
    srshl v1.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v9.16b, v1.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v9.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v9.4s, v1.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q9, [x20, #256]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    ldr q18, [x20, #400]
    str x4, [x0, #808]
    ldr q24, [x19, #400]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #920]
    srshl v2.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v10.16b, v2.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v10.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v10.4s, v2.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q10, [x20, #400]
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v11.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v11.4s, v3.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q11, [x20, #544]
    add x10, x6, x10, asr #57
    sub v21.4s, v9.4s, v8.4s
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    sub v22.4s, v11.4s, v10.4s
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub v23.4s, v10.4s, v8.4s
    ldr x5, [x2, #936]
    sub v24.4s, v11.4s, v9.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x12
    str q21, [x20, #1264]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q22, [x20, #1408]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q23, [x20, #1552]
    add x10, x6, x10, asr #57
    str q24, [x20, #1696]
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    str q25, [x20, #1840]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr q16, [x19, #688]
    ldr x5, [x2, #944]
    ldr q24, [x20, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x11
    srshl v4.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v12.16b, v4.16b, #12
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add v16.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    mls v16.4s, v4.4s, v31.4s
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    str q16, [x20, #688]
    ldr x5, [x2, #952]
    trn1 v21.2d, v8.2d, v16.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v8.2d, v16.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v8.4s, v8.4s, v16.4s
    and x6, x6, #0x1fffffff
    sub v12.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    stp q8, q12, [x25, #-800]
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v13.16b, v5.16b, #12
    and x6, x6, #0x1fffffff
    add v17.4s, v17.4s, v25.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    add x10, x6, x10, asr #57
    str q17, [x20, #832]
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    trn1 v21.2d, v9.2d, v17.2d
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    trn2 v22.2d, v9.2d, v17.2d
    ldr x5, [x2, #968]
    addp v9.4s, v9.4s, v17.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v13.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q9, q13, [x25, #-512]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q18, [x19, #976]
    add x10, x6, x10, asr #57
    ldr q24, [x20, #976]
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    srshl v6.4s, v18.4s, v30.4s
    ldr x5, [x2, #976]
    ext v25.16b, v14.16b, v6.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v18.4s, v18.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v18.4s, v6.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q18, [x20, #976]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v10.2d, v18.2d
    add x10, x6, x10, asr #57
    trn2 v22.2d, v10.2d, v18.2d
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    addp v10.4s, v10.4s, v18.4s
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub v14.4s, v22.4s, v21.4s
    ldr x5, [x2, #984]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q10, q14, [x25, #-224]
    sub x5, x5, x12
    ldr q19, [x19, #1120]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #1120]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    trn1 v21.2d, v11.2d, v19.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v11.2d, v19.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    add x10, x6, x10, asr #57
    sub v15.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    stp q11, q15, [x25, #64]
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub v21.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x12
    sub v23.4s, v18.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v24.4s, v19.4s, v17.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    str q21, [x20, #1984]
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    str q22, [x20, #2128]
    ubfx x4, x10, #43, #14
    str q23, [x20, #2272]
    add x29, x29, #3680
    ldp x6, x11, [x29, #0]
    ldr x5, [x29, #416]
    str q24, [x20, #2416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q25, [x20, #2560]
    sub x5, x5, x11
    sub v21.4s, v9.4s, v8.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v13.4s, v12.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    stp q21, q22, [x25, #352]
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    sub v21.4s, v11.4s, v10.4s
    ubfx x4, x10, #50, #7
    sub v22.4s, v15.4s, v14.4s
    ldp x6, x12, [x29, #16]
    ldr x5, [x29, #424]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q21, q22, [x25, #640]
    sub x5, x5, x12
    sub v21.4s, v10.4s, v8.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v14.4s, v12.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    stp q21, q22, [x25, #928]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    sub v21.4s, v11.4s, v9.4s
    mov x4, #0
    sub v22.4s, v15.4s, v13.4s
    add x1, x1, #512
    ldp x6, x11, [x29, #32]
    str q21, [x25, #1216]
    ldr x5, [x29, #432]
    str q22, [x25, #1232]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #128]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x19, #128]
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ext v25.16b, v0.16b, v8.16b, #12
    ldp x6, x12, [x29, #48]
    add v0.4s, v16.4s, v25.4s
    ldr x5, [x29, #440]
    sub x5, x5, x6
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q0, [x20, #128]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x20, #272]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x19, #272]
    add x6, x6, x8, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    srshl v9.4s, v17.4s, v30.4s
    str x4, [x0, #912]
    ext v25.16b, v1.16b, v9.16b, #12
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x29, #64]
    add v1.4s, v17.4s, v25.4s
    ldr x5, [x29, #448]
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q1, [x20, #272]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q18, [x20, #416]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x19, #416]
    add x6, x6, x9, asr #28
    sub v18.4s, v18.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    srshl v10.4s, v18.4s, v30.4s
    str x4, [x0, #920]
    ext v25.16b, v2.16b, v10.16b, #12
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x29, #80]
    add v2.4s, v18.4s, v25.4s
    ldr x5, [x29, #456]
    sub x5, x5, x6
    mls v2.4s, v10.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q2, [x20, #416]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q19, [x20, #560]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #560]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v21.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    sub v22.4s, v3.4s, v2.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    sub v24.4s, v3.4s, v1.4s
    str x4, [x0, #936]
    sub v25.4s, v22.4s, v21.4s
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x29, #112]
    str q21, [x20, #1280]
    ldr x5, [x29, #472]
    sub x5, x5, x6
    str q22, [x20, #1424]
    add x6, x6, x11, lsl #1
    str q23, [x20, #1568]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q24, [x20, #1712]
    and x6, x6, #0x1fffffff
    str q25, [x20, #1856]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q16, [x19, #704]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldr q24, [x20, #704]
    str x4, [x0, #944]
    sub v16.4s, v16.4s, v24.4s
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x29, #128]
    srshl v12.4s, v16.4s, v30.4s
    ldr x5, [x29, #480]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v16.4s, v12.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q16, [x20, #704]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v0.2d, v16.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    trn2 v22.2d, v0.2d, v16.2d
    str x4, [x0, #952]
    addp v0.4s, v0.4s, v16.4s
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x29, #144]
    sub v4.4s, v22.4s, v21.4s
    ldr x5, [x29, #488]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q0, q4, [x25, #-768]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x19, #848]
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #848]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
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
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v21.2d, v1.2d, v17.2d
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v1.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    add x10, x6, x10, asr #57
    sub v5.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x29, #176]
    stp q1, q5, [x25, #-480]
    ldr x5, [x29, #504]
    ldr q18, [x19, #992]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #992]
    sub x5, x5, x12
    sub v18.4s, v18.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v14.4s, v18.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ext v25.16b, v6.16b, v14.16b, #12
    add x10, x6, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    bfi x4, x10, #1, #57
    ldp x6, x11, [x29, #192]
    mls v18.4s, v14.4s, v31.4s
    ldr x5, [x29, #512]
    sub x5, x5, x6
    str q18, [x20, #992]
    add x6, x6, x12, lsl #1
    trn1 v21.2d, v2.2d, v18.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn2 v22.2d, v2.2d, v18.2d
    and x6, x6, #0x1fffffff
    addp v2.4s, v2.4s, v18.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v6.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #976]
    stp q2, q6, [x25, #-192]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x29, #208]
    ldr q19, [x19, #1136]
    ldr x5, [x29, #520]
    ldr q24, [x20, #1136]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v15.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    ext v25.16b, v7.16b, v15.16b, #12
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add v19.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    mls v19.4s, v15.4s, v31.4s
    str x4, [x0, #984]
    str q19, [x20, #1136]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x29, #224]
    trn1 v21.2d, v3.2d, v19.2d
    ldr x5, [x29, #528]
    trn2 v22.2d, v3.2d, v19.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v7.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    stp q3, q7, [x25, #96]
    add x10, x6, x10, asr #57
    sub v21.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    sub v22.4s, v19.4s, v18.4s
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x29, #240]
    sub v23.4s, v18.4s, v16.4s
    ldr x5, [x29, #536]
    sub v24.4s, v19.4s, v17.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q21, [x20, #2000]
    and x6, x6, #0x1fffffff
    str q22, [x20, #2144]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q23, [x20, #2288]
    add x10, x6, x10, asr #57
    str q24, [x20, #2432]
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    str q25, [x20, #2576]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x29, #256]
    sub v21.4s, v1.4s, v0.4s
    ldr x5, [x29, #544]
    sub v22.4s, v5.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    stp q21, q22, [x25, #384]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v3.4s, v2.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v22.4s, v7.4s, v6.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    stp q21, q22, [x25, #672]
    ubfx x4, x10, #34, #23
    mov x6, xzr
    mov x12, xzr
    sub v21.4s, v2.4s, v0.4s
    ldr x5, [x29, #552]
    sub v22.4s, v6.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q21, q22, [x25, #960]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v22.4s, v7.4s, v5.4s
    add x10, x6, x10, asr #57
    str q21, [x25, #1248]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    str q22, [x25, #1264]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
