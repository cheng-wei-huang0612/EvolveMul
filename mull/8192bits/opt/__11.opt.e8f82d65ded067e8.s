// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/8192/trial-0049/__11.sym.s; SHA-256: 079ab3a103f40b1b65f51527609cb687060273f16131a33d50cdb592e4c02d8f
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
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 80.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_wide8192_difference_0", "hint_wide8192_difference_16"]}, "mode": "window", "outputs": ["hint_wide8192_difference_0", "hint_wide8192_difference_16", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 4, "region_live_gprs": ["x3", "x4", "x5", "x6", "x7", "x8"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 80.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 80.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 80.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 80.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"]], "reserved_regs": ["flags", "hint_wide8192_difference_0", "hint_wide8192_difference_16", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__11", "note": "Widen the last coefficient pair to consume signed subtraction residues directly.", "parent": "mull_8192bits__10", "tags": "karatsuba, fixed-width, signed-child"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 10.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__11
// @tags: karatsuba, fixed-width, signed-child
// @parent: mull_8192bits__10
// @note: Widen the last coefficient pair to consume signed subtraction residues directly.
// @wide-recipe: wide-karatsuba paired-signed-child __12.opt.ab1afad65c82032a.s ab1afad65c82032abca8e4c416ef8d4f5d3e54fd16bc449e62ba907ba673ef59
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// Child archive: mull/4096bits/opt/__12.opt.ab1afad65c82032a.s; SHA-256: ab1afad65c82032abca8e4c416ef8d4f5d3e54fd16bc449e62ba907ba673ef59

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
    // x0 = contiguous difference buffers, x1/x2 = input pair, x3 = half bytes.
    mov x4, #1
    mov x5, #1
    add x6, x1, x3
    add x7, x2, x3
    add x8, x0, x3
.Lwide_dual_difference:
        slothy_zone0_begin:
                                       // Instructions:    24
                                       // Expected cycles: 6
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x14, x16, [x6, #0]         // *.............................
        ldp x17, x15, [x1, #0]         // *.............................
        ldp x11, x9, [x1, #16]         // *.............................
        ldp x12, x13, [x6, #16]        // *.............................
        cmp x4, #1                     // .*............................
        sbcs x10, x14, x17             // .*............................
        sbcs x17, x16, x15             // .*............................
        sbcs x12, x12, x11             // .*............................
        stp x10, x17, [x0, #0]         // ..*...........................
        ldp x10, x17, [x7, #0]         // ..*...........................
        sbcs x11, x13, x9              // ..*...........................
        ldp x15, x9, [x2, #16]         // ..*...........................
        stp x12, x11, [x0, #16]        // ...*..........................
        cset x4, cs                    // ...*..........................
        ldp x16, x13, [x2, #0]         // ...*..........................
        cmp x5, #1                     // ...*..........................
        ldp x12, x11, [x7, #16]        // ....*.........................
        sbcs x10, x16, x10             // ....*.........................
        sbcs x17, x13, x17             // ....*.........................
        sbcs x12, x15, x12             // ....*.........................
        sbcs x11, x9, x11              // .....*........................
        cset x5, cs                    // .....*........................
        stp x10, x17, [x8, #0]         // .....*........................
        stp x12, x11, [x8, #16]        // .....*........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x14, x16, [x6, #0]       // *..............................
        // ldp x12, x13, [x6, #16]      // *..............................
        // ldp x17, x15, [x1, #0]       // *..............................
        // ldp x11, x9, [x1, #16]       // *..............................
        // cmp x4, #1                   // .*.............................
        // sbcs x10, x14, x17           // .*.............................
        // sbcs x17, x16, x15           // .*.............................
        // sbcs x12, x12, x11           // .*.............................
        // sbcs x11, x13, x9            // ..*............................
        // cset x4, cs                  // ...*...........................
        // stp x10, x17, [x0, #0]       // ..*............................
        // stp x12, x11, [x0, #16]      // ...*...........................
        // ldp x16, x13, [x2, #0]       // ...*...........................
        // ldp x15, x9, [x2, #16]       // ..*............................
        // ldp x10, x17, [x7, #0]       // ..*............................
        // ldp x12, x11, [x7, #16]      // ....*..........................
        // cmp x5, #1                   // ...*...........................
        // sbcs x10, x16, x10           // ....*..........................
        // sbcs x17, x13, x17           // ....*..........................
        // sbcs x12, x15, x12           // ....*..........................
        // sbcs x11, x9, x11            // .....*.........................
        // cset x5, cs                  // .....*.........................
        // stp x10, x17, [x8, #0]       // .....*.........................
        // stp x12, x11, [x8, #16]      // .....*.........................

        slothy_zone0_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_dual_difference
    // Return the two negative sign bits packed as A | (B << 1).
    eor x0, x4, #1
    eor x5, x5, #1
    orr x0, x0, x5, lsl #1
    ret

.Lwide_recombine:
    // x0 P0, x1 Q0, x2 difference, x3 current output, x8 half bytes.
    // Keep the diagonal, signed product, and output carries separate.
    mov x5, #0
    and x6, x4, #1
    mov x7, #0
.Lwide_fused_low:
    // Preserve original P1 in the consumed low difference slots.
        slothy_zone2_begin:
                                       // Instructions:    34
                                       // Expected cycles: 8
                                       // Expected IPC:    4.25
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x17, x15, [x1, #0]         // *.............................
        cmp x5, #1                     // *.............................
        ldp x14, x16, [x0, #0]         // *.............................
        ldp x11, x9, [x1, #16]         // *.............................
        ldp x10, x13, [x0, #16]        // .*............................
        adcs x17, x14, x17             // .*............................
        adcs x16, x16, x15             // .*............................
        ldp x14, x15, [x2, #0]         // .*............................ // @slothy:reads=["wide8192_difference_0"]
        adcs x12, x10, x11             // ..*...........................
        adcs x10, x13, x9              // ..*...........................
        cset x5, cs                    // ..*...........................
        ldp x11, x13, [x2, #16]        // ..*........................... // @slothy:reads=["wide8192_difference_16"]
        eor x9, x14, x4                // ...*..........................
        eor x14, x15, x4               // ...*..........................
        cmp x6, #1                     // ...*..........................
        adcs x9, x17, x9               // ...*..........................
        eor x15, x11, x4               // ....*.........................
        eor x11, x13, x4               // ....*.........................
        adcs x13, x16, x14             // ....*.........................
        adcs x14, x12, x15             // ....*.........................
        adcs x15, x10, x11             // .....*........................
        ldp x16, x17, [x3, #0]         // .....*........................
        cset x6, cs                    // .....*........................
        ldp x10, x11, [x3, #16]        // .....*........................
        cmp x7, #1                     // ......*.......................
        stp x16, x17, [x2, #0]         // ......*....................... // @slothy:writes=["wide8192_difference_0"]
        adcs x12, x9, x16              // ......*.......................
        adcs x17, x13, x17             // ......*.......................
        stp x10, x11, [x2, #16]        // .......*...................... // @slothy:writes=["wide8192_difference_16"]
        adcs x13, x14, x10             // .......*......................
        adcs x9, x15, x11              // .......*......................
        cset x7, cs                    // .......*......................
        stp x12, x17, [x3, #0]         // ........*.....................
        stp x13, x9, [x3, #16]         // ........*.....................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x14, x16, [x0, #0]       // *..............................
        // ldp x10, x13, [x0, #16]      // .*.............................
        // ldp x17, x15, [x1, #0]       // *..............................
        // ldp x11, x9, [x1, #16]       // *..............................
        // cmp x5, #1                   // *..............................
        // adcs x17, x14, x17           // .*.............................
        // adcs x16, x16, x15           // .*.............................
        // adcs x12, x10, x11           // ..*............................
        // adcs x10, x13, x9            // ..*............................
        // cset x5, cs                  // ..*............................
        // ldp x14, x15, [x2, #0]       // .*.............................
        // ldp x11, x13, [x2, #16]      // ..*............................
        // eor x9, x14, x4              // ...*...........................
        // eor x14, x15, x4             // ...*...........................
        // eor x15, x11, x4             // ....*..........................
        // eor x11, x13, x4             // ....*..........................
        // cmp x6, #1                   // ...*...........................
        // adcs x9, x17, x9             // ...*...........................
        // adcs x13, x16, x14           // ....*..........................
        // adcs x14, x12, x15           // ....*..........................
        // adcs x15, x10, x11           // .....*.........................
        // cset x6, cs                  // .....*.........................
        // ldp x16, x17, [x3, #0]       // .....*.........................
        // ldp x10, x11, [x3, #16]      // .....*.........................
        // stp x16, x17, [x2, #0]       // ......*........................
        // stp x10, x11, [x2, #16]      // .......*.......................
        // cmp x7, #1                   // ......*........................
        // adcs x12, x9, x16            // ......*........................
        // adcs x17, x13, x17           // ......*........................
        // adcs x13, x14, x10           // .......*.......................
        // adcs x9, x15, x11            // .......*.......................
        // cset x7, cs                  // .......*.......................
        // stp x12, x17, [x3, #0]       // ........*......................
        // stp x13, x9, [x3, #16]       // ........*......................

        slothy_zone2_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_low
    // x3 and x0 now differ by one half. x2 points one half beyond the saved P1.
    sub x8, x3, x0
    sub x0, x2, x8
.Lwide_fused_high:
        slothy_zone3_begin:
                                       // Instructions:    32
                                       // Expected cycles: 8
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x14, x16, [x0, #0]         // *.............................
        cmp x5, #1                     // *.............................
        ldp x11, x15, [x1, #0]         // *.............................
        ldp x17, x9, [x1, #16]         // *.............................
        ldp x12, x13, [x0, #16]        // .*............................
        adcs x11, x14, x11             // .*............................
        adcs x16, x16, x15             // .*............................
        adcs x15, x12, x17             // .*............................
        adcs x9, x13, x9               // ..*...........................
        ldp x12, x13, [x2, #0]         // ..*...........................
        cset x5, cs                    // ..*...........................
        ldp x14, x10, [x2, #16]        // ..*...........................
        eor x17, x12, x4               // ...*..........................
        eor x13, x13, x4               // ...*..........................
        cmp x6, #1                     // ...*..........................
        adcs x11, x11, x17             // ...*..........................
        adcs x17, x16, x13             // ....*.........................
        eor x12, x14, x4               // ....*.........................
        adcs x14, x15, x12             // ....*.........................
        eor x10, x10, x4               // ....*.........................
        ldp x16, x12, [x3, #16]        // .....*........................
        adcs x10, x9, x10              // .....*........................
        ldp x15, x9, [x3, #0]          // .....*........................
        cset x6, cs                    // .....*........................
        cmp x7, #1                     // ......*.......................
        adcs x13, x11, x15             // ......*.......................
        adcs x9, x17, x9               // ......*.......................
        adcs x15, x14, x16             // ......*.......................
        adcs x12, x10, x12             // .......*......................
        cset x7, cs                    // .......*......................
        stp x13, x9, [x3, #0]          // .......*......................
        stp x15, x12, [x3, #16]        // .......*......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x14, x16, [x0, #0]       // *..............................
        // ldp x12, x13, [x0, #16]      // .*.............................
        // ldp x11, x15, [x1, #0]       // *..............................
        // ldp x17, x9, [x1, #16]       // *..............................
        // cmp x5, #1                   // *..............................
        // adcs x11, x14, x11           // .*.............................
        // adcs x16, x16, x15           // .*.............................
        // adcs x15, x12, x17           // .*.............................
        // adcs x9, x13, x9             // ..*............................
        // cset x5, cs                  // ..*............................
        // ldp x12, x13, [x2, #0]       // ..*............................
        // ldp x14, x10, [x2, #16]      // ..*............................
        // eor x17, x12, x4             // ...*...........................
        // eor x13, x13, x4             // ...*...........................
        // eor x12, x14, x4             // ....*..........................
        // eor x10, x10, x4             // ....*..........................
        // cmp x6, #1                   // ...*...........................
        // adcs x11, x11, x17           // ...*...........................
        // adcs x17, x16, x13           // ....*..........................
        // adcs x14, x15, x12           // ....*..........................
        // adcs x10, x9, x10            // .....*.........................
        // cset x6, cs                  // .....*.........................
        // ldp x15, x9, [x3, #0]        // .....*.........................
        // ldp x16, x12, [x3, #16]      // .....*.........................
        // cmp x7, #1                   // ......*........................
        // adcs x13, x11, x15           // ......*........................
        // adcs x9, x17, x9             // ......*........................
        // adcs x15, x14, x16           // ......*........................
        // adcs x12, x10, x12           // .......*.......................
        // cset x7, cs                  // .......*.......................
        // stp x13, x9, [x3, #0]        // .......*.......................
        // stp x15, x12, [x3, #16]      // .......*.......................

        slothy_zone3_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_high
    // Add both high carry contributions to Q1.
    add x7, x7, x5
    add x7, x7, x6
    add x7, x7, x4
    sub x7, x7, x23
    sub x8, x1, x3
.Lwide_fused_tail:
        slothy_zone4_begin:
                                       // Instructions:    9
                                       // Expected cycles: 2
                                       // Expected IPC:    4.50
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x14, x16, [x3, #0]         // *.............................
        ldp x17, x13, [x3, #16]        // *.............................
        adds x9, x14, x7               // *.............................
        adcs x10, x16, xzr             // *.............................
        adcs x17, x17, xzr             // .*............................
        adcs x15, x13, xzr             // .*............................
        stp x9, x10, [x3, #0]          // .*............................
        cset x7, cs                    // .*............................
        stp x17, x15, [x3, #16]        // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x14, x16, [x3, #0]       // *..............................
        // ldp x17, x13, [x3, #16]      // *..............................
        // adds x9, x14, x7             // *..............................
        // adcs x10, x16, xzr           // *..............................
        // adcs x17, x17, xzr           // .*.............................
        // adcs x15, x13, xzr           // .*.............................
        // cset x7, cs                  // .*.............................
        // stp x9, x10, [x3, #0]        // .*.............................
        // stp x17, x15, [x3, #16]      // ..*............................

        slothy_zone4_end:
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
    sub sp, sp, #2, lsl #12
    sub sp, sp, #2048
    mov x22, sp
    add x23, x22, #2, lsl #12
    add x23, x23, #1888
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
    bl .Lwk_rawleaf
    add x1, x22, #144
    add x2, x22, #720
    add x0, x22, #3168
    bl .Lwk_rawleaf
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #3744
    bl .Lwk_rawleaf
    add x1, x22, #288
    add x2, x22, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #224
    bl .Lwk_rawleaf
    add x1, x22, #432
    add x2, x22, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #800
    bl .Lwk_rawleaf
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #1376
    bl .Lwk_rawleaf
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #1952
    bl .Lwk_rawleaf
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #1, lsl #12
    add x0, x0, #2528
    bl .Lwk_rawleaf
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #1, lsl #12
    add x0, x0, #3104
    bl .Lwk_rawleaf
    add x0, x22, #1, lsl #12
    add x0, x0, #3680
    add x1, x22, #2592
    bl .Lwk_recombine
    mov x0, x19
    add x1, x22, #1, lsl #12
    add x1, x1, #3680
    bl .Lwk_carry
    b .Lwk_return
.size .Lwide_leaf4096, .-.Lwide_leaf4096

.Lwk_pack:
    adr x17, .Lwk_round_shifts
    ldr q31, [x17]
    mov x8, x2
    ldr x2, [x1]
    lsl x2, x2, #1
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #0]
    ldr x3, [x1, #8]
    extr x2, x3, x2, #56
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #0]
    ldr x2, [x1, #128]
    lsr x2, x2, #1
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #128]
    ldr x3, [x1, #136]
    extr x2, x3, x2, #58
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #144]
    ldr x2, [x1, #256]
    lsr x2, x2, #3
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #256]
    ldr x3, [x1, #264]
    extr x2, x3, x2, #60
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #288]
    ldr x2, [x1, #384]
    lsr x2, x2, #5
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #384]
    ldr x3, [x1, #392]
    extr x2, x3, x2, #62
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #8]
    ldr x3, [x1, #16]
    extr x2, x3, x2, #49
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #16]
    ldr x3, [x1, #24]
    extr x2, x3, x2, #42
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #16]
    ldr x2, [x1, #136]
    ldr x3, [x1, #144]
    extr x2, x3, x2, #51
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #144]
    ldr x3, [x1, #152]
    extr x2, x3, x2, #44
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #160]
    ldr x2, [x1, #264]
    ldr x3, [x1, #272]
    extr x2, x3, x2, #53
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #272]
    ldr x3, [x1, #280]
    extr x2, x3, x2, #46
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #304]
    ldr x2, [x1, #392]
    ldr x3, [x1, #400]
    extr x2, x3, x2, #55
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #400]
    ldr x3, [x1, #408]
    extr x2, x3, x2, #48
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #24]
    ldr x3, [x1, #32]
    extr x2, x3, x2, #35
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #32]
    ldr x3, [x1, #40]
    extr x2, x3, x2, #28
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #32]
    ldr x2, [x1, #152]
    ldr x3, [x1, #160]
    extr x2, x3, x2, #37
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #160]
    ldr x3, [x1, #168]
    extr x2, x3, x2, #30
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #176]
    ldr x2, [x1, #280]
    ldr x3, [x1, #288]
    extr x2, x3, x2, #39
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #288]
    ldr x3, [x1, #296]
    extr x2, x3, x2, #32
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #320]
    ldr x2, [x1, #408]
    ldr x3, [x1, #416]
    extr x2, x3, x2, #41
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #416]
    ldr x3, [x1, #424]
    extr x2, x3, x2, #34
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #40]
    ldr x3, [x1, #48]
    extr x2, x3, x2, #21
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #48]
    ldr x3, [x1, #56]
    extr x2, x3, x2, #14
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #48]
    ldr x2, [x1, #168]
    ldr x3, [x1, #176]
    extr x2, x3, x2, #23
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #176]
    ldr x3, [x1, #184]
    extr x2, x3, x2, #16
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #192]
    ldr x2, [x1, #296]
    ldr x3, [x1, #304]
    extr x2, x3, x2, #25
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #304]
    ldr x3, [x1, #312]
    extr x2, x3, x2, #18
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #336]
    ldr x2, [x1, #424]
    ldr x3, [x1, #432]
    extr x2, x3, x2, #27
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #432]
    ldr x3, [x1, #440]
    extr x2, x3, x2, #20
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #56]
    ldr x3, [x1, #64]
    extr x2, x3, x2, #7
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #64]
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #64]
    ldr x2, [x1, #184]
    ldr x3, [x1, #192]
    extr x2, x3, x2, #9
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #192]
    lsr x2, x2, #2
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #208]
    ldr x2, [x1, #312]
    ldr x3, [x1, #320]
    extr x2, x3, x2, #11
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #320]
    lsr x2, x2, #4
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #352]
    ldr x2, [x1, #440]
    ldr x3, [x1, #448]
    extr x2, x3, x2, #13
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #448]
    lsr x2, x2, #6
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #64]
    ldr x3, [x1, #72]
    extr x2, x3, x2, #57
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #72]
    ldr x3, [x1, #80]
    extr x2, x3, x2, #50
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #80]
    ldr x2, [x1, #192]
    ldr x3, [x1, #200]
    extr x2, x3, x2, #59
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #200]
    ldr x3, [x1, #208]
    extr x2, x3, x2, #52
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #224]
    ldr x2, [x1, #320]
    ldr x3, [x1, #328]
    extr x2, x3, x2, #61
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #328]
    ldr x3, [x1, #336]
    extr x2, x3, x2, #54
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #368]
    ldr x2, [x1, #448]
    ldr x3, [x1, #456]
    extr x2, x3, x2, #63
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #456]
    ldr x3, [x1, #464]
    extr x2, x3, x2, #56
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #80]
    ldr x3, [x1, #88]
    extr x2, x3, x2, #43
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #88]
    ldr x3, [x1, #96]
    extr x2, x3, x2, #36
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #96]
    ldr x2, [x1, #208]
    ldr x3, [x1, #216]
    extr x2, x3, x2, #45
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #216]
    ldr x3, [x1, #224]
    extr x2, x3, x2, #38
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #240]
    ldr x2, [x1, #336]
    ldr x3, [x1, #344]
    extr x2, x3, x2, #47
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #344]
    ldr x3, [x1, #352]
    extr x2, x3, x2, #40
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #384]
    ldr x2, [x1, #464]
    ldr x3, [x1, #472]
    extr x2, x3, x2, #49
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #472]
    ldr x3, [x1, #480]
    extr x2, x3, x2, #42
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #96]
    ldr x3, [x1, #104]
    extr x2, x3, x2, #29
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #104]
    ldr x3, [x1, #112]
    extr x2, x3, x2, #22
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #112]
    ldr x2, [x1, #224]
    ldr x3, [x1, #232]
    extr x2, x3, x2, #31
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #232]
    ldr x3, [x1, #240]
    extr x2, x3, x2, #24
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #256]
    ldr x2, [x1, #352]
    ldr x3, [x1, #360]
    extr x2, x3, x2, #33
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #360]
    ldr x3, [x1, #368]
    extr x2, x3, x2, #26
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #400]
    ldr x2, [x1, #480]
    ldr x3, [x1, #488]
    extr x2, x3, x2, #35
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #488]
    ldr x3, [x1, #496]
    extr x2, x3, x2, #28
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
    ldr x2, [x1, #112]
    ldr x3, [x1, #120]
    extr x2, x3, x2, #15
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #120]
    ldr x3, [x1, #128]
    extr x2, x3, x2, #8
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #128]
    ldr x2, [x1, #240]
    ldr x3, [x1, #248]
    extr x2, x3, x2, #17
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #248]
    ldr x3, [x1, #256]
    extr x2, x3, x2, #10
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #272]
    ldr x2, [x1, #368]
    ldr x3, [x1, #376]
    extr x2, x3, x2, #19
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #376]
    ldr x3, [x1, #384]
    extr x2, x3, x2, #12
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #416]
    ldr x2, [x1, #496]
    ldr x3, [x1, #504]
    extr x2, x3, x2, #21
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #504]
    extr x2, x12, x2, #14
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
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
.Lwk_recombine:
    add x2, x1, #288
    mov x3, #18
.Lwk_projection_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #576]
    ldr q2, [x1, #1152]
    ldr q3, [x1, #1728]
    ldr q4, [x1, #2304]
    ldr q5, [x1, #2880]
    ldr q6, [x1, #3456]
    ldr q7, [x1, #4032]
    ldr q8, [x1, #4608]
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
    ldr q9, [x2, #0]
    ldr q10, [x2, #576]
    ldr q11, [x2, #1152]
    ldr q12, [x2, #1728]
    ldr q13, [x2, #2304]
    ldr q14, [x2, #2880]
    ldr q15, [x2, #3456]
    ldr q16, [x2, #4032]
    ldr q17, [x2, #4608]
    add v18.2d, v9.2d, v10.2d
    add v20.2d, v12.2d, v13.2d
    add v21.2d, v15.2d, v16.2d
    sub v11.2d, v18.2d, v11.2d
    sub v14.2d, v20.2d, v14.2d
    add v18.2d, v18.2d, v12.2d
    sub v15.2d, v18.2d, v15.2d
    add v20.2d, v20.2d, v10.2d
    sub v16.2d, v20.2d, v16.2d
    add v18.2d, v11.2d, v14.2d
    sub v18.2d, v18.2d, v21.2d
    add v17.2d, v18.2d, v17.2d
    str q0, [x0]
    add v19.2d, v2.2d, v9.2d
    str q19, [x0, #288]
    add v19.2d, v6.2d, v11.2d
    str q19, [x0, #576]
    add v19.2d, v8.2d, v15.2d
    str q19, [x0, #864]
    add v19.2d, v7.2d, v17.2d
    str q19, [x0, #1152]
    add v19.2d, v5.2d, v16.2d
    str q19, [x0, #1440]
    add v19.2d, v4.2d, v14.2d
    str q19, [x0, #1728]
    str q13, [x0, #2016]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwk_projection_loop
    ret
.Lwk_carry:
    mov x4, #0
    mov x9, #0
    mov x10, #0
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ubfx x4, x10, #10, #47
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    ubfx x4, x10, #41, #16
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ubfx x4, x10, #46, #11
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ubfx x4, x10, #53, #4
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ret

.p2align 6
.type .Lwk_rawleaf, %function
.Lwk_rawleaf:
    mov x3, x23
    add x0, x0, #288
    ldr q0, [x2, #0]
    ldr q1, [x2, #16]
    ldr q2, [x2, #32]
    ldr q3, [x2, #48]
    ldr q4, [x2, #64]
    ldr q5, [x2, #80]
    ldr q6, [x2, #96]
    ldr q7, [x2, #112]
    ldr q8, [x2, #128]
    ldr q9, [x1, #0]
    ldr q10, [x1, #16]
    ldr q11, [x1, #32]
    ldr q12, [x1, #48]
    addp v31.4s, v9.4s, v0.4s
    addp v21.4s, v11.4s, v2.4s
    str q31, [x3, #0]
    addp v31.4s, v10.4s, v1.4s
    str q21, [x3, #32]
    ldr q13, [x1, #64]
    addp v27.4s, v12.4s, v3.4s
    str q31, [x3, #16]
    ldr q14, [x1, #80]
    ldr q15, [x1, #96]
    str q27, [x3, #48]
    addp v23.4s, v13.4s, v4.4s
    addp v25.4s, v14.4s, v5.4s
    addp v28.4s, v15.4s, v6.4s
    str q23, [x3, #64]
    ext v19.16B, v10.16B, v10.16B, #8
    ext v18.16B, v9.16B, v9.16B, #8
    ldr q16, [x1, #112]
    ldr q17, [x1, #128]
    str q25, [x3, #80]
    str q28, [x3, #96]
    addp v26.4s, v16.4s, v7.4s
    addp v24.4s, v17.4s, v8.4s
    str q24, [x3, #128]
    str q26, [x3, #112]
    ext v20.16B, v11.16B, v11.16B, #8
    mov x7, #0
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v0.2S
    ldp w5, w12, [x3, #8]
    smull2 v31.2D, v18.4S, v0.4S
    smull x14, w16, w5
    smull x16, w16, w12
    smlal v31.2D, v18.2S, v0.2S
    smaddl x11, w11, w5, x16
    umov x6, v29.d[0]
    add x13, x6, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x14, x6
    sub x14, x12, x7
    umov x6, v31.d[0]
    stp x13, x14, [x0, #-288]
    add x17, x6, x7, lsl       #1
    umov x7, v31.d[1]
    sub x4, x11, x6
    sub x5, x4, x7
    stp x17, x5, [x0, #-272]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v1.2S
    ldp w14, w4, [x3, #24]
    smull2 v31.2D, v18.4S, v1.4S
    smull x13, w16, w14
    smlal2 v29.2D, v9.4S, v0.4S
    smull x5, w16, w4
    ldp w16, w6, [x3, #8]
    smlal v31.2D, v18.2S, v1.2S
    smaddl x12, w11, w6, x13
    smlal v29.2D, v10.2S, v0.2S
    smaddl x13, w11, w14, x5
    smlal2 v31.2D, v19.4S, v0.4S
    ldp w9, w5, [x3, #16]
    smlal v31.2D, v19.2S, v0.2S
    smaddl x14, w9, w16, x12
    smaddl x17, w9, w6, x13
    umov x6, v29.d[0]
    add x8, x6, x7, lsl       #1
    umov x7, v29.d[1]
    smaddl x12, w5, w16, x17
    sub x16, x14, x6
    umov x9, v31.d[0]
    sub x16, x16, x7
    stp x8, x16, [x0, #-256]
    sub x11, x12, x9
    add x10, x9, x7, lsl       #1
    umov x7, v31.d[1]
    sub x16, x11, x7
    stp x10, x16, [x0, #-240]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v2.2S
    ldp w5, w4, [x3, #40]
    smull2 v31.2D, v18.4S, v2.4S
    smull x14, w16, w5
    smlal2 v29.2D, v9.4S, v1.4S
    smlal v29.2D, v10.2S, v1.2S
    smull x13, w16, w4
    ldp w4, w16, [x3, #24]
    smlal v31.2D, v18.2S, v2.2S
    smaddl x12, w11, w16, x14
    ldp w14, w17, [x3, #16]
    smaddl x11, w11, w5, x13
    smlal2 v31.2D, v19.4S, v1.4S
    smaddl x6, w14, w16, x11
    ldp w11, w5, [x3, #8]
    smlal v31.2D, v19.2S, v1.2S
    smaddl x12, w14, w4, x12
    smlal2 v29.2D, v10.4S, v0.4S
    smlal2 v31.2D, v20.4S, v0.4S
    smlal v29.2D, v11.2S, v0.2S
    smaddl x13, w17, w5, x12
    smaddl x17, w17, w4, x6
    ldp w4, w12, [x3, #32]
    smaddl x16, w4, w11, x13
    smlal v31.2D, v20.2S, v0.2S
    smaddl x9, w4, w5, x17
    umov x4, v29.d[0]
    smaddl x17, w12, w11, x9
    add x12, x4, x7, lsl       #1
    umov x7, v29.d[1]
    sub x4, x16, x4
    sub x4, x4, x7
    stp x12, x4, [x0, #-224]
    umov x4, v31.d[0]
    add x10, x4, x7, lsl       #1
    umov x7, v31.d[1]
    sub x4, x17, x4
    sub x17, x4, x7
    stp x10, x17, [x0, #-208]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v3.2S
    ldp w5, w8, [x3, #56]
    smull2 v31.2D, v18.4S, v3.4S
    ldp w15, w17, [x3, #16]
    smull x14, w16, w5
    smlal2 v29.2D, v9.4S, v2.4S
    smlal v29.2D, v10.2S, v2.2S
    smull x16, w16, w8
    ldp w8, w13, [x3, #40]
    smlal2 v29.2D, v10.4S, v1.4S
    smlal v31.2D, v18.2S, v3.2S
    smaddl x6, w11, w5, x16
    smlal2 v31.2D, v19.4S, v2.4S
    smaddl x14, w11, w13, x14
    smaddl x12, w15, w8, x14
    smaddl x11, w15, w13, x6
    ldp w15, w5, [x3, #24]
    ext v21.16B, v12.16B, v12.16B, #8
    smlal v31.2D, v19.2S, v2.2S
    smaddl x14, w17, w8, x11
    smlal v29.2D, v11.2S, v1.2S
    smlal2 v31.2D, v20.4S, v1.4S
    smlal v31.2D, v20.2S, v1.2S
    smaddl x13, w17, w5, x12
    ldp w12, w10, [x3, #32]
    smlal2 v29.2D, v11.4S, v0.4S
    ldp w17, w11, [x3, #8]
    smaddl x9, w12, w15, x13
    smaddl x6, w12, w5, x14
    smaddl x14, w10, w11, x9
    smaddl x13, w10, w15, x6
    smlal v29.2D, v12.2S, v0.2S
    ldp w15, w6, [x3, #48]
    ext v27.16B, v12.16B, v12.16B, #8
    smlal2 v31.2D, v21.4S, v0.4S
    smlal v31.2D, v27.2S, v0.2S
    smaddl x10, w15, w11, x13
    umov x11, v29.d[0]
    smaddl x14, w15, w17, x14
    smaddl x9, w6, w17, x10
    add x8, x11, x7, lsl       #1
    umov x7, v29.d[1]
    sub x6, x14, x11
    umov x10, v31.d[0]
    sub x6, x6, x7
    stp x8, x6, [x0, #-192]
    add x12, x10, x7, lsl         #1
    umov x7, v31.d[1]
    sub x10, x9, x10
    sub x6, x10, x7
    stp x12, x6, [x0, #-176]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v4.2S
    ldp w5, w6, [x3, #72]
    smull2 v31.2D, v18.4S, v4.4S
    smull x14, w16, w5
    smlal2 v29.2D, v9.4S, v3.4S
    smlal v29.2D, v10.2S, v3.2S
    smull x13, w16, w6
    ldp w4, w16, [x3, #56]
    smlal2 v29.2D, v10.4S, v2.4S
    smlal v31.2D, v18.2S, v4.2S
    smlal2 v31.2D, v19.4S, v3.4S
    smaddl x6, w11, w16, x14
    smlal v31.2D, v19.2S, v3.2S
    smaddl x11, w11, w5, x13
    ldp w13, w9, [x3, #16]
    smaddl x15, w13, w4, x6
    smaddl x13, w13, w16, x11
    ldp w14, w16, [x3, #40]
    smaddl x6, w9, w16, x15
    smlal2 v31.2D, v20.4S, v2.4S
    ldp w17, w8, [x3, #32]
    ext v21.16B, v12.16B, v12.16B, #8
    smaddl x15, w9, w4, x13
    smlal v31.2D, v20.2S, v2.2S
    smlal2 v31.2D, v21.4S, v1.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smlal v29.2D, v11.2S, v2.2S
    smaddl x15, w17, w16, x15
    smlal2 v29.2D, v11.4S, v1.4S
    ldp w10, w16, [x3, #24]
    smaddl x13, w17, w14, x6
    smlal v29.2D, v12.2S, v1.2S
    smaddl x4, w8, w14, x15
    smlal2 v29.2D, v12.4S, v0.4S
    smaddl x12, w8, w16, x13
    ldp w5, w8, [x3, #8]
    ldp w13, w14, [x3, #48]
    smaddl x15, w13, w10, x12
    smlal v31.2D, v21.2S, v1.2S
    smaddl x12, w14, w8, x15
    ext v21.16B, v13.16B, v13.16B, #8
    smlal v29.2D, v13.2S, v0.2S
    smaddl x4, w13, w16, x4
    ldp w15, w13, [x3, #64]
    smaddl x4, w14, w10, x4
    smlal2 v31.2D, v21.4S, v0.4S
    ext v21.16B, v13.16B, v13.16B, #8
    smlal v31.2D, v21.2S, v0.2S
    smaddl x16, w15, w5, x12
    smaddl x15, w15, w8, x4
    umov x4, v29.d[0]
    smaddl x14, w13, w5, x15
    add x8, x4, x7, lsl       #1
    umov x7, v29.d[1]
    sub x13, x16, x4
    sub x13, x13, x7
    stp x8, x13, [x0, #-160]
    umov x13, v31.d[0]
    add x8, x13, x7, lsl         #1
    umov x7, v31.d[1]
    sub x15, x14, x13
    sub x13, x15, x7
    stp x8, x13, [x0, #-144]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v5.2S
    ldp w5, w13, [x3, #88]
    smull2 v31.2D, v18.4S, v5.4S
    ldp w6, w12, [x3, #16]
    smull x14, w16, w5
    smlal2 v29.2D, v9.4S, v4.4S
    smlal v29.2D, v10.2S, v4.2S
    smull x16, w16, w13
    ldp w9, w13, [x3, #72]
    smlal2 v29.2D, v10.4S, v3.4S
    smlal v29.2D, v11.2S, v3.2S
    smaddl x5, w11, w5, x16
    smlal v31.2D, v18.2S, v5.2S
    smaddl x14, w11, w13, x14
    smlal2 v31.2D, v19.4S, v4.4S
    smaddl x16, w6, w9, x14
    smlal v31.2D, v19.2S, v4.2S
    smaddl x13, w6, w13, x5
    ldp w14, w5, [x3, #56]
    smlal2 v31.2D, v20.4S, v3.4S
    smaddl x4, w12, w5, x16
    smaddl x16, w12, w9, x13
    ldp w10, w8, [x3, #64]
    ext v27.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v11.4S, v2.4S
    ldp w15, w9, [x3, #32]
    ext v21.16B, v12.16B, v12.16B, #8
    ldp w13, w12, [x3, #40]
    smlal v29.2D, v12.2S, v2.2S
    smlal2 v29.2D, v12.4S, v1.4S
    smlal v29.2D, v13.2S, v1.2S
    smaddl x4, w15, w14, x4
    smlal v31.2D, v20.2S, v3.2S
    smaddl x16, w15, w5, x16
    smlal2 v31.2D, v21.4S, v2.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smaddl x5, w9, w12, x4
    smaddl x4, w9, w14, x16
    ldp w14, w15, [x3, #48]
    smlal v31.2D, v21.2S, v2.2S
    smlal2 v31.2D, v27.4S, v1.4S
    smaddl x9, w14, w12, x4
    ldp w4, w11, [x3, #24]
    smaddl x16, w14, w13, x5
    smaddl x13, w15, w13, x9
    smaddl x16, w15, w11, x16
    smlal2 v29.2D, v13.4S, v0.4S
    ext v21.16B, v13.16B, v13.16B, #8
    smaddl x16, w10, w4, x16
    smlal v29.2D, v14.2S, v0.2S
    ext v28.16B, v14.16B, v14.16B, #8
    smaddl x10, w10, w11, x13
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v31.2D, v21.2S, v1.2S
    ldp w13, w14, [x3, #8]
    smlal2 v31.2D, v28.4S, v0.4S
    smaddl x11, w8, w4, x10
    ldp w10, w4, [x3, #80]
    smlal v31.2D, v26.2S, v0.2S
    smaddl x15, w8, w14, x16
    smaddl x16, w10, w14, x11
    smaddl x8, w4, w13, x16
    smaddl x5, w10, w13, x15
    umov x13, v29.d[0]
    sub x12, x5, x13
    add x15, x13, x7, lsl       #1
    umov x7, v29.d[1]
    umov x13, v31.d[0]
    sub x5, x12, x7
    stp x15, x5, [x0, #-128]
    add x15, x13, x7, lsl       #1
    umov x7, v31.d[1]
    sub x16, x8, x13
    sub x6, x16, x7
    stp x15, x6, [x0, #-112]
    ldp w16, w11, [x3, #0]
    smull v29.2D, v9.2S, v6.2S
    ldp w5, w9, [x3, #104]
    smull2 v31.2D, v18.4S, v6.4S
    ldp w15, w12, [x3, #88]
    smull x14, w16, w5
    smlal2 v29.2D, v9.4S, v5.4S
    smlal v29.2D, v10.2S, v5.2S
    smull x13, w16, w9
    smaddl x16, w11, w12, x14
    smlal2 v29.2D, v10.4S, v4.4S
    smlal v29.2D, v11.2S, v4.2S
    smaddl x14, w11, w5, x13
    ldp w13, w11, [x3, #16]
    smlal2 v29.2D, v11.4S, v3.4S
    ldp w10, w5, [x3, #72]
    smlal v31.2D, v18.2S, v6.2S
    smlal2 v31.2D, v19.4S, v5.4S
    smaddl x9, w13, w15, x16
    smlal v31.2D, v19.2S, v5.2S
    smaddl x13, w13, w12, x14
    ldp w14, w16, [x3, #32]
    smlal2 v31.2D, v20.4S, v4.4S
    smaddl x17, w11, w5, x9
    smaddl x13, w11, w15, x13
    smaddl x11, w14, w10, x17
    smaddl x12, w14, w5, x13
    ldp w17, w5, [x3, #56]
    ext v21.16B, v12.16B, v12.16B, #8
    smlal v31.2D, v20.2S, v4.2S
    smaddl x14, w16, w10, x12
    ldp w12, w13, [x3, #48]
    ext v23.16B, v13.16B, v13.16B, #8
    smlal v29.2D, v12.2S, v3.2S
    smlal2 v31.2D, v21.4S, v3.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smlal2 v29.2D, v12.4S, v2.4S
    smlal v31.2D, v21.2S, v3.2S
    smaddl x9, w16, w5, x11
    ext v25.16B, v13.16B, v13.16B, #8
    smaddl x16, w12, w5, x14
    smlal2 v31.2D, v23.4S, v2.4S
    ldp w8, w5, [x3, #40]
    smaddl x4, w12, w17, x9
    smlal v31.2D, v25.2S, v2.2S
    smaddl x12, w13, w17, x16
    smlal v29.2D, v13.2S, v2.2S
    smlal2 v29.2D, v13.4S, v1.4S
    smaddl x9, w13, w5, x4
    ldp w4, w16, [x3, #64]
    smaddl x11, w4, w8, x9
    ldp w13, w9, [x3, #24]
    smaddl x14, w4, w5, x12
    smaddl x8, w16, w8, x14
    ext v27.16B, v14.16B, v14.16B, #8
    ldp w14, w12, [x3, #80]
    smlal v29.2D, v14.2S, v1.2S
    smaddl x6, w16, w9, x11
    ext v28.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v14.4S, v0.4S
    ext v25.16B, v15.16B, v15.16B, #8
    smlal2 v31.2D, v27.4S, v1.4S
    smlal v29.2D, v15.2S, v0.2S
    smaddl x8, w14, w9, x8
    ldp w9, w16, [x3, #8]
    smlal v31.2D, v28.2S, v1.2S
    ext v28.16B, v15.16B, v15.16B, #8
    smaddl x4, w14, w13, x6
    smlal2 v31.2D, v28.4S, v0.4S
    smlal v31.2D, v25.2S, v0.2S
    smaddl x6, w12, w16, x4
    smaddl x4, w12, w13, x8
    ldp w11, w8, [x3, #96]
    smaddl x17, w11, w9, x6
    umov x6, v29.d[0]
    smaddl x12, w11, w16, x4
    smaddl x9, w8, w9, x12
    sub x12, x17, x6
    add x11, x6, x7, lsl       #1
    umov x7, v29.d[1]
    umov x16, v31.d[0]
    sub x13, x12, x7
    stp x11, x13, [x0, #-96]
    add x8, x16, x7, lsl       #1
    umov x7, v31.d[1]
    sub x4, x9, x16
    sub x6, x4, x7
    stp x8, x6, [x0, #-80]
    ldp w5, w12, [x3, #120]
    ext v21.16B, v12.16B, v12.16B, #8
    ldp w16, w11, [x3, #0]
    smull2 v31.2D, v18.4S, v7.4S
    smull v29.2D, v9.2S, v7.2S
    smull x13, w16, w12
    smlal v31.2D, v18.2S, v7.2S
    smull x14, w16, w5
    ldp w4, w16, [x3, #104]
    smlal2 v31.2D, v19.4S, v6.4S
    smaddl x13, w11, w5, x13
    ldp w9, w5, [x3, #16]
    smlal v31.2D, v19.2S, v6.2S
    smlal2 v31.2D, v20.4S, v5.4S
    smlal v31.2D, v20.2S, v5.2S
    smaddl x12, w11, w16, x14
    smlal2 v29.2D, v9.4S, v6.4S
    smaddl x6, w9, w4, x12
    smlal v29.2D, v10.2S, v6.2S
    smaddl x17, w9, w16, x13
    smlal2 v29.2D, v10.4S, v5.4S
    ldp w16, w12, [x3, #88]
    smlal v29.2D, v11.2S, v5.2S
    smaddl x17, w5, w4, x17
    ldp w14, w4, [x3, #32]
    smlal2 v29.2D, v11.4S, v4.4S
    smaddl x15, w5, w12, x6
    ldp w6, w8, [x3, #72]
    smaddl x9, w14, w16, x15
    smaddl x12, w14, w12, x17
    smaddl x12, w4, w16, x12
    ldp w17, w16, [x3, #48]
    smlal v29.2D, v12.2S, v4.2S
    smaddl x10, w4, w8, x9
    smlal2 v31.2D, v21.4S, v4.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smlal2 v29.2D, v12.4S, v3.4S
    ext v23.16B, v13.16B, v13.16B, #8
    smlal v29.2D, v13.2S, v3.2S
    smaddl x11, w17, w6, x10
    smlal v31.2D, v21.2S, v4.2S
    ext v21.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v13.4S, v2.4S
    smaddl x9, w17, w8, x12
    ldp w4, w17, [x3, #56]
    smaddl x9, w16, w6, x9
    ldp w12, w8, [x3, #64]
    smlal v29.2D, v14.2S, v2.2S
    smlal2 v31.2D, v23.4S, v3.4S
    ext v26.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v14.4S, v1.4S
    smaddl x14, w16, w17, x11
    smlal v31.2D, v21.2S, v3.2S
    ext v21.16B, v14.16B, v14.16B, #8
    smaddl x11, w12, w4, x14
    smaddl x17, w12, w17, x9
    ldp w12, w15, [x3, #40]
    smlal2 v31.2D, v21.4S, v2.4S
    smaddl x4, w8, w4, x17
    smaddl x6, w8, w15, x11
    ldp w10, w5, [x3, #24]
    smlal v31.2D, v26.2S, v2.2S
    ldp w9, w8, [x3, #80]
    ext v23.16B, v15.16B, v15.16B, #8
    ext v26.16B, v16.16B, v16.16B, #8
    smlal v29.2D, v15.2S, v1.2S
    smlal2 v31.2D, v23.4S, v1.4S
    ext v28.16B, v15.16B, v15.16B, #8
    smlal2 v29.2D, v15.4S, v0.4S
    smaddl x11, w9, w12, x6
    ldp w17, w6, [x3, #96]
    smlal v29.2D, v16.2S, v0.2S
    smlal v31.2D, v28.2S, v1.2S
    ext v28.16B, v16.16B, v16.16B, #8
    smaddl x14, w9, w15, x4
    smaddl x12, w8, w12, x14
    smlal2 v31.2D, v26.4S, v0.4S
    smlal v31.2D, v28.2S, v0.2S
    smaddl x16, w8, w5, x11
    smaddl x12, w17, w5, x12
    ldp w5, w4, [x3, #8]
    smaddl x13, w17, w10, x16
    smaddl x16, w6, w10, x12
    ldp w9, w12, [x3, #112]
    smaddl x11, w6, w4, x13
    smaddl x16, w9, w4, x16
    smaddl x12, w12, w5, x16
    umov x16, v29.d[0]
    smaddl x17, w9, w5, x11
    add x4, x16, x7, lsl       #1
    umov x7, v29.d[1]
    sub x11, x17, x16
    umov x14, v31.d[0]
    sub x6, x11, x7
    stp x4, x6, [x0, #-64]
    add x11, x14, x7, lsl       #1
    umov x7, v31.d[1]
    sub x15, x12, x14
    sub x12, x15, x7
    stp x11, x12, [x0, #-48]
    ldp w16, w11, [x3, #0]
    ldp w5, w13, [x3, #136]
    ext v21.16B, v12.16B, v12.16B, #8
    smull2 v31.2D, v18.4S, v8.4S
    ldp w9, w15, [x3, #104]
    smull v29.2D, v9.2S, v8.2S
    smull x13, w16, w13
    smlal v31.2D, v18.2S, v8.2S
    smull x14, w16, w5
    smlal2 v31.2D, v19.4S, v7.4S
    ldp w8, w16, [x3, #120]
    smaddl x12, w11, w5, x13
    ldp w13, w17, [x3, #16]
    smlal v31.2D, v19.2S, v7.2S
    smlal2 v31.2D, v20.4S, v6.4S
    smlal v31.2D, v20.2S, v6.2S
    smaddl x14, w11, w16, x14
    smlal2 v29.2D, v9.4S, v7.4S
    smaddl x6, w13, w8, x14
    ldp w10, w14, [x3, #88]
    smlal v29.2D, v10.2S, v7.2S
    smaddl x13, w13, w16, x12
    smlal2 v29.2D, v10.4S, v6.4S
    ldp w5, w16, [x3, #32]
    smaddl x12, w17, w15, x6
    smlal v29.2D, v11.2S, v6.2S
    smaddl x13, w17, w8, x13
    smlal2 v31.2D, v21.4S, v5.4S
    smlal2 v29.2D, v11.4S, v5.4S
    smaddl x17, w5, w15, x13
    smlal v29.2D, v12.2S, v5.2S
    smaddl x6, w5, w9, x12
    smaddl x9, w16, w9, x17
    smaddl x13, w16, w14, x6
    ldp w16, w6, [x3, #48]
    ext v21.16B, v12.16B, v12.16B, #8
    smlal2 v29.2D, v12.4S, v4.4S
    ldp w17, w15, [x3, #72]
    smlal v31.2D, v21.2S, v5.2S
    ext v23.16B, v13.16B, v13.16B, #8
    smlal v29.2D, v13.2S, v4.2S
    ext v25.16B, v13.16B, v13.16B, #8
    smaddl x8, w16, w10, x13
    smlal2 v31.2D, v23.4S, v4.4S
    smaddl x12, w16, w14, x9
    smlal2 v29.2D, v13.4S, v3.4S
    ext v23.16B, v14.16B, v14.16B, #8
    smaddl x14, w6, w15, x8
    smlal v29.2D, v14.2S, v3.2S
    ext v21.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v14.4S, v2.4S
    smaddl x13, w6, w10, x12
    ldp w6, w5, [x3, #64]
    smlal v31.2D, v25.2S, v4.2S
    ext v25.16B, v15.16B, v15.16B, #8
    smlal2 v31.2D, v23.4S, v3.4S
    smlal v31.2D, v21.2S, v3.2S
    smaddl x10, w6, w17, x14
    smlal v29.2D, v15.2S, v2.2S
    smaddl x14, w6, w15, x13
    ldp w13, w16, [x3, #56]
    smaddl x15, w5, w17, x14
    ldp w6, w11, [x3, #80]
    smaddl x9, w5, w16, x10
    smaddl x8, w6, w13, x9
    smaddl x10, w6, w16, x15
    ldp w15, w9, [x3, #40]
    smaddl x6, w11, w13, x10
    ldp w13, w4, [x3, #96]
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v29.2D, v15.4S, v1.4S
    smlal v29.2D, v16.2S, v1.2S
    ext v23.16B, v15.16B, v15.16B, #8
    smaddl x5, w11, w9, x8
    smlal2 v29.2D, v16.4S, v0.4S
    ext v30.16B, v16.16B, v16.16B, #8
    smlal v29.2D, v17.2S, v0.2S
    smaddl x17, w13, w15, x5
    ldp w8, w5, [x3, #24]
    smlal2 v31.2D, v25.4S, v2.4S
    smaddl x13, w13, w9, x6
    ldp w6, w9, [x3, #128]
    smlal v31.2D, v23.2S, v2.2S
    smlal2 v31.2D, v27.4S, v1.4S
    ext v27.16B, v17.16B, v17.16B, #8
    smaddl x16, w4, w15, x13
    ldp w15, w14, [x3, #112]
    smlal v31.2D, v30.2S, v1.2S
    smaddl x10, w4, w5, x17
    smlal2 v31.2D, v27.4S, v0.4S
    ext v27.16B, v17.16B, v17.16B, #8
    smlal v31.2D, v27.2S, v0.2S
    smaddl x13, w15, w8, x10
    ldp w17, w10, [x3, #8]
    smaddl x16, w15, w5, x16
    smaddl x16, w14, w8, x16
    smaddl x15, w14, w10, x13
    smaddl x11, w6, w10, x16
    umov x10, v29.d[0]
    smaddl x15, w6, w17, x15
    smaddl x14, w9, w17, x11
    add x13, x10, x7, lsl         #1
    umov x7, v29.d[1]
    sub x6, x15, x10
    umov x10, v31.d[0]
    sub x8, x6, x7
    stp x13, x8, [x0, #-32]
    add x17, x10, x7, lsl       #1
    umov x7, v31.d[1]
    sub x12, x14, x10
    sub x13, x12, x7
    stp x17, x13, [x0, #-16]
    ldp w16, w11, [x3, #0]
    ldp w15, w16, [x3, #136]
    ext v21.16B, v12.16B, v12.16B, #8
    smull2 v31.2D, v9.4S, v8.4S
    ldp w12, w13, [x3, #16]
    smull2 v29.2D, v19.4S, v8.4S
    ldp w5, w4, [x3, #104]
    ldp w9, w6, [x3, #120]
    smull x14, w11, w16
    ldp w10, w11, [x3, #32]
    smlal v31.2D, v10.2S, v8.2S
    smlal2 v31.2D, v10.4S, v7.4S
    smaddl x14, w12, w15, x14
    smlal v31.2D, v11.2S, v7.2S
    smull x12, w12, w16
    smlal v29.2D, v19.2S, v8.2S
    smaddl x16, w13, w6, x14
    smlal2 v29.2D, v20.4S, v7.4S
    smaddl x12, w13, w15, x12
    smlal v29.2D, v20.2S, v7.2S
    smaddl x14, w10, w9, x16
    smlal2 v29.2D, v21.4S, v6.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smaddl x12, w10, w6, x12
    ldp w6, w10, [x3, #88]
    smlal2 v31.2D, v11.4S, v6.4S
    smaddl x12, w11, w9, x12
    smlal v29.2D, v21.2S, v6.2S
    ldp w17, w9, [x3, #48]
    smaddl x16, w11, w4, x14
    smlal v31.2D, v12.2S, v6.2S
    smlal2 v31.2D, v12.4S, v5.4S
    smaddl x13, w17, w5, x16
    ext v26.16B, v14.16B, v14.16B, #8
    ext v23.16B, v13.16B, v13.16B, #8
    smaddl x16, w17, w4, x12
    ldp w15, w4, [x3, #64]
    smlal v31.2D, v13.2S, v5.2S
    ext v21.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v23.4S, v5.4S
    ext v23.16B, v14.16B, v14.16B, #8
    smaddl x14, w9, w10, x13
    smaddl x13, w9, w5, x16
    smlal v29.2D, v21.2S, v5.2S
    smlal2 v29.2D, v23.4S, v4.4S
    smlal v29.2D, v26.2S, v4.2S
    smaddl x16, w15, w10, x13
    ext v26.16B, v15.16B, v15.16B, #8
    smaddl x14, w15, w6, x14
    ldp w9, w15, [x3, #72]
    smlal2 v31.2D, v13.4S, v4.4S
    smaddl x12, w4, w6, x16
    smlal v31.2D, v14.2S, v4.2S
    smlal2 v31.2D, v14.4S, v3.4S
    smlal v31.2D, v15.2S, v3.2S
    smlal2 v31.2D, v15.4S, v2.4S
    smaddl x14, w4, w15, x14
    ldp w4, w6, [x3, #80]
    smlal2 v29.2D, v26.4S, v3.4S
    ext v26.16B, v15.16B, v15.16B, #8
    smaddl x16, w4, w15, x12
    ldp w12, w13, [x3, #56]
    smaddl x14, w4, w9, x14
    smaddl x11, w6, w13, x14
    smaddl x14, w6, w9, x16
    smlal v29.2D, v26.2S, v3.2S
    ext v26.16B, v16.16B, v16.16B, #8
    ldp w4, w16, [x3, #96]
    smlal v31.2D, v16.2S, v2.2S
    smlal2 v29.2D, v26.4S, v2.4S
    ext v26.16B, v16.16B, v16.16B, #8
    smlal2 v31.2D, v16.4S, v1.4S
    smaddl x15, w4, w12, x11
    smlal v29.2D, v26.2S, v2.2S
    ext v26.16B, v17.16B, v17.16B, #8
    ldp w11, w5, [x3, #40]
    smaddl x10, w4, w13, x14
    smlal v31.2D, v17.2S, v1.2S
    smlal2 v29.2D, v26.4S, v1.4S
    ext v26.16B, v17.16B, v17.16B, #8
    smaddl x4, w16, w12, x10
    smlal2 v31.2D, v17.4S, v0.4S
    smaddl x9, w16, w5, x15
    ldp w15, w13, [x3, #112]
    smlal v29.2D, v26.2S, v1.2S
    smaddl x10, w15, w5, x4
    ldp w12, w5, [x3, #24]
    smaddl x8, w15, w11, x9
    smaddl x4, w13, w5, x8
    ldp w16, w8, [x3, #8]
    ldp w16, w9, [x3, #128]
    smaddl x13, w13, w11, x10
    smaddl x14, w16, w12, x4
    smaddl x10, w16, w5, x13
    smaddl x16, w9, w8, x14
    umov x8, v31.d[0]
    smaddl x6, w9, w12, x10
    sub x14, x16, x8
    add x5, x8, x7, lsl         #1
    umov x7, v31.d[1]
    umov x10, v29.d[0]
    sub x14, x14, x7
    stp x5, x14, [x0, #0]
    add x16, x10, x7, lsl       #1
    umov x7, v29.d[1]
    sub x9, x6, x10
    sub x10, x9, x7
    stp x16, x10, [x0, #16]
    ldp w16, w11, [x3, #16]
    smull2 v31.2D, v10.4S, v8.4S
    ldp w8, w5, [x3, #136]
    ext v27.16B, v12.16B, v12.16B, #8
    ldp w10, w14, [x3, #32]
    ext v25.16B, v13.16B, v13.16B, #8
    smull2 v29.2D, v20.4S, v8.4S
    ldp w6, w17, [x3, #120]
    ext v21.16B, v12.16B, v12.16B, #8
    smull x13, w11, w5
    smlal v31.2D, v11.2S, v8.2S
    smlal2 v31.2D, v11.4S, v7.4S
    smull x12, w10, w5
    smaddl x13, w10, w8, x13
    ldp w10, w4, [x3, #48]
    smlal v31.2D, v12.2S, v7.2S
    ext v23.16B, v13.16B, v13.16B, #8
    smaddl x9, w14, w17, x13
    smlal2 v31.2D, v12.4S, v6.4S
    smlal v31.2D, v13.2S, v6.2S
    smaddl x15, w14, w8, x12
    smlal v29.2D, v20.2S, v8.2S
    smaddl x8, w10, w6, x9
    smlal2 v29.2D, v21.4S, v7.4S
    smaddl x10, w10, w17, x15
    ldp w17, w9, [x3, #104]
    smlal v29.2D, v27.2S, v7.2S
    smaddl x15, w4, w6, x10
    smlal2 v29.2D, v23.4S, v6.4S
    smaddl x8, w4, w9, x8
    ldp w10, w4, [x3, #64]
    smlal v29.2D, v25.2S, v6.2S
    smlal2 v31.2D, v13.4S, v5.4S
    ext v28.16B, v14.16B, v14.16B, #8
    smlal v31.2D, v14.2S, v5.2S
    smlal2 v31.2D, v14.4S, v4.4S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x8, w10, w17, x8
    smlal2 v29.2D, v28.4S, v5.4S
    smaddl x10, w10, w9, x15
    ldp w6, w9, [x3, #88]
    ext v24.16B, v15.16B, v15.16B, #8
    smlal v31.2D, v15.2S, v4.2S
    smaddl x15, w4, w17, x10
    smlal v29.2D, v26.2S, v5.2S
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v31.2D, v15.4S, v3.4S
    smlal2 v29.2D, v24.4S, v4.4S
    smaddl x8, w4, w9, x8
    ldp w10, w4, [x3, #80]
    smlal v29.2D, v30.2S, v4.2S
    smaddl x8, w10, w6, x8
    smaddl x10, w10, w9, x15
    ldp w17, w9, [x3, #72]
    smaddl x15, w4, w6, x10
    smaddl x8, w4, w9, x8
    ldp w10, w4, [x3, #96]
    smaddl x8, w10, w17, x8
    smaddl x10, w10, w9, x15
    ldp w12, w9, [x3, #56]
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v31.2D, v16.2S, v3.2S
    smlal2 v31.2D, v16.4S, v2.4S
    smlal2 v29.2D, v22.4S, v3.4S
    ext v22.16B, v16.16B, v16.16B, #8
    smaddl x8, w4, w9, x8
    smlal v31.2D, v17.2S, v2.2S
    smaddl x4, w4, w17, x10
    ldp w10, w15, [x3, #112]
    smlal2 v31.2D, v17.4S, v1.4S
    ldp w6, w17, [x3, #40]
    smlal v29.2D, v22.2S, v3.2S
    ext v22.16B, v17.16B, v17.16B, #8
    smlal2 v29.2D, v22.4S, v2.4S
    ext v22.16B, v17.16B, v17.16B, #8
    smaddl x8, w10, w12, x8
    smaddl x10, w10, w9, x4
    smlal v29.2D, v22.2S, v2.2S
    smaddl x4, w15, w17, x8
    smaddl x8, w15, w12, x10
    ldp w10, w9, [x3, #128]
    smaddl x15, w10, w6, x4
    smaddl x4, w10, w17, x8
    ldp w8, w10, [x3, #24]
    smaddl x4, w9, w6, x4
    smaddl x15, w9, w10, x15
    umov x10, v31.d[0]
    add x8, x10, x7, lsl       #1
    umov x7, v31.d[1]
    sub x10, x15, x10
    sub x10, x10, x7
    stp x8, x10, [x0, #32]
    umov x10, v29.d[0]
    add x8, x10, x7, lsl       #1
    umov x7, v29.d[1]
    sub x10, x4, x10
    sub x16, x10, x7
    stp x8, x16, [x0, #48]
    ext v23.16B, v13.16B, v13.16B, #8
    ldp w16, w11, [x3, #32]
    ldp w12, w16, [x3, #136]
    ext v29.16B, v12.16B, v12.16B, #8
    ldp w9, w13, [x3, #48]
    ext v27.16B, v13.16B, v13.16B, #8
    smull2 v31.2D, v11.4S, v8.4S
    smull2 v29.2D, v29.4S, v8.4S
    ext v21.16B, v12.16B, v12.16B, #8
    smull x14, w11, w16
    smull x11, w9, w16
    smlal v31.2D, v12.2S, v8.2S
    smaddl x14, w9, w12, x14
    ldp w9, w5, [x3, #120]
    smlal2 v31.2D, v12.4S, v7.4S
    smaddl x11, w13, w12, x11
    smlal v31.2D, v13.2S, v7.2S
    smlal2 v31.2D, v13.4S, v6.4S
    smlal v29.2D, v21.2S, v8.2S
    smaddl x14, w13, w5, x14
    ldp w10, w13, [x3, #64]
    smlal2 v29.2D, v23.4S, v7.4S
    smlal v29.2D, v27.2S, v7.2S
    smaddl x16, w10, w9, x14
    smaddl x10, w10, w5, x11
    ldp w5, w8, [x3, #104]
    ext v25.16B, v14.16B, v14.16B, #8
    smaddl x14, w13, w8, x16
    ldp w16, w15, [x3, #80]
    smlal v31.2D, v14.2S, v6.2S
    smaddl x6, w13, w9, x10
    smlal2 v31.2D, v14.4S, v5.4S
    ext v21.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v25.4S, v6.4S
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v29.2D, v21.2S, v6.2S
    ext v25.16B, v16.16B, v16.16B, #8
    smaddl x9, w16, w8, x6
    ldp w8, w11, [x3, #96]
    smlal2 v29.2D, v28.4S, v5.4S
    ext v28.16B, v15.16B, v15.16B, #8
    smaddl x10, w16, w5, x14
    ldp w14, w16, [x3, #88]
    smlal v31.2D, v15.2S, v5.2S
    smlal v29.2D, v28.2S, v5.2S
    smaddl x17, w15, w5, x9
    smlal2 v31.2D, v15.4S, v4.4S
    smlal v31.2D, v16.2S, v4.2S
    smaddl x12, w15, w16, x10
    smaddl x6, w8, w14, x12
    ldp w12, w10, [x3, #72]
    smaddl x15, w8, w16, x17
    smaddl x17, w11, w14, x15
    smlal2 v29.2D, v25.4S, v4.4S
    ext v25.16B, v16.16B, v16.16B, #8
    smaddl x9, w11, w10, x6
    ldp w6, w14, [x3, #112]
    ext v24.16B, v17.16B, v17.16B, #8
    ldp w5, w8, [x3, #56]
    smlal2 v31.2D, v16.4S, v3.4S
    smlal v29.2D, v25.2S, v4.2S
    ext v25.16B, v17.16B, v17.16B, #8
    smlal v31.2D, v17.2S, v3.2S
    smaddl x15, w6, w12, x9
    smlal2 v29.2D, v24.4S, v3.4S
    smlal v29.2D, v25.2S, v3.2S
    smaddl x16, w6, w10, x17
    smaddl x4, w14, w12, x16
    ldp w16, w17, [x3, #40]
    ldp w9, w12, [x3, #128]
    smlal2 v31.2D, v17.4S, v2.4S
    smaddl x15, w14, w8, x15
    smaddl x4, w9, w8, x4
    smaddl x16, w12, w5, x4
    umov x4, v31.d[0]
    smaddl x10, w9, w5, x15
    smaddl x15, w12, w17, x10
    add x5, x4, x7, lsl       #1
    umov x7, v31.d[1]
    sub x14, x15, x4
    umov x8, v29.d[0]
    sub x15, x14, x7
    add x4, x8, x7, lsl       #1
    sub x17, x16, x8
    umov x7, v29.d[1]
    stp x5, x15, [x0, #64]
    sub x12, x17, x7
    stp x4, x12, [x0, #80]
    ldp w16, w11, [x3, #48]
    smull2 v31.2D, v12.4S, v8.4S
    ldp w8, w16, [x3, #136]
    ldp w10, w14, [x3, #64]
    ext v29.16B, v13.16B, v13.16B, #8
    ext v21.16B, v13.16B, v13.16B, #8
    ldp w6, w17, [x3, #120]
    smull2 v29.2D, v29.4S, v8.4S
    smull x5, w11, w16
    ext v23.16B, v14.16B, v14.16B, #8
    smlal v31.2D, v13.2S, v8.2S
    smlal2 v31.2D, v13.4S, v7.4S
    smull x12, w10, w16
    ext v25.16B, v14.16B, v14.16B, #8
    smaddl x13, w10, w8, x5
    ldp w10, w4, [x3, #80]
    smlal v31.2D, v14.2S, v7.2S
    smaddl x9, w14, w17, x13
    smlal v29.2D, v21.2S, v8.2S
    smaddl x15, w14, w8, x12
    smlal2 v29.2D, v23.4S, v7.4S
    smlal2 v31.2D, v14.4S, v6.4S
    smaddl x8, w10, w6, x9
    smaddl x10, w10, w17, x15
    ldp w17, w9, [x3, #104]
    smlal v29.2D, v25.2S, v7.2S
    smaddl x15, w4, w6, x10
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v31.2D, v15.2S, v6.2S
    ext v26.16B, v15.16B, v15.16B, #8
    smlal2 v31.2D, v15.4S, v5.4S
    smaddl x8, w4, w9, x8
    ldp w10, w4, [x3, #96]
    ext v24.16B, v16.16B, v16.16B, #8
    smlal v31.2D, v16.2S, v5.2S
    smlal2 v29.2D, v28.4S, v6.4S
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v31.2D, v16.4S, v4.4S
    smlal v29.2D, v26.2S, v6.2S
    smaddl x8, w10, w17, x8
    smlal2 v29.2D, v24.4S, v5.4S
    smaddl x10, w10, w9, x15
    ldp w12, w9, [x3, #88]
    smaddl x8, w4, w9, x8
    smaddl x4, w4, w17, x10
    ldp w10, w15, [x3, #112]
    smaddl x8, w10, w12, x8
    ldp w6, w17, [x3, #72]
    smlal v29.2D, v30.2S, v5.2S
    smaddl x10, w10, w9, x4
    ext v22.16B, v17.16B, v17.16B, #8
    smlal v31.2D, v17.2S, v4.2S
    smlal2 v31.2D, v17.4S, v3.4S
    smaddl x4, w15, w17, x8
    smlal2 v29.2D, v22.4S, v4.4S
    ext v22.16B, v17.16B, v17.16B, #8
    smaddl x8, w15, w12, x10
    ldp w10, w9, [x3, #128]
    smlal v29.2D, v22.2S, v4.2S
    smaddl x15, w10, w6, x4
    smaddl x4, w10, w17, x8
    ldp w8, w10, [x3, #56]
    smaddl x4, w9, w6, x4
    smaddl x15, w9, w10, x15
    umov x10, v31.d[0]
    add x8, x10, x7, lsl       #1
    umov x7, v31.d[1]
    sub x10, x15, x10
    sub x10, x10, x7
    stp x8, x10, [x0, #96]
    umov x10, v29.d[0]
    add x8, x10, x7, lsl       #1
    umov x7, v29.d[1]
    sub x10, x4, x10
    sub x10, x10, x7
    stp x8, x10, [x0, #112]
    ldp w16, w11, [x3, #64]
    smull2 v31.2D, v13.4S, v8.4S
    ldp w10, w16, [x3, #136]
    ext v29.16B, v14.16B, v14.16B, #8
    ext v21.16B, v14.16B, v14.16B, #8
    smull2 v29.2D, v29.4S, v8.4S
    smull x5, w11, w16
    ext v23.16B, v15.16B, v15.16B, #8
    ldp w13, w11, [x3, #80]
    smlal v31.2D, v14.2S, v8.2S
    smlal2 v31.2D, v14.4S, v7.4S
    smlal v31.2D, v15.2S, v7.2S
    smlal v29.2D, v21.2S, v8.2S
    smaddl x14, w13, w10, x5
    ldp w6, w5, [x3, #120]
    smlal2 v29.2D, v23.4S, v7.4S
    smull x12, w13, w16
    smaddl x13, w11, w10, x12
    smaddl x17, w11, w5, x14
    ldp w14, w11, [x3, #96]
    smlal2 v31.2D, v15.4S, v6.4S
    ext v27.16B, v15.16B, v15.16B, #8
    smlal v31.2D, v16.2S, v6.2S
    smlal v29.2D, v27.2S, v7.2S
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v31.2D, v16.4S, v5.4S
    smaddl x8, w14, w6, x17
    smlal2 v29.2D, v27.4S, v6.4S
    ext v27.16B, v16.16B, v16.16B, #8
    smaddl x14, w14, w5, x13
    ldp w13, w9, [x3, #104]
    smlal v29.2D, v27.2S, v6.2S
    smaddl x5, w11, w9, x8
    smaddl x8, w11, w6, x14
    ldp w11, w12, [x3, #112]
    smaddl x15, w11, w13, x5
    smaddl x17, w11, w9, x8
    ldp w5, w11, [x3, #88]
    smaddl x16, w12, w13, x17
    ldp w17, w8, [x3, #72]
    ldp w17, w14, [x3, #128]
    smlal v31.2D, v17.2S, v5.2S
    smaddl x10, w12, w11, x15
    ext v21.16B, v17.16B, v17.16B, #8
    smlal2 v31.2D, v17.4S, v4.4S
    smlal2 v29.2D, v21.4S, v5.4S
    ext v21.16B, v17.16B, v17.16B, #8
    smaddl x10, w17, w5, x10
    smaddl x13, w14, w8, x10
    smlal v29.2D, v21.2S, v5.2S
    umov x8, v31.d[0]
    smaddl x12, w17, w11, x16
    smaddl x14, w14, w5, x12
    add x17, x8, x7, lsl       #1
    sub x8, x13, x8
    umov x7, v31.d[1]
    sub x9, x8, x7
    umov x8, v29.d[0]
    stp x17, x9, [x0, #128]
    add x10, x8, x7, lsl         #1
    umov x7, v29.d[1]
    sub x8, x14, x8
    sub x8, x8, x7
    stp x10, x8, [x0, #144]
    ldp w16, w11, [x3, #80]
    smull2 v31.2D, v14.4S, v8.4S
    ldp w17, w16, [x3, #136]
    ext v29.16B, v15.16B, v15.16B, #8
    ext v21.16B, v15.16B, v15.16B, #8
    ldp w8, w13, [x3, #120]
    smull2 v29.2D, v29.4S, v8.4S
    smull x5, w11, w16
    ldp w6, w11, [x3, #96]
    smlal v31.2D, v15.2S, v8.2S
    smlal2 v31.2D, v15.4S, v7.4S
    smlal v29.2D, v21.2S, v8.2S
    smaddl x5, w6, w17, x5
    smull x6, w6, w16
    smaddl x14, w11, w13, x5
    ldp w15, w5, [x3, #112]
    ext v21.16B, v16.16B, v16.16B, #8
    smaddl x4, w15, w8, x14
    ldp w14, w10, [x3, #104]
    smlal v31.2D, v16.2S, v7.2S
    smlal2 v31.2D, v16.4S, v6.4S
    ext v23.16B, v16.16B, v16.16B, #8
    smaddl x9, w11, w17, x6
    smlal2 v29.2D, v21.4S, v7.4S
    smaddl x16, w15, w13, x9
    ext v25.16B, v17.16B, v17.16B, #8
    smlal v29.2D, v23.2S, v7.2S
    smlal2 v29.2D, v25.4S, v6.4S
    smaddl x6, w5, w10, x4
    ldp w15, w4, [x3, #128]
    smaddl x5, w5, w8, x16
    smlal v31.2D, v17.2S, v6.2S
    smaddl x16, w15, w14, x6
    ext v27.16B, v17.16B, v17.16B, #8
    smlal2 v31.2D, v17.4S, v5.4S
    ldp w8, w9, [x3, #88]
    smaddl x15, w15, w10, x5
    smlal v29.2D, v27.2S, v6.2S
    umov x6, v31.d[0]
    smaddl x17, w4, w9, x16
    smaddl x4, w4, w14, x15
    add x15, x6, x7, lsl       #1
    umov x7, v31.d[1]
    sub x9, x17, x6
    sub x12, x9, x7
    umov x9, v29.d[0]
    stp x15, x12, [x0, #160]
    add x15, x9, x7, lsl         #1
    umov x7, v29.d[1]
    sub x9, x4, x9
    sub x4, x9, x7
    stp x15, x4, [x0, #176]
    ldp w16, w11, [x3, #96]
    smull2 v31.2D, v15.4S, v8.4S
    ldp w8, w16, [x3, #136]
    ldp w14, w13, [x3, #112]
    ext v29.16B, v16.16B, v16.16B, #8
    ext v21.16B, v16.16B, v16.16B, #8
    smull2 v29.2D, v29.4S, v8.4S
    smull x5, w11, w16
    smlal v31.2D, v16.2S, v8.2S
    smlal2 v31.2D, v16.4S, v7.4S
    smaddl x12, w14, w8, x5
    smull x14, w14, w16
    ldp w16, w6, [x3, #120]
    smlal v29.2D, v21.2S, v8.2S
    smaddl x17, w13, w8, x14
    ext v21.16B, v17.16B, v17.16B, #8
    smlal v31.2D, v17.2S, v7.2S
    ext v25.16B, v17.16B, v17.16B, #8
    smlal2 v31.2D, v17.4S, v6.4S
    smlal2 v29.2D, v21.4S, v7.4S
    smaddl x11, w13, w6, x12
    ldp w13, w5, [x3, #128]
    smaddl x15, w13, w16, x11
    smaddl x13, w13, w6, x17
    ldp w6, w10, [x3, #104]
    smlal v29.2D, v25.2S, v7.2S
    smaddl x13, w5, w16, x13
    smaddl x17, w5, w10, x15
    umov x5, v31.d[0]
    umov x12, v29.d[0]
    add x11, x5, x7, lsl       #1
    umov x7, v31.d[1]
    sub x5, x17, x5
    sub x16, x5, x7
    stp x11, x16, [x0, #192]
    add x14, x12, x7, lsl       #1
    sub x12, x13, x12
    umov x7, v29.d[1]
    sub x12, x12, x7
    stp x14, x12, [x0, #208]
    ldp w16, w11, [x3, #112]
    smull2 v31.2D, v16.4S, v8.4S
    ldp w15, w16, [x3, #136]
    ldp w8, w14, [x3, #128]
    ext v21.16B, v17.16B, v17.16B, #8
    smull2 v29.2D, v21.4S, v8.4S
    smull x11, w11, w16
    smlal v31.2D, v17.2S, v8.2S
    smaddl x5, w8, w15, x11
    smlal2 v31.2D, v17.4S, v7.4S
    ldp w12, w11, [x3, #120]
    ext v27.16B, v17.16B, v17.16B, #8
    smull x13, w8, w16
    smlal v29.2D, v27.2S, v8.2S
    smaddl x12, w14, w15, x13
    smaddl x6, w14, w11, x5
    umov x5, v31.d[0]
    add x17, x5, x7, lsl         #1
    umov x7, v31.d[1]
    sub x5, x6, x5
    sub x5, x5, x7
    stp x17, x5, [x0, #224]
    umov x5, v29.d[0]
    add x6, x5, x7, lsl       #1
    umov x7, v29.d[1]
    sub x4, x12, x5
    sub x14, x4, x7
    stp x6, x14, [x0, #240]
    ldp w16, w11, [x3, #128]
    smull2 v31.2D, v17.4S, v8.4S
    ldp w16, w13, [x3, #136]
    smull x16, w11, w13
    umov x5, v31.d[0]
    add x12, x5, x7, lsl       #1
    sub x6, x16, x5
    umov x7, v31.d[1]
    sub x16, x6, x7
    stp x12, x16, [x0, #256]
    lsl x7, x7, #1
    stp x7, xzr, [x0, #272]
    ret
.size .Lwk_rawleaf, .-.Lwk_rawleaf
.Lwk_return:
    add sp, sp, #2048
    add sp, sp, #2, lsl #12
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
