// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-large-campaign/65536/trial-0021/__2.sym.s; SHA-256: 68f62ca9ed6ebaa6f952556094d355b8ec0766eda9128ee8f4cadce7d9a4dcae
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v25", "v26", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_12288", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_8192"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_12288", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_8192", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 8, "region_live_gprs": ["x10", "x11", "x12", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 9.45, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 9.65, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 9.85, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 10.05, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 10.25, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}}], "region_vector_outputs": ["v25", "v26", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_12288", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_8192", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_65536bits__2", "note": "Exact integer convolution with fixed public NTT loops and signed lane bounds.", "parent": "mull_65536bits__0", "tags": "ntt, neon, dif-dit, tri32"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 10.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 20}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_65536bits__2
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_65536bits__0
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u4 l29 columns tile-ranges select-outer ld4 join-scale scale-tail pack4 paircarry direct-crt shift vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v28, v29, v30, v31
// Digits: 2048 unsigned radix-2^32; transform length: 4096.
// @wide-ntt-neon-pool: d8-d15
// Modulus 67084289; root 51217155; maximum spectrum magnitude 705097168; normalize sum after spans 512,32.
// Modulus 67043329; root 43517220; maximum spectrum magnitude 705851616; normalize sum after spans 512,32.
// Modulus 66994177; root 51249046; maximum spectrum magnitude 706752944; normalize sum after spans 512,32.

.text
.p2align 6
.global mul65536
.type mul65536, %function
mul65536:
    str x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #16, lsl #12
    add x3, sp, #0
    add x4, x3, #4, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_f0_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #8192
    adr x7, .Lwntt_f0_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #64
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #32
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #16
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #8
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #4
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #2
    adr x7, .Lwntt_i0_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    mov x9, #1
    adr x7, .Lwntt_i0_1024
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #4, lsl #12
    mov x9, #1024
    adr x7, .Lwntt_i0_pair4096
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_f1_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #8192
    adr x7, .Lwntt_f1_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #64
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #32
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #16
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #8
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #4
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #2
    adr x7, .Lwntt_i1_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    mov x9, #1
    adr x7, .Lwntt_i1_1024
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #8, lsl #12
    mov x9, #1024
    adr x7, .Lwntt_i1_pair4096
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_f2_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair4096
    mov x9, #1024
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #8192
    adr x7, .Lwntt_f2_1024
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #4
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111100
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #64
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #32
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #16
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #8
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #4
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #2
    adr x7, .Lwntt_i2_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    mov x9, #1
    adr x7, .Lwntt_i2_1024
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #1024
    adr x7, .Lwntt_i2_pair4096
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    add x8, x4, #4, lsl #12
    add x6, x4, #8, lsl #12
    mov x9, #16384
    bl .Lwntt_pack
    b .Lwntt_restore
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone0_begin:
                                               // Instructions:    39
                                               // Expected cycles: 9
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q24, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q10, [x5, #4096]                   // *............................. // @slothy:reads=["ntt_x5_4096"]
        ushr v9.4S, v24.4S, #26                // *.............................
        and v6.16B, v24.16B, v26.16B           // *.............................
        mla v6.4S, v9.4S, v25.4S               // .*............................
        ushr v9.4S, v10.4S, #26                // .*............................
        and v4.16B, v10.16B, v26.16B           // .*............................
        mla v4.4S, v9.4S, v25.4S               // .*............................
        ldp q0, q9, [x7, #0]                   // ..*...........................
        ldp q21, q2, [x7, #32]                 // ..*...........................
        ldp q22, q20, [x7, #64]                // ..*...........................
        mul v14.4S, v6.4S, v0.4S               // ..*...........................
        sqrdmulh v3.4S, v6.4S, v9.4S           // ...*..........................
        mls v14.4S, v3.4S, v28.4S              // ...*..........................
        mul v3.4S, v4.4S, v21.4S               // ...*..........................
        sqrdmulh v0.4S, v4.4S, v2.4S           // ...*..........................
        mls v3.4S, v0.4S, v28.4S               // ....*.........................
        add v9.4S, v6.4S, v4.4S                // ....*.........................
        sub v5.4S, v6.4S, v4.4S                // ....*.........................
        mul v6.4S, v5.4S, v22.4S               // ....*.........................
        sqrdmulh v10.4S, v5.4S, v20.4S         // .....*........................
        sub v12.4S, v14.4S, v3.4S              // .....*........................
        mls v6.4S, v10.4S, v28.4S              // .....*........................
        add v10.4S, v14.4S, v3.4S              // .....*........................
        mul v14.4S, v12.4S, v22.4S             // ......*.......................
        sqrdmulh v20.4S, v12.4S, v20.4S        // ......*.......................
        mls v14.4S, v20.4S, v28.4S             // ......*.......................
        zip1 v8.4S, v9.4S, v6.4S               // ......*.......................
        zip2 v12.4S, v9.4S, v6.4S              // .......*......................
        zip1 v5.4S, v10.4S, v14.4S             // .......*......................
        zip2 v4.4S, v10.4S, v14.4S             // .......*......................
        zip1 v24.2D, v8.2D, v5.2D              // .......*......................
        zip2 v19.2D, v8.2D, v5.2D              // ........*.....................
        zip1 v15.2D, v12.2D, v4.2D             // ........*.....................
        zip2 v5.2D, v12.2D, v4.2D              // ........*.....................
        str q24, [x6]                          // ........*..................... // @slothy:writes=["ntt_x6_0"]
        str q19, [x6, #16]                     // .........*.................... // @slothy:writes=["ntt_x6_16"]
        str q15, [x6, #32]                     // .........*.................... // @slothy:writes=["ntt_x6_32"]
        str q5, [x6, #48]                      // .........*.................... // @slothy:writes=["ntt_x6_48"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q24, [x5]                        // *..............................
        // ushr v9.4S, v24.4S, #26              // *..............................
        // and v6.16B, v24.16B, v26.16B         // *..............................
        // mla v6.4S, v9.4S, v25.4S             // .*.............................
        // ldr q10, [x5, #4096]                 // *..............................
        // ushr v9.4S, v10.4S, #26              // .*.............................
        // and v4.16B, v10.16B, v26.16B         // .*.............................
        // mla v4.4S, v9.4S, v25.4S             // .*.............................
        // ldp q0, q9, [x7, #0]                 // ..*............................
        // ldp q21, q2, [x7, #32]               // ..*............................
        // ldp q22, q20, [x7, #64]              // ..*............................
        // mul v14.4S, v6.4S, v0.4S             // ..*............................
        // sqrdmulh v3.4S, v6.4S, v9.4S         // ...*...........................
        // mls v14.4S, v3.4S, v28.4S            // ...*...........................
        // mul v3.4S, v4.4S, v21.4S             // ...*...........................
        // sqrdmulh v0.4S, v4.4S, v2.4S         // ...*...........................
        // mls v3.4S, v0.4S, v28.4S             // ....*..........................
        // add v9.4S, v6.4S, v4.4S              // ....*..........................
        // sub v5.4S, v6.4S, v4.4S              // ....*..........................
        // mul v6.4S, v5.4S, v22.4S             // ....*..........................
        // sqrdmulh v10.4S, v5.4S, v20.4S       // .....*.........................
        // mls v6.4S, v10.4S, v28.4S            // .....*.........................
        // add v10.4S, v14.4S, v3.4S            // .....*.........................
        // sub v12.4S, v14.4S, v3.4S            // .....*.........................
        // mul v14.4S, v12.4S, v22.4S           // ......*........................
        // sqrdmulh v20.4S, v12.4S, v20.4S      // ......*........................
        // mls v14.4S, v20.4S, v28.4S           // ......*........................
        // zip1 v8.4S, v9.4S, v6.4S             // ......*........................
        // zip2 v12.4S, v9.4S, v6.4S            // .......*.......................
        // zip1 v5.4S, v10.4S, v14.4S           // .......*.......................
        // zip2 v4.4S, v10.4S, v14.4S           // .......*.......................
        // zip1 v24.2D, v8.2D, v5.2D            // .......*.......................
        // zip2 v19.2D, v8.2D, v5.2D            // ........*......................
        // zip1 v15.2D, v12.2D, v4.2D           // ........*......................
        // zip2 v5.2D, v12.2D, v4.2D            // ........*......................
        // str q24, [x6]                        // ........*......................
        // str q19, [x6, #16]                   // .........*.....................
        // str q15, [x6, #32]                   // .........*.....................
        // str q5, [x6, #48]                    // .........*.....................

        slothy_zone0_end:
    add x5, x5, #16
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition0
    ret
.Lwntt_join_fused:

    // Return to natural coefficient order while performing the final two inverse layers.
        slothy_zone1_begin:
                                                          // Instructions:    34
                                                          // Expected cycles: 8
                                                          // Expected IPC:    4.25
                                                          //
                                                          // ----- cycle (expected) ------>
                                                          // 0                        25
                                                          // |------------------------|----
        ldp q24, q9, [x7, #64]                            // *.............................
        ld4 {v16.4S, v17.4S, v18.4S, v19.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        mul v10.4S, v17.4S, v24.4S                        // *.............................
        ldp q20, q1, [x7, #32]                            // *.............................
        ldp q3, q5, [x7, #0]                              // .*............................
        sqrdmulh v7.4S, v17.4S, v9.4S                     // .*............................
        mls v10.4S, v7.4S, v28.4S                         // .*............................
        add v15.4S, v16.4S, v10.4S                        // .*............................
        sub v27.4S, v16.4S, v10.4S                        // ..*...........................
        mul v23.4S, v19.4S, v24.4S                        // ..*...........................
        sqrdmulh v13.4S, v19.4S, v9.4S                    // ..*...........................
        mls v23.4S, v13.4S, v28.4S                        // ..*...........................
        add v22.4S, v18.4S, v23.4S                        // ...*..........................
        sub v7.4S, v18.4S, v23.4S                         // ...*..........................
        mul v19.4S, v15.4S, v30.4S                        // ...*..........................
        sqrdmulh v14.4S, v15.4S, v31.4S                   // ...*..........................
        mls v19.4S, v14.4S, v28.4S                        // ....*.........................
        sqrdmulh v2.4S, v27.4S, v31.4S                    // ....*.........................
        mul v15.4S, v27.4S, v30.4S                        // ....*.........................
        mul v23.4S, v22.4S, v3.4S                         // ....*.........................
        mls v15.4S, v2.4S, v28.4S                         // .....*........................
        sqrdmulh v2.4S, v22.4S, v5.4S                     // .....*........................
        mls v23.4S, v2.4S, v28.4S                         // .....*........................
        add v8.4S, v19.4S, v23.4S                         // .....*........................
        sub v5.4S, v19.4S, v23.4S                         // ......*.......................
        mul v14.4S, v7.4S, v20.4S                         // ......*.......................
        sqrdmulh v16.4S, v7.4S, v1.4S                     // ......*.......................
        mls v14.4S, v16.4S, v28.4S                        // ......*.......................
        add v21.4S, v15.4S, v14.4S                        // .......*......................
        sub v13.4S, v15.4S, v14.4S                        // .......*......................
        str q8, [x8]                                      // .......*...................... // @slothy:writes=["ntt_x8_0"]
        str q21, [x8, #4096]                              // .......*...................... // @slothy:writes=["ntt_x8_4096"]
        str q5, [x8, #8192]                               // ........*..................... // @slothy:writes=["ntt_x8_8192"]
        str q13, [x8, #12288]                             // ........*..................... // @slothy:writes=["ntt_x8_12288"]

                                                           // ------ cycle (expected) ------>
                                                           // 0                        25
                                                           // |------------------------|-----
        // ld4 {v16.4S, v17.4S, v18.4S, v19.4S}, [x5]      // *..............................
        // ldp q3, q5, [x7, #0]                            // .*.............................
        // ldp q20, q1, [x7, #32]                          // *..............................
        // ldp q24, q9, [x7, #64]                          // *..............................
        // mul v10.4S, v17.4S, v24.4S                      // *..............................
        // sqrdmulh v7.4S, v17.4S, v9.4S                   // .*.............................
        // mls v10.4S, v7.4S, v28.4S                       // .*.............................
        // add v15.4S, v16.4S, v10.4S                      // .*.............................
        // sub v27.4S, v16.4S, v10.4S                      // ..*............................
        // mul v23.4S, v19.4S, v24.4S                      // ..*............................
        // sqrdmulh v13.4S, v19.4S, v9.4S                  // ..*............................
        // mls v23.4S, v13.4S, v28.4S                      // ..*............................
        // add v22.4S, v18.4S, v23.4S                      // ...*...........................
        // sub v7.4S, v18.4S, v23.4S                       // ...*...........................
        // mul v19.4S, v15.4S, v30.4S                      // ...*...........................
        // sqrdmulh v14.4S, v15.4S, v31.4S                 // ...*...........................
        // mls v19.4S, v14.4S, v28.4S                      // ....*..........................
        // mul v15.4S, v27.4S, v30.4S                      // ....*..........................
        // sqrdmulh v2.4S, v27.4S, v31.4S                  // ....*..........................
        // mls v15.4S, v2.4S, v28.4S                       // .....*.........................
        // mul v23.4S, v22.4S, v3.4S                       // ....*..........................
        // sqrdmulh v2.4S, v22.4S, v5.4S                   // .....*.........................
        // mls v23.4S, v2.4S, v28.4S                       // .....*.........................
        // add v8.4S, v19.4S, v23.4S                       // .....*.........................
        // sub v5.4S, v19.4S, v23.4S                       // ......*........................
        // mul v14.4S, v7.4S, v20.4S                       // ......*........................
        // sqrdmulh v16.4S, v7.4S, v1.4S                   // ......*........................
        // mls v14.4S, v16.4S, v28.4S                      // ......*........................
        // add v21.4S, v15.4S, v14.4S                      // .......*.......................
        // sub v13.4S, v15.4S, v14.4S                      // .......*.......................
        // str q8, [x8]                                    // .......*.......................
        // str q21, [x8, #4096]                            // .......*.......................
        // str q5, [x8, #8192]                             // ........*......................
        // str q13, [x8, #12288]                           // ........*......................

        slothy_zone1_end:
    add x5, x5, #64
    add x8, x8, #16
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_join_fused
    ret
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone2_begin:
                                                 // Instructions:    38
                                                 // Expected cycles: 9
                                                 // Expected IPC:    4.22
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldr q4, [x5]                             // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q3, [x8]                             // *............................. // @slothy:reads=["ntt_x8_0"]
        sub v24.4S, v4.4S, v3.4S                 // *.............................
        ldr q10, [x7]                            // *............................. // @slothy:reads=["ntt_x7_0"]
        add v9.4S, v4.4S, v3.4S                  // .*............................
        mul v6.4S, v24.4S, v10.S[0]              // .*............................
        sqrdmulh v24.4S, v24.4S, v10.S[1]        // .*............................
        mls v6.4S, v24.4S, v28.4S                // .*............................
        str q9, [x5]                             // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q6, [x8]                             // ..*........................... // @slothy:writes=["ntt_x8_0"]
        ldr q4, [x5, #16]                        // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q12, [x8, #16]                       // ..*........................... // @slothy:reads=["ntt_x8_16"]
        add v24.4S, v4.4S, v12.4S                // ...*..........................
        sub v12.4S, v4.4S, v12.4S                // ...*..........................
        mul v14.4S, v12.4S, v10.S[2]             // ...*..........................
        sqrdmulh v9.4S, v12.4S, v10.S[3]         // ...*..........................
        mls v14.4S, v9.4S, v28.4S                // ....*.........................
        str q24, [x5, #16]                       // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q14, [x8, #16]                       // ....*......................... // @slothy:writes=["ntt_x8_16"]
        ldr q12, [x5, #32]                       // ....*......................... // @slothy:reads=["ntt_x5_32"]
        ldr q5, [x8, #32]                        // .....*........................ // @slothy:reads=["ntt_x8_32"]
        sub v13.4S, v12.4S, v5.4S                // .....*........................
        ldr q24, [x7, #16]                       // .....*........................ // @slothy:reads=["ntt_x7_16"]
        add v4.4S, v12.4S, v5.4S                 // .....*........................
        mul v6.4S, v13.4S, v24.S[0]              // ......*.......................
        sqrdmulh v3.4S, v13.4S, v24.S[1]         // ......*.......................
        mls v6.4S, v3.4S, v28.4S                 // ......*.......................
        str q4, [x5, #32]                        // ......*....................... // @slothy:writes=["ntt_x5_32"]
        str q6, [x8, #32]                        // .......*...................... // @slothy:writes=["ntt_x8_32"]
        ldr q18, [x5, #48]                       // .......*...................... // @slothy:reads=["ntt_x5_48"]
        ldr q20, [x8, #48]                       // .......*...................... // @slothy:reads=["ntt_x8_48"]
        add v10.4S, v18.4S, v20.4S               // .......*......................
        sub v18.4S, v18.4S, v20.4S               // ........*.....................
        mul v6.4S, v18.4S, v24.S[2]              // ........*.....................
        sqrdmulh v1.4S, v18.4S, v24.S[3]         // ........*.....................
        mls v6.4S, v1.4S, v28.4S                 // ........*.....................
        str q10, [x5, #48]                       // .........*.................... // @slothy:writes=["ntt_x5_48"]
        str q6, [x8, #48]                        // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                  // ------ cycle (expected) ------>
                                                  // 0                        25
                                                  // |------------------------|-----
        // ldr q10, [x7]                          // *..............................
        // ldr q4, [x5]                           // *..............................
        // ldr q3, [x8]                           // *..............................
        // add v9.4S, v4.4S, v3.4S                // .*.............................
        // sub v24.4S, v4.4S, v3.4S               // *..............................
        // mul v6.4S, v24.4S, v10.S[0]            // .*.............................
        // sqrdmulh v24.4S, v24.4S, v10.S[1]      // .*.............................
        // mls v6.4S, v24.4S, v28.4S              // .*.............................
        // str q9, [x5]                           // ..*............................
        // str q6, [x8]                           // ..*............................
        // ldr q4, [x5, #16]                      // ..*............................
        // ldr q12, [x8, #16]                     // ..*............................
        // add v24.4S, v4.4S, v12.4S              // ...*...........................
        // sub v12.4S, v4.4S, v12.4S              // ...*...........................
        // mul v14.4S, v12.4S, v10.S[2]           // ...*...........................
        // sqrdmulh v9.4S, v12.4S, v10.S[3]       // ...*...........................
        // mls v14.4S, v9.4S, v28.4S              // ....*..........................
        // str q24, [x5, #16]                     // ....*..........................
        // str q14, [x8, #16]                     // ....*..........................
        // ldr q24, [x7, #16]                     // .....*.........................
        // ldr q12, [x5, #32]                     // ....*..........................
        // ldr q5, [x8, #32]                      // .....*.........................
        // add v4.4S, v12.4S, v5.4S               // .....*.........................
        // sub v13.4S, v12.4S, v5.4S              // .....*.........................
        // mul v6.4S, v13.4S, v24.S[0]            // ......*........................
        // sqrdmulh v3.4S, v13.4S, v24.S[1]       // ......*........................
        // mls v6.4S, v3.4S, v28.4S               // ......*........................
        // str q4, [x5, #32]                      // ......*........................
        // str q6, [x8, #32]                      // .......*.......................
        // ldr q18, [x5, #48]                     // .......*.......................
        // ldr q20, [x8, #48]                     // .......*.......................
        // add v10.4S, v18.4S, v20.4S             // .......*.......................
        // sub v18.4S, v18.4S, v20.4S             // ........*......................
        // mul v6.4S, v18.4S, v24.S[2]            // ........*......................
        // sqrdmulh v1.4S, v18.4S, v24.S[3]       // ........*......................
        // mls v6.4S, v1.4S, v28.4S               // ........*......................
        // str q10, [x5, #48]                     // .........*.....................
        // str q6, [x8, #48]                      // .........*.....................

        slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_group
    ret
.Lwntt_forward_reduced:
    mov x12, x7
.Lwntt_forward_reduced_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone3_begin:
                                                 // Instructions:    46
                                                 // Expected cycles: 11
                                                 // Expected IPC:    4.18
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldr q9, [x5]                             // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q8, [x8]                             // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q0, [x7]                             // *............................. // @slothy:reads=["ntt_x7_0"]
        add v6.4S, v9.4S, v8.4S                  // *.............................
        sub v4.4S, v9.4S, v8.4S                  // .*............................
        mul v14.4S, v4.4S, v0.S[0]               // .*............................
        sqrdmulh v2.4S, v4.4S, v0.S[1]           // .*............................
        mls v14.4S, v2.4S, v28.4S                // .*............................
        srshr v24.4S, v6.4S, #26                 // ..*...........................
        mls v6.4S, v24.4S, v28.4S                // ..*...........................
        str q6, [x5]                             // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q14, [x8]                            // ..*........................... // @slothy:writes=["ntt_x8_0"]
        ldr q14, [x5, #16]                       // ...*.......................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x8, #16]                        // ...*.......................... // @slothy:reads=["ntt_x8_16"]
        add v3.4S, v14.4S, v7.4S                 // ...*..........................
        sub v24.4S, v14.4S, v7.4S                // ...*..........................
        mul v4.4S, v24.4S, v0.S[2]               // ....*.........................
        sqrdmulh v20.4S, v24.4S, v0.S[3]         // ....*.........................
        mls v4.4S, v20.4S, v28.4S                // ....*.........................
        srshr v20.4S, v3.4S, #26                 // ....*.........................
        mls v3.4S, v20.4S, v28.4S                // .....*........................
        str q3, [x5, #16]                        // .....*........................ // @slothy:writes=["ntt_x5_16"]
        str q4, [x8, #16]                        // .....*........................ // @slothy:writes=["ntt_x8_16"]
        ldr q11, [x5, #32]                       // .....*........................ // @slothy:reads=["ntt_x5_32"]
        ldr q6, [x8, #32]                        // ......*....................... // @slothy:reads=["ntt_x8_32"]
        ldr q18, [x7, #16]                       // ......*....................... // @slothy:reads=["ntt_x7_16"]
        add v14.4S, v11.4S, v6.4S                // ......*.......................
        sub v20.4S, v11.4S, v6.4S                // ......*.......................
        mul v9.4S, v20.4S, v18.S[0]              // .......*......................
        sqrdmulh v15.4S, v20.4S, v18.S[1]        // .......*......................
        mls v9.4S, v15.4S, v28.4S                // .......*......................
        srshr v20.4S, v14.4S, #26                // .......*......................
        mls v14.4S, v20.4S, v28.4S               // ........*.....................
        str q14, [x5, #32]                       // ........*..................... // @slothy:writes=["ntt_x5_32"]
        str q9, [x8, #32]                        // ........*..................... // @slothy:writes=["ntt_x8_32"]
        ldr q27, [x5, #48]                       // ........*..................... // @slothy:reads=["ntt_x5_48"]
        ldr q1, [x8, #48]                        // .........*.................... // @slothy:reads=["ntt_x8_48"]
        add v6.4S, v27.4S, v1.4S                 // .........*....................
        sub v10.4S, v27.4S, v1.4S                // .........*....................
        mul v4.4S, v10.4S, v18.S[2]              // .........*....................
        sqrdmulh v12.4S, v10.4S, v18.S[3]        // ..........*...................
        mls v4.4S, v12.4S, v28.4S                // ..........*...................
        srshr v9.4S, v6.4S, #26                  // ..........*...................
        mls v6.4S, v9.4S, v28.4S                 // ..........*...................
        str q6, [x5, #48]                        // ...........*.................. // @slothy:writes=["ntt_x5_48"]
        str q4, [x8, #48]                        // ...........*.................. // @slothy:writes=["ntt_x8_48"]

                                                  // ------ cycle (expected) ------>
                                                  // 0                        25
                                                  // |------------------------|-----
        // ldr q0, [x7]                           // *..............................
        // ldr q9, [x5]                           // *..............................
        // ldr q8, [x8]                           // *..............................
        // add v6.4S, v9.4S, v8.4S                // *..............................
        // sub v4.4S, v9.4S, v8.4S                // .*.............................
        // mul v14.4S, v4.4S, v0.S[0]             // .*.............................
        // sqrdmulh v2.4S, v4.4S, v0.S[1]         // .*.............................
        // mls v14.4S, v2.4S, v28.4S              // .*.............................
        // srshr v24.4S, v6.4S, #26               // ..*............................
        // mls v6.4S, v24.4S, v28.4S              // ..*............................
        // str q6, [x5]                           // ..*............................
        // str q14, [x8]                          // ..*............................
        // ldr q14, [x5, #16]                     // ...*...........................
        // ldr q7, [x8, #16]                      // ...*...........................
        // add v3.4S, v14.4S, v7.4S               // ...*...........................
        // sub v24.4S, v14.4S, v7.4S              // ...*...........................
        // mul v4.4S, v24.4S, v0.S[2]             // ....*..........................
        // sqrdmulh v20.4S, v24.4S, v0.S[3]       // ....*..........................
        // mls v4.4S, v20.4S, v28.4S              // ....*..........................
        // srshr v20.4S, v3.4S, #26               // ....*..........................
        // mls v3.4S, v20.4S, v28.4S              // .....*.........................
        // str q3, [x5, #16]                      // .....*.........................
        // str q4, [x8, #16]                      // .....*.........................
        // ldr q18, [x7, #16]                     // ......*........................
        // ldr q11, [x5, #32]                     // .....*.........................
        // ldr q6, [x8, #32]                      // ......*........................
        // add v14.4S, v11.4S, v6.4S              // ......*........................
        // sub v20.4S, v11.4S, v6.4S              // ......*........................
        // mul v9.4S, v20.4S, v18.S[0]            // .......*.......................
        // sqrdmulh v15.4S, v20.4S, v18.S[1]      // .......*.......................
        // mls v9.4S, v15.4S, v28.4S              // .......*.......................
        // srshr v20.4S, v14.4S, #26              // .......*.......................
        // mls v14.4S, v20.4S, v28.4S             // ........*......................
        // str q14, [x5, #32]                     // ........*......................
        // str q9, [x8, #32]                      // ........*......................
        // ldr q27, [x5, #48]                     // ........*......................
        // ldr q1, [x8, #48]                      // .........*.....................
        // add v6.4S, v27.4S, v1.4S               // .........*.....................
        // sub v10.4S, v27.4S, v1.4S              // .........*.....................
        // mul v4.4S, v10.4S, v18.S[2]            // .........*.....................
        // sqrdmulh v12.4S, v10.4S, v18.S[3]      // ..........*....................
        // mls v4.4S, v12.4S, v28.4S              // ..........*....................
        // srshr v9.4S, v6.4S, #26                // ..........*....................
        // mls v6.4S, v9.4S, v28.4S               // ..........*....................
        // str q6, [x5, #48]                      // ...........*...................
        // str q4, [x8, #48]                      // ...........*...................

        slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_reduced_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_reduced_group
    ret
.Lwntt_inverse:
    mov x12, x7
.Lwntt_inverse_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone4_begin:
                                                // Instructions:    38
                                                // Expected cycles: 9
                                                // Expected IPC:    4.22
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q10, [x7]                           // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q3, [x8]                            // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q9, [x5]                            // *............................. // @slothy:reads=["ntt_x5_0"]
        mul v6.4S, v3.4S, v10.S[0]              // *.............................
        sqrdmulh v24.4S, v3.4S, v10.S[1]        // .*............................
        mls v6.4S, v24.4S, v28.4S               // .*............................
        add v14.4S, v9.4S, v6.4S                // .*............................
        sub v0.4S, v9.4S, v6.4S                 // .*............................
        str q14, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q0, [x8]                            // ..*........................... // @slothy:writes=["ntt_x8_0"]
        ldr q4, [x5, #16]                       // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q24, [x8, #16]                      // ..*........................... // @slothy:reads=["ntt_x8_16"]
        mul v6.4S, v24.4S, v10.S[2]             // ...*..........................
        sqrdmulh v2.4S, v24.4S, v10.S[3]        // ...*..........................
        mls v6.4S, v2.4S, v28.4S                // ...*..........................
        add v3.4S, v4.4S, v6.4S                 // ...*..........................
        sub v8.4S, v4.4S, v6.4S                 // ....*.........................
        str q3, [x5, #16]                       // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q8, [x8, #16]                       // ....*......................... // @slothy:writes=["ntt_x8_16"]
        ldr q0, [x7, #16]                       // ....*......................... // @slothy:reads=["ntt_x7_16"]
        ldr q20, [x8, #32]                      // .....*........................ // @slothy:reads=["ntt_x8_32"]
        ldr q10, [x5, #32]                      // .....*........................ // @slothy:reads=["ntt_x5_32"]
        sqrdmulh v18.4S, v20.4S, v0.S[1]        // .....*........................
        mul v14.4S, v20.4S, v0.S[0]             // .....*........................
        mls v14.4S, v18.4S, v28.4S              // ......*.......................
        add v19.4S, v10.4S, v14.4S              // ......*.......................
        sub v24.4S, v10.4S, v14.4S              // ......*.......................
        str q19, [x5, #32]                      // ......*....................... // @slothy:writes=["ntt_x5_32"]
        str q24, [x8, #32]                      // .......*...................... // @slothy:writes=["ntt_x8_32"]
        ldr q14, [x5, #48]                      // .......*...................... // @slothy:reads=["ntt_x5_48"]
        ldr q23, [x8, #48]                      // .......*...................... // @slothy:reads=["ntt_x8_48"]
        mul v4.4S, v23.4S, v0.S[2]              // .......*......................
        sqrdmulh v24.4S, v23.4S, v0.S[3]        // ........*.....................
        mls v4.4S, v24.4S, v28.4S               // ........*.....................
        add v1.4S, v14.4S, v4.4S                // ........*.....................
        sub v10.4S, v14.4S, v4.4S               // ........*.....................
        str q1, [x5, #48]                       // .........*.................... // @slothy:writes=["ntt_x5_48"]
        str q10, [x8, #48]                      // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                 // ------ cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|-----
        // ldr q10, [x7]                         // *..............................
        // ldr q9, [x5]                          // *..............................
        // ldr q3, [x8]                          // *..............................
        // mul v6.4S, v3.4S, v10.S[0]            // *..............................
        // sqrdmulh v24.4S, v3.4S, v10.S[1]      // .*.............................
        // mls v6.4S, v24.4S, v28.4S             // .*.............................
        // add v14.4S, v9.4S, v6.4S              // .*.............................
        // sub v0.4S, v9.4S, v6.4S               // .*.............................
        // str q14, [x5]                         // ..*............................
        // str q0, [x8]                          // ..*............................
        // ldr q4, [x5, #16]                     // ..*............................
        // ldr q24, [x8, #16]                    // ..*............................
        // mul v6.4S, v24.4S, v10.S[2]           // ...*...........................
        // sqrdmulh v2.4S, v24.4S, v10.S[3]      // ...*...........................
        // mls v6.4S, v2.4S, v28.4S              // ...*...........................
        // add v3.4S, v4.4S, v6.4S               // ...*...........................
        // sub v8.4S, v4.4S, v6.4S               // ....*..........................
        // str q3, [x5, #16]                     // ....*..........................
        // str q8, [x8, #16]                     // ....*..........................
        // ldr q0, [x7, #16]                     // ....*..........................
        // ldr q10, [x5, #32]                    // .....*.........................
        // ldr q20, [x8, #32]                    // .....*.........................
        // mul v14.4S, v20.4S, v0.S[0]           // .....*.........................
        // sqrdmulh v18.4S, v20.4S, v0.S[1]      // .....*.........................
        // mls v14.4S, v18.4S, v28.4S            // ......*........................
        // add v19.4S, v10.4S, v14.4S            // ......*........................
        // sub v24.4S, v10.4S, v14.4S            // ......*........................
        // str q19, [x5, #32]                    // ......*........................
        // str q24, [x8, #32]                    // .......*.......................
        // ldr q14, [x5, #48]                    // .......*.......................
        // ldr q23, [x8, #48]                    // .......*.......................
        // mul v4.4S, v23.4S, v0.S[2]            // .......*.......................
        // sqrdmulh v24.4S, v23.4S, v0.S[3]      // ........*......................
        // mls v4.4S, v24.4S, v28.4S             // ........*......................
        // add v1.4S, v14.4S, v4.4S              // ........*......................
        // sub v10.4S, v14.4S, v4.4S             // ........*......................
        // str q1, [x5, #48]                     // .........*.....................
        // str q10, [x8, #48]                    // .........*.....................

        slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_00000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone5_begin:
                                                 // Instructions:    189
                                                 // Expected cycles: 47
                                                 // Expected IPC:    4.02
                                                 //
                                                 // -------------- cycle (expected) -------------->
                                                 // 0                        25
                                                 // |------------------------|---------------------
        ldr d10, [x7]                            // *.............................................. // @slothy:reads=["ntt_x7_0"]
        ldr d0, [x7, #8]                         // *.............................................. // @slothy:reads=["ntt_x7_8"]
        ldr d22, [x7, #16]                       // *.............................................. // @slothy:reads=["ntt_x7_16"]
        ldr d27, [x7, #24]                       // *.............................................. // @slothy:reads=["ntt_x7_24"]
        ldr q21, [x5]                            // .*............................................. // @slothy:reads=["ntt_x5_0"]
        ldr q13, [x5, #64]                       // .*............................................. // @slothy:reads=["ntt_x5_64"]
        ldr q20, [x5, #16]                       // .*............................................. // @slothy:reads=["ntt_x5_16"]
        ldr q1, [x5, #80]                        // .*............................................. // @slothy:reads=["ntt_x5_80"]
        ldr d5, [x7, #32]                        // ..*............................................ // @slothy:reads=["ntt_x7_32"]
        ldr d12, [x7, #40]                       // ..*............................................ // @slothy:reads=["ntt_x7_40"]
        ldr d18, [x7, #48]                       // ..*............................................ // @slothy:reads=["ntt_x7_48"]
        ldr d23, [x7, #56]                       // ..*............................................ // @slothy:reads=["ntt_x7_56"]
        ldr q16, [x5, #32]                       // ...*........................................... // @slothy:reads=["ntt_x5_32"]
        ldr q3, [x5, #48]                        // ...*........................................... // @slothy:reads=["ntt_x5_48"]
        add v15.4S, v21.4S, v13.4S               // ...*...........................................
        sub v19.4S, v21.4S, v13.4S               // ...*...........................................
        ldr q17, [x5, #96]                       // ....*.......................................... // @slothy:reads=["ntt_x5_96"]
        ldr q11, [x5, #112]                      // ....*.......................................... // @slothy:reads=["ntt_x5_112"]
        add v21.4S, v20.4S, v1.4S                // ....*..........................................
        sub v1.4S, v20.4S, v1.4S                 // ....*..........................................
        mul v6.4S, v1.4S, v10.S[0]               // .....*.........................................
        sqrdmulh v4.4S, v1.4S, v10.S[1]          // .....*.........................................
        mls v6.4S, v4.4S, v28.4S                 // .....*.........................................
        add v2.4S, v16.4S, v17.4S                // .....*.........................................
        sub v1.4S, v16.4S, v17.4S                // ......*........................................
        mul v4.4S, v1.4S, v0.S[0]                // ......*........................................
        sqrdmulh v1.4S, v1.4S, v0.S[1]           // ......*........................................
        mls v4.4S, v1.4S, v28.4S                 // ......*........................................
        add v17.4S, v3.4S, v11.4S                // .......*.......................................
        sub v16.4S, v3.4S, v11.4S                // .......*.......................................
        mul v14.4S, v16.4S, v22.S[0]             // .......*.......................................
        sqrdmulh v1.4S, v16.4S, v22.S[1]         // .......*.......................................
        mls v14.4S, v1.4S, v28.4S                // ........*......................................
        add v11.4S, v15.4S, v2.4S                // ........*......................................
        sub v15.4S, v15.4S, v2.4S                // ........*......................................
        add v16.4S, v21.4S, v17.4S               // ........*......................................
        sub v21.4S, v21.4S, v17.4S               // .........*.....................................
        mul v3.4S, v21.4S, v27.S[0]              // .........*.....................................
        sqrdmulh v24.4S, v21.4S, v27.S[1]        // .........*.....................................
        mls v3.4S, v24.4S, v28.4S                // .........*.....................................
        add v13.4S, v19.4S, v4.4S                // ..........*....................................
        sub v17.4S, v19.4S, v4.4S                // ..........*....................................
        add v1.4S, v6.4S, v14.4S                 // ..........*....................................
        sub v2.4S, v6.4S, v14.4S                 // ..........*....................................
        mul v14.4S, v2.4S, v27.S[0]              // ...........*...................................
        sqrdmulh v19.4S, v2.4S, v27.S[1]         // ...........*...................................
        mls v14.4S, v19.4S, v28.4S               // ...........*...................................
        add v24.4S, v11.4S, v16.4S               // ...........*...................................
        sub v7.4S, v11.4S, v16.4S                // ............*..................................
        add v6.4S, v15.4S, v3.4S                 // ............*..................................
        sub v4.4S, v15.4S, v3.4S                 // ............*..................................
        add v3.4S, v13.4S, v1.4S                 // ............*..................................
        sub v20.4S, v13.4S, v1.4S                // .............*.................................
        add v2.4S, v17.4S, v14.4S                // .............*.................................
        sub v8.4S, v17.4S, v14.4S                // .............*.................................
        ldr q16, [x8]                            // .............*................................. // @slothy:reads=["ntt_x8_0"]
        ldr q9, [x8, #16]                        // ..............*................................ // @slothy:reads=["ntt_x8_16"]
        ldr q14, [x8, #32]                       // ..............*................................ // @slothy:reads=["ntt_x8_32"]
        ldr q11, [x8, #48]                       // ..............*................................ // @slothy:reads=["ntt_x8_48"]
        ldr q21, [x8, #64]                       // ..............*................................ // @slothy:reads=["ntt_x8_64"]
        ldr q1, [x8, #80]                        // ...............*............................... // @slothy:reads=["ntt_x8_80"]
        ldr q17, [x8, #96]                       // ...............*............................... // @slothy:reads=["ntt_x8_96"]
        ldr q19, [x8, #112]                      // ...............*............................... // @slothy:reads=["ntt_x8_112"]
        add v15.4S, v16.4S, v21.4S               // ...............*...............................
        sub v13.4S, v16.4S, v21.4S               // ................*..............................
        add v16.4S, v9.4S, v1.4S                 // ................*..............................
        sub v1.4S, v9.4S, v1.4S                  // ................*..............................
        mul v9.4S, v1.4S, v10.S[0]               // ................*..............................
        sqrdmulh v1.4S, v1.4S, v10.S[1]          // .................*.............................
        mls v9.4S, v1.4S, v28.4S                 // .................*.............................
        add v21.4S, v14.4S, v17.4S               // .................*.............................
        sub v1.4S, v14.4S, v17.4S                // .................*.............................
        mul v10.4S, v1.4S, v0.S[0]               // ..................*............................
        sqrdmulh v1.4S, v1.4S, v0.S[1]           // ..................*............................
        mls v10.4S, v1.4S, v28.4S                // ..................*............................
        add v17.4S, v11.4S, v19.4S               // ..................*............................
        sub v1.4S, v11.4S, v19.4S                // ...................*...........................
        mul v0.4S, v1.4S, v22.S[0]               // ...................*...........................
        sqrdmulh v1.4S, v1.4S, v22.S[1]          // ...................*...........................
        mls v0.4S, v1.4S, v28.4S                 // ...................*...........................
        add v11.4S, v15.4S, v21.4S               // ....................*..........................
        sub v19.4S, v15.4S, v21.4S               // ....................*..........................
        add v21.4S, v16.4S, v17.4S               // ....................*..........................
        sub v1.4S, v16.4S, v17.4S                // ....................*..........................
        mul v14.4S, v1.4S, v27.S[0]              // .....................*.........................
        sqrdmulh v1.4S, v1.4S, v27.S[1]          // .....................*.........................
        mls v14.4S, v1.4S, v28.4S                // .....................*.........................
        add v15.4S, v13.4S, v10.4S               // .....................*.........................
        sub v16.4S, v13.4S, v10.4S               // ......................*........................
        add v17.4S, v9.4S, v0.4S                 // ......................*........................
        sub v1.4S, v9.4S, v0.4S                  // ......................*........................
        mul v0.4S, v1.4S, v27.S[0]               // ......................*........................
        sqrdmulh v1.4S, v1.4S, v27.S[1]          // .......................*.......................
        mls v0.4S, v1.4S, v28.4S                 // .......................*.......................
        add v1.4S, v11.4S, v21.4S                // .......................*.......................
        sub v21.4S, v11.4S, v21.4S               // .......................*.......................
        add v22.4S, v19.4S, v14.4S               // ........................*......................
        sub v13.4S, v19.4S, v14.4S               // ........................*......................
        add v11.4S, v15.4S, v17.4S               // ........................*......................
        sub v19.4S, v15.4S, v17.4S               // ........................*......................
        add v15.4S, v16.4S, v0.4S                // .........................*.....................
        sqdmulh v17.4S, v24.4S, v1.4S            // .........................*.....................
        sub v16.4S, v16.4S, v0.4S                // .........................*.....................
        mul v1.4S, v1.4S, v29.4S                 // .........................*.....................
        mul v1.4S, v1.4S, v24.4S                 // ..........................*....................
        sqdmulh v1.4S, v1.4S, v28.4S             // ..........................*....................
        shsub v27.4S, v17.4S, v1.4S              // ..........................*....................
        mul v1.4S, v21.4S, v29.4S                // ..........................*....................
        sqdmulh v17.4S, v7.4S, v21.4S            // ...........................*...................
        mul v1.4S, v1.4S, v7.4S                  // ...........................*...................
        sqdmulh v1.4S, v1.4S, v28.4S             // ...........................*...................
        shsub v21.4S, v17.4S, v1.4S              // ...........................*...................
        sqdmulh v17.4S, v6.4S, v22.4S            // ............................*..................
        mul v1.4S, v22.4S, v29.4S                // ............................*..................
        mul v1.4S, v1.4S, v6.4S                  // ............................*..................
        sqdmulh v1.4S, v1.4S, v28.4S             // ............................*..................
        shsub v7.4S, v17.4S, v1.4S               // .............................*.................
        sqdmulh v17.4S, v4.4S, v13.4S            // .............................*.................
        mul v1.4S, v13.4S, v29.4S                // .............................*.................
        mul v1.4S, v1.4S, v4.4S                  // .............................*.................
        sqdmulh v1.4S, v1.4S, v28.4S             // ..............................*................
        shsub v13.4S, v17.4S, v1.4S              // ..............................*................
        sqdmulh v17.4S, v3.4S, v11.4S            // ..............................*................
        mul v1.4S, v11.4S, v29.4S                // ..............................*................
        mul v1.4S, v1.4S, v3.4S                  // ...............................*...............
        sqdmulh v1.4S, v1.4S, v28.4S             // ...............................*...............
        shsub v22.4S, v17.4S, v1.4S              // ...............................*...............
        sqdmulh v17.4S, v20.4S, v19.4S           // ...............................*...............
        mul v1.4S, v19.4S, v29.4S                // ................................*..............
        mul v1.4S, v1.4S, v20.4S                 // ................................*..............
        sqdmulh v1.4S, v1.4S, v28.4S             // ................................*..............
        shsub v11.4S, v17.4S, v1.4S              // ................................*..............
        sqdmulh v17.4S, v2.4S, v15.4S            // .................................*.............
        mul v1.4S, v15.4S, v29.4S                // .................................*.............
        mul v1.4S, v1.4S, v2.4S                  // .................................*.............
        sqdmulh v1.4S, v1.4S, v28.4S             // .................................*.............
        shsub v19.4S, v17.4S, v1.4S              // ..................................*............
        sqdmulh v17.4S, v8.4S, v16.4S            // ..................................*............
        mul v1.4S, v16.4S, v29.4S                // ..................................*............
        mul v1.4S, v1.4S, v8.4S                  // ..................................*............
        sqdmulh v1.4S, v1.4S, v28.4S             // ...................................*...........
        shsub v15.4S, v17.4S, v1.4S              // ...................................*...........
        add v16.4S, v27.4S, v21.4S               // ...................................*...........
        sub v27.4S, v27.4S, v21.4S               // ...................................*...........
        add v21.4S, v7.4S, v13.4S                // ....................................*..........
        sub v1.4S, v7.4S, v13.4S                 // ....................................*..........
        add v13.4S, v22.4S, v11.4S               // ....................................*..........
        sub v11.4S, v22.4S, v11.4S               // ....................................*..........
        add v17.4S, v19.4S, v15.4S               // .....................................*.........
        sub v19.4S, v19.4S, v15.4S               // .....................................*.........
        add v15.4S, v16.4S, v21.4S               // .....................................*.........
        sub v22.4S, v16.4S, v21.4S               // .....................................*.........
        mul v8.4S, v1.4S, v23.S[0]               // ......................................*........
        sqrdmulh v1.4S, v1.4S, v23.S[1]          // ......................................*........
        mls v8.4S, v1.4S, v28.4S                 // ......................................*........
        add v16.4S, v27.4S, v8.4S                // ......................................*........
        sub v27.4S, v27.4S, v8.4S                // .......................................*.......
        add v21.4S, v13.4S, v17.4S               // .......................................*.......
        sub v17.4S, v13.4S, v17.4S               // .......................................*.......
        mul v20.4S, v19.4S, v23.S[0]             // .......................................*.......
        sqrdmulh v1.4S, v19.4S, v23.S[1]         // ........................................*......
        mls v20.4S, v1.4S, v28.4S                // ........................................*......
        add v1.4S, v11.4S, v20.4S                // ........................................*......
        sub v13.4S, v11.4S, v20.4S               // ........................................*......
        add v11.4S, v15.4S, v21.4S               // .........................................*.....
        sub v19.4S, v15.4S, v21.4S               // .........................................*.....
        mul v23.4S, v1.4S, v5.S[0]               // .........................................*.....
        sqrdmulh v1.4S, v1.4S, v5.S[1]           // .........................................*.....
        mls v23.4S, v1.4S, v28.4S                // ..........................................*....
        add v15.4S, v16.4S, v23.4S               // ..........................................*....
        sub v16.4S, v16.4S, v23.4S               // ..........................................*....
        mul v5.4S, v17.4S, v12.S[0]              // ..........................................*....
        sqrdmulh v1.4S, v17.4S, v12.S[1]         // ...........................................*...
        mls v5.4S, v1.4S, v28.4S                 // ...........................................*...
        add v21.4S, v22.4S, v5.4S                // ...........................................*...
        sub v17.4S, v22.4S, v5.4S                // ...........................................*...
        mul v0.4S, v13.4S, v18.S[0]              // ............................................*..
        sqrdmulh v1.4S, v13.4S, v18.S[1]         // ............................................*..
        mls v0.4S, v1.4S, v28.4S                 // ............................................*..
        add v1.4S, v27.4S, v0.4S                 // ............................................*..
        sub v22.4S, v27.4S, v0.4S                // .............................................*.
        str q11, [x5]                            // .............................................*. // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #16]                       // .............................................*. // @slothy:writes=["ntt_x5_16"]
        str q21, [x5, #32]                       // .............................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                        // ..............................................* // @slothy:writes=["ntt_x5_48"]
        str q19, [x5, #64]                       // ..............................................* // @slothy:writes=["ntt_x5_64"]
        str q16, [x5, #80]                       // ..............................................* // @slothy:writes=["ntt_x5_80"]
        str q17, [x5, #96]                       // ..............................................* // @slothy:writes=["ntt_x5_96"]
        str q22, [x5, #112]                      // ...............................................* // @slothy:writes=["ntt_x5_112"]

                                                  // -------------- cycle (expected) --------------->
                                                  // 0                        25
                                                  // |------------------------|----------------------
        // ldr d10, [x7]                          // *...............................................
        // ldr d0, [x7, #8]                       // *...............................................
        // ldr d22, [x7, #16]                     // *...............................................
        // ldr d27, [x7, #24]                     // *...............................................
        // ldr d5, [x7, #32]                      // ..*.............................................
        // ldr d12, [x7, #40]                     // ..*.............................................
        // ldr d18, [x7, #48]                     // ..*.............................................
        // ldr d23, [x7, #56]                     // ..*.............................................
        // ldr q21, [x5]                          // .*..............................................
        // ldr q20, [x5, #16]                     // .*..............................................
        // ldr q16, [x5, #32]                     // ...*............................................
        // ldr q3, [x5, #48]                      // ...*............................................
        // ldr q13, [x5, #64]                     // .*..............................................
        // ldr q1, [x5, #80]                      // .*..............................................
        // ldr q17, [x5, #96]                     // ....*...........................................
        // ldr q11, [x5, #112]                    // ....*...........................................
        // add v15.4S, v21.4S, v13.4S             // ...*............................................
        // sub v19.4S, v21.4S, v13.4S             // ...*............................................
        // add v21.4S, v20.4S, v1.4S              // ....*...........................................
        // sub v1.4S, v20.4S, v1.4S               // ....*...........................................
        // mul v6.4S, v1.4S, v10.S[0]             // .....*..........................................
        // sqrdmulh v4.4S, v1.4S, v10.S[1]        // .....*..........................................
        // mls v6.4S, v4.4S, v28.4S               // .....*..........................................
        // add v2.4S, v16.4S, v17.4S              // .....*..........................................
        // sub v1.4S, v16.4S, v17.4S              // ......*.........................................
        // mul v4.4S, v1.4S, v0.S[0]              // ......*.........................................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]         // ......*.........................................
        // mls v4.4S, v1.4S, v28.4S               // ......*.........................................
        // add v17.4S, v3.4S, v11.4S              // .......*........................................
        // sub v16.4S, v3.4S, v11.4S              // .......*........................................
        // mul v14.4S, v16.4S, v22.S[0]           // .......*........................................
        // sqrdmulh v1.4S, v16.4S, v22.S[1]       // .......*........................................
        // mls v14.4S, v1.4S, v28.4S              // ........*.......................................
        // add v11.4S, v15.4S, v2.4S              // ........*.......................................
        // sub v15.4S, v15.4S, v2.4S              // ........*.......................................
        // add v16.4S, v21.4S, v17.4S             // ........*.......................................
        // sub v21.4S, v21.4S, v17.4S             // .........*......................................
        // mul v3.4S, v21.4S, v27.S[0]            // .........*......................................
        // sqrdmulh v24.4S, v21.4S, v27.S[1]      // .........*......................................
        // mls v3.4S, v24.4S, v28.4S              // .........*......................................
        // add v13.4S, v19.4S, v4.4S              // ..........*.....................................
        // sub v17.4S, v19.4S, v4.4S              // ..........*.....................................
        // add v1.4S, v6.4S, v14.4S               // ..........*.....................................
        // sub v2.4S, v6.4S, v14.4S               // ..........*.....................................
        // mul v14.4S, v2.4S, v27.S[0]            // ...........*....................................
        // sqrdmulh v19.4S, v2.4S, v27.S[1]       // ...........*....................................
        // mls v14.4S, v19.4S, v28.4S             // ...........*....................................
        // add v24.4S, v11.4S, v16.4S             // ...........*....................................
        // sub v7.4S, v11.4S, v16.4S              // ............*...................................
        // add v6.4S, v15.4S, v3.4S               // ............*...................................
        // sub v4.4S, v15.4S, v3.4S               // ............*...................................
        // add v3.4S, v13.4S, v1.4S               // ............*...................................
        // sub v20.4S, v13.4S, v1.4S              // .............*..................................
        // add v2.4S, v17.4S, v14.4S              // .............*..................................
        // sub v8.4S, v17.4S, v14.4S              // .............*..................................
        // ldr q16, [x8]                          // .............*..................................
        // ldr q9, [x8, #16]                      // ..............*.................................
        // ldr q14, [x8, #32]                     // ..............*.................................
        // ldr q11, [x8, #48]                     // ..............*.................................
        // ldr q21, [x8, #64]                     // ..............*.................................
        // ldr q1, [x8, #80]                      // ...............*................................
        // ldr q17, [x8, #96]                     // ...............*................................
        // ldr q19, [x8, #112]                    // ...............*................................
        // add v15.4S, v16.4S, v21.4S             // ...............*................................
        // sub v13.4S, v16.4S, v21.4S             // ................*...............................
        // add v16.4S, v9.4S, v1.4S               // ................*...............................
        // sub v1.4S, v9.4S, v1.4S                // ................*...............................
        // mul v9.4S, v1.4S, v10.S[0]             // ................*...............................
        // sqrdmulh v1.4S, v1.4S, v10.S[1]        // .................*..............................
        // mls v9.4S, v1.4S, v28.4S               // .................*..............................
        // add v21.4S, v14.4S, v17.4S             // .................*..............................
        // sub v1.4S, v14.4S, v17.4S              // .................*..............................
        // mul v10.4S, v1.4S, v0.S[0]             // ..................*.............................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]         // ..................*.............................
        // mls v10.4S, v1.4S, v28.4S              // ..................*.............................
        // add v17.4S, v11.4S, v19.4S             // ..................*.............................
        // sub v1.4S, v11.4S, v19.4S              // ...................*............................
        // mul v0.4S, v1.4S, v22.S[0]             // ...................*............................
        // sqrdmulh v1.4S, v1.4S, v22.S[1]        // ...................*............................
        // mls v0.4S, v1.4S, v28.4S               // ...................*............................
        // add v11.4S, v15.4S, v21.4S             // ....................*...........................
        // sub v19.4S, v15.4S, v21.4S             // ....................*...........................
        // add v21.4S, v16.4S, v17.4S             // ....................*...........................
        // sub v1.4S, v16.4S, v17.4S              // ....................*...........................
        // mul v14.4S, v1.4S, v27.S[0]            // .....................*..........................
        // sqrdmulh v1.4S, v1.4S, v27.S[1]        // .....................*..........................
        // mls v14.4S, v1.4S, v28.4S              // .....................*..........................
        // add v15.4S, v13.4S, v10.4S             // .....................*..........................
        // sub v16.4S, v13.4S, v10.4S             // ......................*.........................
        // add v17.4S, v9.4S, v0.4S               // ......................*.........................
        // sub v1.4S, v9.4S, v0.4S                // ......................*.........................
        // mul v0.4S, v1.4S, v27.S[0]             // ......................*.........................
        // sqrdmulh v1.4S, v1.4S, v27.S[1]        // .......................*........................
        // mls v0.4S, v1.4S, v28.4S               // .......................*........................
        // add v1.4S, v11.4S, v21.4S              // .......................*........................
        // sub v21.4S, v11.4S, v21.4S             // .......................*........................
        // add v22.4S, v19.4S, v14.4S             // ........................*.......................
        // sub v13.4S, v19.4S, v14.4S             // ........................*.......................
        // add v11.4S, v15.4S, v17.4S             // ........................*.......................
        // sub v19.4S, v15.4S, v17.4S             // ........................*.......................
        // add v15.4S, v16.4S, v0.4S              // .........................*......................
        // sub v16.4S, v16.4S, v0.4S              // .........................*......................
        // sqdmulh v17.4S, v24.4S, v1.4S          // .........................*......................
        // mul v1.4S, v1.4S, v29.4S               // .........................*......................
        // mul v1.4S, v1.4S, v24.4S               // ..........................*.....................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ..........................*.....................
        // shsub v27.4S, v17.4S, v1.4S            // ..........................*.....................
        // sqdmulh v17.4S, v7.4S, v21.4S          // ...........................*....................
        // mul v1.4S, v21.4S, v29.4S              // ..........................*.....................
        // mul v1.4S, v1.4S, v7.4S                // ...........................*....................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...........................*....................
        // shsub v21.4S, v17.4S, v1.4S            // ...........................*....................
        // sqdmulh v17.4S, v6.4S, v22.4S          // ............................*...................
        // mul v1.4S, v22.4S, v29.4S              // ............................*...................
        // mul v1.4S, v1.4S, v6.4S                // ............................*...................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ............................*...................
        // shsub v7.4S, v17.4S, v1.4S             // .............................*..................
        // sqdmulh v17.4S, v4.4S, v13.4S          // .............................*..................
        // mul v1.4S, v13.4S, v29.4S              // .............................*..................
        // mul v1.4S, v1.4S, v4.4S                // .............................*..................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ..............................*.................
        // shsub v13.4S, v17.4S, v1.4S            // ..............................*.................
        // sqdmulh v17.4S, v3.4S, v11.4S          // ..............................*.................
        // mul v1.4S, v11.4S, v29.4S              // ..............................*.................
        // mul v1.4S, v1.4S, v3.4S                // ...............................*................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...............................*................
        // shsub v22.4S, v17.4S, v1.4S            // ...............................*................
        // sqdmulh v17.4S, v20.4S, v19.4S         // ...............................*................
        // mul v1.4S, v19.4S, v29.4S              // ................................*...............
        // mul v1.4S, v1.4S, v20.4S               // ................................*...............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ................................*...............
        // shsub v11.4S, v17.4S, v1.4S            // ................................*...............
        // sqdmulh v17.4S, v2.4S, v15.4S          // .................................*..............
        // mul v1.4S, v15.4S, v29.4S              // .................................*..............
        // mul v1.4S, v1.4S, v2.4S                // .................................*..............
        // sqdmulh v1.4S, v1.4S, v28.4S           // .................................*..............
        // shsub v19.4S, v17.4S, v1.4S            // ..................................*.............
        // sqdmulh v17.4S, v8.4S, v16.4S          // ..................................*.............
        // mul v1.4S, v16.4S, v29.4S              // ..................................*.............
        // mul v1.4S, v1.4S, v8.4S                // ..................................*.............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...................................*............
        // shsub v15.4S, v17.4S, v1.4S            // ...................................*............
        // add v16.4S, v27.4S, v21.4S             // ...................................*............
        // sub v27.4S, v27.4S, v21.4S             // ...................................*............
        // add v21.4S, v7.4S, v13.4S              // ....................................*...........
        // sub v1.4S, v7.4S, v13.4S               // ....................................*...........
        // add v13.4S, v22.4S, v11.4S             // ....................................*...........
        // sub v11.4S, v22.4S, v11.4S             // ....................................*...........
        // add v17.4S, v19.4S, v15.4S             // .....................................*..........
        // sub v19.4S, v19.4S, v15.4S             // .....................................*..........
        // add v15.4S, v16.4S, v21.4S             // .....................................*..........
        // sub v22.4S, v16.4S, v21.4S             // .....................................*..........
        // mul v8.4S, v1.4S, v23.S[0]             // ......................................*.........
        // sqrdmulh v1.4S, v1.4S, v23.S[1]        // ......................................*.........
        // mls v8.4S, v1.4S, v28.4S               // ......................................*.........
        // add v16.4S, v27.4S, v8.4S              // ......................................*.........
        // sub v27.4S, v27.4S, v8.4S              // .......................................*........
        // add v21.4S, v13.4S, v17.4S             // .......................................*........
        // sub v17.4S, v13.4S, v17.4S             // .......................................*........
        // mul v20.4S, v19.4S, v23.S[0]           // .......................................*........
        // sqrdmulh v1.4S, v19.4S, v23.S[1]       // ........................................*.......
        // mls v20.4S, v1.4S, v28.4S              // ........................................*.......
        // add v1.4S, v11.4S, v20.4S              // ........................................*.......
        // sub v13.4S, v11.4S, v20.4S             // ........................................*.......
        // add v11.4S, v15.4S, v21.4S             // .........................................*......
        // sub v19.4S, v15.4S, v21.4S             // .........................................*......
        // mul v23.4S, v1.4S, v5.S[0]             // .........................................*......
        // sqrdmulh v1.4S, v1.4S, v5.S[1]         // .........................................*......
        // mls v23.4S, v1.4S, v28.4S              // ..........................................*.....
        // add v15.4S, v16.4S, v23.4S             // ..........................................*.....
        // sub v16.4S, v16.4S, v23.4S             // ..........................................*.....
        // mul v5.4S, v17.4S, v12.S[0]            // ..........................................*.....
        // sqrdmulh v1.4S, v17.4S, v12.S[1]       // ...........................................*....
        // mls v5.4S, v1.4S, v28.4S               // ...........................................*....
        // add v21.4S, v22.4S, v5.4S              // ...........................................*....
        // sub v17.4S, v22.4S, v5.4S              // ...........................................*....
        // mul v0.4S, v13.4S, v18.S[0]            // ............................................*...
        // sqrdmulh v1.4S, v13.4S, v18.S[1]       // ............................................*...
        // mls v0.4S, v1.4S, v28.4S               // ............................................*...
        // add v1.4S, v27.4S, v0.4S               // ............................................*...
        // sub v22.4S, v27.4S, v0.4S              // .............................................*..
        // str q11, [x5]                          // .............................................*..
        // str q15, [x5, #16]                     // .............................................*..
        // str q21, [x5, #32]                     // .............................................*..
        // str q1, [x5, #48]                      // ..............................................*.
        // str q19, [x5, #64]                     // ..............................................*.
        // str q16, [x5, #80]                     // ..............................................*.
        // str q17, [x5, #96]                     // ..............................................*.
        // str q22, [x5, #112]                    // ...............................................*

        slothy_zone5_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_00000000
    ret
.Lwntt_spectral_11000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone6_begin:
                                                 // Instructions:    193
                                                 // Expected cycles: 48
                                                 // Expected IPC:    4.02
                                                 //
                                                 // -------------- cycle (expected) --------------->
                                                 // 0                        25
                                                 // |------------------------|----------------------
        ldr d24, [x7]                            // *............................................... // @slothy:reads=["ntt_x7_0"]
        ldr d13, [x7, #8]                        // *............................................... // @slothy:reads=["ntt_x7_8"]
        ldr d2, [x7, #16]                        // *............................................... // @slothy:reads=["ntt_x7_16"]
        ldr d20, [x7, #24]                       // *............................................... // @slothy:reads=["ntt_x7_24"]
        ldr q15, [x5, #16]                       // .*.............................................. // @slothy:reads=["ntt_x5_16"]
        ldr q5, [x5, #80]                        // .*.............................................. // @slothy:reads=["ntt_x5_80"]
        ldr q7, [x5]                             // .*.............................................. // @slothy:reads=["ntt_x5_0"]
        ldr q10, [x5, #64]                       // .*.............................................. // @slothy:reads=["ntt_x5_64"]
        ldr d9, [x7, #32]                        // ..*............................................. // @slothy:reads=["ntt_x7_32"]
        ldr d16, [x7, #40]                       // ..*............................................. // @slothy:reads=["ntt_x7_40"]
        ldr d0, [x7, #48]                        // ..*............................................. // @slothy:reads=["ntt_x7_48"]
        ldr d18, [x7, #56]                       // ..*............................................. // @slothy:reads=["ntt_x7_56"]
        ldr q22, [x5, #32]                       // ...*............................................ // @slothy:reads=["ntt_x5_32"]
        ldr q1, [x5, #48]                        // ...*............................................ // @slothy:reads=["ntt_x5_48"]
        add v21.4S, v15.4S, v5.4S                // ...*............................................
        sub v17.4S, v15.4S, v5.4S                // ...*............................................
        ldr q27, [x5, #96]                       // ....*........................................... // @slothy:reads=["ntt_x5_96"]
        ldr q19, [x5, #112]                      // ....*........................................... // @slothy:reads=["ntt_x5_112"]
        add v11.4S, v7.4S, v10.4S                // ....*...........................................
        sub v7.4S, v7.4S, v10.4S                 // ....*...........................................
        mul v6.4S, v17.4S, v24.S[0]              // .....*..........................................
        sqrdmulh v3.4S, v17.4S, v24.S[1]         // .....*..........................................
        mls v6.4S, v3.4S, v28.4S                 // .....*..........................................
        add v10.4S, v22.4S, v27.4S               // .....*..........................................
        sub v22.4S, v22.4S, v27.4S               // ......*.........................................
        mul v4.4S, v22.4S, v13.S[0]              // ......*.........................................
        sqrdmulh v23.4S, v22.4S, v13.S[1]        // ......*.........................................
        mls v4.4S, v23.4S, v28.4S                // ......*.........................................
        add v27.4S, v1.4S, v19.4S                // .......*........................................
        sub v1.4S, v1.4S, v19.4S                 // .......*........................................
        mul v14.4S, v1.4S, v2.S[0]               // .......*........................................
        sqrdmulh v1.4S, v1.4S, v2.S[1]           // .......*........................................
        mls v14.4S, v1.4S, v28.4S                // ........*.......................................
        add v22.4S, v11.4S, v10.4S               // ........*.......................................
        sub v19.4S, v11.4S, v10.4S               // ........*.......................................
        add v15.4S, v21.4S, v27.4S               // ........*.......................................
        sub v1.4S, v21.4S, v27.4S                // .........*......................................
        mul v3.4S, v1.4S, v20.S[0]               // .........*......................................
        sqrdmulh v1.4S, v1.4S, v20.S[1]          // .........*......................................
        mls v3.4S, v1.4S, v28.4S                 // .........*......................................
        add v11.4S, v7.4S, v4.4S                 // ..........*.....................................
        sub v21.4S, v7.4S, v4.4S                 // ..........*.....................................
        add v1.4S, v6.4S, v14.4S                 // ..........*.....................................
        sub v17.4S, v6.4S, v14.4S                // ..........*.....................................
        mul v14.4S, v17.4S, v20.S[0]             // ...........*....................................
        sqrdmulh v17.4S, v17.4S, v20.S[1]        // ...........*....................................
        mls v14.4S, v17.4S, v28.4S               // ...........*....................................
        add v27.4S, v22.4S, v15.4S               // ...........*....................................
        sub v8.4S, v22.4S, v15.4S                // ............*...................................
        add v7.4S, v19.4S, v3.4S                 // ............*...................................
        sub v5.4S, v19.4S, v3.4S                 // ............*...................................
        add v4.4S, v11.4S, v1.4S                 // ............*...................................
        sub v23.4S, v11.4S, v1.4S                // .............*..................................
        add v6.4S, v21.4S, v14.4S                // .............*..................................
        sub v21.4S, v21.4S, v14.4S               // .............*..................................
        ldr q15, [x8]                            // .............*.................................. // @slothy:reads=["ntt_x8_0"]
        ldr q3, [x8, #16]                        // ..............*................................. // @slothy:reads=["ntt_x8_16"]
        ldr q17, [x8, #32]                       // ..............*................................. // @slothy:reads=["ntt_x8_32"]
        ldr q10, [x8, #48]                       // ..............*................................. // @slothy:reads=["ntt_x8_48"]
        ldr q22, [x8, #64]                       // ..............*................................. // @slothy:reads=["ntt_x8_64"]
        ldr q11, [x8, #80]                       // ...............*................................ // @slothy:reads=["ntt_x8_80"]
        ldr q19, [x8, #96]                       // ...............*................................ // @slothy:reads=["ntt_x8_96"]
        ldr q1, [x8, #112]                       // ...............*................................ // @slothy:reads=["ntt_x8_112"]
        add v12.4S, v15.4S, v22.4S               // ...............*................................
        sub v22.4S, v15.4S, v22.4S               // ................*...............................
        add v15.4S, v3.4S, v11.4S                // ................*...............................
        sub v11.4S, v3.4S, v11.4S                // ................*...............................
        mul v3.4S, v11.4S, v24.S[0]              // ................*...............................
        sqrdmulh v11.4S, v11.4S, v24.S[1]        // .................*..............................
        mls v3.4S, v11.4S, v28.4S                // .................*..............................
        add v11.4S, v17.4S, v19.4S               // .................*..............................
        sub v17.4S, v17.4S, v19.4S               // .................*..............................
        mul v14.4S, v17.4S, v13.S[0]             // ..................*.............................
        sqrdmulh v24.4S, v17.4S, v13.S[1]        // ..................*.............................
        mls v14.4S, v24.4S, v28.4S               // ..................*.............................
        add v17.4S, v10.4S, v1.4S                // ..................*.............................
        sub v1.4S, v10.4S, v1.4S                 // ...................*............................
        mul v24.4S, v1.4S, v2.S[0]               // ...................*............................
        sqrdmulh v1.4S, v1.4S, v2.S[1]           // ...................*............................
        mls v24.4S, v1.4S, v28.4S                // ...................*............................
        add v13.4S, v12.4S, v11.4S               // ....................*...........................
        sub v11.4S, v12.4S, v11.4S               // ....................*...........................
        add v19.4S, v15.4S, v17.4S               // ....................*...........................
        sub v1.4S, v15.4S, v17.4S                // ....................*...........................
        mul v12.4S, v1.4S, v20.S[0]              // .....................*..........................
        sqrdmulh v1.4S, v1.4S, v20.S[1]          // .....................*..........................
        mls v12.4S, v1.4S, v28.4S                // .....................*..........................
        add v15.4S, v22.4S, v14.4S               // .....................*..........................
        sub v14.4S, v22.4S, v14.4S               // ......................*.........................
        add v17.4S, v3.4S, v24.4S                // ......................*.........................
        sub v1.4S, v3.4S, v24.4S                 // ......................*.........................
        mul v2.4S, v1.4S, v20.S[0]               // ......................*.........................
        sqrdmulh v1.4S, v1.4S, v20.S[1]          // .......................*........................
        mls v2.4S, v1.4S, v28.4S                 // .......................*........................
        add v10.4S, v13.4S, v19.4S               // .......................*........................
        sub v20.4S, v13.4S, v19.4S               // .......................*........................
        sub v13.4S, v11.4S, v12.4S               // ........................*.......................
        srshr v1.4S, v10.4S, #26                 // ........................*.......................
        add v19.4S, v14.4S, v2.4S                // ........................*.......................
        add v3.4S, v11.4S, v12.4S                // ........................*.......................
        sub v11.4S, v15.4S, v17.4S               // .........................*......................
        mls v10.4S, v1.4S, v28.4S                // .........................*......................
        srshr v1.4S, v20.4S, #26                 // .........................*......................
        add v22.4S, v15.4S, v17.4S               // .........................*......................
        mls v20.4S, v1.4S, v28.4S                // ..........................*.....................
        mul v1.4S, v10.4S, v29.4S                // ..........................*.....................
        sqdmulh v17.4S, v27.4S, v10.4S           // ..........................*.....................
        mul v1.4S, v1.4S, v27.4S                 // ..........................*.....................
        sub v15.4S, v14.4S, v2.4S                // ...........................*....................
        sqdmulh v1.4S, v1.4S, v28.4S             // ...........................*....................
        shsub v10.4S, v17.4S, v1.4S              // ...........................*....................
        mul v1.4S, v20.4S, v29.4S                // ...........................*....................
        sqdmulh v17.4S, v8.4S, v20.4S            // ............................*...................
        mul v1.4S, v1.4S, v8.4S                  // ............................*...................
        sqdmulh v1.4S, v1.4S, v28.4S             // ............................*...................
        shsub v27.4S, v17.4S, v1.4S              // ............................*...................
        sqdmulh v17.4S, v7.4S, v3.4S             // .............................*..................
        mul v1.4S, v3.4S, v29.4S                 // .............................*..................
        mul v1.4S, v1.4S, v7.4S                  // .............................*..................
        sqdmulh v1.4S, v1.4S, v28.4S             // .............................*..................
        shsub v7.4S, v17.4S, v1.4S               // ..............................*.................
        sqdmulh v17.4S, v5.4S, v13.4S            // ..............................*.................
        mul v1.4S, v13.4S, v29.4S                // ..............................*.................
        mul v1.4S, v1.4S, v5.4S                  // ..............................*.................
        sqdmulh v1.4S, v1.4S, v28.4S             // ...............................*................
        shsub v13.4S, v17.4S, v1.4S              // ...............................*................
        sqdmulh v17.4S, v4.4S, v22.4S            // ...............................*................
        mul v1.4S, v22.4S, v29.4S                // ...............................*................
        mul v1.4S, v1.4S, v4.4S                  // ................................*...............
        sqdmulh v1.4S, v1.4S, v28.4S             // ................................*...............
        shsub v22.4S, v17.4S, v1.4S              // ................................*...............
        sqdmulh v17.4S, v23.4S, v11.4S           // ................................*...............
        mul v1.4S, v11.4S, v29.4S                // .................................*..............
        mul v1.4S, v1.4S, v23.4S                 // .................................*..............
        sqdmulh v1.4S, v1.4S, v28.4S             // .................................*..............
        shsub v11.4S, v17.4S, v1.4S              // .................................*..............
        sqdmulh v17.4S, v6.4S, v19.4S            // ..................................*.............
        mul v1.4S, v19.4S, v29.4S                // ..................................*.............
        mul v1.4S, v1.4S, v6.4S                  // ..................................*.............
        sqdmulh v1.4S, v1.4S, v28.4S             // ..................................*.............
        shsub v19.4S, v17.4S, v1.4S              // ...................................*............
        sqdmulh v17.4S, v21.4S, v15.4S           // ...................................*............
        mul v1.4S, v15.4S, v29.4S                // ...................................*............
        mul v1.4S, v1.4S, v21.4S                 // ...................................*............
        sqdmulh v1.4S, v1.4S, v28.4S             // ....................................*...........
        shsub v15.4S, v17.4S, v1.4S              // ....................................*...........
        add v24.4S, v10.4S, v27.4S               // ....................................*...........
        sub v27.4S, v10.4S, v27.4S               // ....................................*...........
        add v21.4S, v7.4S, v13.4S                // .....................................*..........
        sub v1.4S, v7.4S, v13.4S                 // .....................................*..........
        add v13.4S, v22.4S, v11.4S               // .....................................*..........
        sub v11.4S, v22.4S, v11.4S               // .....................................*..........
        add v17.4S, v19.4S, v15.4S               // ......................................*.........
        sub v19.4S, v19.4S, v15.4S               // ......................................*.........
        add v15.4S, v24.4S, v21.4S               // ......................................*.........
        sub v22.4S, v24.4S, v21.4S               // ......................................*.........
        mul v23.4S, v1.4S, v18.S[0]              // .......................................*........
        sqrdmulh v1.4S, v1.4S, v18.S[1]          // .......................................*........
        mls v23.4S, v1.4S, v28.4S                // .......................................*........
        add v24.4S, v27.4S, v23.4S               // .......................................*........
        sub v27.4S, v27.4S, v23.4S               // ........................................*.......
        add v21.4S, v13.4S, v17.4S               // ........................................*.......
        sub v17.4S, v13.4S, v17.4S               // ........................................*.......
        mul v5.4S, v19.4S, v18.S[0]              // ........................................*.......
        sqrdmulh v1.4S, v19.4S, v18.S[1]         // .........................................*......
        mls v5.4S, v1.4S, v28.4S                 // .........................................*......
        add v1.4S, v11.4S, v5.4S                 // .........................................*......
        sub v13.4S, v11.4S, v5.4S                // .........................................*......
        add v11.4S, v15.4S, v21.4S               // ..........................................*.....
        sub v19.4S, v15.4S, v21.4S               // ..........................................*.....
        mul v18.4S, v1.4S, v9.S[0]               // ..........................................*.....
        sqrdmulh v1.4S, v1.4S, v9.S[1]           // ..........................................*.....
        mls v18.4S, v1.4S, v28.4S                // ...........................................*....
        add v15.4S, v24.4S, v18.4S               // ...........................................*....
        sub v24.4S, v24.4S, v18.4S               // ...........................................*....
        mul v7.4S, v17.4S, v16.S[0]              // ...........................................*....
        sqrdmulh v1.4S, v17.4S, v16.S[1]         // ............................................*...
        mls v7.4S, v1.4S, v28.4S                 // ............................................*...
        add v21.4S, v22.4S, v7.4S                // ............................................*...
        sub v17.4S, v22.4S, v7.4S                // ............................................*...
        mul v22.4S, v13.4S, v0.S[0]              // .............................................*..
        sqrdmulh v1.4S, v13.4S, v0.S[1]          // .............................................*..
        mls v22.4S, v1.4S, v28.4S                // .............................................*..
        add v1.4S, v27.4S, v22.4S                // .............................................*..
        sub v13.4S, v27.4S, v22.4S               // ..............................................*.
        str q11, [x5]                            // ..............................................*. // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #16]                       // ..............................................*. // @slothy:writes=["ntt_x5_16"]
        str q21, [x5, #32]                       // ..............................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                        // ...............................................* // @slothy:writes=["ntt_x5_48"]
        str q19, [x5, #64]                       // ...............................................* // @slothy:writes=["ntt_x5_64"]
        str q24, [x5, #80]                       // ...............................................* // @slothy:writes=["ntt_x5_80"]
        str q17, [x5, #96]                       // ...............................................* // @slothy:writes=["ntt_x5_96"]
        str q13, [x5, #112]                      // ................................................* // @slothy:writes=["ntt_x5_112"]

                                                  // --------------- cycle (expected) --------------->
                                                  // 0                        25
                                                  // |------------------------|-----------------------
        // ldr d24, [x7]                          // *................................................
        // ldr d13, [x7, #8]                      // *................................................
        // ldr d2, [x7, #16]                      // *................................................
        // ldr d20, [x7, #24]                     // *................................................
        // ldr d9, [x7, #32]                      // ..*..............................................
        // ldr d16, [x7, #40]                     // ..*..............................................
        // ldr d0, [x7, #48]                      // ..*..............................................
        // ldr d18, [x7, #56]                     // ..*..............................................
        // ldr q7, [x5]                           // .*...............................................
        // ldr q15, [x5, #16]                     // .*...............................................
        // ldr q22, [x5, #32]                     // ...*.............................................
        // ldr q1, [x5, #48]                      // ...*.............................................
        // ldr q10, [x5, #64]                     // .*...............................................
        // ldr q5, [x5, #80]                      // .*...............................................
        // ldr q27, [x5, #96]                     // ....*............................................
        // ldr q19, [x5, #112]                    // ....*............................................
        // add v11.4S, v7.4S, v10.4S              // ....*............................................
        // sub v7.4S, v7.4S, v10.4S               // ....*............................................
        // add v21.4S, v15.4S, v5.4S              // ...*.............................................
        // sub v17.4S, v15.4S, v5.4S              // ...*.............................................
        // mul v6.4S, v17.4S, v24.S[0]            // .....*...........................................
        // sqrdmulh v3.4S, v17.4S, v24.S[1]       // .....*...........................................
        // mls v6.4S, v3.4S, v28.4S               // .....*...........................................
        // add v10.4S, v22.4S, v27.4S             // .....*...........................................
        // sub v22.4S, v22.4S, v27.4S             // ......*..........................................
        // mul v4.4S, v22.4S, v13.S[0]            // ......*..........................................
        // sqrdmulh v23.4S, v22.4S, v13.S[1]      // ......*..........................................
        // mls v4.4S, v23.4S, v28.4S              // ......*..........................................
        // add v27.4S, v1.4S, v19.4S              // .......*.........................................
        // sub v1.4S, v1.4S, v19.4S               // .......*.........................................
        // mul v14.4S, v1.4S, v2.S[0]             // .......*.........................................
        // sqrdmulh v1.4S, v1.4S, v2.S[1]         // .......*.........................................
        // mls v14.4S, v1.4S, v28.4S              // ........*........................................
        // add v22.4S, v11.4S, v10.4S             // ........*........................................
        // sub v19.4S, v11.4S, v10.4S             // ........*........................................
        // add v15.4S, v21.4S, v27.4S             // ........*........................................
        // sub v1.4S, v21.4S, v27.4S              // .........*.......................................
        // mul v3.4S, v1.4S, v20.S[0]             // .........*.......................................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]        // .........*.......................................
        // mls v3.4S, v1.4S, v28.4S               // .........*.......................................
        // add v11.4S, v7.4S, v4.4S               // ..........*......................................
        // sub v21.4S, v7.4S, v4.4S               // ..........*......................................
        // add v1.4S, v6.4S, v14.4S               // ..........*......................................
        // sub v17.4S, v6.4S, v14.4S              // ..........*......................................
        // mul v14.4S, v17.4S, v20.S[0]           // ...........*.....................................
        // sqrdmulh v17.4S, v17.4S, v20.S[1]      // ...........*.....................................
        // mls v14.4S, v17.4S, v28.4S             // ...........*.....................................
        // add v27.4S, v22.4S, v15.4S             // ...........*.....................................
        // sub v8.4S, v22.4S, v15.4S              // ............*....................................
        // add v7.4S, v19.4S, v3.4S               // ............*....................................
        // sub v5.4S, v19.4S, v3.4S               // ............*....................................
        // add v4.4S, v11.4S, v1.4S               // ............*....................................
        // sub v23.4S, v11.4S, v1.4S              // .............*...................................
        // add v6.4S, v21.4S, v14.4S              // .............*...................................
        // sub v21.4S, v21.4S, v14.4S             // .............*...................................
        // ldr q15, [x8]                          // .............*...................................
        // ldr q3, [x8, #16]                      // ..............*..................................
        // ldr q17, [x8, #32]                     // ..............*..................................
        // ldr q10, [x8, #48]                     // ..............*..................................
        // ldr q22, [x8, #64]                     // ..............*..................................
        // ldr q11, [x8, #80]                     // ...............*.................................
        // ldr q19, [x8, #96]                     // ...............*.................................
        // ldr q1, [x8, #112]                     // ...............*.................................
        // add v12.4S, v15.4S, v22.4S             // ...............*.................................
        // sub v22.4S, v15.4S, v22.4S             // ................*................................
        // add v15.4S, v3.4S, v11.4S              // ................*................................
        // sub v11.4S, v3.4S, v11.4S              // ................*................................
        // mul v3.4S, v11.4S, v24.S[0]            // ................*................................
        // sqrdmulh v11.4S, v11.4S, v24.S[1]      // .................*...............................
        // mls v3.4S, v11.4S, v28.4S              // .................*...............................
        // add v11.4S, v17.4S, v19.4S             // .................*...............................
        // sub v17.4S, v17.4S, v19.4S             // .................*...............................
        // mul v14.4S, v17.4S, v13.S[0]           // ..................*..............................
        // sqrdmulh v24.4S, v17.4S, v13.S[1]      // ..................*..............................
        // mls v14.4S, v24.4S, v28.4S             // ..................*..............................
        // add v17.4S, v10.4S, v1.4S              // ..................*..............................
        // sub v1.4S, v10.4S, v1.4S               // ...................*.............................
        // mul v24.4S, v1.4S, v2.S[0]             // ...................*.............................
        // sqrdmulh v1.4S, v1.4S, v2.S[1]         // ...................*.............................
        // mls v24.4S, v1.4S, v28.4S              // ...................*.............................
        // add v13.4S, v12.4S, v11.4S             // ....................*............................
        // sub v11.4S, v12.4S, v11.4S             // ....................*............................
        // add v19.4S, v15.4S, v17.4S             // ....................*............................
        // sub v1.4S, v15.4S, v17.4S              // ....................*............................
        // mul v12.4S, v1.4S, v20.S[0]            // .....................*...........................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]        // .....................*...........................
        // mls v12.4S, v1.4S, v28.4S              // .....................*...........................
        // add v15.4S, v22.4S, v14.4S             // .....................*...........................
        // sub v14.4S, v22.4S, v14.4S             // ......................*..........................
        // add v17.4S, v3.4S, v24.4S              // ......................*..........................
        // sub v1.4S, v3.4S, v24.4S               // ......................*..........................
        // mul v2.4S, v1.4S, v20.S[0]             // ......................*..........................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]        // .......................*.........................
        // mls v2.4S, v1.4S, v28.4S               // .......................*.........................
        // add v10.4S, v13.4S, v19.4S             // .......................*.........................
        // sub v20.4S, v13.4S, v19.4S             // .......................*.........................
        // add v3.4S, v11.4S, v12.4S              // ........................*........................
        // sub v13.4S, v11.4S, v12.4S             // ........................*........................
        // add v22.4S, v15.4S, v17.4S             // .........................*.......................
        // sub v11.4S, v15.4S, v17.4S             // .........................*.......................
        // add v19.4S, v14.4S, v2.4S              // ........................*........................
        // sub v15.4S, v14.4S, v2.4S              // ...........................*.....................
        // srshr v1.4S, v10.4S, #26               // ........................*........................
        // mls v10.4S, v1.4S, v28.4S              // .........................*.......................
        // srshr v1.4S, v20.4S, #26               // .........................*.......................
        // mls v20.4S, v1.4S, v28.4S              // ..........................*......................
        // sqdmulh v17.4S, v27.4S, v10.4S         // ..........................*......................
        // mul v1.4S, v10.4S, v29.4S              // ..........................*......................
        // mul v1.4S, v1.4S, v27.4S               // ..........................*......................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...........................*.....................
        // shsub v10.4S, v17.4S, v1.4S            // ...........................*.....................
        // sqdmulh v17.4S, v8.4S, v20.4S          // ............................*....................
        // mul v1.4S, v20.4S, v29.4S              // ...........................*.....................
        // mul v1.4S, v1.4S, v8.4S                // ............................*....................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ............................*....................
        // shsub v27.4S, v17.4S, v1.4S            // ............................*....................
        // sqdmulh v17.4S, v7.4S, v3.4S           // .............................*...................
        // mul v1.4S, v3.4S, v29.4S               // .............................*...................
        // mul v1.4S, v1.4S, v7.4S                // .............................*...................
        // sqdmulh v1.4S, v1.4S, v28.4S           // .............................*...................
        // shsub v7.4S, v17.4S, v1.4S             // ..............................*..................
        // sqdmulh v17.4S, v5.4S, v13.4S          // ..............................*..................
        // mul v1.4S, v13.4S, v29.4S              // ..............................*..................
        // mul v1.4S, v1.4S, v5.4S                // ..............................*..................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...............................*.................
        // shsub v13.4S, v17.4S, v1.4S            // ...............................*.................
        // sqdmulh v17.4S, v4.4S, v22.4S          // ...............................*.................
        // mul v1.4S, v22.4S, v29.4S              // ...............................*.................
        // mul v1.4S, v1.4S, v4.4S                // ................................*................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ................................*................
        // shsub v22.4S, v17.4S, v1.4S            // ................................*................
        // sqdmulh v17.4S, v23.4S, v11.4S         // ................................*................
        // mul v1.4S, v11.4S, v29.4S              // .................................*...............
        // mul v1.4S, v1.4S, v23.4S               // .................................*...............
        // sqdmulh v1.4S, v1.4S, v28.4S           // .................................*...............
        // shsub v11.4S, v17.4S, v1.4S            // .................................*...............
        // sqdmulh v17.4S, v6.4S, v19.4S          // ..................................*..............
        // mul v1.4S, v19.4S, v29.4S              // ..................................*..............
        // mul v1.4S, v1.4S, v6.4S                // ..................................*..............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ..................................*..............
        // shsub v19.4S, v17.4S, v1.4S            // ...................................*.............
        // sqdmulh v17.4S, v21.4S, v15.4S         // ...................................*.............
        // mul v1.4S, v15.4S, v29.4S              // ...................................*.............
        // mul v1.4S, v1.4S, v21.4S               // ...................................*.............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ....................................*............
        // shsub v15.4S, v17.4S, v1.4S            // ....................................*............
        // add v24.4S, v10.4S, v27.4S             // ....................................*............
        // sub v27.4S, v10.4S, v27.4S             // ....................................*............
        // add v21.4S, v7.4S, v13.4S              // .....................................*...........
        // sub v1.4S, v7.4S, v13.4S               // .....................................*...........
        // add v13.4S, v22.4S, v11.4S             // .....................................*...........
        // sub v11.4S, v22.4S, v11.4S             // .....................................*...........
        // add v17.4S, v19.4S, v15.4S             // ......................................*..........
        // sub v19.4S, v19.4S, v15.4S             // ......................................*..........
        // add v15.4S, v24.4S, v21.4S             // ......................................*..........
        // sub v22.4S, v24.4S, v21.4S             // ......................................*..........
        // mul v23.4S, v1.4S, v18.S[0]            // .......................................*.........
        // sqrdmulh v1.4S, v1.4S, v18.S[1]        // .......................................*.........
        // mls v23.4S, v1.4S, v28.4S              // .......................................*.........
        // add v24.4S, v27.4S, v23.4S             // .......................................*.........
        // sub v27.4S, v27.4S, v23.4S             // ........................................*........
        // add v21.4S, v13.4S, v17.4S             // ........................................*........
        // sub v17.4S, v13.4S, v17.4S             // ........................................*........
        // mul v5.4S, v19.4S, v18.S[0]            // ........................................*........
        // sqrdmulh v1.4S, v19.4S, v18.S[1]       // .........................................*.......
        // mls v5.4S, v1.4S, v28.4S               // .........................................*.......
        // add v1.4S, v11.4S, v5.4S               // .........................................*.......
        // sub v13.4S, v11.4S, v5.4S              // .........................................*.......
        // add v11.4S, v15.4S, v21.4S             // ..........................................*......
        // sub v19.4S, v15.4S, v21.4S             // ..........................................*......
        // mul v18.4S, v1.4S, v9.S[0]             // ..........................................*......
        // sqrdmulh v1.4S, v1.4S, v9.S[1]         // ..........................................*......
        // mls v18.4S, v1.4S, v28.4S              // ...........................................*.....
        // add v15.4S, v24.4S, v18.4S             // ...........................................*.....
        // sub v24.4S, v24.4S, v18.4S             // ...........................................*.....
        // mul v7.4S, v17.4S, v16.S[0]            // ...........................................*.....
        // sqrdmulh v1.4S, v17.4S, v16.S[1]       // ............................................*....
        // mls v7.4S, v1.4S, v28.4S               // ............................................*....
        // add v21.4S, v22.4S, v7.4S              // ............................................*....
        // sub v17.4S, v22.4S, v7.4S              // ............................................*....
        // mul v22.4S, v13.4S, v0.S[0]            // .............................................*...
        // sqrdmulh v1.4S, v13.4S, v0.S[1]        // .............................................*...
        // mls v22.4S, v1.4S, v28.4S              // .............................................*...
        // add v1.4S, v27.4S, v22.4S              // .............................................*...
        // sub v13.4S, v27.4S, v22.4S             // ..............................................*..
        // str q11, [x5]                          // ..............................................*..
        // str q15, [x5, #16]                     // ..............................................*..
        // str q21, [x5, #32]                     // ..............................................*..
        // str q1, [x5, #48]                      // ...............................................*.
        // str q19, [x5, #64]                     // ...............................................*.
        // str q24, [x5, #80]                     // ...............................................*.
        // str q17, [x5, #96]                     // ...............................................*.
        // str q13, [x5, #112]                    // ................................................*

        slothy_zone6_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11000000
    ret
.Lwntt_spectral_11110000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone7_begin:
                                                 // Instructions:    197
                                                 // Expected cycles: 49
                                                 // Expected IPC:    4.02
                                                 //
                                                 // --------------- cycle (expected) --------------->
                                                 // 0                        25
                                                 // |------------------------|-----------------------
        ldr q14, [x5, #64]                       // *................................................ // @slothy:reads=["ntt_x5_64"]
        ldr d15, [x7, #40]                       // *................................................ // @slothy:reads=["ntt_x7_40"]
        ldr q21, [x5, #16]                       // *................................................ // @slothy:reads=["ntt_x5_16"]
        ldr q13, [x5, #112]                      // *................................................ // @slothy:reads=["ntt_x5_112"]
        ldr d0, [x7, #48]                        // .*............................................... // @slothy:reads=["ntt_x7_48"]
        ldr q20, [x5, #80]                       // .*............................................... // @slothy:reads=["ntt_x5_80"]
        ldr q1, [x5, #32]                        // .*............................................... // @slothy:reads=["ntt_x5_32"]
        ldr q5, [x5]                             // .*............................................... // @slothy:reads=["ntt_x5_0"]
        ldr d16, [x7, #32]                       // ..*.............................................. // @slothy:reads=["ntt_x7_32"]
        ldr d12, [x7]                            // ..*.............................................. // @slothy:reads=["ntt_x7_0"]
        ldr d2, [x7, #56]                        // ..*.............................................. // @slothy:reads=["ntt_x7_56"]
        ldr d19, [x7, #8]                        // ..*.............................................. // @slothy:reads=["ntt_x7_8"]
        add v23.4S, v21.4S, v20.4S               // ...*.............................................
        sub v20.4S, v21.4S, v20.4S               // ...*.............................................
        ldr d11, [x7, #16]                       // ...*............................................. // @slothy:reads=["ntt_x7_16"]
        ldr d18, [x7, #24]                       // ...*............................................. // @slothy:reads=["ntt_x7_24"]
        add v27.4S, v5.4S, v14.4S                // ....*............................................
        sub v24.4S, v5.4S, v14.4S                // ....*............................................
        ldr q22, [x5, #48]                       // ....*............................................ // @slothy:reads=["ntt_x5_48"]
        ldr q17, [x5, #96]                       // ....*............................................ // @slothy:reads=["ntt_x5_96"]
        mul v6.4S, v20.4S, v12.S[0]              // .....*...........................................
        sqrdmulh v9.4S, v20.4S, v12.S[1]         // .....*...........................................
        mls v6.4S, v9.4S, v28.4S                 // .....*...........................................
        add v5.4S, v1.4S, v17.4S                 // .....*...........................................
        sub v1.4S, v1.4S, v17.4S                 // ......*..........................................
        mul v4.4S, v1.4S, v19.S[0]               // ......*..........................................
        sqrdmulh v17.4S, v1.4S, v19.S[1]         // ......*..........................................
        mls v4.4S, v17.4S, v28.4S                // ......*..........................................
        add v3.4S, v22.4S, v13.4S                // .......*.........................................
        sub v20.4S, v22.4S, v13.4S               // .......*.........................................
        mul v14.4S, v20.4S, v11.S[0]             // .......*.........................................
        sqrdmulh v17.4S, v20.4S, v11.S[1]        // .......*.........................................
        mls v14.4S, v17.4S, v28.4S               // ........*........................................
        add v21.4S, v27.4S, v5.4S                // ........*........................................
        sub v13.4S, v27.4S, v5.4S                // ........*........................................
        add v7.4S, v23.4S, v3.4S                 // ........*........................................
        sub v1.4S, v23.4S, v3.4S                 // .........*.......................................
        mul v3.4S, v1.4S, v18.S[0]               // .........*.......................................
        sqrdmulh v27.4S, v1.4S, v18.S[1]         // .........*.......................................
        mls v3.4S, v27.4S, v28.4S                // .........*.......................................
        add v23.4S, v24.4S, v4.4S                // ..........*......................................
        sub v9.4S, v24.4S, v4.4S                 // ..........*......................................
        add v17.4S, v6.4S, v14.4S                // ..........*......................................
        sub v1.4S, v6.4S, v14.4S                 // ..........*......................................
        mul v4.4S, v1.4S, v18.S[0]               // ...........*.....................................
        sqrdmulh v1.4S, v1.4S, v18.S[1]          // ...........*.....................................
        mls v4.4S, v1.4S, v28.4S                 // ...........*.....................................
        add v22.4S, v21.4S, v7.4S                // ...........*.....................................
        sub v21.4S, v21.4S, v7.4S                // ............*....................................
        add v5.4S, v13.4S, v3.4S                 // ............*....................................
        sub v27.4S, v13.4S, v3.4S                // ............*....................................
        add v7.4S, v23.4S, v17.4S                // ............*....................................
        sub v10.4S, v23.4S, v17.4S               // .............*...................................
        add v14.4S, v9.4S, v4.4S                 // .............*...................................
        sub v6.4S, v9.4S, v4.4S                  // .............*...................................
        ldr q20, [x8]                            // .............*................................... // @slothy:reads=["ntt_x8_0"]
        ldr q4, [x8, #16]                        // ..............*.................................. // @slothy:reads=["ntt_x8_16"]
        ldr q17, [x8, #32]                       // ..............*.................................. // @slothy:reads=["ntt_x8_32"]
        ldr q23, [x8, #48]                       // ..............*.................................. // @slothy:reads=["ntt_x8_48"]
        ldr q24, [x8, #64]                       // ..............*.................................. // @slothy:reads=["ntt_x8_64"]
        ldr q1, [x8, #80]                        // ...............*................................. // @slothy:reads=["ntt_x8_80"]
        ldr q9, [x8, #96]                        // ...............*................................. // @slothy:reads=["ntt_x8_96"]
        ldr q13, [x8, #112]                      // ...............*................................. // @slothy:reads=["ntt_x8_112"]
        add v3.4S, v20.4S, v24.4S                // ...............*.................................
        sub v20.4S, v20.4S, v24.4S               // ................*................................
        add v8.4S, v4.4S, v1.4S                  // ................*................................
        sub v1.4S, v4.4S, v1.4S                  // ................*................................
        mul v4.4S, v1.4S, v12.S[0]               // ................*................................
        sqrdmulh v1.4S, v1.4S, v12.S[1]          // .................*...............................
        mls v4.4S, v1.4S, v28.4S                 // .................*...............................
        add v12.4S, v17.4S, v9.4S                // .................*...............................
        sub v1.4S, v17.4S, v9.4S                 // .................*...............................
        mul v9.4S, v1.4S, v19.S[0]               // ..................*..............................
        sqrdmulh v1.4S, v1.4S, v19.S[1]          // ..................*..............................
        mls v9.4S, v1.4S, v28.4S                 // ..................*..............................
        add v17.4S, v23.4S, v13.4S               // ..................*..............................
        sub v1.4S, v23.4S, v13.4S                // ...................*.............................
        mul v24.4S, v1.4S, v11.S[0]              // ...................*.............................
        sqrdmulh v1.4S, v1.4S, v11.S[1]          // ...................*.............................
        mls v24.4S, v1.4S, v28.4S                // ...................*.............................
        add v23.4S, v3.4S, v12.4S                // ....................*............................
        sub v13.4S, v3.4S, v12.4S                // ....................*............................
        add v11.4S, v8.4S, v17.4S                // ....................*............................
        sub v1.4S, v8.4S, v17.4S                 // ....................*............................
        mul v12.4S, v1.4S, v18.S[0]              // .....................*...........................
        sqrdmulh v1.4S, v1.4S, v18.S[1]          // .....................*...........................
        mls v12.4S, v1.4S, v28.4S                // .....................*...........................
        add v3.4S, v20.4S, v9.4S                 // .....................*...........................
        sub v17.4S, v20.4S, v9.4S                // ......................*..........................
        add v19.4S, v4.4S, v24.4S                // ......................*..........................
        sub v1.4S, v4.4S, v24.4S                 // ......................*..........................
        mul v4.4S, v1.4S, v18.S[0]               // ......................*..........................
        sqrdmulh v1.4S, v1.4S, v18.S[1]          // .......................*.........................
        mls v4.4S, v1.4S, v28.4S                 // .......................*.........................
        add v24.4S, v23.4S, v11.4S               // .......................*.........................
        sub v8.4S, v23.4S, v11.4S                // .......................*.........................
        add v20.4S, v13.4S, v12.4S               // ........................*........................
        sub v23.4S, v13.4S, v12.4S               // ........................*........................
        add v13.4S, v3.4S, v19.4S                // ........................*........................
        srshr v1.4S, v20.4S, #26                 // ........................*........................
        sub v11.4S, v3.4S, v19.4S                // .........................*.......................
        add v19.4S, v17.4S, v4.4S                // .........................*.......................
        mls v20.4S, v1.4S, v28.4S                // .........................*.......................
        srshr v1.4S, v24.4S, #26                 // .........................*.......................
        sub v18.4S, v17.4S, v4.4S                // ..........................*......................
        mls v24.4S, v1.4S, v28.4S                // ..........................*......................
        srshr v1.4S, v8.4S, #26                  // ..........................*......................
        mls v8.4S, v1.4S, v28.4S                 // ..........................*......................
        srshr v1.4S, v23.4S, #26                 // ...........................*.....................
        mls v23.4S, v1.4S, v28.4S                // ...........................*.....................
        mul v1.4S, v24.4S, v29.4S                // ...........................*.....................
        sqdmulh v17.4S, v22.4S, v24.4S           // ...........................*.....................
        mul v1.4S, v1.4S, v22.4S                 // ............................*....................
        sqdmulh v1.4S, v1.4S, v28.4S             // ............................*....................
        shsub v22.4S, v17.4S, v1.4S              // ............................*....................
        mul v1.4S, v8.4S, v29.4S                 // ............................*....................
        sqdmulh v17.4S, v21.4S, v8.4S            // .............................*...................
        mul v1.4S, v1.4S, v21.4S                 // .............................*...................
        sqdmulh v1.4S, v1.4S, v28.4S             // .............................*...................
        shsub v21.4S, v17.4S, v1.4S              // .............................*...................
        sqdmulh v17.4S, v5.4S, v20.4S            // ..............................*..................
        mul v1.4S, v20.4S, v29.4S                // ..............................*..................
        mul v1.4S, v1.4S, v5.4S                  // ..............................*..................
        sqdmulh v1.4S, v1.4S, v28.4S             // ..............................*..................
        shsub v5.4S, v17.4S, v1.4S               // ...............................*.................
        sqdmulh v17.4S, v27.4S, v23.4S           // ...............................*.................
        mul v1.4S, v23.4S, v29.4S                // ...............................*.................
        mul v1.4S, v1.4S, v27.4S                 // ...............................*.................
        sqdmulh v1.4S, v1.4S, v28.4S             // ................................*................
        shsub v27.4S, v17.4S, v1.4S              // ................................*................
        sqdmulh v17.4S, v7.4S, v13.4S            // ................................*................
        mul v1.4S, v13.4S, v29.4S                // ................................*................
        mul v1.4S, v1.4S, v7.4S                  // .................................*...............
        sqdmulh v1.4S, v1.4S, v28.4S             // .................................*...............
        shsub v7.4S, v17.4S, v1.4S               // .................................*...............
        sqdmulh v17.4S, v10.4S, v11.4S           // .................................*...............
        mul v1.4S, v11.4S, v29.4S                // ..................................*..............
        mul v1.4S, v1.4S, v10.4S                 // ..................................*..............
        sqdmulh v1.4S, v1.4S, v28.4S             // ..................................*..............
        shsub v11.4S, v17.4S, v1.4S              // ..................................*..............
        sqdmulh v17.4S, v14.4S, v19.4S           // ...................................*.............
        mul v1.4S, v19.4S, v29.4S                // ...................................*.............
        mul v1.4S, v1.4S, v14.4S                 // ...................................*.............
        sqdmulh v1.4S, v1.4S, v28.4S             // ...................................*.............
        shsub v19.4S, v17.4S, v1.4S              // ....................................*............
        sqdmulh v17.4S, v6.4S, v18.4S            // ....................................*............
        mul v1.4S, v18.4S, v29.4S                // ....................................*............
        mul v1.4S, v1.4S, v6.4S                  // ....................................*............
        sqdmulh v1.4S, v1.4S, v28.4S             // .....................................*...........
        shsub v24.4S, v17.4S, v1.4S              // .....................................*...........
        add v13.4S, v22.4S, v21.4S               // .....................................*...........
        sub v22.4S, v22.4S, v21.4S               // .....................................*...........
        add v21.4S, v5.4S, v27.4S                // ......................................*..........
        sub v1.4S, v5.4S, v27.4S                 // ......................................*..........
        add v27.4S, v7.4S, v11.4S                // ......................................*..........
        sub v11.4S, v7.4S, v11.4S                // ......................................*..........
        add v17.4S, v19.4S, v24.4S               // .......................................*.........
        sub v19.4S, v19.4S, v24.4S               // .......................................*.........
        add v10.4S, v13.4S, v21.4S               // .......................................*.........
        sub v5.4S, v13.4S, v21.4S                // .......................................*.........
        mul v18.4S, v1.4S, v2.S[0]               // ........................................*........
        sqrdmulh v1.4S, v1.4S, v2.S[1]           // ........................................*........
        mls v18.4S, v1.4S, v28.4S                // ........................................*........
        add v13.4S, v22.4S, v18.4S               // ........................................*........
        sub v18.4S, v22.4S, v18.4S               // .........................................*.......
        add v21.4S, v27.4S, v17.4S               // .........................................*.......
        sub v17.4S, v27.4S, v17.4S               // .........................................*.......
        mul v7.4S, v19.4S, v2.S[0]               // .........................................*.......
        sqrdmulh v1.4S, v19.4S, v2.S[1]          // ..........................................*......
        mls v7.4S, v1.4S, v28.4S                 // ..........................................*......
        add v1.4S, v11.4S, v7.4S                 // ..........................................*......
        sub v19.4S, v11.4S, v7.4S                // ..........................................*......
        add v7.4S, v10.4S, v21.4S                // ...........................................*.....
        sub v11.4S, v10.4S, v21.4S               // ...........................................*.....
        mul v22.4S, v1.4S, v16.S[0]              // ...........................................*.....
        sqrdmulh v1.4S, v1.4S, v16.S[1]          // ...........................................*.....
        mls v22.4S, v1.4S, v28.4S                // ............................................*....
        add v24.4S, v13.4S, v22.4S               // ............................................*....
        sub v16.4S, v13.4S, v22.4S               // ............................................*....
        mul v27.4S, v17.4S, v15.S[0]             // ............................................*....
        sqrdmulh v1.4S, v17.4S, v15.S[1]         // .............................................*...
        mls v27.4S, v1.4S, v28.4S                // .............................................*...
        add v21.4S, v5.4S, v27.4S                // .............................................*...
        sub v17.4S, v5.4S, v27.4S                // .............................................*...
        mul v13.4S, v19.4S, v0.S[0]              // ..............................................*..
        sqrdmulh v1.4S, v19.4S, v0.S[1]          // ..............................................*..
        mls v13.4S, v1.4S, v28.4S                // ..............................................*..
        add v1.4S, v18.4S, v13.4S                // ..............................................*..
        sub v19.4S, v18.4S, v13.4S               // ...............................................*.
        str q7, [x5]                             // ...............................................*. // @slothy:writes=["ntt_x5_0"]
        str q24, [x5, #16]                       // ...............................................*. // @slothy:writes=["ntt_x5_16"]
        str q21, [x5, #32]                       // ...............................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                        // ................................................* // @slothy:writes=["ntt_x5_48"]
        str q11, [x5, #64]                       // ................................................* // @slothy:writes=["ntt_x5_64"]
        str q16, [x5, #80]                       // ................................................* // @slothy:writes=["ntt_x5_80"]
        str q17, [x5, #96]                       // ................................................* // @slothy:writes=["ntt_x5_96"]
        str q19, [x5, #112]                      // .................................................* // @slothy:writes=["ntt_x5_112"]

                                                  // --------------- cycle (expected) ---------------->
                                                  // 0                        25
                                                  // |------------------------|------------------------
        // ldr d12, [x7]                          // ..*...............................................
        // ldr d19, [x7, #8]                      // ..*...............................................
        // ldr d11, [x7, #16]                     // ...*..............................................
        // ldr d18, [x7, #24]                     // ...*..............................................
        // ldr d16, [x7, #32]                     // ..*...............................................
        // ldr d15, [x7, #40]                     // *.................................................
        // ldr d0, [x7, #48]                      // .*................................................
        // ldr d2, [x7, #56]                      // ..*...............................................
        // ldr q5, [x5]                           // .*................................................
        // ldr q21, [x5, #16]                     // *.................................................
        // ldr q1, [x5, #32]                      // .*................................................
        // ldr q22, [x5, #48]                     // ....*.............................................
        // ldr q14, [x5, #64]                     // *.................................................
        // ldr q20, [x5, #80]                     // .*................................................
        // ldr q17, [x5, #96]                     // ....*.............................................
        // ldr q13, [x5, #112]                    // *.................................................
        // add v27.4S, v5.4S, v14.4S              // ....*.............................................
        // sub v24.4S, v5.4S, v14.4S              // ....*.............................................
        // add v23.4S, v21.4S, v20.4S             // ...*..............................................
        // sub v20.4S, v21.4S, v20.4S             // ...*..............................................
        // mul v6.4S, v20.4S, v12.S[0]            // .....*............................................
        // sqrdmulh v9.4S, v20.4S, v12.S[1]       // .....*............................................
        // mls v6.4S, v9.4S, v28.4S               // .....*............................................
        // add v5.4S, v1.4S, v17.4S               // .....*............................................
        // sub v1.4S, v1.4S, v17.4S               // ......*...........................................
        // mul v4.4S, v1.4S, v19.S[0]             // ......*...........................................
        // sqrdmulh v17.4S, v1.4S, v19.S[1]       // ......*...........................................
        // mls v4.4S, v17.4S, v28.4S              // ......*...........................................
        // add v3.4S, v22.4S, v13.4S              // .......*..........................................
        // sub v20.4S, v22.4S, v13.4S             // .......*..........................................
        // mul v14.4S, v20.4S, v11.S[0]           // .......*..........................................
        // sqrdmulh v17.4S, v20.4S, v11.S[1]      // .......*..........................................
        // mls v14.4S, v17.4S, v28.4S             // ........*.........................................
        // add v21.4S, v27.4S, v5.4S              // ........*.........................................
        // sub v13.4S, v27.4S, v5.4S              // ........*.........................................
        // add v7.4S, v23.4S, v3.4S               // ........*.........................................
        // sub v1.4S, v23.4S, v3.4S               // .........*........................................
        // mul v3.4S, v1.4S, v18.S[0]             // .........*........................................
        // sqrdmulh v27.4S, v1.4S, v18.S[1]       // .........*........................................
        // mls v3.4S, v27.4S, v28.4S              // .........*........................................
        // add v23.4S, v24.4S, v4.4S              // ..........*.......................................
        // sub v9.4S, v24.4S, v4.4S               // ..........*.......................................
        // add v17.4S, v6.4S, v14.4S              // ..........*.......................................
        // sub v1.4S, v6.4S, v14.4S               // ..........*.......................................
        // mul v4.4S, v1.4S, v18.S[0]             // ...........*......................................
        // sqrdmulh v1.4S, v1.4S, v18.S[1]        // ...........*......................................
        // mls v4.4S, v1.4S, v28.4S               // ...........*......................................
        // add v22.4S, v21.4S, v7.4S              // ...........*......................................
        // sub v21.4S, v21.4S, v7.4S              // ............*.....................................
        // add v5.4S, v13.4S, v3.4S               // ............*.....................................
        // sub v27.4S, v13.4S, v3.4S              // ............*.....................................
        // add v7.4S, v23.4S, v17.4S              // ............*.....................................
        // sub v10.4S, v23.4S, v17.4S             // .............*....................................
        // add v14.4S, v9.4S, v4.4S               // .............*....................................
        // sub v6.4S, v9.4S, v4.4S                // .............*....................................
        // ldr q20, [x8]                          // .............*....................................
        // ldr q4, [x8, #16]                      // ..............*...................................
        // ldr q17, [x8, #32]                     // ..............*...................................
        // ldr q23, [x8, #48]                     // ..............*...................................
        // ldr q24, [x8, #64]                     // ..............*...................................
        // ldr q1, [x8, #80]                      // ...............*..................................
        // ldr q9, [x8, #96]                      // ...............*..................................
        // ldr q13, [x8, #112]                    // ...............*..................................
        // add v3.4S, v20.4S, v24.4S              // ...............*..................................
        // sub v20.4S, v20.4S, v24.4S             // ................*.................................
        // add v8.4S, v4.4S, v1.4S                // ................*.................................
        // sub v1.4S, v4.4S, v1.4S                // ................*.................................
        // mul v4.4S, v1.4S, v12.S[0]             // ................*.................................
        // sqrdmulh v1.4S, v1.4S, v12.S[1]        // .................*................................
        // mls v4.4S, v1.4S, v28.4S               // .................*................................
        // add v12.4S, v17.4S, v9.4S              // .................*................................
        // sub v1.4S, v17.4S, v9.4S               // .................*................................
        // mul v9.4S, v1.4S, v19.S[0]             // ..................*...............................
        // sqrdmulh v1.4S, v1.4S, v19.S[1]        // ..................*...............................
        // mls v9.4S, v1.4S, v28.4S               // ..................*...............................
        // add v17.4S, v23.4S, v13.4S             // ..................*...............................
        // sub v1.4S, v23.4S, v13.4S              // ...................*..............................
        // mul v24.4S, v1.4S, v11.S[0]            // ...................*..............................
        // sqrdmulh v1.4S, v1.4S, v11.S[1]        // ...................*..............................
        // mls v24.4S, v1.4S, v28.4S              // ...................*..............................
        // add v23.4S, v3.4S, v12.4S              // ....................*.............................
        // sub v13.4S, v3.4S, v12.4S              // ....................*.............................
        // add v11.4S, v8.4S, v17.4S              // ....................*.............................
        // sub v1.4S, v8.4S, v17.4S               // ....................*.............................
        // mul v12.4S, v1.4S, v18.S[0]            // .....................*............................
        // sqrdmulh v1.4S, v1.4S, v18.S[1]        // .....................*............................
        // mls v12.4S, v1.4S, v28.4S              // .....................*............................
        // add v3.4S, v20.4S, v9.4S               // .....................*............................
        // sub v17.4S, v20.4S, v9.4S              // ......................*...........................
        // add v19.4S, v4.4S, v24.4S              // ......................*...........................
        // sub v1.4S, v4.4S, v24.4S               // ......................*...........................
        // mul v4.4S, v1.4S, v18.S[0]             // ......................*...........................
        // sqrdmulh v1.4S, v1.4S, v18.S[1]        // .......................*..........................
        // mls v4.4S, v1.4S, v28.4S               // .......................*..........................
        // add v24.4S, v23.4S, v11.4S             // .......................*..........................
        // sub v8.4S, v23.4S, v11.4S              // .......................*..........................
        // add v20.4S, v13.4S, v12.4S             // ........................*.........................
        // sub v23.4S, v13.4S, v12.4S             // ........................*.........................
        // add v13.4S, v3.4S, v19.4S              // ........................*.........................
        // sub v11.4S, v3.4S, v19.4S              // .........................*........................
        // add v19.4S, v17.4S, v4.4S              // .........................*........................
        // sub v18.4S, v17.4S, v4.4S              // ..........................*.......................
        // srshr v1.4S, v24.4S, #26               // .........................*........................
        // mls v24.4S, v1.4S, v28.4S              // ..........................*.......................
        // srshr v1.4S, v8.4S, #26                // ..........................*.......................
        // mls v8.4S, v1.4S, v28.4S               // ..........................*.......................
        // srshr v1.4S, v20.4S, #26               // ........................*.........................
        // mls v20.4S, v1.4S, v28.4S              // .........................*........................
        // srshr v1.4S, v23.4S, #26               // ...........................*......................
        // mls v23.4S, v1.4S, v28.4S              // ...........................*......................
        // sqdmulh v17.4S, v22.4S, v24.4S         // ...........................*......................
        // mul v1.4S, v24.4S, v29.4S              // ...........................*......................
        // mul v1.4S, v1.4S, v22.4S               // ............................*.....................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ............................*.....................
        // shsub v22.4S, v17.4S, v1.4S            // ............................*.....................
        // sqdmulh v17.4S, v21.4S, v8.4S          // .............................*....................
        // mul v1.4S, v8.4S, v29.4S               // ............................*.....................
        // mul v1.4S, v1.4S, v21.4S               // .............................*....................
        // sqdmulh v1.4S, v1.4S, v28.4S           // .............................*....................
        // shsub v21.4S, v17.4S, v1.4S            // .............................*....................
        // sqdmulh v17.4S, v5.4S, v20.4S          // ..............................*...................
        // mul v1.4S, v20.4S, v29.4S              // ..............................*...................
        // mul v1.4S, v1.4S, v5.4S                // ..............................*...................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ..............................*...................
        // shsub v5.4S, v17.4S, v1.4S             // ...............................*..................
        // sqdmulh v17.4S, v27.4S, v23.4S         // ...............................*..................
        // mul v1.4S, v23.4S, v29.4S              // ...............................*..................
        // mul v1.4S, v1.4S, v27.4S               // ...............................*..................
        // sqdmulh v1.4S, v1.4S, v28.4S           // ................................*.................
        // shsub v27.4S, v17.4S, v1.4S            // ................................*.................
        // sqdmulh v17.4S, v7.4S, v13.4S          // ................................*.................
        // mul v1.4S, v13.4S, v29.4S              // ................................*.................
        // mul v1.4S, v1.4S, v7.4S                // .................................*................
        // sqdmulh v1.4S, v1.4S, v28.4S           // .................................*................
        // shsub v7.4S, v17.4S, v1.4S             // .................................*................
        // sqdmulh v17.4S, v10.4S, v11.4S         // .................................*................
        // mul v1.4S, v11.4S, v29.4S              // ..................................*...............
        // mul v1.4S, v1.4S, v10.4S               // ..................................*...............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ..................................*...............
        // shsub v11.4S, v17.4S, v1.4S            // ..................................*...............
        // sqdmulh v17.4S, v14.4S, v19.4S         // ...................................*..............
        // mul v1.4S, v19.4S, v29.4S              // ...................................*..............
        // mul v1.4S, v1.4S, v14.4S               // ...................................*..............
        // sqdmulh v1.4S, v1.4S, v28.4S           // ...................................*..............
        // shsub v19.4S, v17.4S, v1.4S            // ....................................*.............
        // sqdmulh v17.4S, v6.4S, v18.4S          // ....................................*.............
        // mul v1.4S, v18.4S, v29.4S              // ....................................*.............
        // mul v1.4S, v1.4S, v6.4S                // ....................................*.............
        // sqdmulh v1.4S, v1.4S, v28.4S           // .....................................*............
        // shsub v24.4S, v17.4S, v1.4S            // .....................................*............
        // add v13.4S, v22.4S, v21.4S             // .....................................*............
        // sub v22.4S, v22.4S, v21.4S             // .....................................*............
        // add v21.4S, v5.4S, v27.4S              // ......................................*...........
        // sub v1.4S, v5.4S, v27.4S               // ......................................*...........
        // add v27.4S, v7.4S, v11.4S              // ......................................*...........
        // sub v11.4S, v7.4S, v11.4S              // ......................................*...........
        // add v17.4S, v19.4S, v24.4S             // .......................................*..........
        // sub v19.4S, v19.4S, v24.4S             // .......................................*..........
        // add v10.4S, v13.4S, v21.4S             // .......................................*..........
        // sub v5.4S, v13.4S, v21.4S              // .......................................*..........
        // mul v18.4S, v1.4S, v2.S[0]             // ........................................*.........
        // sqrdmulh v1.4S, v1.4S, v2.S[1]         // ........................................*.........
        // mls v18.4S, v1.4S, v28.4S              // ........................................*.........
        // add v13.4S, v22.4S, v18.4S             // ........................................*.........
        // sub v18.4S, v22.4S, v18.4S             // .........................................*........
        // add v21.4S, v27.4S, v17.4S             // .........................................*........
        // sub v17.4S, v27.4S, v17.4S             // .........................................*........
        // mul v7.4S, v19.4S, v2.S[0]             // .........................................*........
        // sqrdmulh v1.4S, v19.4S, v2.S[1]        // ..........................................*.......
        // mls v7.4S, v1.4S, v28.4S               // ..........................................*.......
        // add v1.4S, v11.4S, v7.4S               // ..........................................*.......
        // sub v19.4S, v11.4S, v7.4S              // ..........................................*.......
        // add v7.4S, v10.4S, v21.4S              // ...........................................*......
        // sub v11.4S, v10.4S, v21.4S             // ...........................................*......
        // mul v22.4S, v1.4S, v16.S[0]            // ...........................................*......
        // sqrdmulh v1.4S, v1.4S, v16.S[1]        // ...........................................*......
        // mls v22.4S, v1.4S, v28.4S              // ............................................*.....
        // add v24.4S, v13.4S, v22.4S             // ............................................*.....
        // sub v16.4S, v13.4S, v22.4S             // ............................................*.....
        // mul v27.4S, v17.4S, v15.S[0]           // ............................................*.....
        // sqrdmulh v1.4S, v17.4S, v15.S[1]       // .............................................*....
        // mls v27.4S, v1.4S, v28.4S              // .............................................*....
        // add v21.4S, v5.4S, v27.4S              // .............................................*....
        // sub v17.4S, v5.4S, v27.4S              // .............................................*....
        // mul v13.4S, v19.4S, v0.S[0]            // ..............................................*...
        // sqrdmulh v1.4S, v19.4S, v0.S[1]        // ..............................................*...
        // mls v13.4S, v1.4S, v28.4S              // ..............................................*...
        // add v1.4S, v18.4S, v13.4S              // ..............................................*...
        // sub v19.4S, v18.4S, v13.4S             // ...............................................*..
        // str q7, [x5]                           // ...............................................*..
        // str q24, [x5, #16]                     // ...............................................*..
        // str q21, [x5, #32]                     // ...............................................*..
        // str q1, [x5, #48]                      // ................................................*.
        // str q11, [x5, #64]                     // ................................................*.
        // str q16, [x5, #80]                     // ................................................*.
        // str q17, [x5, #96]                     // ................................................*.
        // str q19, [x5, #112]                    // .................................................*

        slothy_zone7_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11110000
    ret
.Lwntt_spectral_11111100:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone8_begin:
                                                // Instructions:    201
                                                // Expected cycles: 50
                                                // Expected IPC:    4.02
                                                //
                                                // --------------- cycle (expected) ---------------->
                                                // 0                        25
                                                // |------------------------|
        ldr q21, [x5, #64]                      // *................................................. // @slothy:reads=["ntt_x5_64"]
        ldr q14, [x5, #48]                      // *................................................. // @slothy:reads=["ntt_x5_48"]
        ldr d24, [x7, #48]                      // *................................................. // @slothy:reads=["ntt_x7_48"]
        ldr q15, [x5, #112]                     // *................................................. // @slothy:reads=["ntt_x5_112"]
        ldr q17, [x5, #80]                      // .*................................................ // @slothy:reads=["ntt_x5_80"]
        ldr q11, [x5]                           // .*................................................ // @slothy:reads=["ntt_x5_0"]
        ldr q19, [x5, #96]                      // .*................................................ // @slothy:reads=["ntt_x5_96"]
        ldr q22, [x5, #16]                      // .*................................................ // @slothy:reads=["ntt_x5_16"]
        ldr d10, [x7, #32]                      // ..*............................................... // @slothy:reads=["ntt_x7_32"]
        ldr d20, [x7, #24]                      // ..*............................................... // @slothy:reads=["ntt_x7_24"]
        ldr d9, [x7, #56]                       // ..*............................................... // @slothy:reads=["ntt_x7_56"]
        ldr d5, [x7, #16]                       // ..*............................................... // @slothy:reads=["ntt_x7_16"]
        ldr q1, [x5, #32]                       // ...*.............................................. // @slothy:reads=["ntt_x5_32"]
        add v16.4S, v11.4S, v21.4S              // ...*..............................................
        sub v27.4S, v11.4S, v21.4S              // ...*..............................................
        ldr d0, [x7]                            // ...*.............................................. // @slothy:reads=["ntt_x7_0"]
        ldr d12, [x7, #40]                      // ....*............................................. // @slothy:reads=["ntt_x7_40"]
        ldr d8, [x7, #8]                        // ....*............................................. // @slothy:reads=["ntt_x7_8"]
        add v21.4S, v22.4S, v17.4S              // ....*.............................................
        sub v17.4S, v22.4S, v17.4S              // ....*.............................................
        mul v6.4S, v17.4S, v0.S[0]              // .....*............................................
        sqrdmulh v13.4S, v17.4S, v0.S[1]        // .....*............................................
        mls v6.4S, v13.4S, v28.4S               // .....*............................................
        add v22.4S, v1.4S, v19.4S               // .....*............................................
        sub v3.4S, v1.4S, v19.4S                // ......*...........................................
        mul v4.4S, v3.4S, v8.S[0]               // ......*...........................................
        sqrdmulh v1.4S, v3.4S, v8.S[1]          // ......*...........................................
        mls v4.4S, v1.4S, v28.4S                // ......*...........................................
        add v17.4S, v14.4S, v15.4S              // .......*..........................................
        sub v1.4S, v14.4S, v15.4S               // .......*..........................................
        mul v14.4S, v1.4S, v5.S[0]              // .......*..........................................
        sqrdmulh v1.4S, v1.4S, v5.S[1]          // .......*..........................................
        mls v14.4S, v1.4S, v28.4S               // ........*.........................................
        add v11.4S, v16.4S, v22.4S              // ........*.........................................
        sub v19.4S, v16.4S, v22.4S              // ........*.........................................
        add v15.4S, v21.4S, v17.4S              // ........*.........................................
        sub v1.4S, v21.4S, v17.4S               // .........*........................................
        mul v3.4S, v1.4S, v20.S[0]              // .........*........................................
        sqrdmulh v1.4S, v1.4S, v20.S[1]         // .........*........................................
        mls v3.4S, v1.4S, v28.4S                // .........*........................................
        add v16.4S, v27.4S, v4.4S               // ..........*.......................................
        sub v18.4S, v27.4S, v4.4S               // ..........*.......................................
        add v17.4S, v6.4S, v14.4S               // ..........*.......................................
        sub v21.4S, v6.4S, v14.4S               // ..........*.......................................
        mul v6.4S, v21.4S, v20.S[0]             // ...........*......................................
        sqrdmulh v1.4S, v21.4S, v20.S[1]        // ...........*......................................
        mls v6.4S, v1.4S, v28.4S                // ...........*......................................
        add v7.4S, v11.4S, v15.4S               // ...........*......................................
        sub v11.4S, v11.4S, v15.4S              // ............*.....................................
        add v22.4S, v19.4S, v3.4S               // ............*.....................................
        sub v27.4S, v19.4S, v3.4S               // ............*.....................................
        add v13.4S, v16.4S, v17.4S              // ............*.....................................
        sub v4.4S, v16.4S, v17.4S               // .............*....................................
        add v19.4S, v18.4S, v6.4S               // .............*....................................
        sub v2.4S, v18.4S, v6.4S                // .............*....................................
        ldr q16, [x8]                           // .............*.................................... // @slothy:reads=["ntt_x8_0"]
        ldr q6, [x8, #16]                       // ..............*................................... // @slothy:reads=["ntt_x8_16"]
        ldr q17, [x8, #32]                      // ..............*................................... // @slothy:reads=["ntt_x8_32"]
        ldr q14, [x8, #48]                      // ..............*................................... // @slothy:reads=["ntt_x8_48"]
        ldr q21, [x8, #64]                      // ..............*................................... // @slothy:reads=["ntt_x8_64"]
        ldr q1, [x8, #80]                       // ...............*.................................. // @slothy:reads=["ntt_x8_80"]
        ldr q3, [x8, #96]                       // ...............*.................................. // @slothy:reads=["ntt_x8_96"]
        ldr q18, [x8, #112]                     // ...............*.................................. // @slothy:reads=["ntt_x8_112"]
        add v15.4S, v16.4S, v21.4S              // ...............*..................................
        sub v23.4S, v16.4S, v21.4S              // ................*.................................
        add v16.4S, v6.4S, v1.4S                // ................*.................................
        sub v1.4S, v6.4S, v1.4S                 // ................*.................................
        mul v6.4S, v1.4S, v0.S[0]               // ................*.................................
        sqrdmulh v1.4S, v1.4S, v0.S[1]          // .................*................................
        mls v6.4S, v1.4S, v28.4S                // .................*................................
        add v21.4S, v17.4S, v3.4S               // .................*................................
        sub v1.4S, v17.4S, v3.4S                // .................*................................
        mul v3.4S, v1.4S, v8.S[0]               // ..................*...............................
        sqrdmulh v1.4S, v1.4S, v8.S[1]          // ..................*...............................
        mls v3.4S, v1.4S, v28.4S                // ..................*...............................
        add v17.4S, v14.4S, v18.4S              // ..................*...............................
        sub v1.4S, v14.4S, v18.4S               // ...................*..............................
        mul v0.4S, v1.4S, v5.S[0]               // ...................*..............................
        sqrdmulh v1.4S, v1.4S, v5.S[1]          // ...................*..............................
        mls v0.4S, v1.4S, v28.4S                // ...................*..............................
        add v5.4S, v15.4S, v21.4S               // ....................*.............................
        sub v18.4S, v15.4S, v21.4S              // ....................*.............................
        add v15.4S, v16.4S, v17.4S              // ....................*.............................
        sub v1.4S, v16.4S, v17.4S               // ....................*.............................
        mul v14.4S, v1.4S, v20.S[0]             // .....................*............................
        sqrdmulh v1.4S, v1.4S, v20.S[1]         // .....................*............................
        mls v14.4S, v1.4S, v28.4S               // .....................*............................
        add v16.4S, v23.4S, v3.4S               // .....................*............................
        sub v21.4S, v23.4S, v3.4S               // ......................*...........................
        add v17.4S, v6.4S, v0.4S                // ......................*...........................
        sub v1.4S, v6.4S, v0.4S                 // ......................*...........................
        mul v3.4S, v1.4S, v20.S[0]              // ......................*...........................
        sqrdmulh v1.4S, v1.4S, v20.S[1]         // .......................*..........................
        mls v3.4S, v1.4S, v28.4S                // .......................*..........................
        add v0.4S, v5.4S, v15.4S                // .......................*..........................
        sub v8.4S, v5.4S, v15.4S                // .......................*..........................
        add v20.4S, v18.4S, v14.4S              // ........................*.........................
        sub v23.4S, v18.4S, v14.4S              // ........................*.........................
        add v5.4S, v16.4S, v17.4S               // ........................*.........................
        sub v18.4S, v16.4S, v17.4S              // ........................*.........................
        srshr v1.4S, v18.4S, #26                // .........................*........................
        sub v16.4S, v21.4S, v3.4S               // .........................*........................
        add v15.4S, v21.4S, v3.4S               // .........................*........................
        mls v18.4S, v1.4S, v28.4S               // .........................*........................
        srshr v1.4S, v5.4S, #26                 // ..........................*.......................
        mls v5.4S, v1.4S, v28.4S                // ..........................*.......................
        srshr v1.4S, v20.4S, #26                // ..........................*.......................
        mls v20.4S, v1.4S, v28.4S               // ..........................*.......................
        srshr v1.4S, v0.4S, #26                 // ...........................*......................
        mls v0.4S, v1.4S, v28.4S                // ...........................*......................
        srshr v1.4S, v23.4S, #26                // ...........................*......................
        mls v23.4S, v1.4S, v28.4S               // ...........................*......................
        srshr v1.4S, v8.4S, #26                 // ............................*.....................
        mls v8.4S, v1.4S, v28.4S                // ............................*.....................
        mul v1.4S, v0.4S, v29.4S                // ............................*.....................
        sqdmulh v17.4S, v7.4S, v0.4S            // ............................*.....................
        mul v1.4S, v1.4S, v7.4S                 // .............................*....................
        sqdmulh v1.4S, v1.4S, v28.4S            // .............................*....................
        shsub v7.4S, v17.4S, v1.4S              // .............................*....................
        sqdmulh v17.4S, v11.4S, v8.4S           // .............................*....................
        mul v1.4S, v8.4S, v29.4S                // ..............................*...................
        mul v1.4S, v1.4S, v11.4S                // ..............................*...................
        sqdmulh v1.4S, v1.4S, v28.4S            // ..............................*...................
        shsub v21.4S, v17.4S, v1.4S             // ..............................*...................
        sqdmulh v17.4S, v22.4S, v20.4S          // ...............................*..................
        mul v1.4S, v20.4S, v29.4S               // ...............................*..................
        mul v1.4S, v1.4S, v22.4S                // ...............................*..................
        sqdmulh v1.4S, v1.4S, v28.4S            // ...............................*..................
        shsub v22.4S, v17.4S, v1.4S             // ................................*.................
        sqdmulh v17.4S, v27.4S, v23.4S          // ................................*.................
        mul v1.4S, v23.4S, v29.4S               // ................................*.................
        mul v1.4S, v1.4S, v27.4S                // ................................*.................
        sqdmulh v1.4S, v1.4S, v28.4S            // .................................*................
        shsub v27.4S, v17.4S, v1.4S             // .................................*................
        sqdmulh v17.4S, v13.4S, v5.4S           // .................................*................
        mul v1.4S, v5.4S, v29.4S                // .................................*................
        mul v1.4S, v1.4S, v13.4S                // ..................................*...............
        sqdmulh v1.4S, v1.4S, v28.4S            // ..................................*...............
        shsub v13.4S, v17.4S, v1.4S             // ..................................*...............
        sqdmulh v17.4S, v4.4S, v18.4S           // ..................................*...............
        mul v1.4S, v18.4S, v29.4S               // ...................................*..............
        mul v1.4S, v1.4S, v4.4S                 // ...................................*..............
        sqdmulh v1.4S, v1.4S, v28.4S            // ...................................*..............
        shsub v11.4S, v17.4S, v1.4S             // ...................................*..............
        sqdmulh v17.4S, v19.4S, v15.4S          // ....................................*.............
        mul v1.4S, v15.4S, v29.4S               // ....................................*.............
        mul v1.4S, v1.4S, v19.4S                // ....................................*.............
        sqdmulh v1.4S, v1.4S, v28.4S            // ....................................*.............
        shsub v19.4S, v17.4S, v1.4S             // .....................................*............
        sqdmulh v17.4S, v2.4S, v16.4S           // .....................................*............
        mul v1.4S, v16.4S, v29.4S               // .....................................*............
        mul v1.4S, v1.4S, v2.4S                 // .....................................*............
        sqdmulh v1.4S, v1.4S, v28.4S            // ......................................*...........
        shsub v16.4S, v17.4S, v1.4S             // ......................................*...........
        add v15.4S, v7.4S, v21.4S               // ......................................*...........
        sub v7.4S, v7.4S, v21.4S                // ......................................*...........
        add v21.4S, v22.4S, v27.4S              // .......................................*..........
        sub v1.4S, v22.4S, v27.4S               // .......................................*..........
        add v27.4S, v13.4S, v11.4S              // .......................................*..........
        sub v13.4S, v13.4S, v11.4S              // .......................................*..........
        add v17.4S, v19.4S, v16.4S              // ........................................*.........
        sub v16.4S, v19.4S, v16.4S              // ........................................*.........
        add v11.4S, v15.4S, v21.4S              // ........................................*.........
        sub v19.4S, v15.4S, v21.4S              // ........................................*.........
        mul v22.4S, v1.4S, v9.S[0]              // .........................................*........
        sqrdmulh v1.4S, v1.4S, v9.S[1]          // .........................................*........
        mls v22.4S, v1.4S, v28.4S               // .........................................*........
        add v15.4S, v7.4S, v22.4S               // .........................................*........
        sub v18.4S, v7.4S, v22.4S               // ..........................................*.......
        add v21.4S, v27.4S, v17.4S              // ..........................................*.......
        sub v17.4S, v27.4S, v17.4S              // ..........................................*.......
        mul v27.4S, v16.4S, v9.S[0]             // ..........................................*.......
        sqrdmulh v1.4S, v16.4S, v9.S[1]         // ...........................................*......
        mls v27.4S, v1.4S, v28.4S               // ...........................................*......
        add v1.4S, v13.4S, v27.4S               // ...........................................*......
        sub v16.4S, v13.4S, v27.4S              // ...........................................*......
        add v7.4S, v11.4S, v21.4S               // ............................................*.....
        sub v22.4S, v11.4S, v21.4S              // ............................................*.....
        mul v27.4S, v1.4S, v10.S[0]             // ............................................*.....
        sqrdmulh v1.4S, v1.4S, v10.S[1]         // ............................................*.....
        mls v27.4S, v1.4S, v28.4S               // .............................................*....
        add v13.4S, v15.4S, v27.4S              // .............................................*....
        sub v15.4S, v15.4S, v27.4S              // .............................................*....
        mul v11.4S, v17.4S, v12.S[0]            // .............................................*....
        sqrdmulh v1.4S, v17.4S, v12.S[1]        // ..............................................*...
        mls v11.4S, v1.4S, v28.4S               // ..............................................*...
        add v21.4S, v19.4S, v11.4S              // ..............................................*...
        sub v17.4S, v19.4S, v11.4S              // ..............................................*...
        mul v19.4S, v16.4S, v24.S[0]            // ...............................................*..
        sqrdmulh v1.4S, v16.4S, v24.S[1]        // ...............................................*..
        mls v19.4S, v1.4S, v28.4S               // ...............................................*..
        add v1.4S, v18.4S, v19.4S               // ...............................................*..
        sub v16.4S, v18.4S, v19.4S              // ................................................*.
        str q7, [x5]                            // ................................................*. // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #16]                      // ................................................*. // @slothy:writes=["ntt_x5_16"]
        str q21, [x5, #32]                      // ................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                       // .................................................* // @slothy:writes=["ntt_x5_48"]
        str q22, [x5, #64]                      // .................................................* // @slothy:writes=["ntt_x5_64"]
        str q15, [x5, #80]                      // .................................................* // @slothy:writes=["ntt_x5_80"]
        str q17, [x5, #96]                      // .................................................* // @slothy:writes=["ntt_x5_96"]
        str q16, [x5, #112]                     // ..................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // ---------------- cycle (expected) ---------------->
                                                 // 0                        25
                                                 // |------------------------|-------------------------
        // ldr d0, [x7]                          // ...*...............................................
        // ldr d8, [x7, #8]                      // ....*..............................................
        // ldr d5, [x7, #16]                     // ..*................................................
        // ldr d20, [x7, #24]                    // ..*................................................
        // ldr d10, [x7, #32]                    // ..*................................................
        // ldr d12, [x7, #40]                    // ....*..............................................
        // ldr d24, [x7, #48]                    // *..................................................
        // ldr d9, [x7, #56]                     // ..*................................................
        // ldr q11, [x5]                         // .*.................................................
        // ldr q22, [x5, #16]                    // .*.................................................
        // ldr q1, [x5, #32]                     // ...*...............................................
        // ldr q14, [x5, #48]                    // *..................................................
        // ldr q21, [x5, #64]                    // *..................................................
        // ldr q17, [x5, #80]                    // .*.................................................
        // ldr q19, [x5, #96]                    // .*.................................................
        // ldr q15, [x5, #112]                   // *..................................................
        // add v16.4S, v11.4S, v21.4S            // ...*...............................................
        // sub v27.4S, v11.4S, v21.4S            // ...*...............................................
        // add v21.4S, v22.4S, v17.4S            // ....*..............................................
        // sub v17.4S, v22.4S, v17.4S            // ....*..............................................
        // mul v6.4S, v17.4S, v0.S[0]            // .....*.............................................
        // sqrdmulh v13.4S, v17.4S, v0.S[1]      // .....*.............................................
        // mls v6.4S, v13.4S, v28.4S             // .....*.............................................
        // add v22.4S, v1.4S, v19.4S             // .....*.............................................
        // sub v3.4S, v1.4S, v19.4S              // ......*............................................
        // mul v4.4S, v3.4S, v8.S[0]             // ......*............................................
        // sqrdmulh v1.4S, v3.4S, v8.S[1]        // ......*............................................
        // mls v4.4S, v1.4S, v28.4S              // ......*............................................
        // add v17.4S, v14.4S, v15.4S            // .......*...........................................
        // sub v1.4S, v14.4S, v15.4S             // .......*...........................................
        // mul v14.4S, v1.4S, v5.S[0]            // .......*...........................................
        // sqrdmulh v1.4S, v1.4S, v5.S[1]        // .......*...........................................
        // mls v14.4S, v1.4S, v28.4S             // ........*..........................................
        // add v11.4S, v16.4S, v22.4S            // ........*..........................................
        // sub v19.4S, v16.4S, v22.4S            // ........*..........................................
        // add v15.4S, v21.4S, v17.4S            // ........*..........................................
        // sub v1.4S, v21.4S, v17.4S             // .........*.........................................
        // mul v3.4S, v1.4S, v20.S[0]            // .........*.........................................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]       // .........*.........................................
        // mls v3.4S, v1.4S, v28.4S              // .........*.........................................
        // add v16.4S, v27.4S, v4.4S             // ..........*........................................
        // sub v18.4S, v27.4S, v4.4S             // ..........*........................................
        // add v17.4S, v6.4S, v14.4S             // ..........*........................................
        // sub v21.4S, v6.4S, v14.4S             // ..........*........................................
        // mul v6.4S, v21.4S, v20.S[0]           // ...........*.......................................
        // sqrdmulh v1.4S, v21.4S, v20.S[1]      // ...........*.......................................
        // mls v6.4S, v1.4S, v28.4S              // ...........*.......................................
        // add v7.4S, v11.4S, v15.4S             // ...........*.......................................
        // sub v11.4S, v11.4S, v15.4S            // ............*......................................
        // add v22.4S, v19.4S, v3.4S             // ............*......................................
        // sub v27.4S, v19.4S, v3.4S             // ............*......................................
        // add v13.4S, v16.4S, v17.4S            // ............*......................................
        // sub v4.4S, v16.4S, v17.4S             // .............*.....................................
        // add v19.4S, v18.4S, v6.4S             // .............*.....................................
        // sub v2.4S, v18.4S, v6.4S              // .............*.....................................
        // ldr q16, [x8]                         // .............*.....................................
        // ldr q6, [x8, #16]                     // ..............*....................................
        // ldr q17, [x8, #32]                    // ..............*....................................
        // ldr q14, [x8, #48]                    // ..............*....................................
        // ldr q21, [x8, #64]                    // ..............*....................................
        // ldr q1, [x8, #80]                     // ...............*...................................
        // ldr q3, [x8, #96]                     // ...............*...................................
        // ldr q18, [x8, #112]                   // ...............*...................................
        // add v15.4S, v16.4S, v21.4S            // ...............*...................................
        // sub v23.4S, v16.4S, v21.4S            // ................*..................................
        // add v16.4S, v6.4S, v1.4S              // ................*..................................
        // sub v1.4S, v6.4S, v1.4S               // ................*..................................
        // mul v6.4S, v1.4S, v0.S[0]             // ................*..................................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]        // .................*.................................
        // mls v6.4S, v1.4S, v28.4S              // .................*.................................
        // add v21.4S, v17.4S, v3.4S             // .................*.................................
        // sub v1.4S, v17.4S, v3.4S              // .................*.................................
        // mul v3.4S, v1.4S, v8.S[0]             // ..................*................................
        // sqrdmulh v1.4S, v1.4S, v8.S[1]        // ..................*................................
        // mls v3.4S, v1.4S, v28.4S              // ..................*................................
        // add v17.4S, v14.4S, v18.4S            // ..................*................................
        // sub v1.4S, v14.4S, v18.4S             // ...................*...............................
        // mul v0.4S, v1.4S, v5.S[0]             // ...................*...............................
        // sqrdmulh v1.4S, v1.4S, v5.S[1]        // ...................*...............................
        // mls v0.4S, v1.4S, v28.4S              // ...................*...............................
        // add v5.4S, v15.4S, v21.4S             // ....................*..............................
        // sub v18.4S, v15.4S, v21.4S            // ....................*..............................
        // add v15.4S, v16.4S, v17.4S            // ....................*..............................
        // sub v1.4S, v16.4S, v17.4S             // ....................*..............................
        // mul v14.4S, v1.4S, v20.S[0]           // .....................*.............................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]       // .....................*.............................
        // mls v14.4S, v1.4S, v28.4S             // .....................*.............................
        // add v16.4S, v23.4S, v3.4S             // .....................*.............................
        // sub v21.4S, v23.4S, v3.4S             // ......................*............................
        // add v17.4S, v6.4S, v0.4S              // ......................*............................
        // sub v1.4S, v6.4S, v0.4S               // ......................*............................
        // mul v3.4S, v1.4S, v20.S[0]            // ......................*............................
        // sqrdmulh v1.4S, v1.4S, v20.S[1]       // .......................*...........................
        // mls v3.4S, v1.4S, v28.4S              // .......................*...........................
        // add v0.4S, v5.4S, v15.4S              // .......................*...........................
        // sub v8.4S, v5.4S, v15.4S              // .......................*...........................
        // add v20.4S, v18.4S, v14.4S            // ........................*..........................
        // sub v23.4S, v18.4S, v14.4S            // ........................*..........................
        // add v5.4S, v16.4S, v17.4S             // ........................*..........................
        // sub v18.4S, v16.4S, v17.4S            // ........................*..........................
        // add v15.4S, v21.4S, v3.4S             // .........................*.........................
        // sub v16.4S, v21.4S, v3.4S             // .........................*.........................
        // srshr v1.4S, v0.4S, #26               // ...........................*.......................
        // mls v0.4S, v1.4S, v28.4S              // ...........................*.......................
        // srshr v1.4S, v8.4S, #26               // ............................*......................
        // mls v8.4S, v1.4S, v28.4S              // ............................*......................
        // srshr v1.4S, v20.4S, #26              // ..........................*........................
        // mls v20.4S, v1.4S, v28.4S             // ..........................*........................
        // srshr v1.4S, v23.4S, #26              // ...........................*.......................
        // mls v23.4S, v1.4S, v28.4S             // ...........................*.......................
        // srshr v1.4S, v5.4S, #26               // ..........................*........................
        // mls v5.4S, v1.4S, v28.4S              // ..........................*........................
        // srshr v1.4S, v18.4S, #26              // .........................*.........................
        // mls v18.4S, v1.4S, v28.4S             // .........................*.........................
        // sqdmulh v17.4S, v7.4S, v0.4S          // ............................*......................
        // mul v1.4S, v0.4S, v29.4S              // ............................*......................
        // mul v1.4S, v1.4S, v7.4S               // .............................*.....................
        // sqdmulh v1.4S, v1.4S, v28.4S          // .............................*.....................
        // shsub v7.4S, v17.4S, v1.4S            // .............................*.....................
        // sqdmulh v17.4S, v11.4S, v8.4S         // .............................*.....................
        // mul v1.4S, v8.4S, v29.4S              // ..............................*....................
        // mul v1.4S, v1.4S, v11.4S              // ..............................*....................
        // sqdmulh v1.4S, v1.4S, v28.4S          // ..............................*....................
        // shsub v21.4S, v17.4S, v1.4S           // ..............................*....................
        // sqdmulh v17.4S, v22.4S, v20.4S        // ...............................*...................
        // mul v1.4S, v20.4S, v29.4S             // ...............................*...................
        // mul v1.4S, v1.4S, v22.4S              // ...............................*...................
        // sqdmulh v1.4S, v1.4S, v28.4S          // ...............................*...................
        // shsub v22.4S, v17.4S, v1.4S           // ................................*..................
        // sqdmulh v17.4S, v27.4S, v23.4S        // ................................*..................
        // mul v1.4S, v23.4S, v29.4S             // ................................*..................
        // mul v1.4S, v1.4S, v27.4S              // ................................*..................
        // sqdmulh v1.4S, v1.4S, v28.4S          // .................................*.................
        // shsub v27.4S, v17.4S, v1.4S           // .................................*.................
        // sqdmulh v17.4S, v13.4S, v5.4S         // .................................*.................
        // mul v1.4S, v5.4S, v29.4S              // .................................*.................
        // mul v1.4S, v1.4S, v13.4S              // ..................................*................
        // sqdmulh v1.4S, v1.4S, v28.4S          // ..................................*................
        // shsub v13.4S, v17.4S, v1.4S           // ..................................*................
        // sqdmulh v17.4S, v4.4S, v18.4S         // ..................................*................
        // mul v1.4S, v18.4S, v29.4S             // ...................................*...............
        // mul v1.4S, v1.4S, v4.4S               // ...................................*...............
        // sqdmulh v1.4S, v1.4S, v28.4S          // ...................................*...............
        // shsub v11.4S, v17.4S, v1.4S           // ...................................*...............
        // sqdmulh v17.4S, v19.4S, v15.4S        // ....................................*..............
        // mul v1.4S, v15.4S, v29.4S             // ....................................*..............
        // mul v1.4S, v1.4S, v19.4S              // ....................................*..............
        // sqdmulh v1.4S, v1.4S, v28.4S          // ....................................*..............
        // shsub v19.4S, v17.4S, v1.4S           // .....................................*.............
        // sqdmulh v17.4S, v2.4S, v16.4S         // .....................................*.............
        // mul v1.4S, v16.4S, v29.4S             // .....................................*.............
        // mul v1.4S, v1.4S, v2.4S               // .....................................*.............
        // sqdmulh v1.4S, v1.4S, v28.4S          // ......................................*............
        // shsub v16.4S, v17.4S, v1.4S           // ......................................*............
        // add v15.4S, v7.4S, v21.4S             // ......................................*............
        // sub v7.4S, v7.4S, v21.4S              // ......................................*............
        // add v21.4S, v22.4S, v27.4S            // .......................................*...........
        // sub v1.4S, v22.4S, v27.4S             // .......................................*...........
        // add v27.4S, v13.4S, v11.4S            // .......................................*...........
        // sub v13.4S, v13.4S, v11.4S            // .......................................*...........
        // add v17.4S, v19.4S, v16.4S            // ........................................*..........
        // sub v16.4S, v19.4S, v16.4S            // ........................................*..........
        // add v11.4S, v15.4S, v21.4S            // ........................................*..........
        // sub v19.4S, v15.4S, v21.4S            // ........................................*..........
        // mul v22.4S, v1.4S, v9.S[0]            // .........................................*.........
        // sqrdmulh v1.4S, v1.4S, v9.S[1]        // .........................................*.........
        // mls v22.4S, v1.4S, v28.4S             // .........................................*.........
        // add v15.4S, v7.4S, v22.4S             // .........................................*.........
        // sub v18.4S, v7.4S, v22.4S             // ..........................................*........
        // add v21.4S, v27.4S, v17.4S            // ..........................................*........
        // sub v17.4S, v27.4S, v17.4S            // ..........................................*........
        // mul v27.4S, v16.4S, v9.S[0]           // ..........................................*........
        // sqrdmulh v1.4S, v16.4S, v9.S[1]       // ...........................................*.......
        // mls v27.4S, v1.4S, v28.4S             // ...........................................*.......
        // add v1.4S, v13.4S, v27.4S             // ...........................................*.......
        // sub v16.4S, v13.4S, v27.4S            // ...........................................*.......
        // add v7.4S, v11.4S, v21.4S             // ............................................*......
        // sub v22.4S, v11.4S, v21.4S            // ............................................*......
        // mul v27.4S, v1.4S, v10.S[0]           // ............................................*......
        // sqrdmulh v1.4S, v1.4S, v10.S[1]       // ............................................*......
        // mls v27.4S, v1.4S, v28.4S             // .............................................*.....
        // add v13.4S, v15.4S, v27.4S            // .............................................*.....
        // sub v15.4S, v15.4S, v27.4S            // .............................................*.....
        // mul v11.4S, v17.4S, v12.S[0]          // .............................................*.....
        // sqrdmulh v1.4S, v17.4S, v12.S[1]      // ..............................................*....
        // mls v11.4S, v1.4S, v28.4S             // ..............................................*....
        // add v21.4S, v19.4S, v11.4S            // ..............................................*....
        // sub v17.4S, v19.4S, v11.4S            // ..............................................*....
        // mul v19.4S, v16.4S, v24.S[0]          // ...............................................*...
        // sqrdmulh v1.4S, v16.4S, v24.S[1]      // ...............................................*...
        // mls v19.4S, v1.4S, v28.4S             // ...............................................*...
        // add v1.4S, v18.4S, v19.4S             // ...............................................*...
        // sub v16.4S, v18.4S, v19.4S            // ................................................*..
        // str q7, [x5]                          // ................................................*..
        // str q13, [x5, #16]                    // ................................................*..
        // str q21, [x5, #32]                    // ................................................*..
        // str q1, [x5, #48]                     // .................................................*.
        // str q22, [x5, #64]                    // .................................................*.
        // str q15, [x5, #80]                    // .................................................*.
        // str q17, [x5, #96]                    // .................................................*.
        // str q16, [x5, #112]                   // ..................................................*

        slothy_zone8_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11111100
    ret
.Lwntt_spectral_11111111:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone9_begin:
                                                 // Instructions:    205
                                                 // Expected cycles: 51
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ---------------- cycle (expected) ---------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|
        ldr q15, [x5, #64]                       // *.................................................. // @slothy:reads=["ntt_x5_64"]
        ldr d1, [x7, #32]                        // *.................................................. // @slothy:reads=["ntt_x7_32"]
        ldr q11, [x5, #16]                       // *.................................................. // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #112]                      // *.................................................. // @slothy:reads=["ntt_x5_112"]
        ldr q16, [x5, #80]                       // .*................................................. // @slothy:reads=["ntt_x5_80"]
        ldr q22, [x5]                            // .*................................................. // @slothy:reads=["ntt_x5_0"]
        ldr q17, [x5, #96]                       // .*................................................. // @slothy:reads=["ntt_x5_96"]
        ldr d10, [x7, #56]                       // .*................................................. // @slothy:reads=["ntt_x7_56"]
        ldr d2, [x7, #24]                        // ..*................................................ // @slothy:reads=["ntt_x7_24"]
        ldr d8, [x7, #40]                        // ..*................................................ // @slothy:reads=["ntt_x7_40"]
        ldr d0, [x7, #8]                         // ..*................................................ // @slothy:reads=["ntt_x7_8"]
        ldr d12, [x7, #16]                       // ..*................................................ // @slothy:reads=["ntt_x7_16"]
        add v21.4S, v22.4S, v15.4S               // ...*...............................................
        sub v5.4S, v22.4S, v15.4S                // ...*...............................................
        ldr q13, [x5, #32]                       // ...*............................................... // @slothy:reads=["ntt_x5_32"]
        ldr d24, [x7, #48]                       // ...*............................................... // @slothy:reads=["ntt_x7_48"]
        ldr d9, [x7]                             // ....*.............................................. // @slothy:reads=["ntt_x7_0"]
        ldr q14, [x5, #48]                       // ....*.............................................. // @slothy:reads=["ntt_x5_48"]
        add v15.4S, v11.4S, v16.4S               // ....*..............................................
        sub v20.4S, v11.4S, v16.4S               // ....*..............................................
        mul v6.4S, v20.4S, v9.S[0]               // .....*.............................................
        sqrdmulh v27.4S, v20.4S, v9.S[1]         // .....*.............................................
        mls v6.4S, v27.4S, v28.4S                // .....*.............................................
        add v23.4S, v13.4S, v17.4S               // .....*.............................................
        sub v3.4S, v13.4S, v17.4S                // ......*............................................
        mul v4.4S, v3.4S, v0.S[0]                // ......*............................................
        sqrdmulh v17.4S, v3.4S, v0.S[1]          // ......*............................................
        mls v4.4S, v17.4S, v28.4S                // ......*............................................
        add v16.4S, v14.4S, v19.4S               // .......*...........................................
        sub v17.4S, v14.4S, v19.4S               // .......*...........................................
        mul v14.4S, v17.4S, v12.S[0]             // .......*...........................................
        sqrdmulh v17.4S, v17.4S, v12.S[1]        // .......*...........................................
        mls v14.4S, v17.4S, v28.4S               // ........*..........................................
        add v11.4S, v21.4S, v23.4S               // ........*..........................................
        sub v19.4S, v21.4S, v23.4S               // ........*..........................................
        add v21.4S, v15.4S, v16.4S               // ........*..........................................
        sub v17.4S, v15.4S, v16.4S               // .........*.........................................
        mul v3.4S, v17.4S, v2.S[0]               // .........*.........................................
        sqrdmulh v17.4S, v17.4S, v2.S[1]         // .........*.........................................
        mls v3.4S, v17.4S, v28.4S                // .........*.........................................
        add v27.4S, v5.4S, v4.4S                 // ..........*........................................
        sub v15.4S, v5.4S, v4.4S                 // ..........*........................................
        add v16.4S, v6.4S, v14.4S                // ..........*........................................
        sub v14.4S, v6.4S, v14.4S                // ..........*........................................
        mul v6.4S, v14.4S, v2.S[0]               // ...........*.......................................
        sqrdmulh v17.4S, v14.4S, v2.S[1]         // ...........*.......................................
        mls v6.4S, v17.4S, v28.4S                // ...........*.......................................
        add v22.4S, v11.4S, v21.4S               // ...........*.......................................
        sub v11.4S, v11.4S, v21.4S               // ............*......................................
        add v21.4S, v19.4S, v3.4S                // ............*......................................
        sub v13.4S, v19.4S, v3.4S                // ............*......................................
        add v19.4S, v27.4S, v16.4S               // ............*......................................
        sub v4.4S, v27.4S, v16.4S                // .............*.....................................
        add v14.4S, v15.4S, v6.4S                // .............*.....................................
        sub v15.4S, v15.4S, v6.4S                // .............*.....................................
        ldr q27, [x8]                            // .............*..................................... // @slothy:reads=["ntt_x8_0"]
        ldr q6, [x8, #16]                        // ..............*.................................... // @slothy:reads=["ntt_x8_16"]
        ldr q3, [x8, #32]                        // ..............*.................................... // @slothy:reads=["ntt_x8_32"]
        ldr q20, [x8, #48]                       // ..............*.................................... // @slothy:reads=["ntt_x8_48"]
        ldr q16, [x8, #64]                       // ..............*.................................... // @slothy:reads=["ntt_x8_64"]
        ldr q17, [x8, #80]                       // ...............*................................... // @slothy:reads=["ntt_x8_80"]
        ldr q5, [x8, #96]                        // ...............*................................... // @slothy:reads=["ntt_x8_96"]
        ldr q18, [x8, #112]                      // ...............*................................... // @slothy:reads=["ntt_x8_112"]
        add v7.4S, v27.4S, v16.4S                // ...............*...................................
        sub v23.4S, v27.4S, v16.4S               // ................*..................................
        add v27.4S, v6.4S, v17.4S                // ................*..................................
        sub v17.4S, v6.4S, v17.4S                // ................*..................................
        mul v6.4S, v17.4S, v9.S[0]               // ................*..................................
        sqrdmulh v9.4S, v17.4S, v9.S[1]          // .................*.................................
        mls v6.4S, v9.4S, v28.4S                 // .................*.................................
        add v16.4S, v3.4S, v5.4S                 // .................*.................................
        sub v9.4S, v3.4S, v5.4S                  // .................*.................................
        mul v3.4S, v9.4S, v0.S[0]                // ..................*................................
        sqrdmulh v9.4S, v9.4S, v0.S[1]           // ..................*................................
        mls v3.4S, v9.4S, v28.4S                 // ..................*................................
        add v17.4S, v20.4S, v18.4S               // ..................*................................
        sub v9.4S, v20.4S, v18.4S                // ...................*...............................
        mul v0.4S, v9.4S, v12.S[0]               // ...................*...............................
        sqrdmulh v9.4S, v9.4S, v12.S[1]          // ...................*...............................
        mls v0.4S, v9.4S, v28.4S                 // ...................*...............................
        add v5.4S, v7.4S, v16.4S                 // ....................*..............................
        sub v20.4S, v7.4S, v16.4S                // ....................*..............................
        add v18.4S, v27.4S, v17.4S               // ....................*..............................
        sub v12.4S, v27.4S, v17.4S               // ....................*..............................
        mul v9.4S, v12.4S, v2.S[0]               // .....................*.............................
        sqrdmulh v12.4S, v12.4S, v2.S[1]         // .....................*.............................
        mls v9.4S, v12.4S, v28.4S                // .....................*.............................
        add v7.4S, v23.4S, v3.4S                 // .....................*.............................
        sub v27.4S, v23.4S, v3.4S                // ......................*............................
        add v16.4S, v6.4S, v0.4S                 // ......................*............................
        sub v6.4S, v6.4S, v0.4S                  // ......................*............................
        mul v3.4S, v6.4S, v2.S[0]                // ......................*............................
        sqrdmulh v17.4S, v6.4S, v2.S[1]          // .......................*...........................
        mls v3.4S, v17.4S, v28.4S                // .......................*...........................
        add v0.4S, v5.4S, v18.4S                 // .......................*...........................
        sub v12.4S, v5.4S, v18.4S                // .......................*...........................
        add v2.4S, v20.4S, v9.4S                 // ........................*..........................
        sub v20.4S, v20.4S, v9.4S                // ........................*..........................
        add v23.4S, v7.4S, v16.4S                // ........................*..........................
        sub v5.4S, v7.4S, v16.4S                 // ........................*..........................
        add v18.4S, v27.4S, v3.4S                // .........................*.........................
        sub v7.4S, v27.4S, v3.4S                 // .........................*.........................
        srshr v17.4S, v0.4S, #26                 // .........................*.........................
        srshr v6.4S, v12.4S, #26                 // .........................*.........................
        mls v0.4S, v17.4S, v28.4S                // ..........................*........................
        srshr v9.4S, v18.4S, #26                 // ..........................*........................
        mls v18.4S, v9.4S, v28.4S                // ..........................*........................
        srshr v9.4S, v2.4S, #26                  // ..........................*........................
        srshr v3.4S, v23.4S, #26                 // ...........................*.......................
        mls v2.4S, v9.4S, v28.4S                 // ...........................*.......................
        srshr v9.4S, v20.4S, #26                 // ...........................*.......................
        mls v20.4S, v9.4S, v28.4S                // ...........................*.......................
        srshr v9.4S, v5.4S, #26                  // ............................*......................
        mls v5.4S, v9.4S, v28.4S                 // ............................*......................
        mul v9.4S, v0.4S, v29.4S                 // ............................*......................
        mls v12.4S, v6.4S, v28.4S                // ............................*......................
        srshr v6.4S, v7.4S, #26                  // .............................*.....................
        mls v7.4S, v6.4S, v28.4S                 // .............................*.....................
        mul v9.4S, v9.4S, v22.4S                 // .............................*.....................
        sqdmulh v17.4S, v22.4S, v0.4S            // .............................*.....................
        mls v23.4S, v3.4S, v28.4S                // ..............................*....................
        sqdmulh v9.4S, v9.4S, v28.4S             // ..............................*....................
        shsub v22.4S, v17.4S, v9.4S              // ..............................*....................
        sqdmulh v17.4S, v11.4S, v12.4S           // ..............................*....................
        mul v9.4S, v12.4S, v29.4S                // ...............................*...................
        mul v9.4S, v9.4S, v11.4S                 // ...............................*...................
        sqdmulh v9.4S, v9.4S, v28.4S             // ...............................*...................
        shsub v16.4S, v17.4S, v9.4S              // ...............................*...................
        sqdmulh v17.4S, v21.4S, v2.4S            // ................................*..................
        mul v9.4S, v2.4S, v29.4S                 // ................................*..................
        mul v9.4S, v9.4S, v21.4S                 // ................................*..................
        sqdmulh v9.4S, v9.4S, v28.4S             // ................................*..................
        shsub v27.4S, v17.4S, v9.4S              // .................................*.................
        sqdmulh v17.4S, v13.4S, v20.4S           // .................................*.................
        mul v9.4S, v20.4S, v29.4S                // .................................*.................
        mul v9.4S, v9.4S, v13.4S                 // .................................*.................
        sqdmulh v9.4S, v9.4S, v28.4S             // ..................................*................
        shsub v11.4S, v17.4S, v9.4S              // ..................................*................
        sqdmulh v17.4S, v19.4S, v23.4S           // ..................................*................
        mul v9.4S, v23.4S, v29.4S                // ..................................*................
        mul v9.4S, v9.4S, v19.4S                 // ...................................*...............
        sqdmulh v9.4S, v9.4S, v28.4S             // ...................................*...............
        shsub v13.4S, v17.4S, v9.4S              // ...................................*...............
        sqdmulh v17.4S, v4.4S, v5.4S             // ...................................*...............
        mul v9.4S, v5.4S, v29.4S                 // ....................................*..............
        mul v9.4S, v9.4S, v4.4S                  // ....................................*..............
        sqdmulh v9.4S, v9.4S, v28.4S             // ....................................*..............
        shsub v21.4S, v17.4S, v9.4S              // ....................................*..............
        sqdmulh v17.4S, v14.4S, v18.4S           // .....................................*.............
        mul v9.4S, v18.4S, v29.4S                // .....................................*.............
        mul v9.4S, v9.4S, v14.4S                 // .....................................*.............
        sqdmulh v9.4S, v9.4S, v28.4S             // .....................................*.............
        shsub v19.4S, v17.4S, v9.4S              // ......................................*............
        sqdmulh v17.4S, v15.4S, v7.4S            // ......................................*............
        mul v9.4S, v7.4S, v29.4S                 // ......................................*............
        mul v9.4S, v9.4S, v15.4S                 // ......................................*............
        sqdmulh v9.4S, v9.4S, v28.4S             // .......................................*...........
        shsub v17.4S, v17.4S, v9.4S              // .......................................*...........
        add v15.4S, v22.4S, v16.4S               // .......................................*...........
        sub v22.4S, v22.4S, v16.4S               // .......................................*...........
        add v16.4S, v27.4S, v11.4S               // ........................................*..........
        sub v9.4S, v27.4S, v11.4S                // ........................................*..........
        add v11.4S, v13.4S, v21.4S               // ........................................*..........
        sub v27.4S, v13.4S, v21.4S               // ........................................*..........
        add v21.4S, v19.4S, v17.4S               // .........................................*.........
        sub v17.4S, v19.4S, v17.4S               // .........................................*.........
        add v19.4S, v15.4S, v16.4S               // .........................................*.........
        sub v18.4S, v15.4S, v16.4S               // .........................................*.........
        mul v13.4S, v9.4S, v10.S[0]              // ..........................................*........
        sqrdmulh v9.4S, v9.4S, v10.S[1]          // ..........................................*........
        mls v13.4S, v9.4S, v28.4S                // ..........................................*........
        add v15.4S, v22.4S, v13.4S               // ..........................................*........
        sub v7.4S, v22.4S, v13.4S                // ...........................................*.......
        add v16.4S, v11.4S, v21.4S               // ...........................................*.......
        sub v9.4S, v11.4S, v21.4S                // ...........................................*.......
        mul v11.4S, v17.4S, v10.S[0]             // ...........................................*.......
        sqrdmulh v17.4S, v17.4S, v10.S[1]        // ............................................*......
        mls v11.4S, v17.4S, v28.4S               // ............................................*......
        add v21.4S, v27.4S, v11.4S               // ............................................*......
        sub v17.4S, v27.4S, v11.4S               // ............................................*......
        add v22.4S, v19.4S, v16.4S               // .............................................*.....
        sub v27.4S, v19.4S, v16.4S               // .............................................*.....
        mul v19.4S, v21.4S, v1.S[0]              // .............................................*.....
        sqrdmulh v1.4S, v21.4S, v1.S[1]          // .............................................*.....
        mls v19.4S, v1.4S, v28.4S                // ..............................................*....
        add v13.4S, v15.4S, v19.4S               // ..............................................*....
        sub v11.4S, v15.4S, v19.4S               // ..............................................*....
        mul v19.4S, v9.4S, v8.S[0]               // ..............................................*....
        sqrdmulh v1.4S, v9.4S, v8.S[1]           // ...............................................*...
        mls v19.4S, v1.4S, v28.4S                // ...............................................*...
        add v15.4S, v18.4S, v19.4S               // ...............................................*...
        sub v21.4S, v18.4S, v19.4S               // ...............................................*...
        mul v16.4S, v17.4S, v24.S[0]             // ................................................*..
        sqrdmulh v1.4S, v17.4S, v24.S[1]         // ................................................*..
        mls v16.4S, v1.4S, v28.4S                // ................................................*..
        add v1.4S, v7.4S, v16.4S                 // ................................................*..
        sub v17.4S, v7.4S, v16.4S                // .................................................*.
        str q22, [x5]                            // .................................................*. // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #16]                       // .................................................*. // @slothy:writes=["ntt_x5_16"]
        str q15, [x5, #32]                       // .................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                        // ..................................................* // @slothy:writes=["ntt_x5_48"]
        str q27, [x5, #64]                       // ..................................................* // @slothy:writes=["ntt_x5_64"]
        str q11, [x5, #80]                       // ..................................................* // @slothy:writes=["ntt_x5_80"]
        str q21, [x5, #96]                       // ..................................................* // @slothy:writes=["ntt_x5_96"]
        str q17, [x5, #112]                      // ...................................................* // @slothy:writes=["ntt_x5_112"]

                                                  // ---------------- cycle (expected) ----------------->
                                                  // 0                        25                       50
                                                  // |------------------------|------------------------|-
        // ldr d9, [x7]                           // ....*...............................................
        // ldr d0, [x7, #8]                       // ..*.................................................
        // ldr d12, [x7, #16]                     // ..*.................................................
        // ldr d2, [x7, #24]                      // ..*.................................................
        // ldr d1, [x7, #32]                      // *...................................................
        // ldr d8, [x7, #40]                      // ..*.................................................
        // ldr d24, [x7, #48]                     // ...*................................................
        // ldr d10, [x7, #56]                     // .*..................................................
        // ldr q22, [x5]                          // .*..................................................
        // ldr q11, [x5, #16]                     // *...................................................
        // ldr q13, [x5, #32]                     // ...*................................................
        // ldr q14, [x5, #48]                     // ....*...............................................
        // ldr q15, [x5, #64]                     // *...................................................
        // ldr q16, [x5, #80]                     // .*..................................................
        // ldr q17, [x5, #96]                     // .*..................................................
        // ldr q19, [x5, #112]                    // *...................................................
        // add v21.4S, v22.4S, v15.4S             // ...*................................................
        // sub v5.4S, v22.4S, v15.4S              // ...*................................................
        // add v15.4S, v11.4S, v16.4S             // ....*...............................................
        // sub v20.4S, v11.4S, v16.4S             // ....*...............................................
        // mul v6.4S, v20.4S, v9.S[0]             // .....*..............................................
        // sqrdmulh v27.4S, v20.4S, v9.S[1]       // .....*..............................................
        // mls v6.4S, v27.4S, v28.4S              // .....*..............................................
        // add v23.4S, v13.4S, v17.4S             // .....*..............................................
        // sub v3.4S, v13.4S, v17.4S              // ......*.............................................
        // mul v4.4S, v3.4S, v0.S[0]              // ......*.............................................
        // sqrdmulh v17.4S, v3.4S, v0.S[1]        // ......*.............................................
        // mls v4.4S, v17.4S, v28.4S              // ......*.............................................
        // add v16.4S, v14.4S, v19.4S             // .......*............................................
        // sub v17.4S, v14.4S, v19.4S             // .......*............................................
        // mul v14.4S, v17.4S, v12.S[0]           // .......*............................................
        // sqrdmulh v17.4S, v17.4S, v12.S[1]      // .......*............................................
        // mls v14.4S, v17.4S, v28.4S             // ........*...........................................
        // add v11.4S, v21.4S, v23.4S             // ........*...........................................
        // sub v19.4S, v21.4S, v23.4S             // ........*...........................................
        // add v21.4S, v15.4S, v16.4S             // ........*...........................................
        // sub v17.4S, v15.4S, v16.4S             // .........*..........................................
        // mul v3.4S, v17.4S, v2.S[0]             // .........*..........................................
        // sqrdmulh v17.4S, v17.4S, v2.S[1]       // .........*..........................................
        // mls v3.4S, v17.4S, v28.4S              // .........*..........................................
        // add v27.4S, v5.4S, v4.4S               // ..........*.........................................
        // sub v15.4S, v5.4S, v4.4S               // ..........*.........................................
        // add v16.4S, v6.4S, v14.4S              // ..........*.........................................
        // sub v14.4S, v6.4S, v14.4S              // ..........*.........................................
        // mul v6.4S, v14.4S, v2.S[0]             // ...........*........................................
        // sqrdmulh v17.4S, v14.4S, v2.S[1]       // ...........*........................................
        // mls v6.4S, v17.4S, v28.4S              // ...........*........................................
        // add v22.4S, v11.4S, v21.4S             // ...........*........................................
        // sub v11.4S, v11.4S, v21.4S             // ............*.......................................
        // add v21.4S, v19.4S, v3.4S              // ............*.......................................
        // sub v13.4S, v19.4S, v3.4S              // ............*.......................................
        // add v19.4S, v27.4S, v16.4S             // ............*.......................................
        // sub v4.4S, v27.4S, v16.4S              // .............*......................................
        // add v14.4S, v15.4S, v6.4S              // .............*......................................
        // sub v15.4S, v15.4S, v6.4S              // .............*......................................
        // ldr q27, [x8]                          // .............*......................................
        // ldr q6, [x8, #16]                      // ..............*.....................................
        // ldr q3, [x8, #32]                      // ..............*.....................................
        // ldr q20, [x8, #48]                     // ..............*.....................................
        // ldr q16, [x8, #64]                     // ..............*.....................................
        // ldr q17, [x8, #80]                     // ...............*....................................
        // ldr q5, [x8, #96]                      // ...............*....................................
        // ldr q18, [x8, #112]                    // ...............*....................................
        // add v7.4S, v27.4S, v16.4S              // ...............*....................................
        // sub v23.4S, v27.4S, v16.4S             // ................*...................................
        // add v27.4S, v6.4S, v17.4S              // ................*...................................
        // sub v17.4S, v6.4S, v17.4S              // ................*...................................
        // mul v6.4S, v17.4S, v9.S[0]             // ................*...................................
        // sqrdmulh v9.4S, v17.4S, v9.S[1]        // .................*..................................
        // mls v6.4S, v9.4S, v28.4S               // .................*..................................
        // add v16.4S, v3.4S, v5.4S               // .................*..................................
        // sub v9.4S, v3.4S, v5.4S                // .................*..................................
        // mul v3.4S, v9.4S, v0.S[0]              // ..................*.................................
        // sqrdmulh v9.4S, v9.4S, v0.S[1]         // ..................*.................................
        // mls v3.4S, v9.4S, v28.4S               // ..................*.................................
        // add v17.4S, v20.4S, v18.4S             // ..................*.................................
        // sub v9.4S, v20.4S, v18.4S              // ...................*................................
        // mul v0.4S, v9.4S, v12.S[0]             // ...................*................................
        // sqrdmulh v9.4S, v9.4S, v12.S[1]        // ...................*................................
        // mls v0.4S, v9.4S, v28.4S               // ...................*................................
        // add v5.4S, v7.4S, v16.4S               // ....................*...............................
        // sub v20.4S, v7.4S, v16.4S              // ....................*...............................
        // add v18.4S, v27.4S, v17.4S             // ....................*...............................
        // sub v12.4S, v27.4S, v17.4S             // ....................*...............................
        // mul v9.4S, v12.4S, v2.S[0]             // .....................*..............................
        // sqrdmulh v12.4S, v12.4S, v2.S[1]       // .....................*..............................
        // mls v9.4S, v12.4S, v28.4S              // .....................*..............................
        // add v7.4S, v23.4S, v3.4S               // .....................*..............................
        // sub v27.4S, v23.4S, v3.4S              // ......................*.............................
        // add v16.4S, v6.4S, v0.4S               // ......................*.............................
        // sub v6.4S, v6.4S, v0.4S                // ......................*.............................
        // mul v3.4S, v6.4S, v2.S[0]              // ......................*.............................
        // sqrdmulh v17.4S, v6.4S, v2.S[1]        // .......................*............................
        // mls v3.4S, v17.4S, v28.4S              // .......................*............................
        // add v0.4S, v5.4S, v18.4S               // .......................*............................
        // sub v12.4S, v5.4S, v18.4S              // .......................*............................
        // add v2.4S, v20.4S, v9.4S               // ........................*...........................
        // sub v20.4S, v20.4S, v9.4S              // ........................*...........................
        // add v23.4S, v7.4S, v16.4S              // ........................*...........................
        // sub v5.4S, v7.4S, v16.4S               // ........................*...........................
        // add v18.4S, v27.4S, v3.4S              // .........................*..........................
        // sub v7.4S, v27.4S, v3.4S               // .........................*..........................
        // srshr v17.4S, v0.4S, #26               // .........................*..........................
        // mls v0.4S, v17.4S, v28.4S              // ..........................*.........................
        // srshr v6.4S, v12.4S, #26               // .........................*..........................
        // mls v12.4S, v6.4S, v28.4S              // ............................*.......................
        // srshr v9.4S, v2.4S, #26                // ..........................*.........................
        // mls v2.4S, v9.4S, v28.4S               // ...........................*........................
        // srshr v9.4S, v20.4S, #26               // ...........................*........................
        // mls v20.4S, v9.4S, v28.4S              // ...........................*........................
        // srshr v3.4S, v23.4S, #26               // ...........................*........................
        // mls v23.4S, v3.4S, v28.4S              // ..............................*.....................
        // srshr v9.4S, v5.4S, #26                // ............................*.......................
        // mls v5.4S, v9.4S, v28.4S               // ............................*.......................
        // srshr v9.4S, v18.4S, #26               // ..........................*.........................
        // mls v18.4S, v9.4S, v28.4S              // ..........................*.........................
        // srshr v6.4S, v7.4S, #26                // .............................*......................
        // mls v7.4S, v6.4S, v28.4S               // .............................*......................
        // sqdmulh v17.4S, v22.4S, v0.4S          // .............................*......................
        // mul v9.4S, v0.4S, v29.4S               // ............................*.......................
        // mul v9.4S, v9.4S, v22.4S               // .............................*......................
        // sqdmulh v9.4S, v9.4S, v28.4S           // ..............................*.....................
        // shsub v22.4S, v17.4S, v9.4S            // ..............................*.....................
        // sqdmulh v17.4S, v11.4S, v12.4S         // ..............................*.....................
        // mul v9.4S, v12.4S, v29.4S              // ...............................*....................
        // mul v9.4S, v9.4S, v11.4S               // ...............................*....................
        // sqdmulh v9.4S, v9.4S, v28.4S           // ...............................*....................
        // shsub v16.4S, v17.4S, v9.4S            // ...............................*....................
        // sqdmulh v17.4S, v21.4S, v2.4S          // ................................*...................
        // mul v9.4S, v2.4S, v29.4S               // ................................*...................
        // mul v9.4S, v9.4S, v21.4S               // ................................*...................
        // sqdmulh v9.4S, v9.4S, v28.4S           // ................................*...................
        // shsub v27.4S, v17.4S, v9.4S            // .................................*..................
        // sqdmulh v17.4S, v13.4S, v20.4S         // .................................*..................
        // mul v9.4S, v20.4S, v29.4S              // .................................*..................
        // mul v9.4S, v9.4S, v13.4S               // .................................*..................
        // sqdmulh v9.4S, v9.4S, v28.4S           // ..................................*.................
        // shsub v11.4S, v17.4S, v9.4S            // ..................................*.................
        // sqdmulh v17.4S, v19.4S, v23.4S         // ..................................*.................
        // mul v9.4S, v23.4S, v29.4S              // ..................................*.................
        // mul v9.4S, v9.4S, v19.4S               // ...................................*................
        // sqdmulh v9.4S, v9.4S, v28.4S           // ...................................*................
        // shsub v13.4S, v17.4S, v9.4S            // ...................................*................
        // sqdmulh v17.4S, v4.4S, v5.4S           // ...................................*................
        // mul v9.4S, v5.4S, v29.4S               // ....................................*...............
        // mul v9.4S, v9.4S, v4.4S                // ....................................*...............
        // sqdmulh v9.4S, v9.4S, v28.4S           // ....................................*...............
        // shsub v21.4S, v17.4S, v9.4S            // ....................................*...............
        // sqdmulh v17.4S, v14.4S, v18.4S         // .....................................*..............
        // mul v9.4S, v18.4S, v29.4S              // .....................................*..............
        // mul v9.4S, v9.4S, v14.4S               // .....................................*..............
        // sqdmulh v9.4S, v9.4S, v28.4S           // .....................................*..............
        // shsub v19.4S, v17.4S, v9.4S            // ......................................*.............
        // sqdmulh v17.4S, v15.4S, v7.4S          // ......................................*.............
        // mul v9.4S, v7.4S, v29.4S               // ......................................*.............
        // mul v9.4S, v9.4S, v15.4S               // ......................................*.............
        // sqdmulh v9.4S, v9.4S, v28.4S           // .......................................*............
        // shsub v17.4S, v17.4S, v9.4S            // .......................................*............
        // add v15.4S, v22.4S, v16.4S             // .......................................*............
        // sub v22.4S, v22.4S, v16.4S             // .......................................*............
        // add v16.4S, v27.4S, v11.4S             // ........................................*...........
        // sub v9.4S, v27.4S, v11.4S              // ........................................*...........
        // add v11.4S, v13.4S, v21.4S             // ........................................*...........
        // sub v27.4S, v13.4S, v21.4S             // ........................................*...........
        // add v21.4S, v19.4S, v17.4S             // .........................................*..........
        // sub v17.4S, v19.4S, v17.4S             // .........................................*..........
        // add v19.4S, v15.4S, v16.4S             // .........................................*..........
        // sub v18.4S, v15.4S, v16.4S             // .........................................*..........
        // mul v13.4S, v9.4S, v10.S[0]            // ..........................................*.........
        // sqrdmulh v9.4S, v9.4S, v10.S[1]        // ..........................................*.........
        // mls v13.4S, v9.4S, v28.4S              // ..........................................*.........
        // add v15.4S, v22.4S, v13.4S             // ..........................................*.........
        // sub v7.4S, v22.4S, v13.4S              // ...........................................*........
        // add v16.4S, v11.4S, v21.4S             // ...........................................*........
        // sub v9.4S, v11.4S, v21.4S              // ...........................................*........
        // mul v11.4S, v17.4S, v10.S[0]           // ...........................................*........
        // sqrdmulh v17.4S, v17.4S, v10.S[1]      // ............................................*.......
        // mls v11.4S, v17.4S, v28.4S             // ............................................*.......
        // add v21.4S, v27.4S, v11.4S             // ............................................*.......
        // sub v17.4S, v27.4S, v11.4S             // ............................................*.......
        // add v22.4S, v19.4S, v16.4S             // .............................................*......
        // sub v27.4S, v19.4S, v16.4S             // .............................................*......
        // mul v19.4S, v21.4S, v1.S[0]            // .............................................*......
        // sqrdmulh v1.4S, v21.4S, v1.S[1]        // .............................................*......
        // mls v19.4S, v1.4S, v28.4S              // ..............................................*.....
        // add v13.4S, v15.4S, v19.4S             // ..............................................*.....
        // sub v11.4S, v15.4S, v19.4S             // ..............................................*.....
        // mul v19.4S, v9.4S, v8.S[0]             // ..............................................*.....
        // sqrdmulh v1.4S, v9.4S, v8.S[1]         // ...............................................*....
        // mls v19.4S, v1.4S, v28.4S              // ...............................................*....
        // add v15.4S, v18.4S, v19.4S             // ...............................................*....
        // sub v21.4S, v18.4S, v19.4S             // ...............................................*....
        // mul v16.4S, v17.4S, v24.S[0]           // ................................................*...
        // sqrdmulh v1.4S, v17.4S, v24.S[1]       // ................................................*...
        // mls v16.4S, v1.4S, v28.4S              // ................................................*...
        // add v1.4S, v7.4S, v16.4S               // ................................................*...
        // sub v17.4S, v7.4S, v16.4S              // .................................................*..
        // str q22, [x5]                          // .................................................*..
        // str q13, [x5, #16]                     // .................................................*..
        // str q15, [x5, #32]                     // .................................................*..
        // str q1, [x5, #48]                      // ..................................................*.
        // str q27, [x5, #64]                     // ..................................................*.
        // str q11, [x5, #80]                     // ..................................................*.
        // str q21, [x5, #96]                     // ..................................................*.
        // str q17, [x5, #112]                    // ...................................................*

        slothy_zone9_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11111111
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct signed CRT representatives with a shared rounded quotient.
        slothy_zone10_begin:
                                              // Instructions:    51
                                              // Expected cycles: 12
                                              // Expected IPC:    4.25
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q3, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q14, [x6]                         // *............................. // @slothy:reads=["ntt_x6_0"]
        ldr q9, [x7]                          // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q10, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        add v0.4S, v3.4S, v14.4S              // .*............................
        add v6.4S, v0.4S, v10.4S              // .*............................
        srshr v0.4S, v6.4S, #26               // .*............................
        ldr q23, [x7, #16]                    // .*............................ // @slothy:reads=["ntt_x7_16"]
        ldr q12, [x7, #32]                    // ..*........................... // @slothy:reads=["ntt_x7_32"]
        smull v6.2D, v3.2S, v9.S[0]           // ..*...........................
        smlal v6.2D, v14.2S, v9.S[1]          // ..*...........................
        smlal v6.2D, v10.2S, v9.S[2]          // ..*...........................
        smlal v6.2D, v0.2S, v9.S[3]           // ...*..........................
        smull v4.2D, v3.2S, v23.S[0]          // ...*..........................
        smlal v4.2D, v14.2S, v23.S[1]         // ...*..........................
        smlal v4.2D, v10.2S, v23.S[2]         // ...*..........................
        smlal v4.2D, v0.2S, v23.S[3]          // ....*.........................
        smull v2.2D, v0.2S, v12.S[0]          // ....*.........................
        shl v7.2D, v2.2D, #32                 // ....*.........................
        add v2.2D, v4.2D, v7.2D               // ....*.........................
        smull2 v4.2D, v3.4S, v9.S[0]          // .....*........................
        smlal2 v4.2D, v14.4S, v9.S[1]         // .....*........................
        smlal2 v4.2D, v10.4S, v9.S[2]         // .....*........................
        smlal2 v4.2D, v0.4S, v9.S[3]          // .....*........................
        smull2 v3.2D, v3.4S, v23.S[0]         // ......*.......................
        smlal2 v3.2D, v14.4S, v23.S[1]        // ......*.......................
        smull2 v8.2D, v0.4S, v12.S[0]         // ......*.......................
        smlal2 v3.2D, v10.4S, v23.S[2]        // ......*.......................
        smlal2 v3.2D, v0.4S, v23.S[3]         // .......*......................
        shl v12.2D, v8.2D, #32                // .......*......................
        add v24.2D, v3.2D, v12.2D             // .......*......................
        uzp1 v3.2D, v6.2D, v4.2D              // .......*......................
        uzp2 v6.2D, v6.2D, v4.2D              // ........*.....................
        uzp1 v7.2D, v2.2D, v24.2D             // ........*.....................
        uzp2 v11.2D, v2.2D, v24.2D            // ........*.....................
        add v2.2D, v7.2D, v6.2D               // ........*.....................
        sshr v8.2D, v3.2D, #32                // .........*....................
        add v27.2D, v2.2D, v8.2D              // .........*....................
        sshr v0.2D, v27.2D, #32               // .........*....................
        add v18.2D, v11.2D, v0.2D             // .........*....................
        sli v3.2D, v27.2D, #32                // ..........*...................
        umov x15, v3.d[0]                     // ..........*...................
        umov x13, v18.d[0]                    // ..........*...................
        adds x14, x15, x11                    // ..........*...................
        adc x11, x13, xzr                     // ...........*..................
        str x14, [x0, #0]                     // ...........*.................. // @slothy:writes=["ntt_x0_0"]
        umov x15, v3.d[1]                     // ...........*..................
        umov x16, v18.d[1]                    // ...........*..................
        adds x15, x15, x11                    // ............*.................
        adc x11, x16, xzr                     // ............*.................
        str x15, [x0, #8]                     // ............*................. // @slothy:writes=["ntt_x0_8"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldr q3, [x8]                        // *..............................
        // ldr q14, [x6]                       // *..............................
        // ldr q10, [x5]                       // *..............................
        // add v0.4S, v3.4S, v14.4S            // .*.............................
        // add v6.4S, v0.4S, v10.4S            // .*.............................
        // srshr v0.4S, v6.4S, #26             // .*.............................
        // ldr q9, [x7]                        // *..............................
        // ldr q23, [x7, #16]                  // .*.............................
        // ldr q12, [x7, #32]                  // ..*............................
        // smull v6.2D, v3.2S, v9.S[0]         // ..*............................
        // smlal v6.2D, v14.2S, v9.S[1]        // ..*............................
        // smlal v6.2D, v10.2S, v9.S[2]        // ..*............................
        // smlal v6.2D, v0.2S, v9.S[3]         // ...*...........................
        // smull v4.2D, v3.2S, v23.S[0]        // ...*...........................
        // smlal v4.2D, v14.2S, v23.S[1]       // ...*...........................
        // smlal v4.2D, v10.2S, v23.S[2]       // ...*...........................
        // smlal v4.2D, v0.2S, v23.S[3]        // ....*..........................
        // smull v2.2D, v0.2S, v12.S[0]        // ....*..........................
        // shl v7.2D, v2.2D, #32               // ....*..........................
        // add v2.2D, v4.2D, v7.2D             // ....*..........................
        // smull2 v4.2D, v3.4S, v9.S[0]        // .....*.........................
        // smlal2 v4.2D, v14.4S, v9.S[1]       // .....*.........................
        // smlal2 v4.2D, v10.4S, v9.S[2]       // .....*.........................
        // smlal2 v4.2D, v0.4S, v9.S[3]        // .....*.........................
        // smull2 v3.2D, v3.4S, v23.S[0]       // ......*........................
        // smlal2 v3.2D, v14.4S, v23.S[1]      // ......*........................
        // smlal2 v3.2D, v10.4S, v23.S[2]      // ......*........................
        // smlal2 v3.2D, v0.4S, v23.S[3]       // .......*.......................
        // smull2 v8.2D, v0.4S, v12.S[0]       // ......*........................
        // shl v12.2D, v8.2D, #32              // .......*.......................
        // add v24.2D, v3.2D, v12.2D           // .......*.......................
        // uzp1 v3.2D, v6.2D, v4.2D            // .......*.......................
        // uzp2 v6.2D, v6.2D, v4.2D            // ........*......................
        // uzp1 v7.2D, v2.2D, v24.2D           // ........*......................
        // uzp2 v11.2D, v2.2D, v24.2D          // ........*......................
        // add v2.2D, v7.2D, v6.2D             // ........*......................
        // sshr v8.2D, v3.2D, #32              // .........*.....................
        // add v27.2D, v2.2D, v8.2D            // .........*.....................
        // sshr v0.2D, v27.2D, #32             // .........*.....................
        // add v18.2D, v11.2D, v0.2D           // .........*.....................
        // sli v3.2D, v27.2D, #32              // ..........*....................
        // umov x15, v3.d[0]                   // ..........*....................
        // umov x13, v18.d[0]                  // ..........*....................
        // adds x14, x15, x11                  // ..........*....................
        // adc x11, x13, xzr                   // ...........*...................
        // str x14, [x0, #0]                   // ...........*...................
        // umov x15, v3.d[1]                   // ...........*...................
        // umov x16, v18.d[1]                  // ...........*...................
        // adds x15, x15, x11                  // ............*..................
        // adc x11, x16, xzr                   // ............*..................
        // str x15, [x0, #8]                   // ............*..................

        slothy_zone10_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore:
    add sp, sp, #16, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp], #16
    ret
.size mul65536, .-mul65536

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 67084289, 67084289, 67084289, 67084289
    .word 536895489, 536895489, 536895489, 536895489
    .word 3640085, 3640085, 3640085, 3640085
    .word 116525391, 116525391, 116525391, 116525391
    .word 32, 32, 32, 32
    .word 67108863, 67108863, 67108863, 67108863
    .word 24575, 24575, 24575, 24575
.Lwntt_f0_1024:
    .word 1, 32
    .word 24072734, 770609682
    .word 27700230, 886732078
    .word 20834416, 666945545
    .word 23742690, 760044405
    .word 26963360, 863143600
    .word -26970784, -863381255
    .word 23539464, 753538791
    .word 10383090, 332380596
    .word 11282960, 361186985
    .word 20497972, 656175393
    .word -16964236, -543054416
    .word 1461987, 46800722
    .word -3869878, -123881461
    .word -342221, -10955084
    .word 23924142, 765852996
    .word 13383471, 428427961
    .word 11894140, 380751910
    .word 1969190, 63037164
    .word 15929390, 509927213
    .word -24483668, -783764387
    .word -16233557, -519664123
    .word 9176862, 293767160
    .word -28347898, -907465046
    .word 33456340, 1070995074
    .word -23646193, -756955370
    .word -8025765, -256918563
    .word -24514400, -784748172
    .word -13955753, -446747693
    .word 25335912, 811046186
    .word 7918095, 253471860
    .word -18165576, -581511379
    .word 30596304, 979440395
    .word 31717528, 1015332707
    .word -2349472, -75210646
    .word 12885140, 412475527
    .word -30985256, -991891419
    .word -14283699, -457245810
    .word 14725357, 471384043
    .word -19798839, -633794941
    .word 20363827, 651881180
    .word -17447073, -558510860
    .word 19960636, 638974342
    .word 29044120, 929752312
    .word -2703418, -86541067
    .word 7606955, 243511733
    .word 19328803, 618748279
    .word -32020910, -1025044487
    .word 33453647, 1070908867
    .word 18988608, 607858051
    .word -7015787, -224587427
    .word 17953205, 574713018
    .word -21692506, -694414484
    .word -1791870, -57360845
    .word -12045580, -385599765
    .word -15289023, -489427963
    .word -24000842, -768308295
    .word -31195124, -998609655
    .word 6981779, 223498772
    .word 13171879, 421654536
    .word -10143196, -324701176
    .word 9232960, 295562954
    .word -2853536, -91346603
    .word 20488484, 655871666
    .word 2939617, 94102204
    .word 17924049, 573779684
    .word 16590797, 531099991
    .word -1942479, -62182099
    .word -12041581, -385471750
    .word -14380472, -460343680
    .word -6942211, -222232133
    .word -33052478, -1058066756
    .word 29730154, 951713442
    .word -31888193, -1020795987
    .word 5228300, 167366889
    .word 24292029, 777629693
    .word -6051517, -193719483
    .word -6680973, -213869454
    .word -2671513, -85519733
    .word 160464, 5136729
    .word 26743667, 856110848
    .word 18886158, 604578450
    .word 28186709, 902305109
    .word -3932728, -125893398
    .word -19704304, -630768713
    .word -31147519, -997085737
    .word -11425138, -365738348
    .word 6752156, 216148145
    .word -28982381, -927775940
    .word -23194951, -742510336
    .word -2886462, -92400621
    .word 2523335, 80776300
    .word 23159881, 741387685
    .word 27882147, 892555554
    .word -2000426, -64037082
    .word -4053213, -129750330
    .word 33258910, 1064675000
    .word 17102970, 547495531
    .word -19026807, -609080867
    .word -23000956, -736300222
    .word -18548578, -593771933
    .word -11243871, -359935679
    .word -32720449, -1047437936
    .word -16254043, -520319915
    .word -8243423, -263886170
    .word -29259027, -936631855
    .word 9856782, 315532571
    .word 11786006, 377290354
    .word -7383099, -236345717
    .word -7237580, -231687403
    .word 25538364, 817527023
    .word -25449698, -814688672
    .word -29424860, -941940455
    .word 8029172, 257027626
    .word -3766309, -120566039
    .word 1044740, 33443927
    .word -17658362, -565274585
    .word -20225799, -647462666
    .word -23142834, -740841981
    .word -14581462, -466777716
    .word 1510965, 48368592
    .word 24116799, 772020279
    .word -11138017, -356547110
    .word 32831011, 1050977216
    .word -23295524, -745729851
    .word 2026966, 64886673
    .word -16354863, -523547337
    .word 21206428, 678854290
    .word 19587732, 627037042
    .word 27292830, 873690502
    .word -24619696, -788118878
    .word 3304848, 105793877
    .word -7365026, -235767169
    .word 17669837, 565641920
    .word 1746347, 55903576
    .word -29163487, -933573455
    .word 1099066, 35182996
    .word 16559156, 530087108
    .word -12301667, -393797551
    .word -18783226, -601283420
    .word 1170875, 37481726
    .word 27556010, 882115347
    .word -2738736, -87671657
    .word 33066329, 1058510150
    .word -7207850, -230735694
    .word -14359157, -459661350
    .word -24343562, -779279353
    .word -11477517, -367415090
    .word 17314014, 554251413
    .word 26757230, 856545023
    .word 18142837, 580783465
    .word -12696490, -406436515
    .word 14226212, 455405552
    .word -2187034, -70010726
    .word -3555178, -113807372
    .word -5540613, -177364566
    .word 18371037, 588088540
    .word -13055322, -417923346
    .word -11671680, -373630582
    .word 13814158, 442214993
    .word 15701737, 502639649
    .word -4859982, -155576395
    .word 640831, 20514104
    .word -14727908, -471465705
    .word -7621160, -243966460
    .word 23190049, 742353415
    .word -391255, -12524747
    .word -10449859, -334517987
    .word 15905034, 509147536
    .word -23307112, -746100803
    .word -16340964, -523102406
    .word -8297238, -265608881
    .word 28349931, 907530126
    .word 1965201, 62909469
    .word -12588977, -402994839
    .word -32877155, -1052454365
    .word -7284910, -233202518
    .word 22602520, 723545600
    .word 18008618, 576486883
    .word 16714160, 535049053
    .word -4563489, -146085144
    .word 31918827, 1021776635
    .word -18683921, -598104495
    .word -4617770, -147822772
    .word 7625715, 244112273
    .word 12385095, 396468225
    .word -10608704, -339602889
    .word -13054196, -417887301
    .word -7825952, -250522204
    .word 10078753, 322638245
    .word -4246997, -135953690
    .word 29861936, 955932011
    .word -27798726, -889885104
    .word 5352225, 171333942
    .word -478851, -15328845
    .word -25201186, -806733375
    .word 25291084, 809611164
    .word -6728803, -215400575
    .word 33197663, 1062714378
    .word 12867314, 411904886
    .word -13344807, -427190259
    .word 8867650, 283868752
    .word -950355, -30422501
    .word -22211478, -711027672
    .word 30439152, 974409689
    .word -29350752, -939568130
    .word 17703067, 566705669
    .word 25635131, 820624702
    .word -14049956, -449763294
    .word 18880266, 604389837
    .word 7824927, 250489392
    .word 2387249, 76419953
    .word -11834506, -378842923
    .word 14749855, 472168266
    .word -23945906, -766549699
    .word -4069157, -130260725
    .word 6805383, 217852033
    .word -19489663, -623897685
    .word -1556383, -49822501
    .word -19807489, -634071843
    .word 20847783, 667373446
    .word 643735, 20607066
    .word -9337510, -298909780
    .word -215751, -6906561
    .word 16305435, 521965062
    .word -14268587, -456762048
    .word 3782318, 121078514
    .word -19886439, -636599168
    .word -23594147, -755289288
    .word 15306635, 489991753
    .word 20285570, 649376039
    .word -16388013, -524608526
    .word -22308017, -714118051
    .word 6711064, 214832719
    .word -842315, -26963954
    .word 5169641, 165489113
    .word -1012516, -32412381
    .word -25279218, -809231313
    .word 8887885, 284516509
    .word 11799706, 377728915
    .word 2707977, 86687008
    .word -9909453, -317218660
    .word 13387869, 428568748
    .word 24770230, 792937731
    .word 2511906, 80410438
    .word 8552184, 273770142
    .word 12713268, 406973608
    .word 30685060, 982281628
    .word -3308218, -105901757
    .word -12843153, -411131451
    .word 13885351, 444494004
    .word 23522316, 752989854
    .word -19229325, -615563817
    .word 31589329, 1011228836
    .word -24228671, -775601494
    .word -22062415, -706255908
    .word -21315505, -682346032
    .word 12045788, 385606424
    .word -8903980, -285031737
    .word 16399828, 524986744
    .word 4274867, 136845856
    .word -32739645, -1048052433
    .word 27211014, 871071431
    .word -31783889, -1017457037
    .word -10177545, -325800747
    .word 15839008, 507033930
    .word -21582919, -690906415
    .word -32755937, -1048573968
    .word 8982180, 287535054
    .word 19165343, 613515643
    .word 2019323, 64642008
    .word 7943902, 254297987
    .word 26364622, 843976965
    .word -26835959, -859065274
    .word 24914905, 797569027
    .word -22644368, -724885226
    .word -9013137, -288526041
    .word 574720, 18397777
    .word 20426854, 653898783
    .word -30605568, -979736952
    .word 13735621, 439700889
    .word -15175823, -485804236
    .word -21415511, -685547397
    .word -18995562, -608080661
    .word -19475394, -623440910
    .word 20725383, 663455211
    .word -25856407, -827708127
    .word -10439161, -334175526
    .word 9427895, 301803159
    .word 2448915, 78393988
    .word 16233346, 519657368
    .word 9882228, 316347141
    .word 19932511, 638074012
    .word -1955042, -62584262
    .word -21824011, -698624185
    .word 20921370, 669729092
    .word 13185259, 422082853
    .word 11366235, 363852761
    .word -2386365, -76391654
    .word 26411749, 845485581
    .word -13512020, -432543036
    .word -6609825, -211591884
    .word -4775340, -152866859
    .word 13882262, 444395120
    .word -7760798, -248436512
    .word 14312969, 458182793
    .word 7911456, 253259335
    .word 24814085, 794341605
    .word 6805483, 217855234
    .word -27250667, -872340792
    .word 18010768, 576555708
    .word -15978848, -511510449
    .word -19917621, -637597358
    .word 13608175, 435621123
    .word -23044350, -737689339
    .word 5780534, 185044851
    .word -18734189, -599713661
    .word -26405500, -845285540
    .word -26033441, -833375291
    .word 27881475, 892534042
    .word -11564025, -370184360
    .word 30824569, 986747551
    .word -13936530, -446132332
    .word 28076072, 898763428
    .word -25646697, -820994949
    .word -11392138, -364681961
    .word -5176182, -165698502
    .word -11914295, -381397106
    .word 32739377, 1048043854
    .word 28472307, 911447592
    .word -12605961, -403538526
    .word -5449956, -174462479
    .word -5872473, -187987976
    .word -26578638, -850827986
    .word 15822837, 506516268
    .word -11635366, -372468108
    .word 15706675, 502797723
    .word -7059598, -225989893
    .word -488700, -15644129
    .word 25403263, 813202207
    .word -29555112, -946110046
    .word 5948064, 190407775
    .word -19808982, -634119636
    .word -29649464, -949130416
    .word -31877631, -1020457880
    .word 11989498, 383804484
    .word -27547329, -881837453
    .word 10582355, 338759412
    .word 2538525, 81262558
    .word 11530002, 369095225
    .word -25369050, -812106990
    .word -30896888, -989062607
    .word 2270223, 72673749
    .word -9971324, -319199258
    .word 14646933, 468873556
    .word -13829017, -442690656
    .word -19027295, -609096489
    .word -30744573, -984186741
    .word 14765560, 472671010
    .word 18373049, 588152947
    .word -13571172, -434436593
    .word -25853079, -827601592
    .word 4978525, 159371161
    .word 21980249, 703625633
    .word -25769463, -824924900
    .word 6613224, 211700692
    .word -14834374, -474873865
    .word 19942041, 638379084
    .word -17068402, -546388949
    .word -15309326, -490077897
    .word 3410410, 109173099
    .word 5714162, 182920169
    .word -27724124, -887496966
    .word 33037563, 1057589301
    .word 27641253, 884844122
    .word -11990595, -383839601
    .word -16116292, -515910268
    .word -8551748, -273756184
    .word 17849672, 571398748
    .word -28556800, -914152359
    .word 30734579, 983866816
    .word -33408802, -1069473301
    .word 2389034, 76477094
    .word 24050724, 769905104
    .word 18539412, 593478513
    .word 790548, 25306803
    .word -20638155, -660662892
    .word -30116519, -964081651
    .word 4180399, 133821773
    .word 21621943, 692155641
    .word -1255603, -40194015
    .word -31439606, -1006435945
    .word 28586250, 915095104
    .word 31599858, 1011565887
    .word -6856227, -219479637
    .word 18254972, 584373099
    .word -21374471, -684233636
    .word -24316305, -778406809
    .word -12397588, -396868148
    .word 8810429, 282037009
    .word -25156532, -805303923
    .word 10508184, 336385071
    .word 19221035, 615298440
    .word -18794414, -601641567
    .word 18843218, 603203867
    .word -20286339, -649400656
    .word 19719331, 631249753
    .word -13449240, -430533340
    .word 4768103, 152635190
    .word -10359687, -331631426
    .word -10948180, -350470101
    .word 12500111, 400150085
    .word -30894857, -988997591
    .word -10453704, -334641072
    .word 32561624, 1042353674
    .word -840530, -26906813
    .word -26029418, -833246508
    .word 2777041, 88897866
    .word -542764, -17374811
    .word -7681113, -245885658
    .word -25122196, -804204769
    .word 26378039, 844406466
    .word 13268873, 424759481
    .word 31939755, 1022446576
    .word -27517159, -880871660
    .word 30454421, 974898476
    .word -17594737, -563237839
    .word 6072792, 194400533
    .word 32634597, 1044689665
    .word -10414102, -333373344
    .word 26142513, 836866873
    .word 21374202, 684225024
    .word -11157397, -357167497
    .word 7391797, 236624155
    .word 21811943, 698237868
    .word 11380377, 364305471
    .word -18548812, -593779424
    .word -9183351, -293974884
    .word -7398236, -236830278
    .word 5645710, 180728902
    .word 3963104, 126865786
    .word -32762101, -1048771288
    .word 15097072, 483283280
    .word 4463128, 142872415
    .word -21991755, -703993960
    .word -31162949, -997579678
    .word -8002565, -256175891
    .word -13791525, -441490472
    .word 30975916, 991592429
    .word -25599422, -819481595
    .word 9229116, 295439901
    .word -29208501, -935014431
    .word 3571007, 114314085
    .word 14085579, 450903647
    .word -14343271, -459152812
    .word 14661462, 469338654
    .word 28524712, 913125167
    .word -1035336, -33142889
    .word -11826477, -378585901
    .word 24894532, 796916852
    .word -3217271, -102990387
    .word -32759859, -1048699518
    .word -16685945, -534145842
    .word -11672826, -373667267
    .word -1896227, -60701493
    .word 2106854, 67444026
    .word 906166, 29007935
    .word 27739425, 887986777
    .word 11118761, 355930692
    .word -24959925, -799010194
    .word 14848483, 475325518
    .word -25493242, -816082590
    .word 6545758, 209540989
    .word 4730272, 151424155
    .word 30347823, 971486090
    .word -14670841, -469638892
    .word -980124, -31375458
    .word 18029463, 577154168
    .word 22372670, 716187705
    .word 12255438, 392317681
    .word 21633361, 692521151
    .word 16889176, 540651616
    .word 14448188, 462511386
    .word -32024945, -1025173655
    .word -29061860, -930320200
    .word 10986032, 351681808
    .word -17270230, -552849811
    .word 12563747, 402187183
    .word -8133348, -260362480
    .word 14604812, 467525190
    .word -2429596, -77775553
    .word 16623452, 532145334
    .word -512211, -16396756
    .word -25583807, -818981732
    .word 31699259, 1014747885
    .word 17471766, 559301326
    .word -25824803, -826696429
    .word -18675374, -597830891
    .word -2474635, -79217329
    .word 21035644, 673387200
    .word -24648648, -789045681
    .word -11811499, -378106429
    .word 8251009, 264129011
    .word -25499796, -816292395
    .word 16094850, 515223873
    .word -12491114, -399862076
    .word -1886526, -60390947
    .word 11289379, 361392468
    .word -18824338, -602599486
    .word 17446284, 558485603
    .word -28493975, -912141223
    .word -15047376, -481692426
.Lwntt_f0_512:
    .word 1, 32
    .word 27700230, 886732078
    .word 23742690, 760044405
    .word -26970784, -863381255
    .word 10383090, 332380596
    .word 20497972, 656175393
    .word 1461987, 46800722
    .word -342221, -10955084
    .word 13383471, 428427961
    .word 1969190, 63037164
    .word -24483668, -783764387
    .word 9176862, 293767160
    .word 33456340, 1070995074
    .word -8025765, -256918563
    .word -13955753, -446747693
    .word 7918095, 253471860
    .word 30596304, 979440395
    .word -2349472, -75210646
    .word -30985256, -991891419
    .word 14725357, 471384043
    .word 20363827, 651881180
    .word 19960636, 638974342
    .word -2703418, -86541067
    .word 19328803, 618748279
    .word 33453647, 1070908867
    .word -7015787, -224587427
    .word -21692506, -694414484
    .word -12045580, -385599765
    .word -24000842, -768308295
    .word 6981779, 223498772
    .word -10143196, -324701176
    .word -2853536, -91346603
    .word 2939617, 94102204
    .word 16590797, 531099991
    .word -12041581, -385471750
    .word -6942211, -222232133
    .word 29730154, 951713442
    .word 5228300, 167366889
    .word -6051517, -193719483
    .word -2671513, -85519733
    .word 26743667, 856110848
    .word 28186709, 902305109
    .word -19704304, -630768713
    .word -11425138, -365738348
    .word -28982381, -927775940
    .word -2886462, -92400621
    .word 23159881, 741387685
    .word -2000426, -64037082
    .word 33258910, 1064675000
    .word -19026807, -609080867
    .word -18548578, -593771933
    .word -32720449, -1047437936
    .word -8243423, -263886170
    .word 9856782, 315532571
    .word -7383099, -236345717
    .word 25538364, 817527023
    .word -29424860, -941940455
    .word -3766309, -120566039
    .word -17658362, -565274585
    .word -23142834, -740841981
    .word 1510965, 48368592
    .word -11138017, -356547110
    .word -23295524, -745729851
    .word -16354863, -523547337
    .word 19587732, 627037042
    .word -24619696, -788118878
    .word -7365026, -235767169
    .word 1746347, 55903576
    .word 1099066, 35182996
    .word -12301667, -393797551
    .word 1170875, 37481726
    .word -2738736, -87671657
    .word -7207850, -230735694
    .word -24343562, -779279353
    .word 17314014, 554251413
    .word 18142837, 580783465
    .word 14226212, 455405552
    .word -3555178, -113807372
    .word 18371037, 588088540
    .word -11671680, -373630582
    .word 15701737, 502639649
    .word 640831, 20514104
    .word -7621160, -243966460
    .word -391255, -12524747
    .word 15905034, 509147536
    .word -16340964, -523102406
    .word 28349931, 907530126
    .word -12588977, -402994839
    .word -7284910, -233202518
    .word 18008618, 576486883
    .word -4563489, -146085144
    .word -18683921, -598104495
    .word 7625715, 244112273
    .word -10608704, -339602889
    .word -7825952, -250522204
    .word -4246997, -135953690
    .word -27798726, -889885104
    .word -478851, -15328845
    .word 25291084, 809611164
    .word 33197663, 1062714378
    .word -13344807, -427190259
    .word -950355, -30422501
    .word 30439152, 974409689
    .word 17703067, 566705669
    .word -14049956, -449763294
    .word 7824927, 250489392
    .word -11834506, -378842923
    .word -23945906, -766549699
    .word 6805383, 217852033
    .word -1556383, -49822501
    .word 20847783, 667373446
    .word -9337510, -298909780
    .word 16305435, 521965062
    .word 3782318, 121078514
    .word -23594147, -755289288
    .word 20285570, 649376039
    .word -22308017, -714118051
    .word -842315, -26963954
    .word -1012516, -32412381
    .word 8887885, 284516509
    .word 2707977, 86687008
    .word 13387869, 428568748
    .word 2511906, 80410438
    .word 12713268, 406973608
    .word -3308218, -105901757
    .word 13885351, 444494004
    .word -19229325, -615563817
    .word -24228671, -775601494
    .word -21315505, -682346032
    .word -8903980, -285031737
    .word 4274867, 136845856
    .word 27211014, 871071431
    .word -10177545, -325800747
    .word -21582919, -690906415
    .word 8982180, 287535054
    .word 2019323, 64642008
    .word 26364622, 843976965
    .word 24914905, 797569027
    .word -9013137, -288526041
    .word 20426854, 653898783
    .word 13735621, 439700889
    .word -21415511, -685547397
    .word -19475394, -623440910
    .word -25856407, -827708127
    .word 9427895, 301803159
    .word 16233346, 519657368
    .word 19932511, 638074012
    .word -21824011, -698624185
    .word 13185259, 422082853
    .word -2386365, -76391654
    .word -13512020, -432543036
    .word -4775340, -152866859
    .word -7760798, -248436512
    .word 7911456, 253259335
    .word 6805483, 217855234
    .word 18010768, 576555708
    .word -19917621, -637597358
    .word -23044350, -737689339
    .word -18734189, -599713661
    .word -26033441, -833375291
    .word -11564025, -370184360
    .word -13936530, -446132332
    .word -25646697, -820994949
    .word -5176182, -165698502
    .word 32739377, 1048043854
    .word -12605961, -403538526
    .word -5872473, -187987976
    .word 15822837, 506516268
    .word 15706675, 502797723
    .word -488700, -15644129
    .word -29555112, -946110046
    .word -19808982, -634119636
    .word -31877631, -1020457880
    .word -27547329, -881837453
    .word 2538525, 81262558
    .word -25369050, -812106990
    .word 2270223, 72673749
    .word 14646933, 468873556
    .word -19027295, -609096489
    .word 14765560, 472671010
    .word -13571172, -434436593
    .word 4978525, 159371161
    .word -25769463, -824924900
    .word -14834374, -474873865
    .word -17068402, -546388949
    .word 3410410, 109173099
    .word -27724124, -887496966
    .word 27641253, 884844122
    .word -16116292, -515910268
    .word 17849672, 571398748
    .word 30734579, 983866816
    .word 2389034, 76477094
    .word 18539412, 593478513
    .word -20638155, -660662892
    .word 4180399, 133821773
    .word -1255603, -40194015
    .word 28586250, 915095104
    .word -6856227, -219479637
    .word -21374471, -684233636
    .word -12397588, -396868148
    .word -25156532, -805303923
    .word 19221035, 615298440
    .word 18843218, 603203867
    .word 19719331, 631249753
    .word 4768103, 152635190
    .word -10948180, -350470101
    .word -30894857, -988997591
    .word 32561624, 1042353674
    .word -26029418, -833246508
    .word -542764, -17374811
    .word -25122196, -804204769
    .word 13268873, 424759481
    .word -27517159, -880871660
    .word -17594737, -563237839
    .word 32634597, 1044689665
    .word 26142513, 836866873
    .word -11157397, -357167497
    .word 21811943, 698237868
    .word -18548812, -593779424
    .word -7398236, -236830278
    .word 3963104, 126865786
    .word 15097072, 483283280
    .word -21991755, -703993960
    .word -8002565, -256175891
    .word 30975916, 991592429
    .word 9229116, 295439901
    .word 3571007, 114314085
    .word -14343271, -459152812
    .word 28524712, 913125167
    .word -11826477, -378585901
    .word -3217271, -102990387
    .word -16685945, -534145842
    .word -1896227, -60701493
    .word 906166, 29007935
    .word 11118761, 355930692
    .word 14848483, 475325518
    .word 6545758, 209540989
    .word 30347823, 971486090
    .word -980124, -31375458
    .word 22372670, 716187705
    .word 21633361, 692521151
    .word 14448188, 462511386
    .word -29061860, -930320200
    .word -17270230, -552849811
    .word -8133348, -260362480
    .word -2429596, -77775553
    .word -512211, -16396756
    .word 31699259, 1014747885
    .word -25824803, -826696429
    .word -2474635, -79217329
    .word -24648648, -789045681
    .word 8251009, 264129011
    .word 16094850, 515223873
    .word -1886526, -60390947
    .word -18824338, -602599486
    .word -28493975, -912141223
.Lwntt_f0_256:
    .word 1, 32
    .word 23742690, 760044405
    .word 10383090, 332380596
    .word 1461987, 46800722
    .word 13383471, 428427961
    .word -24483668, -783764387
    .word 33456340, 1070995074
    .word -13955753, -446747693
    .word 30596304, 979440395
    .word -30985256, -991891419
    .word 20363827, 651881180
    .word -2703418, -86541067
    .word 33453647, 1070908867
    .word -21692506, -694414484
    .word -24000842, -768308295
    .word -10143196, -324701176
    .word 2939617, 94102204
    .word -12041581, -385471750
    .word 29730154, 951713442
    .word -6051517, -193719483
    .word 26743667, 856110848
    .word -19704304, -630768713
    .word -28982381, -927775940
    .word 23159881, 741387685
    .word 33258910, 1064675000
    .word -18548578, -593771933
    .word -8243423, -263886170
    .word -7383099, -236345717
    .word -29424860, -941940455
    .word -17658362, -565274585
    .word 1510965, 48368592
    .word -23295524, -745729851
    .word 19587732, 627037042
    .word -7365026, -235767169
    .word 1099066, 35182996
    .word 1170875, 37481726
    .word -7207850, -230735694
    .word 17314014, 554251413
    .word 14226212, 455405552
    .word 18371037, 588088540
    .word 15701737, 502639649
    .word -7621160, -243966460
    .word 15905034, 509147536
    .word 28349931, 907530126
    .word -7284910, -233202518
    .word -4563489, -146085144
    .word 7625715, 244112273
    .word -7825952, -250522204
    .word -27798726, -889885104
    .word 25291084, 809611164
    .word -13344807, -427190259
    .word 30439152, 974409689
    .word -14049956, -449763294
    .word -11834506, -378842923
    .word 6805383, 217852033
    .word 20847783, 667373446
    .word 16305435, 521965062
    .word -23594147, -755289288
    .word -22308017, -714118051
    .word -1012516, -32412381
    .word 2707977, 86687008
    .word 2511906, 80410438
    .word -3308218, -105901757
    .word -19229325, -615563817
    .word -21315505, -682346032
    .word 4274867, 136845856
    .word -10177545, -325800747
    .word 8982180, 287535054
    .word 26364622, 843976965
    .word -9013137, -288526041
    .word 13735621, 439700889
    .word -19475394, -623440910
    .word 9427895, 301803159
    .word 19932511, 638074012
    .word 13185259, 422082853
    .word -13512020, -432543036
    .word -7760798, -248436512
    .word 6805483, 217855234
    .word -19917621, -637597358
    .word -18734189, -599713661
    .word -11564025, -370184360
    .word -25646697, -820994949
    .word 32739377, 1048043854
    .word -5872473, -187987976
    .word 15706675, 502797723
    .word -29555112, -946110046
    .word -31877631, -1020457880
    .word 2538525, 81262558
    .word 2270223, 72673749
    .word -19027295, -609096489
    .word -13571172, -434436593
    .word -25769463, -824924900
    .word -17068402, -546388949
    .word -27724124, -887496966
    .word -16116292, -515910268
    .word 30734579, 983866816
    .word 18539412, 593478513
    .word 4180399, 133821773
    .word 28586250, 915095104
    .word -21374471, -684233636
    .word -25156532, -805303923
    .word 18843218, 603203867
    .word 4768103, 152635190
    .word -30894857, -988997591
    .word -26029418, -833246508
    .word -25122196, -804204769
    .word -27517159, -880871660
    .word 32634597, 1044689665
    .word -11157397, -357167497
    .word -18548812, -593779424
    .word 3963104, 126865786
    .word -21991755, -703993960
    .word 30975916, 991592429
    .word 3571007, 114314085
    .word 28524712, 913125167
    .word -3217271, -102990387
    .word -1896227, -60701493
    .word 11118761, 355930692
    .word 6545758, 209540989
    .word -980124, -31375458
    .word 21633361, 692521151
    .word -29061860, -930320200
    .word -8133348, -260362480
    .word -512211, -16396756
    .word -25824803, -826696429
    .word -24648648, -789045681
    .word 16094850, 515223873
    .word -18824338, -602599486
.Lwntt_f0_128:
    .word 1, 32
    .word 10383090, 332380596
    .word 13383471, 428427961
    .word 33456340, 1070995074
    .word 30596304, 979440395
    .word 20363827, 651881180
    .word 33453647, 1070908867
    .word -24000842, -768308295
    .word 2939617, 94102204
    .word 29730154, 951713442
    .word 26743667, 856110848
    .word -28982381, -927775940
    .word 33258910, 1064675000
    .word -8243423, -263886170
    .word -29424860, -941940455
    .word 1510965, 48368592
    .word 19587732, 627037042
    .word 1099066, 35182996
    .word -7207850, -230735694
    .word 14226212, 455405552
    .word 15701737, 502639649
    .word 15905034, 509147536
    .word -7284910, -233202518
    .word 7625715, 244112273
    .word -27798726, -889885104
    .word -13344807, -427190259
    .word -14049956, -449763294
    .word 6805383, 217852033
    .word 16305435, 521965062
    .word -22308017, -714118051
    .word 2707977, 86687008
    .word -3308218, -105901757
    .word -21315505, -682346032
    .word -10177545, -325800747
    .word 26364622, 843976965
    .word 13735621, 439700889
    .word 9427895, 301803159
    .word 13185259, 422082853
    .word -7760798, -248436512
    .word -19917621, -637597358
    .word -11564025, -370184360
    .word 32739377, 1048043854
    .word 15706675, 502797723
    .word -31877631, -1020457880
    .word 2270223, 72673749
    .word -13571172, -434436593
    .word -17068402, -546388949
    .word -16116292, -515910268
    .word 18539412, 593478513
    .word 28586250, 915095104
    .word -25156532, -805303923
    .word 4768103, 152635190
    .word -26029418, -833246508
    .word -27517159, -880871660
    .word -11157397, -357167497
    .word 3963104, 126865786
    .word 30975916, 991592429
    .word 28524712, 913125167
    .word -1896227, -60701493
    .word 6545758, 209540989
    .word 21633361, 692521151
    .word -8133348, -260362480
    .word -25824803, -826696429
    .word 16094850, 515223873
.Lwntt_f0_64:
    .word 1, 32
    .word 13383471, 428427961
    .word 30596304, 979440395
    .word 33453647, 1070908867
    .word 2939617, 94102204
    .word 26743667, 856110848
    .word 33258910, 1064675000
    .word -29424860, -941940455
    .word 19587732, 627037042
    .word -7207850, -230735694
    .word 15701737, 502639649
    .word -7284910, -233202518
    .word -27798726, -889885104
    .word -14049956, -449763294
    .word 16305435, 521965062
    .word 2707977, 86687008
    .word -21315505, -682346032
    .word 26364622, 843976965
    .word 9427895, 301803159
    .word -7760798, -248436512
    .word -11564025, -370184360
    .word 15706675, 502797723
    .word 2270223, 72673749
    .word -17068402, -546388949
    .word 18539412, 593478513
    .word -25156532, -805303923
    .word -26029418, -833246508
    .word -11157397, -357167497
    .word 30975916, 991592429
    .word -1896227, -60701493
    .word 21633361, 692521151
    .word -25824803, -826696429
.Lwntt_f0_32:
    .word 1, 32
    .word 30596304, 979440395
    .word 2939617, 94102204
    .word 33258910, 1064675000
    .word 19587732, 627037042
    .word 15701737, 502639649
    .word -27798726, -889885104
    .word 16305435, 521965062
    .word -21315505, -682346032
    .word 9427895, 301803159
    .word -11564025, -370184360
    .word 2270223, 72673749
    .word 18539412, 593478513
    .word -26029418, -833246508
    .word 30975916, 991592429
    .word 21633361, 692521151
.Lwntt_f0_16:
    .word 1, 32
    .word 2939617, 94102204
    .word 19587732, 627037042
    .word -27798726, -889885104
    .word -21315505, -682346032
    .word -11564025, -370184360
    .word 18539412, 593478513
    .word 30975916, 991592429
.Lwntt_f0_pair4096:
    .word 1, -15867134, 13527025, -8989474
    .word 32, -507934292, 433023371, -287768548
    .word -21315505, -1114203, 16034009, -24626445
    .word -682346032, -35667557, 513276248, -788334925
    .word 1, 13527025, 24072734, -30912770
    .word 32, 433023371, 770609682, -989571017
    .word 24072734, -33488977, -30912770, 20981463
    .word 770609682, -1072039841, -989571017, 671652773
    .word 12045788, -3675866, 29581329, 14571040
    .word 385606424, -117670803, 946949297, 466444090
    .word 27700230, -7528154, 20834416, -6256922
    .word 886732078, -240989177, 666945545, -200294851
    .word 27700230, -14064886, -7528154, 10381525
    .word 886732078, -450241229, -240989177, 332330498
    .word -8903980, -9273593, -20071698, 7696147
    .word -285031737, -296863686, -642529628, 246366923
    .word 23742690, -17834631, 26963360, -14443128
    .word 760044405, -570917260, 863143600, -462349407
    .word 20834416, -16502181, -6256922, -28259621
    .word 666945545, -528263240, -200294851, -904639147
    .word 16399828, 11470823, -17773822, 14865997
    .word 524986744, 367200803, -568970659, 475886172
    .word -26970784, 14990161, 23539464, -13938350
    .word -863381255, 479860875, 753538791, -446190593
    .word 23742690, 18032712, -17834631, 6088716
    .word 760044405, 577258174, -570917260, 194910287
    .word 4274867, -23733232, -21831591, 26697958
    .word 136845856, -759741638, -698866834, 854647625
    .word 10383090, 21740909, 11282960, 7320031
    .word 332380596, 695963947, 361186985, 234326802
    .word 26963360, 14404462, -14443128, -19860822
    .word 863143600, 461111641, -462349407, -635779124
    .word -32739645, -31122054, 18863730, -5204070
    .word -1048052433, -996270558, 603860491, -166591245
    .word 20497972, -27405973, -16964236, -14589866
    .word 656175393, -877312404, -543054416, -467046743
    .word -26970784, -16813130, 14990161, 8848243
    .word -863381255, -538217253, 479860875, 283247500
    .word 27211014, -15486710, 19266429, 27244225
    .word 871071431, -495756264, 616751580, 872134572
    .word 1461987, 20470053, -3869878, 13866709
    .word 46800722, 655281658, -123881461, 443897241
    .word 23539464, 24603344, -13938350, -5510497
    .word 753538791, 787595422, -446190593, -176400501
    .word -31783889, 1810271, 2909261, 4312972
    .word -1017457037, 57949893, 93130456, 138065663
    .word -342221, -13575791, 23924142, 7939737
    .word -10955084, -434584455, 765852996, 254164658
    .word 10383090, 9956636, 21740909, 12916958
    .word 332380596, 318729069, 695963947, 413494076
    .word -10177545, 16863647, 15170822, 15305928
    .word -325800747, 539834389, 485644145, 489969121
    .word 13383471, -12644722, 11894140, -13316829
    .word 428427961, -404779333, 380751910, -426294635
    .word 11282960, 6323394, 7320031, 13937643
    .word 361186985, 202422734, 234326802, 446167961
    .word 15839008, 20793431, -17112757, -26812251
    .word 507033930, 665633544, -547808829, -858306340
    .word 1969190, -10442058, 15929390, -28706232
    .word 63037164, -334268264, 509927213, -918935935
    .word 20497972, 19063562, -27405973, -1754441
    .word 656175393, 610257458, -877312404, -56162679
    .word -21582919, 11378023, 19202117, -11838235
    .word -690906415, 364230116, 614692842, -378962294
    .word -24483668, -12307751, -16233557, -32293995
    .word -783764387, -393992310, -519664123, -1033786408
    .word -16964236, -25432784, -14589866, -2770253
    .word -543054416, -814147225, -467046743, -88680570
    .word -32755937, 459557, 8461795, 6303451
    .word -1048573968, 14711211, 270876634, 201784325
    .word 9176862, -11294477, -28347898, -6809013
    .word 293767160, -361555664, -907465046, -217968235
    .word 1461987, 2248075, 20470053, -11066848
    .word 46800722, 71964753, 655281658, -354268868
    .word 8982180, -9595863, -18726543, -8298516
    .word 287535054, -307180104, -599468899, -265649792
    .word 33456340, -20790479, -23646193, 9070694
    .word 1070995074, -665539046, -756955370, 290368540
    .word -3869878, 13045016, 13866709, -419714
    .word -123881461, 417593433, 443897241, -13435768
    .word 19165343, -12998241, 21513937, -11999759
    .word 613515643, -416096085, 688698183, -384132956
    .word -8025765, -5128888, -24514400, -3501118
    .word -256918563, -164184540, -784748172, -112076818
    .word -342221, -4224202, -13575791, -31627497
    .word -10955084, -135223982, -434584455, -1012450659
    .word 2019323, -3433813, -15175234, 21575853
    .word 64642008, -109922269, -485785381, 690680220
    .word -13955753, -1662884, 25335912, -29778510
    .word -446747693, -53231781, 811046186, -953261401
    .word 23924142, 18349446, 7939737, 2539503
    .word 765852996, 587397375, 254164658, 81293865
    .word 7943902, -6048942, 2639836, -6509892
    .word 254297987, -193637053, 84505698, -208392857
    .word 7918095, 17345617, -18165576, -5551717
    .word 253471860, 555263079, -581511379, -177720024
    .word 13383471, 1616056, -12644722, 8078415
    .word 428427961, 51732736, -404779333, 258603980
    .word 26364622, -5273959, -5042319, 13147942
    .word 843976965, -168828512, -161413317, 420888272
    .word 30596304, -21459923, 31717528, -14944177
    .word 979440395, -686969101, 1015332707, -478388848
    .word 11894140, -30901175, -13316829, 30487423
    .word 380751910, -989199841, -426294635, 975954927
    .word -26835959, 14821530, -24429257, 14865556
    .word -859065274, 474462706, -782022598, 475872054
    .word -2349472, 16685817, 12885140, 16240168
    .word -75210646, 534141745, 412475527, 519875752
    .word 1969190, -21903953, -10442058, 18622393
    .word 63037164, -701183267, -334268264, 596134878
    .word 24914905, -18649536, -15446608, 9939926
    .word 797569027, -597003772, -494472530, 318194153
    .word -30985256, 11734104, -14283699, 14459458
    .word -991891419, 375628882, -457245810, 462872158
    .word 15929390, -21665804, -28706232, 11457049
    .word 509927213, -693559707, -918935935, 366759874
    .word -22644368, -16701151, 23670429, -11664902
    .word -724885226, -534632612, 757731206, -373413607
    .word 14725357, -21177481, -19798839, 9333523
    .word 471384043, -677927646, -633794941, 298782149
    .word -24483668, -13305800, -12307751, -3930821
    .word -783764387, -425941578, -393992310, -125832351
    .word -9013137, 17299043, 2745556, 29814362
    .word -288526041, 553772165, 87889977, 954409085
    .word 20363827, 19842852, -17447073, 30701538
    .word 651881180, 635203873, -558510860, 982809117
    .word -16233557, -31874634, -32293995, 1345758
    .word -519664123, -1020361940, -1033786408, 43080032
    .word 574720, 10657024, -12275632, -1064234
    .word 18397777, 341149696, -392964126, -34067964
    .word 19960636, -2198223, 29044120, -9955569
    .word 638974342, -70368905, 929752312, -318694913
    .word 9176862, -24721668, -11294477, -2144352
    .word 293767160, -791383177, -361555664, -68644401
    .word 20426854, 33074105, 13418626, -1616679
    .word 653898783, 1058759073, 429553333, -51752680
    .word -2703418, -13998903, 7606955, 19994688
    .word -86541067, -448128999, 243511733, 640064405
    .word -28347898, 6776488, -6809013, 5907086
    .word -907465046, 216927054, -217968235, 189095998
    .word -30605568, 17205424, 20552175, -6615660
    .word -979736952, 550775260, 657910524, -211778673
    .word 19328803, -16229292, -32020910, -26659087
    .word 618748279, -519527593, -1025044487, -853403297
    .word 33456340, -4145952, -20790479, 2166911
    .word 1070995074, -132719065, -665539046, 69366554
    .word 13735621, -25022656, 8015716, 5322936
    .word 439700889, -801018322, 256596877, 170396350
    .word 33453647, -22299877, 18988608, 5557655
    .word 1070908867, -713857476, 607858051, 177910110
    .word -23646193, -17050174, 9070694, 3579765
    .word -756955370, -545805440, 290368540, 114594444
    .word -15175823, -24482681, 23556568, -10907587
    .word -485804236, -783732792, 754086319, -349170649
    .word -7015787, 8734556, 17953205, 8233289
    .word -224587427, 279608183, 574713018, 263561763
    .word -8025765, -15848323, -5128888, -2830376
    .word -256918563, -507332119, -164184540, -90605211
    .word -21415511, -4283405, -12940456, -19846490
    .word -685547397, -137119172, -414246287, -635320332
    .word -21692506, -5352525, -1791870, 23761863
    .word -694414484, -171343545, -57360845, 760658166
    .word -24514400, -20240453, -3501118, 7482045
    .word -784748172, -647931766, -112076818, 239513149
    .word -18995562, -21086040, -20316327, 4773604
    .word -608080661, -675000462, -650360623, 152811287
    .word -12045580, -33500267, -15289023, 30307282
    .word -385599765, -1072401253, -489427963, 970188303
    .word -13955753, 11288981, -1662884, 13210710
    .word -446747693, 361379728, -53231781, 422897583
    .word -19475394, 7428260, 20606068, -10636439
    .word -623440910, 237791398, 659635732, -340490734
    .word -24000842, -5143563, -31195124, -5006694
    .word -768308295, -164654312, -998609655, -160272899
    .word 25335912, -6719143, -29778510, 5707832
    .word 811046186, -215091342, -953261401, 182717534
    .word 20725383, -12009780, 16804207, 19596731
    .word 663455211, -384453745, 537931612, 627325116
    .word 6981779, 28253206, 13171879, -4644048
    .word 223498772, 904433792, 421654536, -148663976
    .word 7918095, -5421860, 17345617, 7374264
    .word 253471860, -173563078, 555263079, 236062893
    .word -25856407, 23811683, -21715448, -24427374
    .word -827708127, 762252990, -695148897, -781962320
    .word -10143196, 29166933, 9232960, -29723195
    .word -324701176, 933683767, 295562954, -951490672
    .word -18165576, -2139707, -5551717, -18171180
    .word -581511379, -68495707, -177720024, -581690773
    .word -10439161, 4273160, 26496039, 31616439
    .word -334175526, 136791212, 848183850, 1012096674
    .word -2853536, -22509823, 20488484, 27509973
    .word -91346603, -720578209, 655871666, 880641623
    .word 30596304, -5753247, -21459923, 33500147
    .word 979440395, -184171347, -686969101, 1072397412
    .word 9427895, -2227426, -21252543, -8373323
    .word 301803159, -71303743, -680330510, -268044493
    .word 2939617, -6739614, 17924049, 2827420
    .word 94102204, -215746654, 573779684, 90510585
    .word 31717528, 2068959, -14944177, 32673354
    .word 1015332707, 66230942, -478388848, 1045930344
    .word 2448915, -29742140, -22901770, -10358181
    .word 78393988, -952097134, -733125108, -331583216
    .word 16590797, 9946880, -1942479, 14826279
    .word 531099991, 318416763, -62182099, 474614730
    .word -2349472, -23186942, 16685817, -31753876
    .word -75210646, -742253954, 534141745, -1016496269
    .word 16233346, 25625458, -4368142, 17073164
    .word 519657368, 820315052, -139831750, 546541389
    .word -12041581, -8864226, -14380472, -20599610
    .word -385471750, -283759143, -460343680, -659429000
    .word 12885140, -4606442, 16240168, -13004533
    .word 412475527, -147460143, 519875752, -416297502
    .word 9882228, -20038819, 26712914, 2618733
    .word 316347141, -641477114, 855126392, 83830154
    .word -6942211, 10614352, -33052478, -3997975
    .word -222232133, 339783691, -1058066756, -127982067
    .word -30985256, 5921682, 11734104, 7248421
    .word -991891419, 189563241, 375628882, 232034442
    .word 19932511, 9205742, -14773429, 17372676
    .word 638074012, 294691659, -472922910, 556129284
    .word 29730154, 18163044, -31888193, -3140091
    .word 951713442, 581430325, -1020795987, -100519722
    .word -14283699, -19713407, 14459458, -10913280
    .word -457245810, -631060116, 462872158, -349352892
    .word -1955042, -2276885, -684759, -9888601
    .word -62584262, -72887011, -21920315, -316551152
    .word 5228300, 1466406, 24292029, -22140686
    .word 167366889, 46942182, 777629693, -708761498
    .word 14725357, -872958, -21177481, -12718725
    .word 471384043, -27944889, -677927646, -407148296
    .word -21824011, -31131874, -2683737, -13697350
    .word -698624185, -996584913, -85911044, -438475768
    .word -6051517, -21853276, -6680973, -15520351
    .word -193719483, -699561008, -213869454, -496833170
    .word -19798839, 3223523, 9333523, 22527653
    .word -633794941, 103190524, 298782149, 721148978
    .word 20921370, -4700154, -33248398, -32846389
    .word 669729092, -150460026, -1064338493, -1051469492
    .word -2671513, 12502585, 160464, 21284716
    .word -85519733, 400229282, 5136729, 681360423
    .word 20363827, -1651689, 19842852, -15943775
    .word 651881180, -52873410, 635203873, -510387702
    .word 13185259, 12343566, -6461270, 3898774
    .word 422082853, 395138810, -206836383, 124806472
    .word 26743667, 26856247, 18886158, -10911433
    .word 856110848, 859714728, 604578450, -349293766
    .word -17447073, -13110293, 30701538, 27304896
    .word -558510860, -419683062, 982809117, 874076755
    .word 11366235, 29979977, -9053982, 9071244
    .word 363852761, 959710706, -289833560, 290386146
    .word 28186709, -27262634, -3932728, -460044
    .word 902305109, -872723876, -125893398, -14726801
    .word 19960636, -9247580, -2198223, 29101667
    .word 638974342, -296030965, -70368905, 931594490
    .word -2386365, -14518094, 4178363, 19269879
    .word -76391654, -464749197, 133756597, 616862020
    .word -19704304, 25924980, -31147519, 6928320
    .word -630768713, 829903267, -997085737, 221787458
    .word 29044120, -16337450, -9955569, 20352230
    .word 929752312, -522989917, -318694913, 651509940
    .word 26411749, 12871506, -18933511, 3491779
    .word 845485581, 412039079, -606094301, 111777861
    .word -11425138, -13199140, 6752156, -18143380
    .word -365738348, -422527208, 216148145, -580800847
    .word -2703418, -9998391, -13998903, 15867547
    .word -86541067, -320065719, -448128999, 507947512
    .word -13512020, 4785465, 18963166, -14147503
    .word -432543036, 153190978, 607043609, -452885941
    .word -28982381, 22638283, -23194951, -28570366
    .word -927775940, 724690435, -742510336, -914586630
    .word 7606955, 27654812, 19994688, -20030942
    .word 243511733, 885278169, 640064405, -641224958
    .word -6609825, 5327551, 14044355, 14348924
    .word -211591884, 170544085, 449583996, 459333774
    .word -2886462, 26343987, 2523335, -8542004
    .word -92400621, 843316403, 80776300, -273444262
    .word 19328803, 25143726, -16229292, -17153543
    .word 618748279, 804893981, -519527593, -549114460
    .word -4775340, -6822761, -10842510, 21565748
    .word -152866859, -218408332, -347087422, 690356742
    .word 23159881, -11188865, 27882147, 2389673
    .word 741387685, -358174842, 892555554, 76497549
    .word -32020910, 33452456, -26659087, -32757292
    .word -1025044487, 1070870741, -853403297, -1048617344
    .word 13882262, 21144415, 9147300, -13855048
    .word 444395120, 676869147, 292820830, -443523953
    .word -2000426, -22858720, -4053213, 8734086
    .word -64037082, -731747003, -129750330, 279593138
    .word 33453647, -6646183, -22299877, -6607936
    .word 1070908867, -212755766, -713857476, -211531414
    .word -7760798, 23817307, 30711595, -22022500
    .word -248436512, 762433024, 983131059, -704978160
    .word 33258910, 31293150, 17102970, -10108559
    .word 1064675000, 1001747636, 547495531, -323592386
    .word 18988608, 7480471, 5557655, -14528756
    .word 607858051, 239462762, 177910110, -465090506
    .word 14312969, 13233974, -9911386, -6409242
    .word 458182793, 423642304, -317280539, -205170877
    .word -19026807, 25892537, -23000956, 10511696
    .word -609080867, 828864711, -736300222, 336497496
    .word -7015787, 25350679, 8734556, 13871312
    .word -224587427, 811518903, 279608183, 444044591
    .word 7911456, 14147036, -29794676, -16525060
    .word 253259335, 452870992, -953778902, -528995636
    .word -18548578, -30625586, -11243871, -7805704
    .word -593771933, -980377762, -359935679, -249874031
    .word 17953205, 10333662, 8233289, -30026617
    .word 574713018, 330798321, 263561763, -961203733
    .word 24814085, 13844850, 13488262, 19964216
    .word 794341605, 443197497, 431782501, 639088944
    .word -32720449, 352911, -16254043, -21730286
    .word -1047437936, 11297289, -520319915, -695623887
    .word -21692506, 18220801, -5352525, -15134962
    .word -694414484, 583279227, -171343545, -484496205
    .word 6805483, -10305381, -19840822, 6120475
    .word 217855234, -329892998, -635138889, 195926948
    .word -8243423, -7976417, -29259027, -11826580
    .word -263886170, -255338848, -936631855, -378589198
    .word -1791870, -23216267, 23761863, 24723145
    .word -57360845, -743192698, 760658166, 791430459
    .word -27250667, 11404681, -413910, 13540840
    .word -872340792, 365083484, -13249972, 433465613
    .word 9856782, 27521623, 11786006, 28283466
    .word 315532571, 881014560, 377290354, 905402467
    .word -12045580, -9557845, -33500267, -6021540
    .word -385599765, -305963082, -1072401253, -192759868
    .word 18010768, 3093955, 17030941, -2913133
    .word 576555708, 99042829, 545189758, -93254405
    .word -7383099, -32007459, -7237580, 19935678
    .word -236345717, -1024613898, -231687403, 638175393
    .word -15289023, 20332433, 30307282, -4030628
    .word -489427963, 650876204, 970188303, -129027345
    .word -15978848, 26366454, -26366310, 22364840
    .word -511510449, 844035610, -844031001, 715937053
    .word 25538364, 28641232, -25449698, 25638676
    .word 817527023, 916855173, -814688672, 820738183
    .word -24000842, 14741605, -5143563, -2206045
    .word -768308295, 471904169, -164654312, -70619301
    .word -19917621, 34856, -21944188, 29600308
    .word -637597358, 1115801, -702471258, 947556848
    .word -29424860, -7423534, 8029172, 4796520
    .word -941940455, -237640111, 257027626, 153544868
    .word -31195124, 12578323, -5006694, -1281694
    .word -998609655, 402653786, -160272899, -41029233
    .word 13608175, -11070508, -25153712, 12338798
    .word 435621123, -354386031, -805213650, 394986178
    .word -3766309, 6027458, 1044740, -20559396
    .word -120566039, 192949313, 33443927, -658141681
    .word 6981779, 25205966, 28253206, -2944493
    .word 223498772, 806886391, 904433792, -94258293
    .word -23044350, -24954697, 6317596, 32402744
    .word -737689339, -798842837, 202237130, 1037267651
    .word -17658362, -21835131, -20225799, -1567600
    .word -565274585, -698980156, -647462666, -50181576
    .word 13171879, -7178199, -4644048, 930717
    .word 421654536, -229786515, -148663976, 29793854
    .word 5780534, 16975671, -19327050, -249693
    .word 185044851, 543420470, -618692163, -7993103
    .word -23142834, -29401542, -14581462, -25289768
    .word -740841981, -941194006, -466777716, -809569037
    .word -10143196, -10558283, 29166933, 24845769
    .word -324701176, -337988826, 933683767, 795355864
    .word -18734189, 23413536, -31578458, 26208027
    .word -599713661, 749507619, -1010880837, 838964089
    .word 1510965, 22662339, 24116799, -6463910
    .word 48368592, 725460509, 772020279, -206920894
    .word 9232960, 2225941, -29723195, -21056391
    .word 295562954, 71256206, -951490672, -674051347
    .word -26405500, -16012730, 23108596, -29164912
    .word -845285540, -512595070, 739745964, -933619072
    .word -11138017, -32250059, 32831011, -2553827
    .word -356547110, -1032379941, 1050977216, -81752401
    .word -2853536, -29426102, -22509823, 30167955
    .word -91346603, -941980213, -720578209, 965728206
    .word -26033441, 25578942, 9889424, -22475205
    .word -833375291, 818825995, 316577497, -719470027
    .word -23295524, -12674771, 2026966, -5012508
    .word -745729851, -405741253, 64886673, -160459015
    .word 20488484, 29286438, 27509973, 26243552
    .word 655871666, 937509328, 880641623, 840101306
    .word 27881475, -16381575, -31392112, -10706662
    .word 892534042, -524402434, -1004915580, -342738694
    .word -16354863, 7204584, 21206428, 15596621
    .word -523547337, 230631144, 678854290, 499274704
    .word 2939617, 6788288, -6739614, 31278555
    .word 94102204, 217304792, -215746654, 1001280425
    .word -11564025, -6754115, 21477419, 16995560
    .word -370184360, -216210856, 687529178, 544057152
    .word 19587732, -14986046, 27292830, -10256093
    .word 627037042, -479729147, 873690502, -328315204
    .word 17924049, 19235622, 2827420, -31239796
    .word 573779684, 615765395, 90510585, -1000039683
    .word 30824569, 30751642, -30752390, 25449469
    .word 986747551, 984413032, -984436977, 814681341
    .word -24619696, -11501470, 3304848, -7419533
    .word -788118878, -368181867, 105793877, -237512032
    .word 16590797, 11007818, 9946880, -9038799
    .word 531099991, 352379216, 318416763, -289347526
    .word -13936530, 29634182, 9634527, 17680472
    .word -446132332, 948641213, 308417805, 565982364
    .word -7365026, -13233750, 17669837, 11402260
    .word -235767169, -423635134, 565641920, 365005984
    .word -1942479, 33425581, 14826279, 25292213
    .word -62182099, 1070010426, 474614730, 809647306
    .word 28076072, -24486770, -33324258, 21625613
    .word 898763428, -783863688, -1066766902, 692273124
    .word 1746347, 19252082, -29163487, -18685665
    .word 55903576, 616292308, -933573455, -598160324
    .word -12041581, -489317, -8864226, 2250838
    .word -385471750, -15663880, -283759143, 72053202
    .word -25646697, -25040768, 4452648, -4330436
    .word -820994949, -801598118, 142536932, -138624716
    .word 1099066, 7299048, 16559156, -887325
    .word 35182996, 233655100, 530087108, -28404802
    .word -14380472, -1845746, -20599610, -21605630
    .word -460343680, -59085509, -659429000, -691633433
    .word -11392138, 18037611, -233146, -4293341
    .word -364681961, 577414999, -7463405, -137437241
    .word -12301667, -30236060, -18783226, -26853751
    .word -393797551, -967908364, -601283420, -859634827
    .word -6942211, -14103327, 10614352, -11662461
    .word -222232133, -451471791, 339783691, -373335466
    .word -5176182, 12548266, 11229443, 14803510
    .word -165698502, 401691610, 359473814, 473885855
    .word 1170875, -11067447, 27556010, 3134755
    .word 37481726, -354288043, 882115347, 100348907
    .word -33052478, 31296880, -3997975, 25520892
    .word -1058066756, 1001867040, -127982067, 816967714
    .word -11914295, -24903007, 6678450, 24780747
    .word -381397106, -797188151, 213788689, 793274398
    .word -2738736, 12838405, 33066329, 402073
    .word -87671657, 410979459, 1058510150, 12871049
    .word 29730154, 22410579, 18163044, -5766116
    .word 951713442, 717401237, 581430325, -184583306
    .word 32739377, -9880530, -21554824, -651302
    .word 1048043854, -316292785, -690007046, -20849299
    .word -7207850, 8076373, -14359157, -20335857
    .word -230735694, 258538612, -459661350, -650985812
    .word -31888193, -29138912, -3140091, 5301715
    .word -1020795987, -932786767, -100519722, 169717030
    .word 28472307, 1237820, 13988384, -15196033
    .word 911447592, 39624750, 447792268, -486451192
    .word -24343562, 6808360, -11477517, -981197
    .word -779279353, 217947331, -367415090, -31409806
    .word 5228300, -27807575, 1466406, -11535066
    .word 167366889, -890168376, 46942182, -369257333
    .word -12605961, 10858993, 2107341, 30978466
    .word -403538526, 347615071, 67459615, 991674059
    .word 17314014, 15437146, 26757230, 18365907
    .word 554251413, 494169635, 856545023, 587924320
    .word 24292029, -21653366, -22140686, 13197187
    .word 777629693, -693161545, -708761498, 422464689
    .word -5449956, -21842213, -15422951, -22252157
    .word -174462479, -699206863, -493715229, -712329876
    .word 18142837, -4004693, -12696490, -29327478
    .word 580783465, -128197121, -406436515, -938823089
    .word -6051517, 6177885, -21853276, 30180467
    .word -193719483, 197764741, -699561008, 966128737
    .word -5872473, -23491439, -33274943, 5059299
    .word -187987976, -752001428, -1065188244, 161956876
    .word 14226212, -1467545, -2187034, -26313428
    .word 455405552, -46978643, -70010726, -842338157
    .word -6680973, 25762091, -15520351, 15833750
    .word -213869454, 824688910, -496833170, 506865612
    .word -26578638, 19114923, 27751714, -32204589
    .word -850827986, 611901612, 888380169, -1030924368
    .word -3555178, 907136, -5540613, 32958833
    .word -113807372, 29038986, -177364566, 1055069018
    .word -2671513, -32863867, 12502585, -7964948
    .word -85519733, -1052028993, 400229282, -254971706
    .word 15822837, 10811920, -767603, -29682460
    .word 506516268, 346108183, -24572294, -950186675
    .word 18371037, -20458028, -13055322, -7947394
    .word 588088540, -654896717, -417923346, -254409772
    .word 160464, 13314530, 21284716, 26510431
    .word 5136729, 426221040, 681360423, 848644562
    .word -11635366, -9840007, -2515841, 9257354
    .word -372468108, -314995574, -80536404, 296343848
    .word -11671680, -31737633, 13814158, 33177537
    .word -373630582, -1015976302, 442214993, 1062070110
    .word 26743667, 11765017, 26856247, 10266789
    .word 856110848, 376618460, 859714728, 328657601
    .word 15706675, 27991353, -11744406, -28446246
    .word 502797723, 896051426, -375958667, -910613335
    .word 15701737, 7757988, -4859982, 29352092
    .word 502639649, 248346560, -155576395, 939611026
    .word 18886158, 8867723, -10911433, 23963152
    .word 604578450, 283871088, -349293766, 767101774
    .word -7059598, -14128554, -1148693, -143993
    .word -225989893, -452279351, -36771642, -4609464
    .word 640831, -27782516, -14727908, -4938748
    .word 20514104, -889366194, -471465705, -158097831
    .word 28186709, 12167713, -27262634, -22224900
    .word 902305109, 389509453, -872723876, -711457333
    .word -488700, -4579710, 29973427, 7110057
    .word -15644129, -146604406, 959501029, 227605172
    .word -7621160, 25103172, 23190049, -1628652
    .word -243966460, 803595778, 742353415, -52135956
    .word -3932728, -12623358, -460044, 4139228
    .word -125893398, -404095434, -14726801, 132503818
    .word 25403263, -21337407, 24237645, -8647317
    .word 813202207, -683047153, 775888767, -276815513
    .word -391255, 31729991, -10449859, 15193962
    .word -12524747, 1015731669, -334517987, 486384896
    .word -19704304, 8412873, 25924980, 26376115
    .word -630768713, 269310556, 829903267, 844344876
    .word -29555112, -13547029, -27717538, -659008
    .word -946110046, -433663734, -887286137, -21095981
    .word 15905034, 25100436, -23307112, 12142922
    .word 509147536, 803508194, -746100803, 388715850
    .word -31147519, 26758393, 6928320, -14511933
    .word -997085737, 856582253, 221787458, -464551973
    .word 5948064, 10968276, -11195509, -31625152
    .word 190407775, 351113408, -358387528, -1012375592
    .word -16340964, -17937008, -8297238, -33206853
    .word -523102406, -574194524, -265608881, -1063008566
    .word -11425138, -26500323, -13199140, 1622701
    .word -365738348, -848320988, -422527208, 51945454
    .word -19808982, 8354374, -7910047, -31870605
    .word -634119636, 267437903, -253214230, -1020232965
    .word 28349931, 2692348, 1965201, 33107862
    .word 907530126, 86186697, 62909469, 1059839693
    .word 6752156, 2212280, -18143380, 3471279
    .word 216148145, 70818894, -580800847, 111121620
    .word -29649464, 29286815, 16102176, 27526013
    .word -949130416, 937521397, 515458391, 881155092
    .word -12588977, -18589884, -32877155, 30821372
    .word -402994839, -595094209, -1052454365, 986645210
    .word -28982381, 27223691, 22638283, -33164619
    .word -927775940, 871477244, 724690435, -1061656582
    .word -31877631, 25829991, -20237611, -17253738
    .word -1020457880, 826862506, -647840789, -552321874
    .word -7284910, -28787645, 22602520, 21702242
    .word -233202518, -921542105, 723545600, 694726150
    .word -23194951, -28165632, -28570366, 28140309
    .word -742510336, -901630397, -914586630, 900819765
    .word 11989498, -2926752, 24229, 15270573
    .word 383804484, -93690373, 775612, 488837346
    .word 18008618, -18575672, 16714160, 22643080
    .word 576486883, -594639259, 535049053, 724843995
    .word -2886462, 26469539, 26343987, -25378478
    .word -92400621, 847335539, 843316403, -812408797
    .word -27547329, 16720837, 27463520, -19948278
    .word -881837453, 535262795, 879154583, -638578741
    .word -4563489, -3726737, 31918827, 10370788
    .word -146085144, -119299271, 1021776635, 331986788
    .word 2523335, 22884847, -8542004, 24600936
    .word 80776300, 732583373, -273444262, 787518338
    .word 10582355, -4875015, -29438775, 10065226
    .word 338759412, -156057628, -942385898, 322205222
    .word -18683921, -21439062, -4617770, -26627657
    .word -598104495, -686301305, -147822772, -852397168
    .word 23159881, 24377757, -11188865, 3638860
    .word 741387685, 780373994, -358174842, 116486177
    .word 2538525, -32114525, -12209461, -8981009
    .word 81262558, -1028041265, -390845878, -287497568
    .word 7625715, 7118401, 12385095, 3883913
    .word 244112273, 227872278, 396468225, 124330745
    .word 27882147, -12693672, 2389673, -14047180
    .word 892555554, -406346306, 76497549, -449674429
    .word 11530002, 26980614, 13857835, -5395209
    .word 369095225, 863695930, 443613169, -172709934
    .word -10608704, 24684507, -13054196, -4650847
    .word -339602889, 790193590, -417887301, -148881624
    .word -2000426, 28974445, -22858720, 28838006
    .word -64037082, 927521895, -731747003, 923154247
    .word -25369050, 5148453, 28443158, 33238420
    .word -812106990, 164810849, 910514483, 1064019080
    .word -7825952, -22770662, 10078753, 9096547
    .word -250522204, -728928115, 322638245, 291196139
    .word -4053213, -29051290, 8734086, 25068213
    .word -129750330, -929981836, 279593138, 802476680
    .word -30896888, -12251241, -7066387, -29523962
    .word -989062607, -392183328, -226207220, -945112881
    .word -4246997, 6314161, 29861936, 5759997
    .word -135953690, 202127170, 955932011, 184387426
    .word 33258910, 9076235, 31293150, 12068947
    .word 1064675000, 290545917, 1001747636, 386347783
    .word 2270223, -17307997, -12951822, 3429722
    .word 72673749, -554058798, -414610133, 109791309
    .word -27798726, 10737583, 5352225, -31258290
    .word -889885104, 343728528, 171333942, -1000631707
    .word 17102970, 18323674, -10108559, 21101136
    .word 547495531, 586572368, -323592386, 675483711
    .word -9971324, -16096703, 5803860, 4230400
    .word -319199258, -515283191, 185791556, 135422391
    .word -478851, 28244698, -25201186, -7130603
    .word -15328845, 904161436, -806733375, -228262885
    .word -19026807, -5379920, 25892537, -1029309
    .word -609080867, -172220506, 828864711, -32949954
    .word 14646933, 16767197, 6360165, -11002850
    .word 468873556, 536746859, 203599837, -352220182
    .word 25291084, 22717350, -6728803, 14841304
    .word 809611164, 727221506, -215400575, 475095706
    .word -23000956, -10225197, 10511696, -28775766
    .word -736300222, -327326170, 336497496, -921161838
    .word -13829017, -7158579, 20372121, 15713933
    .word -442690656, -229158445, 652146686, 503030064
    .word 33197663, 32562125, 12867314, -15572816
    .word 1062714378, 1042369712, 411904886, -498512665
    .word -18548578, -23823949, -30625586, 1385421
    .word -593771933, -762645646, -980377762, 44349713
    .word -19027295, 23088237, -1035341, 25355218
    .word -609096489, 739094237, -33143049, 811664204
    .word -13344807, 32422278, 8867650, -24329627
    .word -427190259, 1037892968, 283868752, -778833270
    .word -11243871, 24611774, -7805704, -15981047
    .word -359935679, 787865281, -249874031, -511580843
    .word -30744573, 30913352, 1978431, -3833493
    .word -984186741, 989589648, 63332984, -122716714
    .word -950355, 20625773, -22211478, 17020158
    .word -30422501, 660266523, -711027672, 544844576
    .word -32720449, 13130031, 352911, -26355666
    .word -1047437936, 420314910, 11297289, -843690268
    .word 14765560, -2757059, 20561960, -33477104
    .word 472671010, -88258208, 658223759, -1071659766
    .word 30439152, 13541398, -29350752, 12814639
    .word 974409689, 433483476, -939568130, 410218668
    .word -16254043, -1147715, -21730286, 13336817
    .word -520319915, -36740334, -695623887, 426934486
    .word 18373049, 27561422, 26779227, 22434756
    .word 588152947, 882288595, 857249185, 718175185
    .word 17703067, -17377579, 25635131, -17461850
    .word 566705669, -556286238, 820624702, -558983898
    .word -8243423, 26521840, -7976417, -19355747
    .word -263886170, 849009784, -255338848, -619610803
    .word -13571172, 1208434, -17304731, 21143931
    .word -434436593, 38684054, -553954248, 676853653
    .word -14049956, -21929404, 18880266, -16007401
    .word -449763294, -701997997, 604389837, -512424480
    .word -29259027, 13009829, -11826580, -12817934
    .word -936631855, 416467037, -378589198, -410324147
    .word -25853079, 13325174, -17334167, -21803952
    .word -827601592, 426561773, -554896545, -697982062
    .word 7824927, -23066429, 2387249, 12708295
    .word 250489392, -738396126, 76419953, 406814414
    .word 9856782, 21801743, 27521623, -8651353
    .word 315532571, 697911348, 881014560, -276944712
    .word 4978525, -20038267, -10987484, 23180454
    .word 159371161, -641459444, -351728290, 742046262
    .word -11834506, -4649546, 14749855, -32506691
    .word -378842923, -148839977, 472168266, -1040595174
    .word 11786006, -2008683, 28283466, -20162960
    .word 377290354, -64301403, 905402467, -645451082
    .word 21980249, 14665688, 14575031, -7066958
    .word 703625633, 469473935, 466571849, -226225499
    .word -23945906, 22832584, -4069157, 9836621
    .word -766549699, 730910344, -130260725, 314887182
    .word -7383099, -1869544, -32007459, -243669
    .word -236345717, -59847324, -1024613898, -7800264
    .word -25769463, -6967817, 17275693, -6203691
    .word -824924900, -223051825, 553024691, -198590835
    .word 6805383, -30857542, -19489663, 4985796
    .word 217852033, -987803074, -623897685, 159603918
    .word -7237580, 2801001, 19935678, 4124825
    .word -231687403, 89664867, 638175393, 132042754
    .word 6613224, -1947661, 11575655, 20864734
    .word 211700692, -62347984, 370556656, 667916076
    .word -1556383, 31919162, -19807489, -4432711
    .word -49822501, 1021787358, -634071843, -141898715
    .word 25538364, -8552946, 28641232, -1606135
    .word 817527023, -273794534, 916855173, -51415148
    .word -14834374, 19828371, -7666146, -16172218
    .word -474873865, 634740311, -245406539, -517700556
    .word 20847783, 17327398, 643735, 10389019
    .word 667373446, 554679858, 20607066, 332570394
    .word -25449698, 24958610, 25638676, -30657940
    .word -814688672, 798968099, 820738183, -981413470
    .word 19942041, 3406128, 28855652, 14322509
    .word 638379084, 109036025, 923719126, 458488185
    .word -9337510, -16844146, -215751, 32822170
    .word -298909780, -539210129, -6906561, 1050694200
    .word -29424860, -6709285, -7423534, -8446250
    .word -941940455, -214775770, -237640111, -270379012
    .word -17068402, -32264922, -32269860, 32272569
    .word -546388949, -1032855732, -1033013806, 1033100525
    .word 16305435, 8112179, -14268587, 29032675
    .word 521965062, 259684824, -456762048, 929385937
    .word 8029172, 26459719, 4796520, 33212531
    .word 257027626, 847021184, 153544868, 1063190328
    .word -15309326, 31998257, -32886416, -27090375
    .word -490077897, 1024319326, -1052750825, -867209569
    .word 3782318, 30875, -19886439, 18824419
    .word 121078514, 988362, -636599168, 602602078
    .word -3766309, -33412886, 6027458, 31594611
    .word -120566039, -1069604037, 192949313, 1011397922
    .word 3410410, -24911668, -23782137, -3614184
    .word 109173099, -797465405, -761307172, -115696256
    .word -23594147, -12999211, 15306635, -8653221
    .word -755289288, -416127136, 489991753, -277004510
    .word 1044740, -32173237, -20559396, 3224662
    .word 33443927, -1029920737, -658141681, 103226985
    .word 5714162, -5859492, 21093626, 1452269
    .word 182920169, -187572432, 675243303, 46489632
    .word 20285570, 25527847, -16388013, -22286490
    .word 649376039, 817190356, -524608526, -713428935
    .word -17658362, 422658, -21835131, -20281864
    .word -565274585, 13530011, -698980156, -649257403
    .word -27724124, -17036746, 4897206, -19783147
    .word -887496966, -545375586, 156768000, -633292613
    .word -22308017, -5676643, 6711064, -10236026
    .word -714118051, -181719121, 214832719, -327672824
    .word -20225799, -6337080, -1567600, 7835847
    .word -647462666, -202860847, -50181576, 250838960
    .word 33037563, 20719427, -29122877, 18074396
    .word 1057589301, 663264549, -932273459, 578592550
    .word -842315, -17913381, 5169641, -7322777
    .word -26963954, -573438183, 165489113, -234414706
    .word -23142834, -27557807, -29401542, -26686062
    .word -740841981, -882172872, -941194006, -854266813
    .word 27641253, 23149771, -24516791, 15453656
    .word 884844122, 741064047, -784824712, 494698149
    .word -1012516, 1703074, -25279218, 23342012
    .word -32412381, 54518332, -809231313, 747218012
    .word -14581462, 13402143, -25289768, -8382007
    .word -466777716, 429025684, -809569037, -268322483
    .word -11990595, -32742390, -13542785, -15208078
    .word -383839601, -1048140305, -433527876, -486836774
    .word 8887885, -8877872, 11799706, -5364541
    .word 284516509, -284195975, 377728915, -171728198
    .word 1510965, 33247088, 22662339, -23335713
    .word 48368592, 1064296557, 725460509, -747016370
    .word -16116292, 25580849, 6279225, 13194494
    .word -515910268, 818887041, 201008809, 422378481
    .word 2707977, 33244287, -9909453, -7221929
    .word 86687008, 1064206892, -317218660, -231186388
    .word 24116799, 795560, -6463910, 32536198
    .word 772020279, 25467246, -206920894, 1041539744
    .word -8551748, 4668487, -30628123, 5730979
    .word -273756184, 149446311, -980458976, 183458510
    .word 13387869, -24553115, 24770230, 12174514
    .word 428568748, -785987506, 792937731, 389727165
    .word -11138017, 14353031, -32250059, 2877622
    .word -356547110, 459465246, -1032379941, 92117637
    .word 17849672, 22249052, 33455417, 16843728
    .word 571398748, 712230480, 1070965527, 539196748
    .word 2511906, 20375416, 8552184, 24993591
    .word 80410438, 652252164, 273770142, 800087901
    .word 32831011, 6042300, -2553827, -14127187
    .word 1050977216, 193424431, -81752401, -452235591
    .word -28556800, -19000423, 29204273, -32581632
    .word -914152359, -608236270, 934879085, -1042994164
    .word 12713268, -27481048, 30685060, -24349256
    .word 406973608, -879715684, 982281628, -779461628
    .word -23295524, -23964582, -12674771, 31546058
    .word -745729851, -767147550, -405741253, 1009843657
    .word 30734579, 25048937, -16223946, 18773678
    .word 983866816, 801859622, -519356458, 600977772
    .word -3308218, -28422486, -12843153, 7367833
    .word -105901757, -909852736, -411131451, 235857026
    .word 2026966, 12455537, -5012508, 9338007
    .word 64886673, 398723195, -160459015, 298925689
    .word -33408802, 8075376, -1489425, -16860993
    .word -1069473301, 258506696, -47679060, -539749430
    .word 13885351, 615478, 23522316, 2108312
    .word 444494004, 19702511, 752989854, 67490699
    .word -16354863, 31346671, 7204584, 23361107
    .word -523547337, 1003460935, 230631144, 747829276
    .word 2389034, -4676193, 8103880, 3999477
    .word 76477094, -149692993, 259419158, 128030148
    .word -19229325, 13869191, 31589329, 29932787
    .word -615563817, 443976695, 1011228836, 958200073
    .word 21206428, 32917610, 15596621, -1570370
    .word 678854290, 1053749399, 499274704, -50270249
    .word 24050724, 28406118, 26425851, -19348347
    .word 769905104, 909328769, 845937011, -619373916
    .word -24228671, -1485628, -22062415, -23611029
    .word -775601494, -47557511, -706255908, -755829710
    .word 19587732, 7115467, -14986046, -29091456
    .word 627037042, 227778356, -479729147, -931267619
    .word 18539412, 23235641, 13680508, 16626371
    .word 593478513, 743812893, 437936627, 532238776
    .word -21315505, 16034009, 12045788, 29581329
    .word -682346032, 513276248, 385606424, 946949297
    .word 27292830, 14238674, -10256093, -10500252
    .word 873690502, 455804482, -328315204, -336131154
    .word 790548, 24729233, -9781212, 30547752
    .word 25306803, 791625346, -313113445, 977886162
    .word -8903980, -20071698, 16399828, -17773822
    .word -285031737, -642529628, 524986744, -568970659
    .word -24619696, -8716334, -11501470, 3818559
    .word -788118878, -279024866, -368181867, 122238651
    .word -20638155, -30388413, -27026728, -5180682
    .word -660662892, -972785446, -865172119, -165842555
    .word 4274867, -21831591, -32739645, 18863730
    .word 136845856, -698866834, -1048052433, 603860491
    .word 3304848, -19040112, -7419533, -31111990
    .word 105793877, -609506783, -237512032, -995948392
    .word -30116519, -14932934, 15610243, 1909440
    .word -964081651, -478028940, 499710768, 61124464
    .word 27211014, 19266429, -31783889, 2909261
    .word 871071431, 616751580, -1017457037, 93130456
    .word -7365026, 16753149, -13233750, 11140687
    .word -235767169, 536297158, -423635134, 356632581
    .word 4180399, -18671936, -4208130, 24313339
    .word 133821773, -597720835, -134709490, 778311863
    .word -10177545, 15170822, 15839008, -17112757
    .word -325800747, 485644145, 507033930, -547808829
    .word 17669837, -9024962, 11402260, -25380093
    .word 565641920, -288904580, 365005984, -812460496
    .word 21621943, -22427769, -26848658, -9647960
    .word 692155641, -717951519, -859471791, -308847819
    .word -21582919, 19202117, -32755937, 8461795
    .word -690906415, 614692842, -1048573968, 270876634
    .word 1746347, -20866603, 19252082, -11061143
    .word 55903576, -667975906, 616292308, -354086241
    .word -1255603, -5263996, 28370812, 10561416
    .word -40194015, -168509580, 908198563, 338089119
    .word 8982180, -18726543, 19165343, 21513937
    .word 287535054, -599468899, 613515643, 688698183
    .word -29163487, -29293998, -18685665, 12988173
    .word -933573455, -937751337, -598160324, 415773791
    .word -31439606, 25137197, 2146378, 14908845
    .word -1006435945, 804684976, 68709257, 477257810
    .word 2019323, -15175234, 7943902, 2639836
    .word 64642008, -485785381, 254297987, 84505698
    .word 1099066, 3018729, 7299048, 14684058
    .word 35182996, 96634715, 233655100, 470061991
    .word 28586250, -26022992, -4826105, 7176726
    .word 915095104, -833040800, -154491934, 229739362
    .word 26364622, -5042319, -26835959, -24429257
    .word 843976965, -161413317, -859065274, -782022598
    .word 16559156, 4175836, -887325, -10477325
    .word 530087108, 133675704, -28404802, -335397221
    .word 31599858, -2204709, -31050824, -28074307
    .word 1011565887, -70576533, -993990363, -898706927
    .word 24914905, -15446608, -22644368, 23670429
    .word 797569027, -494472530, -724885226, 757731206
    .word -12301667, -5282206, -30236060, 16945374
    .word -393797551, -169092513, -967908364, 542450611
    .word -6856227, 26516499, 10929270, -17417019
    .word -219479637, 848838809, 349864759, -557548780
    .word -9013137, 2745556, 574720, -12275632
    .word -288526041, 87889977, 18397777, -392964126
    .word -18783226, -10604617, -26853751, 32181546
    .word -601283420, -339472057, -859634827, 1030186722
    .word 18254972, -25964741, 6085103, -2148593
    .word 584373099, -831176085, 194794629, -68780163
    .word 20426854, 13418626, -30605568, 20552175
    .word 653898783, 429553333, -979736952, 657910524
    .word 1170875, 26641988, -11067447, -25425650
    .word 37481726, 852855928, -354288043, -813918854
    .word -21374471, -4269442, 13674069, 15730050
    .word -684233636, -136672193, 437730503, 503545997
    .word 13735621, 8015716, -15175823, 23556568
    .word 439700889, 256596877, -485804236, 754086319
    .word 27556010, 31818515, 3134755, 1352591
    .word 882115347, 1018565475, 100348907, 43298768
    .word -24316305, 14210912, 17676441, -9918480
    .word -778406809, 454915772, 565853325, -317507630
    .word -21415511, -12940456, -18995562, -20316327
    .word -685547397, -414246287, -608080661, -650360623
    .word -2738736, 30374204, 12838405, -3829558
    .word -87671657, 972330592, 410979459, -122590748
    .word -12397588, -22270624, -11683247, -5169878
    .word -396868148, -712921037, -374000862, -165496700
    .word -19475394, 20606068, 20725383, 16804207
    .word -623440910, 659635732, 663455211, 537931612
    .word 33066329, 28245139, 402073, -30284882
    .word 1058510150, 904175554, 12871049, -969471241
    .word 8810429, 21463724, 31383619, -2060877
    .word 282037009, 687090778, 1004643705, -65972223
    .word -25856407, -21715448, -10439161, 26496039
    .word -827708127, -695148897, -334175526, 848183850
    .word -7207850, 9627429, 8076373, 10870181
    .word -230735694, 308190586, 258538612, 347973218
    .word -25156532, 12435915, 1705591, -32499259
    .word -805303923, 398095061, 54598906, -1040357263
    .word 9427895, -21252543, 2448915, -22901770
    .word 301803159, -680330510, 78393988, -733125108
    .word -14359157, 29178182, -20335857, 27569733
    .word -459661350, 934043867, -650985812, 882554644
    .word 10508184, 16638972, -29783766, 17592909
    .word 336385071, 532642155, -953429654, 563179322
    .word 16233346, -4368142, 9882228, 26712914
    .word 519657368, -139831750, 316347141, 855126392
    .word -24343562, 12271167, 6808360, 24350910
    .word -779279353, 392821194, 217947331, 779514575
    .word 19221035, 15914028, 12024767, -3736960
    .word 615298440, 509435449, 384933505, -119626527
    .word 19932511, -14773429, -1955042, -684759
    .word 638074012, -472922910, -62584262, -21920315
    .word -11477517, -29144958, -981197, -3343144
    .word -367415090, -932980310, -31409806, -107019798
    .word -18794414, 5861881, -25053467, -20016842
    .word -601641567, 187648908, -802004635, -640773593
    .word -21824011, -2683737, 20921370, -33248398
    .word -698624185, -85911044, 669729092, -1064338493
    .word 17314014, 1349791, 15437146, -9756800
    .word 554251413, 43209135, 494169635, -312331975
    .word 18843218, -31521690, 21493518, 28977806
    .word 603203867, -1009063595, 688044535, 927629486
    .word 13185259, -6461270, 11366235, -9053982
    .word 422082853, -206836383, 363852761, -289833560
    .word 26757230, 12225687, 18365907, -21815960
    .word 856545023, 391365300, 587924320, -698366459
    .word -20286339, 10021089, -29745277, -24244850
    .word -649400656, 320792321, -952197555, -776119412
    .word -2386365, 4178363, 26411749, -18933511
    .word -76391654, 133756597, 845485581, -606094301
    .word 18142837, 25593491, -4004693, 23991883
    .word 580783465, 819291733, -128197121, 768021502
    .word 19719331, -26272385, -20715975, -3443867
    .word 631249753, -841024300, -663154044, -110244115
    .word -13512020, 18963166, -6609825, 14044355
    .word -432543036, 607043609, -211591884, 449583996
    .word -12696490, -29247478, -29327478, -27523936
    .word -406436515, -936262151, -938823089, -881088603
    .word -13449240, 720306, 25578215, 6798134
    .word -430533340, 23058236, 818802722, 217619980
    .word -4775340, -10842510, 13882262, 9147300
    .word -152866859, -347087422, 444395120, 292820830
    .word 14226212, 28568132, -1467545, -28557338
    .word 455405552, 914515116, -46978643, -914169581
    .word 4768103, -11031249, -8259764, 30581549
    .word 152635190, -353129283, -264409274, 978968062
    .word -7760798, 30711595, 14312969, -9911386
    .word -248436512, 983131059, 458182793, -317280539
    .word -2187034, -3231965, -26313428, 26871464
    .word -70010726, -103460767, -842338157, 860201851
    .word -10359687, 30130266, -19534625, -17246676
    .word -331631426, 964521716, -625336996, -552095807
    .word 7911456, -29794676, 24814085, 13488262
    .word 253259335, -953778902, 794341605, 431782501
    .word -3555178, -22057358, 907136, 23663905
    .word -113807372, -706094025, 29038986, 757522362
    .word -10948180, -3103738, -21903765, 25329755
    .word -350470101, -99356000, -701177248, 810849090
    .word 6805483, -19840822, -27250667, -413910
    .word 217855234, -635138889, -872340792, -13249972
    .word -5540613, 23600087, 32958833, -3450511
    .word -177364566, 755479438, 1055069018, -110456801
    .word 12500111, 3015503, 9360825, -18710742
    .word 400150085, 96531445, 299656133, -598963082
    .word 18010768, 17030941, -15978848, -26366310
    .word 576555708, 545189758, -511510449, -844031001
    .word 18371037, 20113466, -20458028, -3501586
    .word 588088540, 643866693, -654896717, -112091800
    .word -30894857, 29142614, 28847187, 26865241
    .word -988997591, 932905274, 923448147, 860002642
    .word -19917621, -21944188, 13608175, -25153712
    .word -637597358, -702471258, 435621123, -805213650
    .word -13055322, 28404002, -7947394, 2458156
    .word -417923346, 909261032, -254409772, 78689808
    .word -10453704, -9951238, -5893188, 18257560
    .word -334641072, -318556270, -188651099, 584455945
    .word -23044350, 6317596, 5780534, -19327050
    .word -737689339, 202237130, 185044851, -618692163
    .word -11671680, 2305848, -31737633, 20865916
    .word -373630582, 73814166, -1015976302, 667953914
    .word 32561624, -3973055, 11340978, 24640929
    .word 1042353674, -127184334, 363044241, 788798583
    .word -18734189, -31578458, -26405500, 23108596
    .word -599713661, -1010880837, -845285540, 739745964
    .word 13814158, -24373150, 33177537, -5939166
    .word 442214993, -780226516, 1062070110, -190122934
    .word -840530, -24102203, -22517796, 17858283
    .word -26906813, -771553036, -720833438, 571674401
    .word -26033441, 9889424, 27881475, -31392112
    .word -833375291, 316577497, 892534042, -1004915580
    .word 15701737, 25449493, 7757988, 18861337
    .word 502639649, 814682109, 248346560, 603783887
    .word -26029418, -10742301, 23752620, -28697336
    .word -833246508, -343879559, 760362282, -918651158
    .word -11564025, 21477419, 30824569, -30752390
    .word -370184360, 687529178, 986747551, -984436977
    .word -4859982, -8332513, 29352092, -28466071
    .word -155576395, -266738094, 939611026, -911247967
    .word 2777041, 29800555, -19194016, 5683425
    .word 88897866, 953967099, -614433515, 181936224
    .word -13936530, 9634527, 28076072, -33324258
    .word -446132332, 308417805, 898763428, -1066766902
    .word 640831, 15588243, -27782516, -4463597
    .word 20514104, 499006510, -889366194, -142887429
    .word -542764, 29349423, -9271784, -11641412
    .word -17374811, 939525587, -296805777, -372661651
    .word -25646697, 4452648, -11392138, -233146
    .word -820994949, 142536932, -364681961, -7463405
    .word -14727908, 26105525, -4938748, 2040061
    .word -471465705, 835682824, -158097831, 65305867
    .word -7681113, -11160700, 21343068, -22220248
    .word -245885658, -357273232, 683228372, -711308414
    .word -5176182, 11229443, -11914295, 6678450
    .word -165698502, 359473814, -381397106, 213788689
    .word -7621160, 28856907, 25103172, -12977144
    .word -243966460, 923759301, 803595778, -415420733
    .word -25122196, -9966140, -25981045, 26819455
    .word -804204769, -319033309, -831698005, 858536953
    .word 32739377, -21554824, 28472307, 13988384
    .word 1048043854, -690007046, 911447592, 447792268
    .word 23190049, -8918740, -1628652, 30967655
    .word 742353415, -285504231, -52135956, 991327980
    .word 26378039, 30922449, 24050361, 18926906
    .word 844406466, 989880858, 769893484, 605882864
    .word -12605961, 2107341, -5449956, -15422951
    .word -403538526, 67459615, -174462479, -493715229
    .word -391255, -18759468, 31729991, 14461889
    .word -12524747, -600522885, 1015731669, 462949978
    .word 13268873, 23784843, 1094540, -29606306
    .word 424759481, 761393795, 35038111, -947748854
    .word -5872473, -33274943, -26578638, 27751714
    .word -187987976, -1065188244, -850827986, 888380169
    .word -10449859, 27621522, 15193962, 2138865
    .word -334517987, 884212499, 486384896, 68468753
    .word 31939755, -19120041, 8250408, 31876887
    .word 1022446576, -612065448, 264109772, 1020434063
    .word 15822837, -767603, -11635366, -2515841
    .word 506516268, -24572294, -372468108, -80536404
    .word 15905034, 32745260, 25100436, -4033503
    .word 509147536, 1048232178, 803508194, -129119379
    .word -27517159, 18774361, -3006506, -10598431
    .word -880871660, 600999636, -96243436, -339274033
    .word 15706675, -11744406, -7059598, -1148693
    .word 502797723, -375958667, -225989893, -36771642
    .word -23307112, 33432350, 12142922, 19669953
    .word -746100803, 1070227113, 388715850, 629669078
    .word 30454421, -10834476, 5160292, 13452932
    .word 974898476, -346830240, 165189836, 430651527
    .word -488700, 29973427, 25403263, 24237645
    .word -15644129, 959501029, 813202207, 775888767
    .word -16340964, 109148, -17937008, -10391901
    .word -523102406, 3494015, -574194524, -332662652
    .word -17594737, 5487069, 10786913, -14917100
    .word -563237839, 175650531, 345307666, -477522067
    .word -29555112, -27717538, 5948064, -11195509
    .word -946110046, -887286137, 190407775, -358387528
    .word -8297238, 423369, -33206853, 4379584
    .word -265608881, 13552771, -1063008566, 140198028
    .word 6072792, -11311487, 17710341, -23931878
    .word 194400533, -362100184, 566938523, -766100639
    .word -19808982, -7910047, -29649464, 16102176
    .word -634119636, -253214230, -949130416, 515458391
    .word 28349931, 2883099, 2692348, 32503169
    .word 907530126, 92292965, 86186697, 1040482429
    .word 32634597, -1514297, -26376332, -14067431
    .word 1044689665, -48475255, -844351822, -450322698
    .word -31877631, -20237611, 11989498, 24229
    .word -1020457880, -647840789, 383804484, 775612
    .word 1965201, 11609046, 33107862, -12460436
    .word 62909469, 371625560, 1059839693, -398880020
    .word -10414102, -1656843, 23303197, 33429935
    .word -333373344, -53038398, 745975477, 1070149805
    .word -27547329, 27463520, 10582355, -29438775
    .word -881837453, 879154583, 338759412, -942385898
    .word -12588977, 1044050, -18589884, -29490475
    .word -402994839, 33421839, -595094209, -944040904
    .word 26142513, 21953321, 25013399, 26535101
    .word 836866873, 702763621, 800721989, 849434291
    .word 2538525, -12209461, 11530002, 13857835
    .word 81262558, -390845878, 369095225, 443613169
    .word -32877155, 9058850, 30821372, -24827733
    .word -1052454365, 289989393, 986645210, -794778501
    .word 21374202, -20866008, -29892188, -12595948
    .word 684225024, -667956859, -956900429, -403217993
    .word -25369050, 28443158, -30896888, -7066387
    .word -812106990, 910514483, -989062607, -226207220
    .word -7284910, -14362134, -28787645, 27368407
    .word -233202518, -459756649, -921542105, 876109852
    .word -11157397, 5029175, -20593147, 985209
    .word -357167497, 160992555, -659222109, 31538237
    .word 2270223, -12951822, -9971324, 5803860
    .word 72673749, -414610133, -319199258, 185791556
    .word 22602520, 24232261, 21702242, -5519858
    .word 723545600, 775716416, 694726150, -176700163
    .word 7391797, -18079515, 24228003, 30079791
    .word 236624155, -578756418, 775580110, 962905924
    .word 14646933, 6360165, -13829017, 20372121
    .word 468873556, 203599837, -442690656, 652146686
    .word 18008618, -28471046, -18575672, 4180735
    .word 576486883, -911407226, -594639259, 133832529
    .word 21811943, -9940109, -25378826, 23374269
    .word 698237868, -318200012, -812419937, 748250614
    .word -19027295, -1035341, -30744573, 1978431
    .word -609096489, -33143049, -984186741, 63332984
    .word 16714160, -20859382, 22643080, -7138402
    .word 535049053, -667744749, 724843995, -228512544
    .word 11380377, -33166635, 32825629, 4657591
    .word 364305471, -1061721118, 1050804929, 149097511
    .word 14765560, 20561960, 18373049, 26779227
    .word 472671010, 658223759, 588152947, 857249185
    .word -4563489, -15474583, -3726737, -18694494
    .word -146085144, -495368058, -119299271, -598442955
    .word -18548812, -550488, 24096436, 25309378
    .word -593779424, -17622069, 771368424, 810196787
    .word -13571172, -17304731, -25853079, -17334167
    .word -434436593, -553954248, -827601592, -554896545
    .word 31918827, -18970239, 10370788, -7841886
    .word 1021776635, -607270028, 331986788, -251032279
    .word -9183351, 12170579, -19320736, -28490292
    .word -293974884, 389601198, -618490041, -912023323
    .word 4978525, -10987484, 21980249, 14575031
    .word 159371161, -351728290, 703625633, 466571849
    .word -18683921, -20566455, -21439062, 23099699
    .word -598104495, -658367652, -686301305, 739461156
    .word -7398236, 17183194, 17749433, 26486177
    .word -236830278, 550063639, 568189925, 847868150
    .word -25769463, 17275693, 6613224, 11575655
    .word -824924900, 553024691, 211700692, 370556656
    .word -4617770, -26760400, -26627657, -32174486
    .word -147822772, -856646501, -852397168, -1029960720
    .word 5645710, -30526123, -33464896, -15256480
    .word 180728902, -977193780, -1071268966, -488386205
    .word -14834374, -7666146, 19942041, 28855652
    .word -474873865, -245406539, 638379084, 923719126
    .word 7625715, 13211265, 7118401, -12660636
    .word 244112273, 422915350, 227872278, -405288767
    .word 3963104, 33177439, 6101319, 31739067
    .word 126865786, 1062066973, 195313731, 1016022207
    .word -17068402, -32269860, -15309326, -32886416
    .word -546388949, -1033013806, -490077897, -1052750825
    .word 12385095, 16301691, 3883913, 11568774
    .word 396468225, 521845210, 124330745, 370336384
    .word -32762101, -3419829, 13650922, 5798473
    .word -1048771288, -109474617, 436989528, 185619109
    .word 3410410, -23782137, 5714162, 21093626
    .word 109173099, -761307172, 182920169, 675243303
    .word -10608704, 18699733, 24684507, -21039259
    .word -339602889, 598610665, 790193590, -673502922
    .word 15097072, -1898888, 8206977, 472744
    .word 483283280, -60786676, 262719471, 15133350
    .word -27724124, 4897206, 33037563, -29122877
    .word -887496966, 156768000, 1057589301, -932273459
    .word -13054196, 6431992, -4650847, 10038071
    .word -417887301, 205899143, -148881624, 321335944
    .word 4463128, 10057675, 2727205, -5308153
    .word 142872415, 321963502, 87302530, -169923121
    .word 27641253, -24516791, -11990595, -13542785
    .word 884844122, -784824712, -383839601, -433527876
    .word -7825952, -4911836, -22770662, 32323526
    .word -250522204, -157236331, -728928115, 1034731747
    .word -21991755, 16227747, -20974201, -4018836
    .word -703993960, 519478135, -671420303, -128649863
    .word -16116292, 6279225, -8551748, -30628123
    .word -515910268, 201008809, -273756184, -980458976
    .word 10078753, -29542582, 9096547, 10991698
    .word 322638245, -945708939, 291196139, 351863187
    .word -31162949, -1018837, -15844351, 29846524
    .word -997579678, -32614727, -507204968, 955438646
    .word 17849672, 33455417, -28556800, 29204273
    .word 571398748, 1070965527, -914152359, 934879085
    .word -4246997, 26341740, 6314161, -3518923
    .word -135953690, 843244473, 202127170, -112646787
    .word -8002565, 25220909, 1547170, 6427325
    .word -256175891, 807364742, 49527577, 205749745
    .word 30734579, -16223946, -33408802, -1489425
    .word 983866816, -519356458, -1069473301, -47679060
    .word 29861936, -30038368, 5759997, -15169333
    .word 955932011, -961579903, 184387426, -485596480
    .word -13791525, 5728345, 18368581, 13822661
    .word -441490472, 183374191, 588009919, 442487189
    .word 2389034, 8103880, 24050724, 26425851
    .word 76477094, 259419158, 769905104, 845937011
    .word -27798726, 614517, 10737583, -28680932
    .word -889885104, 19671748, 343728528, -918126038
    .word 30975916, 3915477, 32652872, 31993200
    .word 991592429, 125341163, 1045274679, 1024157442
    .word 18539412, 13680508, 790548, -9781212
    .word 593478513, 437936627, 25306803, -313113445
    .word 5352225, 12290643, -31258290, -30397382
    .word 171333942, 393444654, -1000631707, -973072559
    .word -25599422, -7281020, -19967514, -2742971
    .word -819481595, -233077992, -639194518, -87807227
    .word -20638155, -27026728, -30116519, 15610243
    .word -660662892, -865172119, -964081651, 499710768
    .word -478851, 26410894, 28244698, 21042111
    .word -15328845, 845458211, 904161436, 673594220
    .word 9229116, 15870336, 29800969, -13927170
    .word 295439901, 508036793, 953980352, -445832702
    .word 4180399, -4208130, 21621943, -26848658
    .word 133821773, -134709490, 692155641, -859471791
    .word -25201186, -822867, -7130603, 18171650
    .word -806733375, -26341390, -228262885, 581705818
    .word -29208501, -32549105, -97762, 12739561
    .word -935014431, -1041952919, -3129530, 407815292
    .word -1255603, 28370812, -31439606, 2146378
    .word -40194015, 908198563, -1006435945, 68709257
    .word 25291084, -9552458, 22717350, 10524281
    .word 809611164, -305790635, 727221506, 336900364
    .word 3571007, 24771288, -14678899, -32270882
    .word 114314085, 792971599, -469896842, -1033046522
    .word 28586250, -4826105, 31599858, -31050824
    .word 915095104, -154491934, 1011565887, -993990363
    .word -6728803, 26219854, 14841304, -27917320
    .word -215400575, 839342692, 475095706, -893681503
    .word 14085579, -20565342, 28693092, -15286501
    .word 450903647, -658332023, 918515301, -489347229
    .word -6856227, 10929270, 18254972, 6085103
    .word -219479637, 349864759, 584373099, 194794629
    .word 33197663, -26662410, 32562125, 29623202
    .word 1062714378, -853509672, 1042369712, 948289724
    .word -14343271, -438769, -994374, -23847239
    .word -459152812, -14045751, -31831625, -763391199
    .word -21374471, 13674069, -24316305, 17676441
    .word -684233636, 437730503, -778406809, 565853325
    .word 12867314, 15561818, -15572816, -31007430
    .word 411904886, 498160600, -498512665, -992601247
    .word 14661462, -15205685, -16460380, -5959913
    .word 469338654, -486760170, -526925118, -190787081
    .word -12397588, -11683247, 8810429, 31383619
    .word -396868148, -374000862, 282037009, 1004643705
    .word -13344807, -2662127, 32422278, -13399842
    .word -427190259, -85219271, 1037892968, -428952025
    .word 28524712, -6157295, 18051646, 24380644
    .word 913125167, -197105619, 577864284, 780466412
    .word -25156532, 1705591, 10508184, -29783766
    .word -805303923, 54598906, 336385071, -953429654
    .word 8867650, 6956436, -24329627, 13575421
    .word 283868752, 222687499, -778833270, 434572611
    .word -1035336, 13103837, -30193737, -14034018
    .word -33142889, 419476395, -966553532, -449253091
    .word 19221035, 12024767, -18794414, -25053467
    .word 615298440, 384933505, -601641567, -802004635
    .word -950355, 2398283, 20625773, 7359120
    .word -30422501, 76773170, 660266523, 235578108
    .word -11826477, 29974489, -5629712, -32018322
    .word -378585901, 959535026, -180216779, -1024961641
    .word 18843218, 21493518, -20286339, -29745277
    .word 603203867, 688044535, -649400656, -952197555
    .word -22211478, 20012299, 17020158, 27455839
    .word -711027672, 640628163, 544844576, 878908701
    .word 24894532, 30367044, -19267721, 12384758
    .word 796916852, 972101388, -616792939, 396457437
    .word 19719331, -20715975, -13449240, 25578215
    .word 631249753, -663154044, -430533340, 818802722
    .word 30439152, 23066991, 13541398, 19276144
    .word 974409689, 738414116, 433483476, 617062574
    .word -3217271, 7008140, 22228507, -5921093
    .word -102990387, 224342633, 711572799, -189544386
    .word 4768103, -8259764, -10359687, -19534625
    .word 152635190, -264409274, -331631426, -625336996
    .word -29350752, 32226124, 12814639, 13688617
    .word -939568130, 1031613741, 410218668, 438196210
    .word -32759859, -22861087, 19142344, -23315535
    .word -1048699518, -731822775, 612779405, -746370438
    .word -10948180, -21903765, 12500111, 9360825
    .word -350470101, -701177248, 400150085, 299656133
    .word 17703067, 8623758, -17377579, -19262196
    .word 566705669, 276061349, -556286238, -616616074
    .word -16685945, -16865931, -152826, 14826201
    .word -534145842, -539907504, -4892224, 474612233
    .word -30894857, 28847187, -10453704, -5893188
    .word -988997591, 923448147, -334641072, -188651099
    .word 25635131, 1697908, -17461850, -4061230
    .word 820624702, 54352960, -558983898, -130006968
    .word -11672826, 6199093, 29846765, -8177386
    .word -373667267, 198443645, 955446361, -261772212
    .word 32561624, 11340978, -840530, -22517796
    .word 1042353674, 363044241, -26906813, -720833438
    .word -14049956, -29214315, -21929404, -23434404
    .word -449763294, -935200547, -701997997, -750175639
    .word -1896227, -18218816, -28376924, 32563987
    .word -60701493, -583215683, -908394218, 1042429317
    .word -26029418, 23752620, 2777041, -19194016
    .word -833246508, 760362282, 88897866, -614433515
    .word 18880266, -17477615, -16007401, -6644350
    .word 604389837, -559488562, -512424480, -212697089
    .word 2106854, -23504800, -18850809, -4447160
    .word 67444026, -752429137, -603446868, -142361252
    .word -542764, -9271784, -7681113, 21343068
    .word -17374811, -296805777, -245885658, 683228372
    .word 7824927, -32758041, -23066429, -8660269
    .word 250489392, -1048641320, -738396126, -277230129
    .word 906166, -14602585, 21765781, 22432297
    .word 29007935, -467453900, 696760143, 718096468
    .word -25122196, -25981045, 26378039, 24050361
    .word -804204769, -831698005, 844406466, 769893484
    .word 2387249, 8588039, 12708295, 17065496
    .word 76419953, 274917922, 406814414, 546295923
    .word 27739425, 12061303, 17080754, -5366077
    .word 887986777, 386103085, 546784358, -171777368
    .word 13268873, 1094540, 31939755, 8250408
    .word 424759481, 35038111, 1022446576, 264109772
    .word -11834506, -32955725, -4649546, 28857749
    .word -378842923, -1054969526, -148839977, 923786255
    .word 11118761, 21327167, -22933443, 20968102
    .word 355930692, 682719353, -734139015, 671225064
    .word -27517159, -3006506, 30454421, 5160292
    .word -880871660, -96243436, 974898476, 165189836
    .word 14749855, -27551224, -32506691, 868010
    .word 472168266, -881962139, -1040595174, 27786495
    .word -24959925, -23571345, 19956650, -23335983
    .word -799010194, -754559357, 638846743, -747025014
    .word -17594737, 10786913, 6072792, 17710341
    .word -563237839, 345307666, 194400533, 566938523
    .word -23945906, 31119447, 22832584, 26585909
    .word -766549699, 996187104, 730910344, 851060743
    .word 14848483, -28949584, 5659666, -27010238
    .word 475325518, -926726051, 181175658, -864644245
    .word 32634597, -26376332, -10414102, 23303197
    .word 1044689665, -844351822, -333373344, 745975477
    .word -4069157, -18320613, 9836621, -5883924
    .word -130260725, -586474381, 314887182, -188354543
    .word -25493242, -24735194, 4919496, -29828399
    .word -816082590, -791816168, 157481541, -954858433
    .word 26142513, 25013399, 21374202, -29892188
    .word 836866873, 800721989, 684225024, -956900429
    .word 6805383, 33469372, -30857542, 32972118
    .word 217852033, 1071412251, -987803074, 1055494294
    .word 6545758, 26115210, 11974561, -4339231
    .word 209540989, 835992857, 383326325, -138906259
    .word -11157397, -20593147, 7391797, 24228003
    .word -357167497, -659222109, 236624155, 775580110
    .word -19489663, 6087931, 4985796, -4992501
    .word -623897685, 194885158, 159603918, -159818557
    .word 4730272, -11702867, -30186047, -5972787
    .word 151424155, -374628932, -966307362, -191199200
    .word 21811943, -25378826, 11380377, 32825629
    .word 698237868, -812419937, 364305471, 1050804929
    .word -1556383, 812486, 31919162, 32282991
    .word -49822501, 26009076, 1021787358, 1033434151
    .word 30347823, -2262901, 28141397, -25665981
    .word 971486090, -72439359, 900854593, -821612263
    .word -18548812, 24096436, -9183351, -19320736
    .word -593779424, 771368424, -293974884, -618490041
    .word -19807489, -522671, -4432711, 30786802
    .word -634071843, -16731599, -141898715, 985538564
    .word -14670841, -26981820, 2883404, -6714714
    .word -469638892, -863734536, 92302729, -214949562
    .word -7398236, 17749433, 5645710, -33464896
    .word -236830278, 568189925, 180728902, -1071268966
    .word 20847783, 8039459, 17327398, 24487309
    .word 667373446, 257356931, 554679858, 783880942
    .word -980124, 10631480, -25478874, 15781805
    .word -31375458, 340331988, -815622646, 505202763
    .word 3963104, 6101319, -32762101, 13650922
    .word 126865786, 195313731, -1048771288, 436989528
    .word 643735, 24337650, 10389019, -14107672
    .word 20607066, 779090100, 332570394, -451610882
    .word 18029463, 13749783, -3006214, -14985618
    .word 577154168, 440154239, -96234089, -479715446
    .word 15097072, 8206977, 4463128, 2727205
    .word 483283280, 262719471, 142872415, 87302530
    .word -9337510, -20748922, -16844146, 19674201
    .word -298909780, -664208735, -539210129, 629805064
    .word 22372670, -19473613, -9451725, 28977842
    .word 716187705, -623383897, -302565998, 927630639
    .word -21991755, -20974201, -31162949, -15844351
    .word -703993960, -671420303, -997579678, -507204968
    .word -215751, -28324325, 32822170, 14125695
    .word -6906561, -906710434, 1050694200, 452187829
    .word 12255438, 27403966, -17944896, -29722183
    .word 392317681, 877248157, -574447032, -951458276
    .word -8002565, 1547170, -13791525, 18368581
    .word -256175891, 49527577, -441490472, 588009919
    .word 16305435, -33070018, 8112179, 9113718
    .word 521965062, -1058628241, 259684824, 291745812
    .word 21633361, 1300808, -3310486, -12499922
    .word 692521151, 41641105, -105974359, -400144035
    .word 30975916, 32652872, -25599422, -19967514
    .word 991592429, 1045274679, -819481595, -639194518
    .word -14268587, 22490760, 29032675, -14159143
    .word -456762048, 719967969, 929385937, -453258557
    .word 16889176, -1956082, -3192619, 18909931
    .word 540651616, -62617554, -102201234, 605339465
    .word 9229116, 29800969, -29208501, -97762
    .word 295439901, 953980352, -935014431, -3129530
    .word 3782318, -2417166, 30875, 18800317
    .word 121078514, -77377647, 988362, 601830532
    .word 14448188, 32056715, -19341785, 13222632
    .word 462511386, 1026190667, -619163855, 423279227
    .word 3571007, -14678899, 14085579, 28693092
    .word 114314085, -469896842, 450903647, 918515301
    .word -19886439, -22306157, 18824419, -2018518
    .word -636599168, -714058509, 602602078, -64616238
    .word -32024945, -8157849, -1593716, 14254238
    .word -1025173655, -261146799, -51017594, 456302712
    .word -14343271, -994374, 14661462, -16460380
    .word -459152812, -31831625, 469338654, -526925118
    .word -23594147, -30308748, -12999211, -16752553
    .word -755289288, -970235232, -416127136, -536278079
    .word -29061860, 13617966, 1033822, -6438423
    .word -930320200, 435934550, 33094423, -206105011
    .word 28524712, 18051646, -1035336, -30193737
    .word 913125167, 577864284, -33142889, -966553532
    .word 15306635, 851533, -8653221, 336580
    .word 489991753, 27259038, -277004510, 10774506
    .word 10986032, 5986987, -7523872, 23698494
    .word 351681808, 191653767, -240852103, 758629615
    .word -11826477, -5629712, 24894532, -19267721
    .word -378585901, -180216779, 796916852, -616792939
    .word 20285570, -17535641, 25527847, 27468589
    .word 649376039, -561346075, 817190356, 879316850
    .word -17270230, -3047963, 31722162, -1849253
    .word -552849811, -97570546, 1015481049, -59197774
    .word -3217271, 22228507, -32759859, 19142344
    .word -102990387, 711572799, -1048699518, 612779405
    .word -16388013, 18928722, -22286490, -31071820
    .word -524608526, 605940997, -713428935, -994662481
    .word 12563747, -32289982, -10472723, 21938386
    .word 402187183, -1033657945, -335249903, 702285526
    .word -16685945, -152826, -11672826, 29846765
    .word -534145842, -4892224, -373667267, 955446361
    .word -22308017, 14606499, -5676643, -7160468
    .word -714118051, 467579194, -181719121, -229218915
    .word -8133348, -8789095, -23578186, 24640742
    .word -260362480, -281354071, -754778349, 788792597
    .word -1896227, -28376924, 2106854, -18850809
    .word -60701493, -908394218, 67444026, -603446868
    .word 6711064, 22277817, -10236026, 32841653
    .word 214832719, 713151297, -327672824, 1051317884
    .word 14604812, -4452896, -18593383, 10904388
    .word 467525190, -142544871, -595206218, 349068243
    .word 906166, 21765781, 27739425, 17080754
    .word 29007935, 696760143, 887986777, 546784358
    .word -842315, -10837971, -17913381, 30924302
    .word -26963954, -346942121, -573438183, 989940176
    .word -2429596, 696835, -8892199, 23934196
    .word -77775553, 22306889, -284654607, 766174842
    .word 11118761, -22933443, -24959925, 19956650
    .word 355930692, -734139015, -799010194, 638846743
    .word 5169641, -5019855, -7322777, 19508760
    .word 165489113, -160694206, -234414706, 624509013
    .word 16623452, 28795284, -15094810, 536395
    .word 532145334, 921786643, -483210870, 17170928
    .word 14848483, 5659666, -25493242, 4919496
    .word 475325518, 181175658, -816082590, 157481541
    .word -1012516, -20986310, 1703074, -10074936
    .word -32412381, -671807933, 54518332, -322516056
    .word -512211, -8123365, -24381488, -23961368
    .word -16396756, -260042907, -780493430, -767044665
    .word 6545758, 11974561, 4730272, -30186047
    .word 209540989, 383326325, 151424155, -966307362
    .word -25279218, -31344652, 23342012, -15603255
    .word -809231313, -1003396304, 747218012, -499487070
    .word -25583807, -30299153, 23186089, -33046893
    .word -818981732, -969928080, 742226648, -1057887970
    .word 30347823, 28141397, -14670841, 2883404
    .word 971486090, 900854593, -469638892, 92302729
    .word 8887885, 907100, -8877872, -22923490
    .word 284516509, 29037834, -284195975, -733820402
    .word 31699259, 7527236, -1643226, -28049901
    .word 1014747885, 240959791, -52602495, -897925649
    .word -980124, -25478874, 18029463, -3006214
    .word -31375458, -815622646, 577154168, -96234089
    .word 11799706, -28648123, -5364541, -9202156
    .word 377728915, -917075766, -171728198, -294576865
    .word 17471766, -21781809, -20548144, -22474077
    .word 559301326, -697273227, -657781485, -719433918
    .word 22372670, -9451725, 12255438, -17944896
    .word 716187705, -302565998, 392317681, -574447032
    .word 2707977, -11401973, 33244287, -10378934
    .word 86687008, -364996796, 1064206892, -332247556
    .word -25824803, 13969022, 25293144, -25799755
    .word -826696429, 447172457, 809677109, -825894599
    .word 21633361, -3310486, 16889176, -3192619
    .word 692521151, -105974359, 540651616, -102201234
    .word -9909453, -20059191, -7221929, 12324645
    .word -317218660, -642129257, -231186388, 394533116
    .word -18675374, 7471605, 7813666, 1576326
    .word -597830891, 239178946, 250128908, 50460911
    .word 14448188, -19341785, -32024945, -1593716
    .word 462511386, -619163855, -1025173655, -51017594
    .word 13387869, -14378716, -24553115, -14982016
    .word 428568748, -460287467, -785987506, -479600140
    .word -2474635, -8385656, 6941524, -19914722
    .word -79217329, -268439293, 222210140, -637504556
    .word -29061860, 1033822, 10986032, -7523872
    .word -930320200, 33094423, 351681808, -240852103
    .word 24770230, 1676623, 12174514, -1019967
    .word 792937731, 53671590, 389727165, -32650901
    .word 21035644, 15676511, -2180686, 32803481
    .word 673387200, 501832121, -69807515, 1050095933
    .word -17270230, 31722162, 12563747, -10472723
    .word -552849811, 1015481049, 402187183, -335249903
    .word 2511906, -27558123, 20375416, -7831466
    .word 80410438, -882182988, 652252164, -250698717
    .word -24648648, -16663838, -7850088, -19971513
    .word -789045681, -533438159, -251294839, -639322533
    .word -8133348, -23578186, 14604812, -18593383
    .word -260362480, -754778349, 467525190, -595206218
    .word 8552184, -13057144, 24993591, 32831408
    .word 273770142, -417981671, 800087901, 1050989924
    .word -11811499, -15406925, 7597958, 28892418
    .word -378106429, -493202209, 243223724, 924896069
    .word -2429596, -8892199, 16623452, -15094810
    .word -77775553, -284654607, 532145334, -483210870
    .word 12713268, 931978, -27481048, 7610836
    .word 406973608, 29834221, -879715684, 243635971
    .word 8251009, 21698391, -14974103, -17156393
    .word 264129011, 694602873, -479346831, -549205693
    .word -512211, -24381488, -25583807, 23186089
    .word -16396756, -780493430, -818981732, 742226648
    .word 30685060, -8619574, -24349256, -2805120
    .word 982281628, -275927412, -779461628, -89796723
    .word -25499796, -12186908, -32856585, -12821545
    .word -816292395, -390123918, -1051795883, -410439741
    .word 31699259, -1643226, 17471766, -20548144
    .word 1014747885, -52602495, 559301326, -657781485
    .word -3308218, 25103359, -28422486, 3540742
    .word -105901757, 803601764, -909852736, 113345251
    .word 16094850, 13076860, 19716361, 5944717
    .word 515223873, 418612814, 631154678, 190300631
    .word -25824803, 25293144, -18675374, 7813666
    .word -826696429, 809677109, -597830891, 250128908
    .word -12843153, 5325243, 7367833, -11830391
    .word -411131451, 170470202, 235857026, -378711195
    .word -12491114, -4253109, 2382854, -23018591
    .word -399862076, -136149345, 76279261, -736864749
    .word -2474635, 6941524, 21035644, -2180686
    .word -79217329, 222210140, 673387200, -69807515
    .word 13885351, -20901541, 615478, -9444588
    .word 444494004, -669094332, 19702511, -302337531
    .word -1886526, 13157505, -19576683, -31831876
    .word -60390947, 421194400, -626683345, -1018993183
    .word -24648648, -7850088, -11811499, 7597958
    .word -789045681, -251294839, -378106429, 243223724
    .word 23522316, 20340992, 2108312, -13706467
    .word 752989854, 651150193, 67490699, -438767619
    .word 11289379, -10859050, 30223540, 2992577
    .word 361392468, -347616896, 967507577, 95797545
    .word 8251009, -14974103, -25499796, -32856585
    .word 264129011, -479346831, -816292395, -1051795883
    .word -19229325, -29663897, 13869191, -4168659
    .word -615563817, -949592441, 443976695, -133445955
    .word -18824338, -8617845, -21149741, -26995756
    .word -602599486, -275872063, -677039641, -864180652
    .word 16094850, 19716361, -12491114, 2382854
    .word 515223873, 631154678, -399862076, 76279261
    .word 31589329, 22969567, 29932787, 33249949
    .word 1011228836, 735295406, 958200073, 1064388143
    .word 17446284, -12483024, 29961977, 21539745
    .word 558485603, -399603101, 959134495, 689524341
    .word -1886526, -19576683, 11289379, 30223540
    .word -60390947, -626683345, 361392468, 967507577
    .word -24228671, -30151941, -1485628, -22677269
    .word -775601494, -965215570, -47557511, -725938444
    .word -28493975, 840567, -26307443, -13656591
    .word -912141223, 26907998, -842146567, -437171002
    .word -18824338, -21149741, 17446284, 29961977
    .word -602599486, -677039641, 558485603, 959134495
    .word -22062415, 8194130, -23611029, -28918537
    .word -706255908, 262308216, -755829710, -925732183
    .word -15047376, -22459470, -20832646, -27092197
    .word -481692426, -718966323, -666888884, -867267894
    .word -28493975, -26307443, -15047376, -20832646
    .word -912141223, -842146567, -481692426, -666888884
.Lwntt_i0_1024:
    .word 1, 32
    .word 15047376, 481692426
    .word 28493975, 912141223
    .word -17446284, -558485603
    .word 18824338, 602599486
    .word -11289379, -361392468
    .word 1886526, 60390947
    .word 12491114, 399862076
    .word -16094850, -515223873
    .word 25499796, 816292395
    .word -8251009, -264129011
    .word 11811499, 378106429
    .word 24648648, 789045681
    .word -21035644, -673387200
    .word 2474635, 79217329
    .word 18675374, 597830891
    .word 25824803, 826696429
    .word -17471766, -559301326
    .word -31699259, -1014747885
    .word 25583807, 818981732
    .word 512211, 16396756
    .word -16623452, -532145334
    .word 2429596, 77775553
    .word -14604812, -467525190
    .word 8133348, 260362480
    .word -12563747, -402187183
    .word 17270230, 552849811
    .word -10986032, -351681808
    .word 29061860, 930320200
    .word 32024945, 1025173655
    .word -14448188, -462511386
    .word -16889176, -540651616
    .word -21633361, -692521151
    .word -12255438, -392317681
    .word -22372670, -716187705
    .word -18029463, -577154168
    .word 980124, 31375458
    .word 14670841, 469638892
    .word -30347823, -971486090
    .word -4730272, -151424155
    .word -6545758, -209540989
    .word 25493242, 816082590
    .word -14848483, -475325518
    .word 24959925, 799010194
    .word -11118761, -355930692
    .word -27739425, -887986777
    .word -906166, -29007935
    .word -2106854, -67444026
    .word 1896227, 60701493
    .word 11672826, 373667267
    .word 16685945, 534145842
    .word 32759859, 1048699518
    .word 3217271, 102990387
    .word -24894532, -796916852
    .word 11826477, 378585901
    .word 1035336, 33142889
    .word -28524712, -913125167
    .word -14661462, -469338654
    .word 14343271, 459152812
    .word -14085579, -450903647
    .word -3571007, -114314085
    .word 29208501, 935014431
    .word -9229116, -295439901
    .word 25599422, 819481595
    .word -30975916, -991592429
    .word 13791525, 441490472
    .word 8002565, 256175891
    .word 31162949, 997579678
    .word 21991755, 703993960
    .word -4463128, -142872415
    .word -15097072, -483283280
    .word 32762101, 1048771288
    .word -3963104, -126865786
    .word -5645710, -180728902
    .word 7398236, 236830278
    .word 9183351, 293974884
    .word 18548812, 593779424
    .word -11380377, -364305471
    .word -21811943, -698237868
    .word -7391797, -236624155
    .word 11157397, 357167497
    .word -21374202, -684225024
    .word -26142513, -836866873
    .word 10414102, 333373344
    .word -32634597, -1044689665
    .word -6072792, -194400533
    .word 17594737, 563237839
    .word -30454421, -974898476
    .word 27517159, 880871660
    .word -31939755, -1022446576
    .word -13268873, -424759481
    .word -26378039, -844406466
    .word 25122196, 804204769
    .word 7681113, 245885658
    .word 542764, 17374811
    .word -2777041, -88897866
    .word 26029418, 833246508
    .word 840530, 26906813
    .word -32561624, -1042353674
    .word 10453704, 334641072
    .word 30894857, 988997591
    .word -12500111, -400150085
    .word 10948180, 350470101
    .word 10359687, 331631426
    .word -4768103, -152635190
    .word 13449240, 430533340
    .word -19719331, -631249753
    .word 20286339, 649400656
    .word -18843218, -603203867
    .word 18794414, 601641567
    .word -19221035, -615298440
    .word -10508184, -336385071
    .word 25156532, 805303923
    .word -8810429, -282037009
    .word 12397588, 396868148
    .word 24316305, 778406809
    .word 21374471, 684233636
    .word -18254972, -584373099
    .word 6856227, 219479637
    .word -31599858, -1011565887
    .word -28586250, -915095104
    .word 31439606, 1006435945
    .word 1255603, 40194015
    .word -21621943, -692155641
    .word -4180399, -133821773
    .word 30116519, 964081651
    .word 20638155, 660662892
    .word -790548, -25306803
    .word -18539412, -593478513
    .word -24050724, -769905104
    .word -2389034, -76477094
    .word 33408802, 1069473301
    .word -30734579, -983866816
    .word 28556800, 914152359
    .word -17849672, -571398748
    .word 8551748, 273756184
    .word 16116292, 515910268
    .word 11990595, 383839601
    .word -27641253, -884844122
    .word -33037563, -1057589301
    .word 27724124, 887496966
    .word -5714162, -182920169
    .word -3410410, -109173099
    .word 15309326, 490077897
    .word 17068402, 546388949
    .word -19942041, -638379084
    .word 14834374, 474873865
    .word -6613224, -211700692
    .word 25769463, 824924900
    .word -21980249, -703625633
    .word -4978525, -159371161
    .word 25853079, 827601592
    .word 13571172, 434436593
    .word -18373049, -588152947
    .word -14765560, -472671010
    .word 30744573, 984186741
    .word 19027295, 609096489
    .word 13829017, 442690656
    .word -14646933, -468873556
    .word 9971324, 319199258
    .word -2270223, -72673749
    .word 30896888, 989062607
    .word 25369050, 812106990
    .word -11530002, -369095225
    .word -2538525, -81262558
    .word -10582355, -338759412
    .word 27547329, 881837453
    .word -11989498, -383804484
    .word 31877631, 1020457880
    .word 29649464, 949130416
    .word 19808982, 634119636
    .word -5948064, -190407775
    .word 29555112, 946110046
    .word -25403263, -813202207
    .word 488700, 15644129
    .word 7059598, 225989893
    .word -15706675, -502797723
    .word 11635366, 372468108
    .word -15822837, -506516268
    .word 26578638, 850827986
    .word 5872473, 187987976
    .word 5449956, 174462479
    .word 12605961, 403538526
    .word -28472307, -911447592
    .word -32739377, -1048043854
    .word 11914295, 381397106
    .word 5176182, 165698502
    .word 11392138, 364681961
    .word 25646697, 820994949
    .word -28076072, -898763428
    .word 13936530, 446132332
    .word -30824569, -986747551
    .word 11564025, 370184360
    .word -27881475, -892534042
    .word 26033441, 833375291
    .word 26405500, 845285540
    .word 18734189, 599713661
    .word -5780534, -185044851
    .word 23044350, 737689339
    .word -13608175, -435621123
    .word 19917621, 637597358
    .word 15978848, 511510449
    .word -18010768, -576555708
    .word 27250667, 872340792
    .word -6805483, -217855234
    .word -24814085, -794341605
    .word -7911456, -253259335
    .word -14312969, -458182793
    .word 7760798, 248436512
    .word -13882262, -444395120
    .word 4775340, 152866859
    .word 6609825, 211591884
    .word 13512020, 432543036
    .word -26411749, -845485581
    .word 2386365, 76391654
    .word -11366235, -363852761
    .word -13185259, -422082853
    .word -20921370, -669729092
    .word 21824011, 698624185
    .word 1955042, 62584262
    .word -19932511, -638074012
    .word -9882228, -316347141
    .word -16233346, -519657368
    .word -2448915, -78393988
    .word -9427895, -301803159
    .word 10439161, 334175526
    .word 25856407, 827708127
    .word -20725383, -663455211
    .word 19475394, 623440910
    .word 18995562, 608080661
    .word 21415511, 685547397
    .word 15175823, 485804236
    .word -13735621, -439700889
    .word 30605568, 979736952
    .word -20426854, -653898783
    .word -574720, -18397777
    .word 9013137, 288526041
    .word 22644368, 724885226
    .word -24914905, -797569027
    .word 26835959, 859065274
    .word -26364622, -843976965
    .word -7943902, -254297987
    .word -2019323, -64642008
    .word -19165343, -613515643
    .word -8982180, -287535054
    .word 32755937, 1048573968
    .word 21582919, 690906415
    .word -15839008, -507033930
    .word 10177545, 325800747
    .word 31783889, 1017457037
    .word -27211014, -871071431
    .word 32739645, 1048052433
    .word -4274867, -136845856
    .word -16399828, -524986744
    .word 8903980, 285031737
    .word -12045788, -385606424
    .word 21315505, 682346032
    .word 22062415, 706255908
    .word 24228671, 775601494
    .word -31589329, -1011228836
    .word 19229325, 615563817
    .word -23522316, -752989854
    .word -13885351, -444494004
    .word 12843153, 411131451
    .word 3308218, 105901757
    .word -30685060, -982281628
    .word -12713268, -406973608
    .word -8552184, -273770142
    .word -2511906, -80410438
    .word -24770230, -792937731
    .word -13387869, -428568748
    .word 9909453, 317218660
    .word -2707977, -86687008
    .word -11799706, -377728915
    .word -8887885, -284516509
    .word 25279218, 809231313
    .word 1012516, 32412381
    .word -5169641, -165489113
    .word 842315, 26963954
    .word -6711064, -214832719
    .word 22308017, 714118051
    .word 16388013, 524608526
    .word -20285570, -649376039
    .word -15306635, -489991753
    .word 23594147, 755289288
    .word 19886439, 636599168
    .word -3782318, -121078514
    .word 14268587, 456762048
    .word -16305435, -521965062
    .word 215751, 6906561
    .word 9337510, 298909780
    .word -643735, -20607066
    .word -20847783, -667373446
    .word 19807489, 634071843
    .word 1556383, 49822501
    .word 19489663, 623897685
    .word -6805383, -217852033
    .word 4069157, 130260725
    .word 23945906, 766549699
    .word -14749855, -472168266
    .word 11834506, 378842923
    .word -2387249, -76419953
    .word -7824927, -250489392
    .word -18880266, -604389837
    .word 14049956, 449763294
    .word -25635131, -820624702
    .word -17703067, -566705669
    .word 29350752, 939568130
    .word -30439152, -974409689
    .word 22211478, 711027672
    .word 950355, 30422501
    .word -8867650, -283868752
    .word 13344807, 427190259
    .word -12867314, -411904886
    .word -33197663, -1062714378
    .word 6728803, 215400575
    .word -25291084, -809611164
    .word 25201186, 806733375
    .word 478851, 15328845
    .word -5352225, -171333942
    .word 27798726, 889885104
    .word -29861936, -955932011
    .word 4246997, 135953690
    .word -10078753, -322638245
    .word 7825952, 250522204
    .word 13054196, 417887301
    .word 10608704, 339602889
    .word -12385095, -396468225
    .word -7625715, -244112273
    .word 4617770, 147822772
    .word 18683921, 598104495
    .word -31918827, -1021776635
    .word 4563489, 146085144
    .word -16714160, -535049053
    .word -18008618, -576486883
    .word -22602520, -723545600
    .word 7284910, 233202518
    .word 32877155, 1052454365
    .word 12588977, 402994839
    .word -1965201, -62909469
    .word -28349931, -907530126
    .word 8297238, 265608881
    .word 16340964, 523102406
    .word 23307112, 746100803
    .word -15905034, -509147536
    .word 10449859, 334517987
    .word 391255, 12524747
    .word -23190049, -742353415
    .word 7621160, 243966460
    .word 14727908, 471465705
    .word -640831, -20514104
    .word 4859982, 155576395
    .word -15701737, -502639649
    .word -13814158, -442214993
    .word 11671680, 373630582
    .word 13055322, 417923346
    .word -18371037, -588088540
    .word 5540613, 177364566
    .word 3555178, 113807372
    .word 2187034, 70010726
    .word -14226212, -455405552
    .word 12696490, 406436515
    .word -18142837, -580783465
    .word -26757230, -856545023
    .word -17314014, -554251413
    .word 11477517, 367415090
    .word 24343562, 779279353
    .word 14359157, 459661350
    .word 7207850, 230735694
    .word -33066329, -1058510150
    .word 2738736, 87671657
    .word -27556010, -882115347
    .word -1170875, -37481726
    .word 18783226, 601283420
    .word 12301667, 393797551
    .word -16559156, -530087108
    .word -1099066, -35182996
    .word 29163487, 933573455
    .word -1746347, -55903576
    .word -17669837, -565641920
    .word 7365026, 235767169
    .word -3304848, -105793877
    .word 24619696, 788118878
    .word -27292830, -873690502
    .word -19587732, -627037042
    .word -21206428, -678854290
    .word 16354863, 523547337
    .word -2026966, -64886673
    .word 23295524, 745729851
    .word -32831011, -1050977216
    .word 11138017, 356547110
    .word -24116799, -772020279
    .word -1510965, -48368592
    .word 14581462, 466777716
    .word 23142834, 740841981
    .word 20225799, 647462666
    .word 17658362, 565274585
    .word -1044740, -33443927
    .word 3766309, 120566039
    .word -8029172, -257027626
    .word 29424860, 941940455
    .word 25449698, 814688672
    .word -25538364, -817527023
    .word 7237580, 231687403
    .word 7383099, 236345717
    .word -11786006, -377290354
    .word -9856782, -315532571
    .word 29259027, 936631855
    .word 8243423, 263886170
    .word 16254043, 520319915
    .word 32720449, 1047437936
    .word 11243871, 359935679
    .word 18548578, 593771933
    .word 23000956, 736300222
    .word 19026807, 609080867
    .word -17102970, -547495531
    .word -33258910, -1064675000
    .word 4053213, 129750330
    .word 2000426, 64037082
    .word -27882147, -892555554
    .word -23159881, -741387685
    .word -2523335, -80776300
    .word 2886462, 92400621
    .word 23194951, 742510336
    .word 28982381, 927775940
    .word -6752156, -216148145
    .word 11425138, 365738348
    .word 31147519, 997085737
    .word 19704304, 630768713
    .word 3932728, 125893398
    .word -28186709, -902305109
    .word -18886158, -604578450
    .word -26743667, -856110848
    .word -160464, -5136729
    .word 2671513, 85519733
    .word 6680973, 213869454
    .word 6051517, 193719483
    .word -24292029, -777629693
    .word -5228300, -167366889
    .word 31888193, 1020795987
    .word -29730154, -951713442
    .word 33052478, 1058066756
    .word 6942211, 222232133
    .word 14380472, 460343680
    .word 12041581, 385471750
    .word 1942479, 62182099
    .word -16590797, -531099991
    .word -17924049, -573779684
    .word -2939617, -94102204
    .word -20488484, -655871666
    .word 2853536, 91346603
    .word -9232960, -295562954
    .word 10143196, 324701176
    .word -13171879, -421654536
    .word -6981779, -223498772
    .word 31195124, 998609655
    .word 24000842, 768308295
    .word 15289023, 489427963
    .word 12045580, 385599765
    .word 1791870, 57360845
    .word 21692506, 694414484
    .word -17953205, -574713018
    .word 7015787, 224587427
    .word -18988608, -607858051
    .word -33453647, -1070908867
    .word 32020910, 1025044487
    .word -19328803, -618748279
    .word -7606955, -243511733
    .word 2703418, 86541067
    .word -29044120, -929752312
    .word -19960636, -638974342
    .word 17447073, 558510860
    .word -20363827, -651881180
    .word 19798839, 633794941
    .word -14725357, -471384043
    .word 14283699, 457245810
    .word 30985256, 991891419
    .word -12885140, -412475527
    .word 2349472, 75210646
    .word -31717528, -1015332707
    .word -30596304, -979440395
    .word 18165576, 581511379
    .word -7918095, -253471860
    .word -25335912, -811046186
    .word 13955753, 446747693
    .word 24514400, 784748172
    .word 8025765, 256918563
    .word 23646193, 756955370
    .word -33456340, -1070995074
    .word 28347898, 907465046
    .word -9176862, -293767160
    .word 16233557, 519664123
    .word 24483668, 783764387
    .word -15929390, -509927213
    .word -1969190, -63037164
    .word -11894140, -380751910
    .word -13383471, -428427961
    .word -23924142, -765852996
    .word 342221, 10955084
    .word 3869878, 123881461
    .word -1461987, -46800722
    .word 16964236, 543054416
    .word -20497972, -656175393
    .word -11282960, -361186985
    .word -10383090, -332380596
    .word -23539464, -753538791
    .word 26970784, 863381255
    .word -26963360, -863143600
    .word -23742690, -760044405
    .word -20834416, -666945545
    .word -27700230, -886732078
    .word -24072734, -770609682
.Lwntt_i0_512:
    .word 1, 32
    .word 28493975, 912141223
    .word 18824338, 602599486
    .word 1886526, 60390947
    .word -16094850, -515223873
    .word -8251009, -264129011
    .word 24648648, 789045681
    .word 2474635, 79217329
    .word 25824803, 826696429
    .word -31699259, -1014747885
    .word 512211, 16396756
    .word 2429596, 77775553
    .word 8133348, 260362480
    .word 17270230, 552849811
    .word 29061860, 930320200
    .word -14448188, -462511386
    .word -21633361, -692521151
    .word -22372670, -716187705
    .word 980124, 31375458
    .word -30347823, -971486090
    .word -6545758, -209540989
    .word -14848483, -475325518
    .word -11118761, -355930692
    .word -906166, -29007935
    .word 1896227, 60701493
    .word 16685945, 534145842
    .word 3217271, 102990387
    .word 11826477, 378585901
    .word -28524712, -913125167
    .word 14343271, 459152812
    .word -3571007, -114314085
    .word -9229116, -295439901
    .word -30975916, -991592429
    .word 8002565, 256175891
    .word 21991755, 703993960
    .word -15097072, -483283280
    .word -3963104, -126865786
    .word 7398236, 236830278
    .word 18548812, 593779424
    .word -21811943, -698237868
    .word 11157397, 357167497
    .word -26142513, -836866873
    .word -32634597, -1044689665
    .word 17594737, 563237839
    .word 27517159, 880871660
    .word -13268873, -424759481
    .word 25122196, 804204769
    .word 542764, 17374811
    .word 26029418, 833246508
    .word -32561624, -1042353674
    .word 30894857, 988997591
    .word 10948180, 350470101
    .word -4768103, -152635190
    .word -19719331, -631249753
    .word -18843218, -603203867
    .word -19221035, -615298440
    .word 25156532, 805303923
    .word 12397588, 396868148
    .word 21374471, 684233636
    .word 6856227, 219479637
    .word -28586250, -915095104
    .word 1255603, 40194015
    .word -4180399, -133821773
    .word 20638155, 660662892
    .word -18539412, -593478513
    .word -2389034, -76477094
    .word -30734579, -983866816
    .word -17849672, -571398748
    .word 16116292, 515910268
    .word -27641253, -884844122
    .word 27724124, 887496966
    .word -3410410, -109173099
    .word 17068402, 546388949
    .word 14834374, 474873865
    .word 25769463, 824924900
    .word -4978525, -159371161
    .word 13571172, 434436593
    .word -14765560, -472671010
    .word 19027295, 609096489
    .word -14646933, -468873556
    .word -2270223, -72673749
    .word 25369050, 812106990
    .word -2538525, -81262558
    .word 27547329, 881837453
    .word 31877631, 1020457880
    .word 19808982, 634119636
    .word 29555112, 946110046
    .word 488700, 15644129
    .word -15706675, -502797723
    .word -15822837, -506516268
    .word 5872473, 187987976
    .word 12605961, 403538526
    .word -32739377, -1048043854
    .word 5176182, 165698502
    .word 25646697, 820994949
    .word 13936530, 446132332
    .word 11564025, 370184360
    .word 26033441, 833375291
    .word 18734189, 599713661
    .word 23044350, 737689339
    .word 19917621, 637597358
    .word -18010768, -576555708
    .word -6805483, -217855234
    .word -7911456, -253259335
    .word 7760798, 248436512
    .word 4775340, 152866859
    .word 13512020, 432543036
    .word 2386365, 76391654
    .word -13185259, -422082853
    .word 21824011, 698624185
    .word -19932511, -638074012
    .word -16233346, -519657368
    .word -9427895, -301803159
    .word 25856407, 827708127
    .word 19475394, 623440910
    .word 21415511, 685547397
    .word -13735621, -439700889
    .word -20426854, -653898783
    .word 9013137, 288526041
    .word -24914905, -797569027
    .word -26364622, -843976965
    .word -2019323, -64642008
    .word -8982180, -287535054
    .word 21582919, 690906415
    .word 10177545, 325800747
    .word -27211014, -871071431
    .word -4274867, -136845856
    .word 8903980, 285031737
    .word 21315505, 682346032
    .word 24228671, 775601494
    .word 19229325, 615563817
    .word -13885351, -444494004
    .word 3308218, 105901757
    .word -12713268, -406973608
    .word -2511906, -80410438
    .word -13387869, -428568748
    .word -2707977, -86687008
    .word -8887885, -284516509
    .word 1012516, 32412381
    .word 842315, 26963954
    .word 22308017, 714118051
    .word -20285570, -649376039
    .word 23594147, 755289288
    .word -3782318, -121078514
    .word -16305435, -521965062
    .word 9337510, 298909780
    .word -20847783, -667373446
    .word 1556383, 49822501
    .word -6805383, -217852033
    .word 23945906, 766549699
    .word 11834506, 378842923
    .word -7824927, -250489392
    .word 14049956, 449763294
    .word -17703067, -566705669
    .word -30439152, -974409689
    .word 950355, 30422501
    .word 13344807, 427190259
    .word -33197663, -1062714378
    .word -25291084, -809611164
    .word 478851, 15328845
    .word 27798726, 889885104
    .word 4246997, 135953690
    .word 7825952, 250522204
    .word 10608704, 339602889
    .word -7625715, -244112273
    .word 18683921, 598104495
    .word 4563489, 146085144
    .word -18008618, -576486883
    .word 7284910, 233202518
    .word 12588977, 402994839
    .word -28349931, -907530126
    .word 16340964, 523102406
    .word -15905034, -509147536
    .word 391255, 12524747
    .word 7621160, 243966460
    .word -640831, -20514104
    .word -15701737, -502639649
    .word 11671680, 373630582
    .word -18371037, -588088540
    .word 3555178, 113807372
    .word -14226212, -455405552
    .word -18142837, -580783465
    .word -17314014, -554251413
    .word 24343562, 779279353
    .word 7207850, 230735694
    .word 2738736, 87671657
    .word -1170875, -37481726
    .word 12301667, 393797551
    .word -1099066, -35182996
    .word -1746347, -55903576
    .word 7365026, 235767169
    .word 24619696, 788118878
    .word -19587732, -627037042
    .word 16354863, 523547337
    .word 23295524, 745729851
    .word 11138017, 356547110
    .word -1510965, -48368592
    .word 23142834, 740841981
    .word 17658362, 565274585
    .word 3766309, 120566039
    .word 29424860, 941940455
    .word -25538364, -817527023
    .word 7383099, 236345717
    .word -9856782, -315532571
    .word 8243423, 263886170
    .word 32720449, 1047437936
    .word 18548578, 593771933
    .word 19026807, 609080867
    .word -33258910, -1064675000
    .word 2000426, 64037082
    .word -23159881, -741387685
    .word 2886462, 92400621
    .word 28982381, 927775940
    .word 11425138, 365738348
    .word 19704304, 630768713
    .word -28186709, -902305109
    .word -26743667, -856110848
    .word 2671513, 85519733
    .word 6051517, 193719483
    .word -5228300, -167366889
    .word -29730154, -951713442
    .word 6942211, 222232133
    .word 12041581, 385471750
    .word -16590797, -531099991
    .word -2939617, -94102204
    .word 2853536, 91346603
    .word 10143196, 324701176
    .word -6981779, -223498772
    .word 24000842, 768308295
    .word 12045580, 385599765
    .word 21692506, 694414484
    .word 7015787, 224587427
    .word -33453647, -1070908867
    .word -19328803, -618748279
    .word 2703418, 86541067
    .word -19960636, -638974342
    .word -20363827, -651881180
    .word -14725357, -471384043
    .word 30985256, 991891419
    .word 2349472, 75210646
    .word -30596304, -979440395
    .word -7918095, -253471860
    .word 13955753, 446747693
    .word 8025765, 256918563
    .word -33456340, -1070995074
    .word -9176862, -293767160
    .word 24483668, 783764387
    .word -1969190, -63037164
    .word -13383471, -428427961
    .word 342221, 10955084
    .word -1461987, -46800722
    .word -20497972, -656175393
    .word -10383090, -332380596
    .word 26970784, 863381255
    .word -23742690, -760044405
    .word -27700230, -886732078
.Lwntt_i0_256:
    .word 1, 32
    .word 18824338, 602599486
    .word -16094850, -515223873
    .word 24648648, 789045681
    .word 25824803, 826696429
    .word 512211, 16396756
    .word 8133348, 260362480
    .word 29061860, 930320200
    .word -21633361, -692521151
    .word 980124, 31375458
    .word -6545758, -209540989
    .word -11118761, -355930692
    .word 1896227, 60701493
    .word 3217271, 102990387
    .word -28524712, -913125167
    .word -3571007, -114314085
    .word -30975916, -991592429
    .word 21991755, 703993960
    .word -3963104, -126865786
    .word 18548812, 593779424
    .word 11157397, 357167497
    .word -32634597, -1044689665
    .word 27517159, 880871660
    .word 25122196, 804204769
    .word 26029418, 833246508
    .word 30894857, 988997591
    .word -4768103, -152635190
    .word -18843218, -603203867
    .word 25156532, 805303923
    .word 21374471, 684233636
    .word -28586250, -915095104
    .word -4180399, -133821773
    .word -18539412, -593478513
    .word -30734579, -983866816
    .word 16116292, 515910268
    .word 27724124, 887496966
    .word 17068402, 546388949
    .word 25769463, 824924900
    .word 13571172, 434436593
    .word 19027295, 609096489
    .word -2270223, -72673749
    .word -2538525, -81262558
    .word 31877631, 1020457880
    .word 29555112, 946110046
    .word -15706675, -502797723
    .word 5872473, 187987976
    .word -32739377, -1048043854
    .word 25646697, 820994949
    .word 11564025, 370184360
    .word 18734189, 599713661
    .word 19917621, 637597358
    .word -6805483, -217855234
    .word 7760798, 248436512
    .word 13512020, 432543036
    .word -13185259, -422082853
    .word -19932511, -638074012
    .word -9427895, -301803159
    .word 19475394, 623440910
    .word -13735621, -439700889
    .word 9013137, 288526041
    .word -26364622, -843976965
    .word -8982180, -287535054
    .word 10177545, 325800747
    .word -4274867, -136845856
    .word 21315505, 682346032
    .word 19229325, 615563817
    .word 3308218, 105901757
    .word -2511906, -80410438
    .word -2707977, -86687008
    .word 1012516, 32412381
    .word 22308017, 714118051
    .word 23594147, 755289288
    .word -16305435, -521965062
    .word -20847783, -667373446
    .word -6805383, -217852033
    .word 11834506, 378842923
    .word 14049956, 449763294
    .word -30439152, -974409689
    .word 13344807, 427190259
    .word -25291084, -809611164
    .word 27798726, 889885104
    .word 7825952, 250522204
    .word -7625715, -244112273
    .word 4563489, 146085144
    .word 7284910, 233202518
    .word -28349931, -907530126
    .word -15905034, -509147536
    .word 7621160, 243966460
    .word -15701737, -502639649
    .word -18371037, -588088540
    .word -14226212, -455405552
    .word -17314014, -554251413
    .word 7207850, 230735694
    .word -1170875, -37481726
    .word -1099066, -35182996
    .word 7365026, 235767169
    .word -19587732, -627037042
    .word 23295524, 745729851
    .word -1510965, -48368592
    .word 17658362, 565274585
    .word 29424860, 941940455
    .word 7383099, 236345717
    .word 8243423, 263886170
    .word 18548578, 593771933
    .word -33258910, -1064675000
    .word -23159881, -741387685
    .word 28982381, 927775940
    .word 19704304, 630768713
    .word -26743667, -856110848
    .word 6051517, 193719483
    .word -29730154, -951713442
    .word 12041581, 385471750
    .word -2939617, -94102204
    .word 10143196, 324701176
    .word 24000842, 768308295
    .word 21692506, 694414484
    .word -33453647, -1070908867
    .word 2703418, 86541067
    .word -20363827, -651881180
    .word 30985256, 991891419
    .word -30596304, -979440395
    .word 13955753, 446747693
    .word -33456340, -1070995074
    .word 24483668, 783764387
    .word -13383471, -428427961
    .word -1461987, -46800722
    .word -10383090, -332380596
    .word -23742690, -760044405
.Lwntt_i0_128:
    .word 1, 32
    .word -16094850, -515223873
    .word 25824803, 826696429
    .word 8133348, 260362480
    .word -21633361, -692521151
    .word -6545758, -209540989
    .word 1896227, 60701493
    .word -28524712, -913125167
    .word -30975916, -991592429
    .word -3963104, -126865786
    .word 11157397, 357167497
    .word 27517159, 880871660
    .word 26029418, 833246508
    .word -4768103, -152635190
    .word 25156532, 805303923
    .word -28586250, -915095104
    .word -18539412, -593478513
    .word 16116292, 515910268
    .word 17068402, 546388949
    .word 13571172, 434436593
    .word -2270223, -72673749
    .word 31877631, 1020457880
    .word -15706675, -502797723
    .word -32739377, -1048043854
    .word 11564025, 370184360
    .word 19917621, 637597358
    .word 7760798, 248436512
    .word -13185259, -422082853
    .word -9427895, -301803159
    .word -13735621, -439700889
    .word -26364622, -843976965
    .word 10177545, 325800747
    .word 21315505, 682346032
    .word 3308218, 105901757
    .word -2707977, -86687008
    .word 22308017, 714118051
    .word -16305435, -521965062
    .word -6805383, -217852033
    .word 14049956, 449763294
    .word 13344807, 427190259
    .word 27798726, 889885104
    .word -7625715, -244112273
    .word 7284910, 233202518
    .word -15905034, -509147536
    .word -15701737, -502639649
    .word -14226212, -455405552
    .word 7207850, 230735694
    .word -1099066, -35182996
    .word -19587732, -627037042
    .word -1510965, -48368592
    .word 29424860, 941940455
    .word 8243423, 263886170
    .word -33258910, -1064675000
    .word 28982381, 927775940
    .word -26743667, -856110848
    .word -29730154, -951713442
    .word -2939617, -94102204
    .word 24000842, 768308295
    .word -33453647, -1070908867
    .word -20363827, -651881180
    .word -30596304, -979440395
    .word -33456340, -1070995074
    .word -13383471, -428427961
    .word -10383090, -332380596
.Lwntt_i0_64:
    .word 1, 32
    .word 25824803, 826696429
    .word -21633361, -692521151
    .word 1896227, 60701493
    .word -30975916, -991592429
    .word 11157397, 357167497
    .word 26029418, 833246508
    .word 25156532, 805303923
    .word -18539412, -593478513
    .word 17068402, 546388949
    .word -2270223, -72673749
    .word -15706675, -502797723
    .word 11564025, 370184360
    .word 7760798, 248436512
    .word -9427895, -301803159
    .word -26364622, -843976965
    .word 21315505, 682346032
    .word -2707977, -86687008
    .word -16305435, -521965062
    .word 14049956, 449763294
    .word 27798726, 889885104
    .word 7284910, 233202518
    .word -15701737, -502639649
    .word 7207850, 230735694
    .word -19587732, -627037042
    .word 29424860, 941940455
    .word -33258910, -1064675000
    .word -26743667, -856110848
    .word -2939617, -94102204
    .word -33453647, -1070908867
    .word -30596304, -979440395
    .word -13383471, -428427961
.Lwntt_i0_32:
    .word 1, 32
    .word -21633361, -692521151
    .word -30975916, -991592429
    .word 26029418, 833246508
    .word -18539412, -593478513
    .word -2270223, -72673749
    .word 11564025, 370184360
    .word -9427895, -301803159
    .word 21315505, 682346032
    .word -16305435, -521965062
    .word 27798726, 889885104
    .word -15701737, -502639649
    .word -19587732, -627037042
    .word -33258910, -1064675000
    .word -2939617, -94102204
    .word -30596304, -979440395
.Lwntt_i0_16:
    .word 1, 32
    .word -30975916, -991592429
    .word -18539412, -593478513
    .word 11564025, 370184360
    .word 21315505, 682346032
    .word 27798726, 889885104
    .word -19587732, -627037042
    .word -2939617, -94102204
.Lwntt_i0_pair4096:
    .word 3640085, -29970595, -14745002, 31452141
    .word 116525391, -959410372, -472012913, 1006837212
    .word 24686213, 16912694, -24787798, 22295575
    .word 790248202, 541404468, -793500113, 713719761
    .word 1, 20832646, 15047376, 26307443
    .word 32, 666888884, 481692426, 842146567
    .word 9457061, 16794010, -18040487, -20906905
    .word 302736813, 537605189, -577507065, -669266043
    .word -18575318, -30886635, 13493512, 29186420
    .word -594627926, -988734391, 431950563, 934307580
    .word 28493975, -29961977, -17446284, 21149741
    .word 912141223, -959134495, -558485603, 677039641
    .word -4089383, 4281939, 18153797, -6399954
    .word -130908194, 137072243, 581134313, -204873552
    .word -18269774, 28596667, 10721171, -1855155
    .word -584846937, 915428570, 343203152, -59386707
    .word 18824338, -30223540, -11289379, 19576683
    .word 602599486, -967507577, -361392468, 626683345
    .word -10753689, -31323743, -14268461, 1431801
    .word -344244109, -1002726971, -456758015, 45834416
    .word -4563845, 8177082, -14507106, -33400311
    .word -146096540, 261762480, -464397453, -1069201489
    .word 1886526, -2382854, 12491114, -19716361
    .word 60390947, -76279261, 399862076, -631154678
    .word 16738304, -20716936, -33169570, -9335353
    .word 535821944, -663184808, -1061815072, -298840730
    .word 26591424, -27496853, 7775080, 2433650
    .word 851237288, -880221630, 248893704, 77905329
    .word -16094850, 32856585, 25499796, 14974103
    .word -515223873, 1051795883, 816292395, 479346831
    .word -6654462, -67189, -32526507, -10962109
    .word -213020791, -2150836, -1041229518, -350915992
    .word 3881157, 15020416, 21764103, 7838791
    .word 124242521, 480829390, 696706427, 250933203
    .word -8251009, -7597958, 11811499, 7850088
    .word -264129011, -243223724, 378106429, 251294839
    .word 31751225, 9173455, 6212243, 33143134
    .word 1016411406, 293658096, 198864599, 1060968811
    .word -5359253, 9932598, 22429216, 3562340
    .word -171558920, 317959572, 717997840, 114036640
    .word 24648648, 2180686, -21035644, -6941524
    .word 789045681, 69807515, -673387200, -222210140
    .word -8115175, -30246793, 24560208, -17155948
    .word -259780731, -968251946, 786214565, -549191448
    .word -320338, -32818945, -10168917, -32958477
    .word -10254571, -1050590962, -325524550, -1055057622
    .word 2474635, -7813666, 18675374, -25293144
    .word 79217329, -250128908, 597830891, -809677109
    .word 32965831, -32490310, 7156098, 16545838
    .word 1055293036, -1040070790, 229079024, 529660776
    .word 28168718, -24393490, -11122976, -10784400
    .word 901729186, -780877634, -356065622, -345227221
    .word 25824803, 20548144, -17471766, 1643226
    .word 826696429, 657781485, -559301326, 52602495
    .word -19889346, 18738924, 16641920, -19083259
    .word -636692226, 599865236, 532736526, -610887993
    .word -13349343, -22795574, 9308129, -26643400
    .word -427335465, -729725591, 297969243, -852901129
    .word -31699259, -23186089, 25583807, 24381488
    .word -1014747885, -742226648, 818981732, 780493430
    .word 16714, 29908, 29385334, -16099664
    .word 535044, 957407, 940675160, -515377977
    .word -17308309, 2125173, -22133481, 29429318
    .word -554068786, 68030448, -708530853, 942083163
    .word 512211, 15094810, -16623452, 8892199
    .word 16396756, 483210870, -532145334, 284654607
    .word 2843003, -31573493, 32172196, -28620437
    .word 91009423, -1010721898, 1029887413, -916189489
    .word -11132323, 1641216, 9599462, 22362906
    .word -356364835, 52538151, 307295314, 715875143
    .word 2429596, 18593383, -14604812, 23578186
    .word 77775553, 595206218, -467525190, 754778349
    .word 16930539, 26081133, -266193, 9124346
    .word 541975717, 834901994, -8521296, 292086033
    .word -29845599, -13397510, 18025444, 10043109
    .word -955409035, -428877373, 577025512, 321497219
    .word 8133348, 10472723, -12563747, -31722162
    .word 260362480, 335249903, -402187183, -1015481049
    .word 18213507, -1862030, 29652333, 8692847
    .word 583045733, -59606788, 949222257, 278273006
    .word -30690476, -25609745, -33439879, -17605541
    .word -982455003, -819812052, -1070468129, -563583694
    .word 17270230, 7523872, -10986032, -1033822
    .word 552849811, 240852103, -351681808, -33094423
    .word 4669922, 26947616, -11551390, -31924334
    .word 149492247, 862639607, -369779892, -1021952923
    .word -1890549, -2957497, -19075043, 3836364
    .word -60519730, -94674573, -610624984, 122808620
    .word 29061860, 1593716, 32024945, 19341785
    .word 930320200, 51017594, 1025173655, 619163855
    .word 17424351, -7520595, -32482080, -12239228
    .word 557783490, -240747201, -1039807333, -391798771
    .word 29028205, 7511815, -23203075, -26620838
    .word 929242845, 240466138, -742770400, -852178881
    .word -14448188, 3192619, -16889176, 3310486
    .word -462511386, 102201234, -540651616, 105974359
    .word 1779734, 4332559, 21045910, -22882514
    .word 56972351, 138692677, 673715832, -732508690
    .word 31883326, -31328798, 20793842, 14740001
    .word 1020640186, -1002888790, 665646701, 471852823
    .word -21633361, 17944896, -12255438, 9451725
    .word -692521151, 574447032, -392317681, 302565998
    .word 10172028, -8167929, -21230186, -6024478
    .word 325624138, -261469477, -679614824, -192853918
    .word -9265558, -11618890, 29580595, -32398920
    .word -296606472, -371940683, 946925800, -1037145238
    .word -22372670, 3006214, -18029463, 25478874
    .word -716187705, 96234089, -577154168, 815622646
    .word -1324010, 32084064, 12971936, 24078908
    .word -42383841, 1027066156, 415254016, 770807323
    .word 16101516, -7142331, -26916579, -29492936
    .word 515437263, -228638318, -861646059, -944119685
    .word 980124, -2883404, 14670841, -28141397
    .word 31375458, -92302729, 469638892, -900854593
    .word 17102327, -33382873, -14324717, -9240840
    .word 547474947, -1068643269, -458558866, -295815206
    .word -10703435, -15700960, -7890511, -13525244
    .word -342635392, -502614776, -252588849, -432966359
    .word -30347823, 30186047, -4730272, -11974561
    .word -971486090, 966307362, -151424155, -383326325
    .word 17933758, 31922059, -1710935, -25241021
    .word 574090486, 1021880096, -54769977, -808008562
    .word 33466200, 5330708, -9012371, 11912699
    .word 1071310710, 170645146, -288501520, 381346015
    .word -6545758, -4919496, 25493242, -5659666
    .word -209540989, -157481541, 816082590, -181175658
    .word -11668241, -7553782, -10498452, -14579596
    .word -373520494, -241809574, -336073533, -466717982
    .word 15416483, 13674885, 32232229, 5739548
    .word 493508177, 437756625, 1031809172, 183732818
    .word -14848483, -19956650, 24959925, 22933443
    .word -475325518, -638846743, 799010194, 734139015
    .word 12883923, 2512563, 21216877, 14027980
    .word 412436569, 80431470, 679188780, 449059804
    .word 10768030, 8319032, -18178459, 18155980
    .word 344703189, 266306544, -581923786, 581204195
    .word -11118761, -17080754, -27739425, -21765781
    .word -355930692, -546784358, -887986777, -696760143
    .word -995167, -17578510, -31896455, 18774663
    .word -31857010, -562718385, -1021060468, 601009303
    .word -32476801, -16235413, 26168297, 29936026
    .word -1039638343, -519723537, 837692264, 958303759
    .word -906166, 18850809, -2106854, 28376924
    .word -29007935, 603446868, -67444026, 908394218
    .word -29956923, 17412813, 15497159, 30540148
    .word -958972708, 557414139, 496090754, 977642745
    .word 28345638, 21734989, 22685395, -17958048
    .word 907392700, 695774438, 726198571, -574868050
    .word 1896227, -29846765, 11672826, 152826
    .word 60701493, -955446361, 373667267, 4892224
    .word -2995681, -704622, 15580462, -24907988
    .word -95896909, -22556164, 498757427, -797347602
    .word -4512099, -6468478, 14152869, -13888327
    .word -144440061, -207067123, 453057716, -444589271
    .word 16685945, -19142344, 32759859, -22228507
    .word 534145842, -612779405, 1048699518, -711572799
    .word 15441916, 26788867, -29880864, -5280777
    .word 494322331, 857557778, -956537928, -169046768
    .word 20767497, -19439293, -28756119, -22927060
    .word 664803352, -622285254, -920532904, -733934684
    .word 3217271, 19267721, -24894532, 5629712
    .word 102990387, 616792939, -796916852, 180216779
    .word -5186907, -26050507, 27405163, -27180629
    .word -166041828, -833921603, 877286475, -870098755
    .word 7523576, 24837381, -5694660, -220086
    .word 240842628, 795087350, -182295876, -7045332
    .word 11826477, 30193737, 1035336, -18051646
    .word 378585901, 966553532, 33142889, -577864284
    .word 10299596, -26266024, 13646007, 745581
    .word 329707810, -840820673, 436832190, 23867332
    .word -27494044, -30911562, 23836256, 33300727
    .word -880131709, -989532347, 763039614, 1066013634
    .word -28524712, 16460380, -14661462, 994374
    .word -913125167, 526925118, -469338654, 31831625
    .word 12492112, -2900578, -24865243, -4678326
    .word 399894024, -92852498, -795979260, -149761274
    .word 19997530, 10914914, -21440300, -18561841
    .word 640155382, 349405199, -686340935, -594196504
    .word 14343271, -28693092, -14085579, 14678899
    .word 459152812, -918515301, -450903647, 469896842
    .word -25694338, 23988696, -9356589, -21687490
    .word -822520020, 767919481, -299520531, -694253913
    .word 17951596, 27314189, 31151642, -20589069
    .word 574661511, 874374240, 997217721, -659091565
    .word -3571007, 97762, 29208501, -29800969
    .word -114314085, 3129530, 935014431, -953980352
    .word 18748310, -12536637, 32513951, 25766096
    .word 600165698, -401319346, 1040827579, 824817117
    .word -815442, 15663117, 7068227, 18266994
    .word -26103703, 501403356, 226266122, 584757944
    .word -9229116, 19967514, 25599422, -32652872
    .word -295439901, 639194518, 819481595, -1045274679
    .word 22272699, 12072181, -31707475, 29227243
    .word 712987461, 386451309, -1015010893, 935614394
    .word -9247780, -31735644, 20001614, 33454901
    .word -296037368, -1015912631, 640286118, 1070949009
    .word -30975916, -18368581, 13791525, -1547170
    .word -991592429, -588009919, 441490472, -49527577
    .word 14899903, -14911617, 32687218, -13659080
    .word 476971561, -477346546, 1046374154, -437250679
    .word -3792488, 1690576, 22226456, -13296615
    .word -121404074, 54118250, 711507143, -425647550
    .word 8002565, 15844351, 31162949, 20974201
    .word 256175891, 507204968, 997579678, 671420303
    .word 28008958, 4540070, 18182221, 1654143
    .word 896614993, 145335461, 582044214, 52951967
    .word 1717876, -32165958, -22662957, -5152584
    .word 54992170, -1029687724, -725480292, -164943090
    .word 21991755, -2727205, -4463128, -8206977
    .word 703993960, -87302530, -142872415, -262719471
    .word -16642788, -17442587, 30004588, 26678231
    .word -532764312, -558367256, 960498547, 854016129
    .word 4097295, 14877370, -16356718, -554967
    .word 131161471, 476250241, -523606719, -17765450
    .word -15097072, -13650922, 32762101, -6101319
    .word -483283280, -436989528, 1048771288, -195313731
    .word -9071347, -30986460, -29045267, 23258470
    .word -290389443, -991929961, -929789029, 744543689
    .word -9020374, 9482156, -3791290, -10653294
    .word -288757710, 303540147, -121365724, -341030292
    .word -3963104, 33464896, -5645710, -17749433
    .word -126865786, 1071268966, -180728902, -568189925
    .word -10839855, 8602466, 28445654, 6308853
    .word -347002431, 275379755, 910594384, 201957252
    .word 24380856, -7651444, -17199417, 26947833
    .word 780473198, -244935903, -550582965, 862646554
    .word 7398236, 19320736, 9183351, -24096436
    .word 236830278, 618490041, 293974884, -771368424
    .word -17408609, -29023693, 4906491, -32071351
    .word -557279562, -929098408, 157065229, -1026659191
    .word 31122216, -5887515, -6023756, -29370164
    .word 996275744, -188469497, -192830806, -940189542
    .word 18548812, -32825629, -11380377, 25378826
    .word 593779424, -1050804929, -364305471, 812419937
    .word -611201, -27423282, -594201, 6281733
    .word -19565597, -877866495, -19021398, 201089094
    .word -20710549, -5688662, 20629562, 15770546
    .word -662980349, -182103870, 660387815, 504842343
    .word -21811943, -24228003, -7391797, 20593147
    .word -698237868, -775580110, -236624155, 659222109
    .word 16426168, -26501255, 29424211, 23905805
    .word 525829933, -848350823, 941919679, 765265997
    .word -24262814, -17455490, -31467613, 29792916
    .word -776694470, -558780303, -1007332497, 953722561
    .word 11157397, 29892188, -21374202, -25013399
    .word 357167497, 956900429, -684225024, -800721989
    .word 5000448, 23220362, -13075421, -6395276
    .word 160072954, 743323786, -418566749, -204723801
    .word 515723, 21737667, -9611737, 24823781
    .word 16509182, 695860165, -307688258, 794651990
    .word -26142513, -23303197, 10414102, 26376332
    .word -836866873, -745975477, 333373344, 844351822
    .word 4321956, 17406617, -2864375, 21637568
    .word 138353256, 557215794, -91693578, 692655824
    .word -32658672, -27253239, 25566062, -1059423
    .word -1045460347, -872423126, 818413684, -33913955
    .word -32634597, -17710341, -6072792, -10786913
    .word -1044689665, -566938523, -194400533, -345307666
    .word -29056415, 12915392, -7368945, -11002546
    .word -930145896, 413443946, -235892623, -352210450
    .word -16489392, 12589164, -19704689, -28291822
    .word -527853842, 403000825, -630781038, -905669957
    .word 17594737, -5160292, -30454421, 3006506
    .word 563237839, -165189836, -974898476, 96243436
    .word -8979494, -23115874, -271665, 16901052
    .word -287449071, -739978945, -8696465, 541031788
    .word 29085926, -5646027, -27923634, 19646396
    .word 931090594, -180739050, -893883625, 628914978
    .word 27517159, -8250408, -31939755, -1094540
    .word 880871660, -264109772, -1022446576, -35038111
    .word -1818394, -1664422, 2833464, 11724841
    .word -58209924, -53281015, 90704063, 375332357
    .word -25900550, 364563, -7254559, -1686859
    .word -829121221, 11670290, -232230930, -53999262
    .word -13268873, -24050361, -26378039, 25981045
    .word -424759481, -769893484, -844406466, 831698005
    .word 13226020, -2285701, -26694954, -33535467
    .word 423387683, -73169226, -854551461, -1073528066
    .word -14047996, 32972291, 27276598, 14965524
    .word -449700551, 1055499832, 873170888, 479072202
    .word 25122196, -21343068, 7681113, 9271784
    .word 804204769, -683228372, 245885658, 296805777
    .word 15360179, -22821721, -27359279, -13411682
    .word 491705789, -730562601, -875817649, -429331043
    .word 1404931, -18975147, 24476749, -28864626
    .word 44974261, -607427141, 783542898, -924006399
    .word 542764, 19194016, -2777041, -23752620
    .word 17374811, 614433515, -88897866, -760362282
    .word -9204493, 7739886, -11348011, -16067686
    .word -294651676, 247767083, -363269380, -514354307
    .word -15318670, -8193802, -13907406, 13187679
    .word -490377014, -262297716, -445200022, 422160321
    .word 26029418, 22517796, 840530, -11340978
    .word 833246508, 720833438, 26906813, -363044241
    .word 30610523, 7790525, -30378467, 27848583
    .word 979895570, 249388125, -972467058, 891481113
    .word -11080002, 1453883, 8943156, 8802363
    .word -354689950, 46541299, 286285829, 281778802
    .word -32561624, 5893188, 10453704, -28847187
    .word -1042353674, 188651099, 334641072, -923448147
    .word 8676147, -18574962, 20882170, -16440591
    .word 277738411, -594616530, 668474233, -526291638
    .word 29782682, -1661938, 14308945, -29053603
    .word 953394953, -53201498, 458053978, -930055879
    .word 30894857, -9360825, -12500111, 21903765
    .word 988997591, -299656133, -400150085, 701177248
    .word -25356940, -28147038, -6810034, -15629581
    .word -811719328, -901035172, -218000919, -500329811
    .word -11578948, 9447310, 18711145, -25944541
    .word -370662071, 302424667, 598975983, -830529449
    .word 10948180, 19534625, 10359687, 8259764
    .word 350470101, 625336996, 331631426, 264409274
    .word -32759851, 9563616, -12363192, -14568967
    .word -1048699262, 306147822, -395767072, -466377730
    .word 7004710, -17712716, 1176763, 24598240
    .word 224232833, -567014550, 37670211, 787432034
    .word -4768103, -25578215, 13449240, 20715975
    .word -152635190, -818802722, 430533340, 663154044
    .word -17006841, -12531092, -10061044, 23642508
    .word -544418276, -401141841, -322071349, 756837407
    .word 5685605, 7621124, 28905182, -7109329
    .word 182006010, 243965307, 925304667, -227581868
    .word -19719331, 29745277, 20286339, -21493518
    .word -631249753, 952197555, 649400656, -688044535
    .word -15490824, -3083415, 23011628, -4329897
    .word -495887960, -98705426, 736641851, -138607462
    .word -29634977, 9696684, -17583656, 19894614
    .word -948666662, 310407558, -562883118, 636860864
    .word -18843218, 25053467, 18794414, -12024767
    .word -603203867, 802004635, 601641567, -384933505
    .word -17228171, 679163, 4835613, 14962308
    .word -551503430, 21741178, 154796302, 478969253
    .word 14672169, -20159596, -1114577, -24069544
    .word 469681403, -645343394, -35679530, -770507565
    .word -19221035, 29783766, -10508184, -1705591
    .word -615298440, 953429654, -336385071, -54598906
    .word 15390790, 440028, -22483807, 13630816
    .word 492685700, 14086054, -719745392, 436345900
    .word 28533672, 29167605, 15555782, -31221485
    .word 913411992, 933705279, 497967378, -999453516
    .word 25156532, -31383619, -8810429, 11683247
    .word 805303923, -1004643705, -282037009, 374000862
    .word 5293969, -19642061, 5984506, 13702853
    .word 169469067, -628776207, 191574346, 438651929
    .word -270468, -22535015, -20496640, -18478721
    .word -8658147, -721384648, -656132753, -591535690
    .word 12397588, -17676441, 24316305, -13674069
    .word 396868148, -565853325, 778406809, -437730503
    .word 29753670, 26132911, -20057206, -33498186
    .word 952466229, 836559497, -642065714, -1072334637
    .word -31131205, -9902248, -26380539, -2180065
    .word -996563498, -316988016, -844486496, -69787636
    .word 21374471, -6085103, -18254972, -10929270
    .word 684233636, -194794629, -584373099, -349864759
    .word 18501352, 4240052, 5130782, 8988356
    .word 592260147, 135731368, 164245170, 287732759
    .word 1774309, 10841033, -26115964, 26645849
    .word 56798687, 347040141, -836016994, 852979526
    .word 6856227, 31050824, -31599858, 4826105
    .word 219479637, 993990363, -1011565887, 154491934
    .word 19495357, 3217189, -20163375, -11902026
    .word 624079960, 102987762, -645464366, -381004354
    .word 19736941, 32965241, 16258531, -7680155
    .word 631813480, 1055274149, 520463584, -245854991
    .word -28586250, -2146378, 31439606, -28370812
    .word -915095104, -68709257, 1006435945, -908198563
    .word 6316508, 15822127, -14473516, -4883366
    .word 202202302, 506493540, -463322179, -156324958
    .word -18936529, 24369251, 11464914, -8278691
    .word -606190913, 780101702, 367011646, -265015160
    .word 1255603, 26848658, -21621943, 4208130
    .word 40194015, 859471791, -692155641, 134709490
    .word -28132284, 23270642, -30982695, 4957158
    .word -900562871, 744933336, -991809437, 158687167
    .word 7261248, 26728003, 29548837, -3300532
    .word 232445056, 855609417, 945909172, -105655715
    .word -4180399, -15610243, 30116519, 27026728
    .word -133821773, -499710768, 964081651, 865172119
    .word -30447470, 22860555, -24251099, -8138894
    .word -974675962, 731805744, -776319453, -260540017
    .word -1812034, 32254346, 6991249, 31502760
    .word -58006330, 1032517176, 223801923, 1008457613
    .word 20638155, 9781212, -790548, -13680508
    .word 660662892, 313113445, -25306803, -437936627
    .word -29663105, -29181781, -16985929, 12671967
    .word -949567088, -934159077, -543748847, 405651492
    .word -14743023, -20521196, -19574240, -12798467
    .word -471949562, -656918833, -626605140, -409700975
    .word -18539412, -26425851, -24050724, -8103880
    .word -593478513, -845937011, -769905104, -259419158
    .word -3140658, -28112430, 29920678, 5729304
    .word -100537873, -899927310, 957812443, 183404890
    .word -24707699, -29481783, 932050, 17907071
    .word -790936006, -943762658, 29836526, 573236189
    .word -2389034, 1489425, 33408802, 16223946
    .word -76477094, 47679060, 1069473301, 519356458
    .word 6005555, -6183283, 6122131, 32532358
    .word 192248161, -197937540, 195979959, 1041416819
    .word -10156727, 32052495, -2994696, -14437599
    .word -325134327, 1026055577, -95865378, -462172414
    .word -30734579, -29204273, 28556800, -33455417
    .word -983866816, -934879085, 914152359, -1070965527
    .word 7231849, -32092592, -16936636, 21397565
    .word 231503944, -1027339152, -542170893, 684972914
    .word 7944338, 26938881, 11479407, -5411087
    .word 254311944, 862359985, 367475592, -173218216
    .word -17849672, 30628123, 8551748, -6279225
    .word -571398748, 980458976, 273756184, -201008809
    .word -25817392, -25479087, 9242373, -10770648
    .word -826459190, -815629464, 295864280, -344786996
    .word -11585063, -28227804, 20145666, 23020281
    .word -370857823, -903620630, 644897471, 736918849
    .word 16116292, 13542785, 11990595, 24516791
    .word 515910268, 433527876, 383839601, 784824712
    .word -27597305, 17838188, 15873013, 16924076
    .word -883437271, 571031125, 508122488, 541768826
    .word 31944978, -7826876, -712160, -824808
    .word 1022613773, -250551783, -22797468, -26403525
    .word -27641253, 29122877, -33037563, -4897206
    .word -884844122, 932273459, -1057589301, -156768000
    .word 19206212, -3489268, 23971132, -27842820
    .word 614823930, -111697479, 767357227, -891296629
    .word -17072987, -30381797, -27883011, 1119793
    .word -546535723, -972573657, -892583212, 35846503
    .word 27724124, -21093626, -5714162, 23782137
    .word 887496966, -675243303, -182920169, 761307172
    .word 18514661, -3763450, 7449959, -5517198
    .word 592686191, -120474517, 238486021, -176615012
    .word -9627827, 25083973, -9740679, -17060696
    .word -308203327, 802981185, -311815914, -546142267
    .word -3410410, 32886416, 15309326, 32269860
    .word -109173099, 1052750825, 490077897, 1033013806
    .word -28664413, 27447907, -7308779, 4068034
    .word -917597236, 878654784, -233966606, 130224776
    .word 20485223, 32522151, -1383672, -13714184
    .word 655767275, 1041090075, -44293724, -439014653
    .word 17068402, -28855652, -19942041, 7666146
    .word 546388949, -923719126, -638379084, 245406539
    .word 5144066, -5477181, -29411593, 30983486
    .word 164670414, -175333999, -941515755, 991834758
    .word 33352876, -11231746, -17489187, -7140921
    .word 1067683013, -359547537, -559859002, -228593182
    .word 14834374, -11575655, -6613224, -17275693
    .word 474873865, -370556656, -211700692, -553024691
    .word 25082478, 6335362, 32327919, -14277927
    .word 802933327, 202805851, 1034872374, -457061038
    .word 2120750, 28703631, -6635143, 2463876
    .word 67888861, 918852672, -212402357, 78872915
    .word 25769463, -14575031, -21980249, 10987484
    .word 824924900, -466571849, -703625633, 351728290
    .word 9931846, -24363361, -31948115, 15399050
    .word 317935499, -779913153, -1022714194, 492950116
    .word -5288144, -17642431, -11300357, -1653653
    .word -169282599, -564764607, -361743893, -52936281
    .word -4978525, 17334167, 25853079, 17304731
    .word -159371161, 554896545, 827601592, 553954248
    .word -11200856, -16029132, -26290358, -10567788
    .word -358558695, -513120127, -841599646, -338293098
    .word 9130096, 28627199, -26687684, -32735781
    .word 292270100, 916405952, -854318736, -1047928739
    .word 13571172, -26779227, -18373049, -20561960
    .word 434436593, -857249185, -588152947, -658223759
    .word 15109790, 19451615, -19698800, -8782931
    .word 483690406, 622679703, -630592520, -281156750
    .word -7627963, -25634247, 19673171, -14742832
    .word -244184235, -820596403, 629772092, -471943448
    .word -14765560, -1978431, 30744573, 1035341
    .word -472671010, -63332984, 984186741, 33143049
    .word 15373639, -32045105, -32272139, 9248284
    .word 492136666, -1025819011, -1033086760, 296053502
    .word -11401822, 1488095, -16434193, 31800979
    .word -364991963, 47636484, -526086827, 1018004117
    .word 19027295, -20372121, 13829017, -6360165
    .word 609096489, -652146686, 442690656, -203599837
    .word 1007976, 14502886, 15957427, 7145335
    .word 32267048, 464262363, 510824726, 228734482
    .word 29724116, -5668012, -8472648, -1634911
    .word 951520155, -181442828, -271224057, -52336317
    .word -14646933, -5803860, 9971324, 12951822
    .word -468873556, -185791556, 319199258, 414610133
    .word -28450479, 21119883, -7843419, 3207678
    .word -910748841, 676083835, -251081353, 102683298
    .word 10102829, -23567738, 21869870, 29918544
    .word 323408959, -754443890, 700092211, 957744130
    .word -2270223, 7066387, 30896888, -28443158
    .word -72673749, 226207220, 989062607, -910514483
    .word -23294993, 15791574, -9326486, -8982572
    .word -745712853, 505515486, -298556882, -287547603
    .word 17638024, 26022598, 30574372, 28396178
    .word 564623531, 833028188, 978738314, 909010572
    .word 25369050, -13857835, -11530002, 12209461
    .word 812106990, -443613169, -369095225, 390845878
    .word -27127013, 9424231, -16529938, -29482312
    .word -868382414, 301685868, -529151789, -943779592
    .word 3948590, 16698380, 17485872, 22370837
    .word 126401168, 534543908, 559752883, 716129028
    .word -2538525, 29438775, -10582355, -27463520
    .word -81262558, 942385898, -338759412, -879154583
    .word 25197683, -739267, -17297204, -12063307
    .word 806621237, -23665210, -553713296, -386167237
    .word -32608859, -18285891, -31789570, 7832034
    .word -1043865747, -585362870, -1017638895, 250716900
    .word 27547329, -24229, -11989498, 20237611
    .word 881837453, -775612, -383804484, 647840789
    .word 17771877, 22457166, -16985742, -19493158
    .word 568908396, 718892568, -543742860, -624009566
    .word 5690299, -13418102, 8452144, 28224832
    .word 182156273, -429536559, 270567689, 903525491
    .word 31877631, -16102176, 29649464, 7910047
    .word 1020457880, -515458391, 949130416, 253214230
    .word 1675382, 12582542, 26239852, 10308839
    .word 53631864, 402788844, 839982862, 330003694
    .word 30075939, -18845446, -32622263, 32246167
    .word 962782615, -603275189, -1044294833, 1032255352
    .word 19808982, 11195509, -5948064, 27717538
    .word 634119636, 358387528, -190407775, 887286137
    .word 28344299, -29200734, -32247664, 29657383
    .word 907349836, -934765796, -1032303273, 949383917
    .word -681447, -31699103, 33119418, 6660815
    .word -21814292, -1014742891, 1060209621, 213224162
    .word 29555112, -24237645, -25403263, -29973427
    .word 946110046, -775888767, -813202207, -959501029
    .word -27661863, 21367070, 7738417, -28802027
    .word -885503884, 683996717, 247720058, -922002498
    .word -21490844, 25024348, 7692316, -30883322
    .word -687958936, 801072486, 246244286, -988628336
    .word 488700, 1148693, 7059598, 11744406
    .word 15644129, 36771642, 225989893, 375958667
    .word -28788876, -23965008, -26073738, 33376054
    .word -921581511, -767161187, -834665267, 1068424981
    .word 11163491, 18009237, -6522165, -30157661
    .word 357362577, 576506698, -208785737, -965398677
    .word -15706675, 2515841, 11635366, 767603
    .word -502797723, 80536404, 372468108, 24572294
    .word 22765280, -31132421, -15627901, -1016833
    .word 728755827, -996602424, -500276031, -32550576
    .word -26887921, 12212093, 28177822, 21121634
    .word -860728667, 390930133, 902020620, 676139888
    .word -15822837, -27751714, 26578638, 33274943
    .word -506516268, -888380169, 850827986, 1065188244
    .word -9589962, 18175990, -25754240, -16760799
    .word -306991203, 581844749, -824437586, -536542048
    .word 2001205, -12682392, -8156377, -378627
    .word 64062019, -405985214, -261099678, -12120502
    .word 5872473, 15422951, 5449956, -2107341
    .word 187987976, 493715229, 174462479, -67459615
    .word -24573303, -13443535, -4661838, 23253636
    .word -786633758, -430350713, -149233465, 744388944
    .word 21357471, -31556422, -23105472, -8336560
    .word 683689436, -1010175426, -739645959, -266867646
    .word 12605961, -13988384, -28472307, 21554824
    .word 403538526, -447792268, -911447592, 690007046
    .word -25988025, -2890509, 1747276, -13337455
    .word -831921446, -92530172, 55933315, -426954909
    .word -31253015, -32990041, 13494493, -25831056
    .word -1000462846, -1056068040, 431981966, -826896598
    .word -32739377, -6678450, 11914295, -11229443
    .word -1048043854, -213788689, 381397106, -359473814
    .word -22429127, -7391211, -23934260, 19183105
    .word -717994991, -236605396, -766176891, 614084235
    .word 24932096, -9394344, 13653447, -21597184
    .word 798119340, -300729134, 437070357, -691363062
    .word 5176182, 233146, 11392138, -4452648
    .word 165698502, 7463405, 364681961, -142536932
    .word 7699601, -26206415, 32327883, 16667316
    .word 246477491, -838912486, 1034871222, 533549496
    .word -24413527, -11407677, 31018145, -32339121
    .word -781519053, -365179391, 992944252, -1035230969
    .word 25646697, 33324258, -28076072, -9634527
    .word 820994949, 1066766902, -898763428, -308417805
    .word -2116231, -27892813, 30104950, -6648203
    .word -67744200, -892896991, 963711307, -212820430
    .word 16810569, 9009093, -535829, -13023869
    .word 538135271, 288396586, -17152809, -416916481
    .word 13936530, 30752390, -30824569, -21477419
    .word 446132332, 984436977, -986747551, -687529178
    .word -19088758, 14231280, 21275166, 26935853
    .word -611064025, 455567787, 681054712, 862263053
    .word 22731777, 16505947, -26824083, 23829470
    .word 727683339, 528383796, -858685103, 762822383
    .word 11564025, 31392112, -27881475, -9889424
    .word 370184360, 1004915580, -892534042, -316577497
    .word 20392338, -27431515, 4608823, 25634188
    .word 652793867, -878130048, 147536363, 820594514
    .word -3396255, -3741303, 16456102, -30645978
    .word -108719973, -119765554, 526788172, -981030545
    .word 26033441, -23108596, 26405500, 31578458
    .word 833375291, -739745964, 845285540, 1010880837
    .word -8089858, -6866080, 27978872, -17187522
    .word -258970290, -219795048, 895651888, -550202186
    .word 18299031, 6936427, 29237286, 7958190
    .word 585783504, 222046977, 935935888, 254755370
    .word 18734189, 19327050, -5780534, -6317596
    .word 599713661, 618692163, -185044851, -202237130
    .word 15706792, 26082820, 19869337, 1630712
    .word 502801468, 834955998, 636051704, 52201900
    .word -28545230, -11319479, 33319260, -6218634
    .word -913781983, -362356021, 1066606907, -199069186
    .word 23044350, 25153712, -13608175, 21944188
    .word 737689339, 805213650, -435621123, 702471258
    .word 4716112, 25200040, -8674066, -20450130
    .word 150970869, 806696689, -277671794, -654643888
    .word 32260037, 28988254, -14931806, 6530202
    .word 1032699354, 927963945, -477992831, 209043015
    .word 19917621, 26366310, 15978848, -17030941
    .word 637597358, 844031001, 511510449, -545189758
    .word -4596538, -3151772, 10583433, 3774373
    .word -147143099, -100893651, 338793921, 120824181
    .word 14542856, 16478479, -29273402, 21694312
    .word 465541872, 527504498, -937092023, 694472297
    .word -18010768, 413910, 27250667, 19840822
    .word -576555708, 13249972, 872340792, 635138889
    .word 11819093, 10601168, 26210350, -21467909
    .word 378349526, 339361649, 839038453, -687224747
    .word -12996571, -18760742, 32558602, -11529194
    .word -416042625, -600563668, 1042256934, -369069360
    .word -6805483, -13488262, -24814085, 29794676
    .word -217855234, -431782501, -794341605, 953778902
    .word -17206464, 30122068, 3890186, -25934854
    .word -550808552, 964259284, 124531555, -830219351
    .word 29997971, 6830890, -476034, 13484974
    .word 960286725, 218668556, -15238668, 431677246
    .word -7911456, 9911386, -14312969, -30711595
    .word -253259335, 317280539, -458182793, -983131059
    .word 15378481, -1412226, 11713426, 14369555
    .word 492291667, -45207787, 374966943, 459994208
    .word 22636906, 20133106, -3460231, 2638318
    .word 724646355, 644495404, -110767955, 84457104
    .word 7760798, -9147300, -13882262, 10842510
    .word 248436512, -292820830, -444395120, 347087422
    .word 6864714, -5392446, 3531622, 29261550
    .word 219751320, -172621485, 113053304, 936712620
    .word -9334831, -19312607, 6919205, 18650547
    .word -298824020, -618229817, 221495671, 597036136
    .word 4775340, -14044355, 6609825, -18963166
    .word 152866859, -449583996, 211591884, -607043609
    .word 14078287, -25340301, 19581054, 3065497
    .word 450670218, -811186685, 626823268, 98131839
    .word -5093650, -17527196, -10620544, -30057997
    .word -163056511, -561075736, -339981908, -962208261
    .word 13512020, 18933511, -26411749, -4178363
    .word 432543036, 606094301, -845485581, -133756597
    .word 28002019, -18037135, 27094422, -7804840
    .word 896392864, -577399762, 867339120, -249846373
    .word 14285926, 18298487, 27324839, 33522703
    .word 457317100, 585766089, 874715165, 1073119468
    .word 2386365, 9053982, -11366235, 6461270
    .word 76391654, 289833560, -363852761, 206836383
    .word 19853121, 9572821, 19007980, 23039501
    .word 635532602, 306442490, 608478182, 737534114
    .word -652892, -30034516, 5851096, 11023825
    .word -20900198, -961456594, 187303662, 352891628
    .word -13185259, 33248398, -20921370, 2683737
    .word -422082853, 1064338493, -669729092, 85911044
    .word -31364189, -30491797, -17098475, 9372033
    .word -1004021717, -976094946, -547351638, 300014920
    .word -18540209, 28008396, 6858959, -17098545
    .word -593504027, 896597002, 219567093, -547353879
    .word 21824011, 684759, 1955042, 14773429
    .word 698624185, 21920315, 62584262, 472922910
    .word 28867465, -15613530, -16267102, -20816103
    .word 924097281, -499815991, -520737956, -666359314
    .word -8721665, -20647686, 22246506, 3765202
    .word -279195520, -660967996, 712148978, 120530602
    .word -19932511, -26712914, -9882228, 4368142
    .word -638074012, -855126392, -316347141, 139831750
    .word -26379308, 7422809, 20563137, 19721535
    .word -844447089, 237616902, 658261437, 631320307
    .word 29486862, 10459774, -821790, -28570732
    .word 943925246, 334835383, -26306913, -914598346
    .word -16233346, 22901770, -2448915, 21252543
    .word -519657368, 733125108, -78393988, 680330510
    .word -18059872, -247169, 2487687, 4491599
    .word -578127612, -7912305, 79635146, 143783821
    .word -15434962, -334441, -1963092, 16210365
    .word -494099721, -10706033, -62841956, 518921707
    .word -9427895, -26496039, 10439161, 21715448
    .word -301803159, -848183850, 334175526, 695148897
    .word 7258609, -24812095, -5771266, 28669614
    .word 232360578, -794277901, -184748166, 917763729
    .word -6851229, 2631097, -24302644, 18210854
    .word -219319642, 84225947, -777969497, 582960806
    .word 25856407, -16804207, -20725383, -20606068
    .word 827708127, -537931612, -663455211, -659635732
    .word 2061790, 16773890, 13888287, -31106753
    .word 66001449, 536961113, 444587990, -995780747
    .word -30187152, -28987658, -5432431, -866651
    .word -966342735, -927944866, -173901474, -27742991
    .word 19475394, 20316327, 18995562, 12940456
    .word 623440910, 650360623, 608080661, 414246287
    .word -8855079, 2473076, 24790621, -17112904
    .word -283466332, 79167423, 793590482, -547813535
    .word 21527753, 29547180, -15681620, 26902379
    .word 689140457, 945856129, -501995669, 861191493
    .word 21415511, -23556568, 15175823, -8015716
    .word 685547397, -754086319, 485804236, -256596877
    .word -3786477, -27766949, 893999, 16988087
    .word -121211651, -888867868, 28618448, 543817928
    .word -18391338, 28844725, 9936866, -1388224
    .word -588738410, 923369334, 318096198, -44439442
    .word -13735621, -20552175, 30605568, -13418626
    .word -439700889, -657910524, 979736952, -429553333
    .word 21873440, 13517096, -6292257, -26479146
    .word 700206493, 432705527, -201425985, -847643076
    .word 30612543, -6751359, -10282750, -20085670
    .word 979960234, -216122631, -329168540, -642976896
    .word -20426854, 12275632, -574720, -2745556
    .word -653898783, 392964126, -18397777, -87889977
    .word 15191203, 12147945, 3515500, -32417094
    .word 486296576, 388876645, 112537211, -1037727020
    .word 15192750, -3903921, 31160142, 29805583
    .word 486346098, -124971236, 997489821, 954128054
    .word 9013137, -23670429, 22644368, 15446608
    .word 288526041, -757731206, 724885226, 494472530
    .word -25889791, 4076381, 2574206, 2141893
    .word -828776807, 130491978, 82404768, 68565684
    .word -25847402, -728377, -19974896, -23613765
    .word -827419862, -23316602, -639430829, -755917294
    .word -24914905, 24429257, 26835959, 5042319
    .word -797569027, 782022598, 859065274, 161413317
    .word 6281031, -17442339, -26643745, 27684186
    .word 201066622, -558359317, -852912173, 886218482
    .word 12082483, 1463779, -22578465, 18647082
    .word 386781094, 46858087, -722775558, 596925216
    .word -26364622, -2639836, -7943902, 15175234
    .word -843976965, -84505698, -254297987, 485785381
    .word -7118774, 11126893, 3574851, -26755988
    .word -227884218, 356191012, 114437138, -856505265
    .word -28635944, -19950622, -14908854, 22361005
    .word -916685895, -638653776, -477258098, 715814288
    .word -2019323, -21513937, -19165343, 18726543
    .word -64642008, -688698183, -613515643, 599468899
    .word -18047604, 31257921, -13752275, 22094636
    .word -577734892, 1000619895, -440234012, 707287358
    .word -11378144, 30557243, -11819222, -17111553
    .word -364233989, 978189985, -378353656, -547770287
    .word -8982180, -8461795, 32755937, -19202117
    .word -287535054, -270876634, 1048573968, -614692842
    .word -7495951, 4776660, -8574921, -19510125
    .word -239958304, 152909115, -274497992, -624552709
    .word -30250124, 8820706, 21539341, 19453496
    .word -968358577, 282365993, 689511408, 622739917
    .word 21582919, 17112757, -15839008, -15170822
    .word 690906415, 547808829, -507033930, -485644145
    .word -10082889, 12196601, -4826118, 24284181
    .word -322770645, 390434207, -154492350, 777378465
    .word 23748406, 199419, -1465361, 29583482
    .word 760227384, 6383746, -46908730, 947018218
    .word 10177545, -2909261, 31783889, -19266429
    .word 325800747, -93130456, 1017457037, -616751580
    .word 26099008, -8727109, 7783357, -18229908
    .word 835474203, -279369792, 249158665, -583570757
    .word 29577134, -14656715, 29924385, 11322950
    .word 946815008, -469186694, 957931111, 362467134
    .word -27211014, -18863730, 32739645, 21831591
    .word -871071431, -603860491, 1048052433, 698866834
    .word 29069369, 21488787, -6629418, 6415533
    .word 930560576, 687893088, -212219090, 205372263
    .word 18607638, -530642, -27383485, 8877000
    .word 595662545, -16986764, -876592525, 284168061
    .word -4274867, 17773822, -16399828, 20071698
    .word -136845856, 568970659, -524986744, 642529628
    .word -14255636, 29325595, -1299833, 29133137
    .word -456347465, 938762811, -41609893, 932601899
    .word -11633156, 4887122, 19557803, 3866760
    .word -372397362, 156445194, 626078964, 123781648
    .word 8903980, -29581329, -12045788, -16034009
    .word 285031737, -946949297, -385606424, -513276248
    .word 15012466, -20634357, 19412632, 20231565
    .word 480574897, -660541312, 621431790, 647647246
    .word -3283547, 28015760, 5122181, -27262344
    .word -105111996, 896832737, 163969837, -872714593
    .word 21315505, 23611029, 22062415, 1485628
    .word 682346032, 755829710, 706255908, 47557511
    .word -5419315, -5089632, 28203592, -26241588
    .word -173481608, -162927888, 902845562, -840038435
    .word 20043030, 32068039, 30033419, -7651178
    .word 641611916, 1026553168, 961421477, -244927387
    .word 24228671, -29932787, -31589329, -13869191
    .word 775601494, -958200073, -1011228836, -443976695
    .word -16276242, 31698305, 15532723, 5791349
    .word -521030543, 1014717345, 497229219, 185391057
    .word 11306062, 435682, -32244774, -28342839
    .word 361926520, 13946931, -1032210759, -907303099
    .word 19229325, -2108312, -23522316, -615478
    .word 615563817, -67490699, -752989854, -19702511
    .word 10338947, -24742665, 29087173, -32158024
    .word 330967503, -792055328, 931130512, -1029433743
    .word 4077844, -8356382, 24035785, -6815969
    .word 130538811, -267502182, 769426881, -218190909
    .word -13885351, -7367833, 12843153, 28422486
    .word -444494004, -235857026, 411131451, 909852736
    .word -11233915, -14627316, 21660691, -9275866
    .word -359616970, -468245582, 693396031, -296936449
    .word -6778043, 28915055, 9091409, -29351093
    .word -216976832, 925620719, 291031663, -939579046
    .word 3308218, 24349256, -30685060, 27481048
    .word 105901757, 779461628, -982281628, 879715684
    .word -6090459, 23474716, 30349948, 6625876
    .word -194966084, 751466096, 971554115, 212105704
    .word -28615440, 20543746, 11996667, -2310100
    .word -916029526, 657640697, 384033976, -73950280
    .word -12713268, -24993591, -8552184, -20375416
    .word -406973608, -800087901, -273770142, -652252164
    .word 30640252, 17741404, -18801581, -31580493
    .word 980847246, 567932903, -601870995, -1010945980
    .word -625751, -31607468, -28775799, -11435048
    .word -20031367, -1011809497, -921162894, -366055584
    .word -2511906, -12174514, -24770230, 24553115
    .word -80410438, -389727165, -792937731, 785987506
    .word -33006090, -15898151, -20870334, 16782863
    .word -1056581796, -508927199, -668095342, 537248354
    .word -26859625, -26236287, -28002694, -22269232
    .word -859822864, -839868741, -896414471, -712876477
    .word -13387869, 7221929, 9909453, -33244287
    .word -428568748, 231186388, 317218660, -1064206892
    .word -1291368, 3396651, -1234925, -18095833
    .word -41338914, 108732649, -39532076, -579278786
    .word -1429782, 8711904, 19980007, 29860136
    .word -45769785, 278883054, 639594441, 955874389
    .word -2707977, 5364541, -11799706, 8877872
    .word -86687008, 171728198, -377728915, 284195975
    .word 2385661, -30039856, -32753800, -9554653
    .word 76369118, -961627536, -1048505559, -305860901
    .word 804580, 7668912, -15962282, 12528959
    .word 25755992, 245495083, -510980143, 401073560
    .word -8887885, -23342012, 25279218, -1703074
    .word -284516509, -747218012, 809231313, -54518332
    .word -5401277, -25085511, 1285162, -24342999
    .word -172904181, -803030419, 41140249, -779261330
    .word -18022328, 17207181, 7623660, -26679451
    .word -576925764, 550831504, 244046489, -854055184
    .word 1012516, 7322777, -5169641, 17913381
    .word 32412381, 234414706, -165489113, 573438183
    .word -14741248, -31306734, -5070829, 4693117
    .word -471892741, -1002182483, -162325971, 150234759
    .word 29145484, -26980418, -1118221, 37996
    .word 932997148, -863689656, -35796180, 1216317
    .word 842315, 10236026, -6711064, 5676643
    .word 26963954, 327672824, -214832719, 181719121
    .word -15162321, -6461087, 5978231, 1755004
    .word -485372013, -206830525, 191373472, 56180701
    .word -13297493, 29691505, -9218249, -19296651
    .word -425675657, 950476221, -295092030, -617719038
    .word 22308017, 22286490, 16388013, -25527847
    .word 714118051, 713428935, 524608526, -817190356
    .word -14905008, -30034439, 12337306, 5114631
    .word -477134981, -961454129, 394938417, 163728149
    .word -1143779, 21698128, -6062168, -16266071
    .word -36614336, 694594454, -194060440, -520704952
    .word -20285570, 8653221, -15306635, 12999211
    .word -649376039, 277004510, -489991753, 416127136
    .word -33352533, -20860854, -14932158, -3954104
    .word -1067672033, -667791871, -478004099, -126577680
    .word 4174780, -14893762, 19056674, -29147255
    .word 133641899, -476774977, 610036961, -933053841
    .word 23594147, -18824419, 19886439, -30875
    .word 755289288, -602602078, 636599168, -988362
    .word -6361035, 26691141, -26290923, -22441201
    .word -203627688, 854429401, -841617733, -718381500
    .word 11966166, 2861105, 5224011, -3142670
    .word 383057586, 91588899, 167229591, -100602280
    .word -3782318, -29032675, 14268587, -8112179
    .word -121078514, -929385937, 456762048, -259684824
    .word -15584625, 8781686, -1761537, -10063611
    .word -498890692, 281116896, -56389834, -322153523
    .word 1914163, -24766738, 32086450, -14300618
    .word 61275655, -792825946, 1027142536, -457787416
    .word -16305435, -32822170, 215751, 16844146
    .word -521965062, -1050694200, 6906561, 539210129
    .word -22703787, -26714773, -31138654, -30136389
    .word -726787331, -855185902, -996801953, -964717724
    .word 21314115, 5050836, -20438352, -32663045
    .word 682301536, 161685961, -654266854, -1045600335
    .word 9337510, -10389019, -643735, -17327398
    .word 298909780, -332570394, -20607066, -554679858
    .word 24284153, 5444671, 11717404, -17323202
    .word 777377569, 174293298, 375094286, -554545536
    .word -30576346, 24869566, -4922637, -8977131
    .word -978801505, 796117647, -157582090, -287373427
    .word -20847783, 4432711, 19807489, -31919162
    .word -667373446, 141898715, 634071843, -1021787358
    .word 30033587, -17893734, 22807562, 16906458
    .word 961426855, -572809248, 730109347, 541204843
    .word -2666069, -12597293, 24956063, 457924
    .word -85345461, -403261049, 798886565, 14658936
    .word 1556383, -4985796, 19489663, 30857542
    .word 49822501, -159603918, 623897685, 987803074
    .word 13595701, -14901377, -3834806, -15403060
    .word 435221809, -477018746, -122758746, -493078483
    .word 1317102, -19814630, -29090599, -8137211
    .word 42162704, -634300438, -931240184, -260486141
    .word -6805383, -9836621, 4069157, -22832584
    .word -217852033, -314887182, 130260725, -730910344
    .word -19045223, -2941523, -9068504, -20634161
    .word -609670395, -94163218, -290298434, -660535037
    .word 16272215, 14162579, 13847374, -20455467
    .word 520901632, 453368550, 443278295, -654814735
    .word 23945906, 32506691, -14749855, 4649546
    .word 766549699, 1040595174, -472168266, 148839977
    .word 29824413, 11288552, -30926269, -7512652
    .word 954730835, 361365995, -990003143, -240492932
    .word -29009132, -28316601, 24016486, -4177406
    .word -928632285, -906463175, 768809087, -133725962
    .word 11834506, -12708295, -2387249, 23066429
    .word 378842923, -406814414, -76419953, 738396126
    .word 21523868, 31611276, 20225493, -18562871
    .word 689016091, 1011931397, 647452871, -594229476
    .word -19869220, 15194754, 17669066, -13729321
    .word -636047958, 486410250, 565617239, -439499215
    .word -7824927, 16007401, -18880266, 21929404
    .word -250489392, 512424480, -604389837, 701997997
    .word 20052910, -30423000, -25107042, -22915590
    .word 641928192, -973892636, -803719663, -733567510
    .word 25025544, 8248341, -3309925, -28110278
    .word 801110772, 264043604, -105956401, -899858421
    .word 14049956, 17461850, -25635131, 17377579
    .word 449763294, 558983898, -820624702, 556286238
    .word 20596518, 21049583, 756480, -14692963
    .word 659330020, 673833411, 24216228, -470347055
    .word -31002808, 25278444, -28987374, -25941718
    .word -992453288, 809206536, -927935774, -830439079
    .word -17703067, -12814639, 29350752, -13541398
    .word -566705669, -410218668, 939568130, -433483476
    .word -28210089, -29672274, -24413907, 24537969
    .word -903053543, -949860603, -781531218, 785502656
    .word 12187381, 27009778, 9607468, -28098538
    .word 390139059, 864629520, 307551600, -899482603
    .word -30439152, -17020158, 22211478, -20625773
    .word -974409689, -544844576, 711027672, -660266523
    .word 30558767, 19851271, 972254, -15005234
    .word 978238771, 635473380, 31123525, -480343388
    .word -15224177, 11224790, 3934656, -2680415
    .word -487352130, 359324863, 125955116, -85804701
    .word 950355, 24329627, -8867650, -32422278
    .word 30422501, 778833270, -283868752, -1037892968
    .word -1805108, -29029854, -4408194, 17325789
    .word -57784616, -929295632, -141113883, 554628351
    .word 9115011, 20324042, 2741371, 8903008
    .word 291787203, 650607594, 87756008, 285000622
    .word 13344807, 15572816, -12867314, -32562125
    .word 427190259, 498512665, -411904886, -1042369712
    .word 21482336, -23819420, -15152946, 1767634
    .word 687686580, -762500665, -485071903, 56585009
    .word 15939053, -19457963, -24535049, -13720258
    .word 510236543, -622882913, -785409182, -439209093
    .word -33197663, -14841304, 6728803, -22717350
    .word -1062714378, -475095706, 215400575, -727221506
    .word 29669202, -18296917, -24014775, 3682774
    .word 949762263, -585715831, -768754315, 117891940
    .word 33109215, -27754496, 13133859, 30983162
    .word 1059883005, -888469226, 420437451, 991824386
    .word -25291084, 7130603, 25201186, -28244698
    .word -809611164, 228262885, 806733375, -904161436
    .word -24315222, -26339181, -31975706, -32260339
    .word -778372141, -843162555, -1023597429, -1032709022
    .word -31831780, 32071247, 562851, 7525346
    .word -1018990110, 1026655861, 18017830, 240899288
    .word 478851, 31258290, -5352225, -10737583
    .word 15328845, 1000631707, -171333942, -343728528
    .word -26548490, 29395880, -13776953, 2881244
    .word -849862896, 941012755, -441023997, 92233584
    .word 12759436, -28270190, -27941563, -26101257
    .word 408451525, -904977479, -894457563, -835546198
    .word 27798726, -5759997, -29861936, -6314161
    .word 889885104, -184387426, -955932011, -202127170
    .word 18456957, 371718, 30904055, -5394887
    .word 590838987, 11899333, 989292035, -172699626
    .word -9089532, 31513800, 21351495, 6947952
    .word -290971577, 1008811023, 683498134, 222415912
    .word 4246997, -9096547, -10078753, 22770662
    .word 135953690, -291196139, -322638245, 728928115
    .word 16587699, 26663726, -1623870, 6205255
    .word 531000818, 853551799, -51982876, 198640902
    .word -10557584, 9533009, 5659558, -3198144
    .word -337966450, 305168039, 181172201, -102378098
    .word 7825952, 4650847, 13054196, -24684507
    .word 250522204, 148881624, 417887301, -790193590
    .word 24734056, -13738293, 213107, -5422417
    .word 791779739, -439786424, 6821922, -173580909
    .word -21295748, 33159950, 4862978, -22628815
    .word -681713577, 1061507120, 155672303, -724387348
    .word 10608704, -3883913, -12385095, -7118401
    .word 339602889, -124330745, -396468225, -227872278
    .word 11529391, 7506007, 5058743, -2571450
    .word 369075666, 240280214, 161939077, -82316544
    .word 18460658, -22419240, -14405449, -330488
    .word 590957462, -717678491, -461143237, -10579490
    .word -7625715, 26627657, 4617770, 21439062
    .word -244112273, 852397168, 147822772, 686301305
    .word -860618, -15660039, -3057088, -27962890
    .word -27549865, -501304824, -97862653, -895140277
    .word 26966405, -11846889, 22919334, -18855918
    .word 863241075, -379239324, 733687361, -603610416
    .word 18683921, -10370788, -31918827, 3726737
    .word 598104495, -331986788, -1021776635, 119299271
    .word -24405519, -7684727, 20220570, -29882170
    .word -781262703, -246001349, 647295277, -956579736
    .word 24433223, 30885083, 1265947, -26825714
    .word 782149556, 988684708, 40525144, -858737314
    .word 4563489, -22643080, -16714160, 18575672
    .word 146085144, -724843995, -535049053, 594639259
    .word 32814533, 23598751, 24800255, 31228784
    .word 1050449727, 755436670, 793898883, 999687169
    .word -22081675, 30292642, -7115079, 27035620
    .word -706872454, 969719651, -227765935, 865456767
    .word -18008618, -21702242, -22602520, 28787645
    .word -576486883, -694726150, -723545600, 921542105
    .word -18267601, -64994, -1834146, 32295052
    .word -584777375, -2080570, -58714173, 1033820245
    .word -32561951, -22279831, -30868865, -22107951
    .word -1042364142, -713215769, -988165542, -707713594
    .word 7284910, -30821372, 32877155, 18589884
    .word 233202518, -986645210, 1052454365, 595094209
    .word 23335460, 32693587, -4247695, 18407690
    .word 747008271, 1046578037, -135976034, 589261865
    .word -12885151, 2076865, 22492233, -22614361
    .word -412475879, 66484026, 720015123, -723924650
    .word 12588977, -33107862, -1965201, -2692348
    .word 402994839, -1059839693, -62909469, -86186697
    .word 25200352, -8529016, -27840611, 25992046
    .word 806706677, -273028494, -891225915, 832050165
    .word -29003086, 18357012, -6100540, 7177278
    .word -928438743, 587639575, -195288794, 229757032
    .word -28349931, 33206853, 8297238, 17937008
    .word -907530126, 1063008566, 265608881, 574194524
    .word -4270690, -21954671, 27413331, 17899345
    .word -136712143, -702806837, 877547947, 572988866
    .word -9729808, 2184181, 15620225, 2608561
    .word -311467914, 69919396, 500030309, 83504531
    .word 16340964, -12142922, 23307112, -25100436
    .word 523102406, -388715850, 746100803, -803508194
    .word -21489069, 14238810, 22195727, -13391738
    .word -687902115, 455808835, 710523455, -428692602
    .word 27144242, -10444980, -25842567, -25572299
    .word 868933944, -334361802, -827265085, -818613341
    .word -15905034, -15193962, 10449859, -31729991
    .word -509147536, -486384896, 334517987, -1015731669
    .word 20708869, -26054356, -1475984, 20774561
    .word 662926569, -834044816, -47248790, 665029483
    .word 12350725, 25544083, -20308122, 20140888
    .word 395367982, 817710098, -650097967, 644744519
    .word 391255, 1628652, -23190049, -25103172
    .word 12524747, 52135956, -742353415, -803595778
    .word -31636202, 17209448, -23574465, -26410425
    .word -1012729321, 550904075, -754659233, -845443198
    .word -17903504, -20437023, 15687864, 17283120
    .word -573122003, -654224310, 502195550, 553262443
    .word 7621160, 4938748, 14727908, 27782516
    .word 243966460, 158097831, 471465705, 889366194
    .word 27788623, 6602162, 32516347, 1078356
    .word 889561690, 211346578, 1040904279, 34520033
    .word 20996591, 1921945, 27874278, 9011109
    .word 672137046, 61524770, 892303654, 288461121
    .word -640831, -29352092, 4859982, -7757988
    .word -20514104, -939611026, 155576395, -248346560
    .word 26581499, 23362523, -2457772, 13286247
    .word 850919571, 747874605, -78677515, 425315653
    .word 10722077, -9174447, 19128222, 29917335
    .word 343232154, -293689852, 612327336, 957705428
    .word -15701737, -33177537, -13814158, 31737633
    .word -502639649, -1062070110, -442214993, 1015976302
    .word -11698329, -16381479, 12445116, 32014430
    .word -374483662, -524399361, 398389601, 1024837051
    .word 304883, -4038041, -20872102, 15960913
    .word 9759830, -129264648, -668151939, 510936319
    .word 11671680, 7947394, 13055322, 20458028
    .word 373630582, 254409772, 417923346, 654896717
    .word 19301296, -5727320, 10397804, 14230923
    .word 617867733, -183341379, 332851617, 455556359
    .word -4134835, 8952779, 27467040, -12604681
    .word -132363191, 286593878, 879267264, -403497551
    .word -18371037, -32958833, 5540613, -907136
    .word -588088540, -1055069018, 177364566, -29038986
    .word 9498453, -31046979, -14608061, -32601627
    .word 304061842, -993867278, -467629196, -1043634239
    .word -19761286, -19771758, -29800561, -31161645
    .word -632592805, -632928032, -953967291, -997537934
    .word 3555178, 26313428, 2187034, 1467545
    .word 113807372, 842338157, 70010726, 46978643
    .word 26358933, 25677497, 23655405, 17596773
    .word 843794850, 821980910, 757250262, 563303015
    .word -29214251, -24340862, -12457666, 11174161
    .word -935198498, -779192921, -398791348, 357704142
    .word -14226212, 29327478, 12696490, 4004693
    .word -455405552, 938823089, 406436515, 128197121
    .word 2974602, 12836316, -13169702, 15567331
    .word 95222134, 410912587, -421584847, 498337081
    .word 25549926, 27561198, -12693069, -4089578
    .word 817897143, 882281424, -406327003, -130914436
    .word -18142837, -18365907, -26757230, -15437146
    .word -580783465, -587924320, -856545023, -494169635
    .word -24562228, 31697832, 14022741, 13340274
    .word -786279228, 1014702204, 448892095, 427045150
    .word 20962355, -19154833, -25517819, 6716707
    .word 671041093, -613179200, -816869342, 215013361
    .word -17314014, 981197, 11477517, -6808360
    .word -554251413, 31409806, 367415090, -217947331
    .word -13672701, -31216879, 9611374, 2099191
    .word -437686711, -999306070, 307676638, 67198720
    .word -10987428, 21270407, 31173788, 28409166
    .word -351726497, 680902368, 997926653, 909426340
    .word 24343562, 20335857, 14359157, -8076373
    .word 779279353, 650985812, 459661350, -258538612
    .word -16151458, -8335402, 13148148, 7954276
    .word -517035993, -266830576, 420894866, 254630077
    .word 20307421, -26917198, -28490629, -25927821
    .word 650075527, -861665875, -912034111, -829994213
    .word 7207850, -402073, -33066329, -12838405
    .word 230735694, -12871049, -1058510150, -410979459
    .word -7143379, 24199501, 7372270, -1642556
    .word -228671867, 774667712, 235999062, -52581047
    .word -31665067, 2499916, -14334659, -16443079
    .word -1013653340, 80026617, -458877127, -526371283
    .word 2738736, -3134755, -27556010, 11067447
    .word 87671657, -100348907, -882115347, 354288043
    .word -20543093, -31044322, -12082729, -24799630
    .word -657619794, -993782223, -386788969, -793878875
    .word -11032631, -3614889, -4758657, -20467807
    .word -353173523, -115718824, -152332808, -655209759
    .word -1170875, 26853751, 18783226, 30236060
    .word -37481726, 859634827, 601283420, 967908364
    .word -3846487, 24319285, 16617343, 14643686
    .word -123132675, 778502204, 531949774, 468769614
    .word 1376264, 30911496, -645455, 514706
    .word 44056581, 989530234, -20662126, 16476626
    .word 12301667, 887325, -16559156, -7299048
    .word 393797551, 28404802, -530087108, -233655100
    .word -16630380, -16834390, -21373650, -31438804
    .word -532367111, -538897822, -684207354, -1006410271
    .word -26468192, 2222605, -7798949, 26462117
    .word -847292419, 71149415, -249657792, 847097948
    .word -1099066, 18685665, 29163487, -19252082
    .word -35182996, 598160324, 933573455, -616292308
    .word 3193774, 32164943, 28641492, -8432071
    .word 102238207, 1029655232, 916863496, -269925118
    .word -29558463, -29556447, -18298541, -14449119
    .word -946217317, -946152781, -585767818, -462541189
    .word -1746347, -11402260, -17669837, 13233750
    .word -55903576, -365005984, -565641920, 423635134
    .word 8198915, 7253882, -25719613, -1952656
    .word 262461392, 232209258, -823329116, -62507882
    .word -18052674, -4641286, 22487680, -5379831
    .word -577897192, -148575560, 719869373, -172217657
    .word 7365026, 7419533, -3304848, 11501470
    .word 235767169, 237512032, -105793877, 368181867
    .word -9899878, -17538222, -2845749, 32877032
    .word -316912148, -561428697, -91097327, 1052450427
    .word -22855678, -3153462, -23744399, 15854358
    .word -731649623, -100947751, -760099113, 507525310
    .word 24619696, 10256093, -27292830, 14986046
    .word 788118878, 328315204, -873690502, 479729147
    .word -15719595, 5377408, -13103011, -26962468
    .word -503211314, 172140093, -419449953, -863115045
    .word 25022367, 5481259, 23566976, -4162972
    .word 801009070, 175464542, 754419497, -133263905
    .word -19587732, -15596621, -21206428, -7204584
    .word -627037042, -499274704, -678854290, -230631144
    .word 9806968, 18206810, 24696406, -18341098
    .word 313937939, 582831351, 790574497, -587130141
    .word -5418303, -25260469, -20709691, 28252370
    .word -173449212, -808631126, -662952883, 904407030
    .word 16354863, 5012508, -2026966, 12674771
    .word 523547337, 160459015, -64886673, 405741253
    .word 598195, -7005072, 4643596, -29154247
    .word 19149252, -224244421, 148649507, -933277667
    .word -16465333, 32804863, 6202306, 27233302
    .word -527083672, 1050140173, 198546499, 871784908
    .word 23295524, 2553827, -32831011, 32250059
    .word 745729851, 81752401, -1050977216, 1032379941
    .word 29356878, -19008308, 12930320, -26230510
    .word 939764234, -608488682, 413921817, -839683809
    .word -2623, -20570680, 29665077, -11184068
    .word -83967, -658502901, 949630215, -358021282
    .word 11138017, 6463910, -24116799, -22662339
    .word 356547110, 206920894, -772020279, -725460509
    .word -24026862, -21287756, 5913482, -3835488
    .word -769141240, -681457739, 189300745, -122780578
    .word -23705316, 1772133, 25310392, -8974296
    .word -758847999, 56729030, 810229247, -287282674
    .word -1510965, 25289768, 14581462, 29401542
    .word -48368592, 809569037, 466777716, 941194006
    .word 22982350, -5040527, -25082171, -7482719
    .word 735704612, -161355952, -802923499, -239534725
    .word -7798479, 13779797, -32521037, -5838920
    .word -249642746, 441115039, -1041054414, -186913887
    .word 23142834, 1567600, 20225799, 21835131
    .word 740841981, 50181576, 647462666, 698980156
    .word -9713052, -346550, -19203355, -9373409
    .word -310931526, -11093662, -614732473, -300058968
    .word 10117834, 31141196, 2936360, 2797958
    .word 323889295, 996883327, 93997942, 89567455
    .word 17658362, 20559396, -1044740, -6027458
    .word 565274585, 658141681, -33443927, -192949313
    .word -8865853, -5115963, -29190678, -22412261
    .word -283811227, -163770788, -934443886, -717455081
    .word -2201870, 667658, -17284178, 27534675
    .word -70485652, 21372883, -553296311, 881432377
    .word 3766309, -4796520, -8029172, 7423534
    .word 120566039, -153544868, -257027626, 237640111
    .word 18511012, 19051683, -4375858, 16877930
    .word 592569381, 609877191, -140078752, 540291613
    .word 27869668, 24929057, -30158424, 30811069
    .word 892156080, 798022057, -965423102, 986315393
    .word 29424860, -25638676, 25449698, -28641232
    .word 941940455, -820738183, 814688672, -916855173
    .word 5493254, -28910214, -5550727, -14580277
    .word 175848523, -925465750, -177688333, -466739782
    .word 15879688, -1904093, 11387165, -19912933
    .word 508336167, -60953297, 364522767, -637447287
    .word -25538364, -19935678, 7237580, 32007459
    .word -817527023, -638175393, 231687403, 1024613898
    .word 11277241, -29734384, 21535699, 30661141
    .word 361003910, -951848851, 689394822, 981515939
    .word -27058990, 29437643, -5971916, 20532101
    .word -866204881, 942349661, -191171318, 657267921
    .word 7383099, -28283466, -11786006, -27521623
    .word 236345717, -905402467, -377290354, -881014560
    .word 23582533, -21442030, 3855360, 1737209
    .word 754917504, -686396316, 123416715, 55611053
    .word 20773769, -21683746, 20488910, 32946169
    .word 665004130, -694134061, 655885303, 1054663622
    .word -9856782, 11826580, 29259027, 7976417
    .word -315532571, 378589198, 936631855, 255338848
    .word 14234420, 27895294, -32821771, -29543890
    .word 455668304, 892976412, -1050681427, -945750810
    .word -2928775, 12339080, -32763104, 27402521
    .word -93755133, 394995206, -1048803396, 877201900
    .word 8243423, 21730286, 16254043, -352911
    .word 263886170, 695623887, 520319915, -11297289
    .word -6010331, 19443892, -16838840, -31182967
    .word -192401049, 622432476, -539040274, -998220488
    .word -25828740, -20434156, 5410001, -27622297
    .word -826822459, -654132533, 173183451, -884237308
    .word 32720449, 7805704, 11243871, 30625586
    .word 1047437936, 249874031, 359935679, 980377762
    .word -26226106, 14142884, 21462165, -31906913
    .word -839542829, 452738079, 687040872, -1021395247
    .word 11379641, 7551110, 4095899, 29709354
    .word 364281911, 241724038, 131116782, 951047598
    .word 18548578, -10511696, 23000956, -25892537
    .word 593771933, -336497496, 736300222, -828864711
    .word -14469116, -7998119, -1628658, 29780945
    .word -463181327, -256033566, -52136148, 953339349
    .word 15850892, -25612124, -17774813, -3180804
    .word 507414357, -819888208, -569002382, -101823015
    .word 19026807, 10108559, -17102970, -31293150
    .word 609080867, 323592386, -547495531, -1001747636
    .word 32362751, -13565386, 1903205, 14001650
    .word 1035987406, -434251373, 60924870, 448216935
    .word 33208654, 22345325, 27775133, 8071104
    .word 1063066219, 715312345, 889129852, 258369942
    .word -33258910, -8734086, 4053213, 22858720
    .word -1064675000, -279593138, 129750330, 731747003
    .word -31297240, 7083463, 25350269, 21175417
    .word -1001878564, 226753852, 811505778, 677861574
    .word 16208428, -24522820, -32546516, 9407527
    .word 518859700, -785017710, -1041870041, 301151144
    .word 2000426, -2389673, -27882147, 11188865
    .word 64037082, -76497549, -892555554, 358174842
    .word 30875376, -12277452, 9810899, -12217715
    .word 988373971, -393022387, 314063777, -391110103
    .word -13975032, 15290236, -2445109, 12722912
    .word -447364847, 489466793, -78272151, 407282329
    .word -23159881, 8542004, -2523335, -26343987
    .word -741387685, 273444262, -80776300, -843316403
    .word 7910963, -13088852, -16509647, 9622949
    .word 253243553, -418996699, -528502239, 308047174
    .word 16673621, 17586060, -29097645, 22129221
    .word 533751330, 562960074, -931465739, 708394483
    .word 2886462, 28570366, 23194951, -22638283
    .word 92400621, 914586630, 742510336, -724690435
    .word -24771609, 20791326, 8409973, -31373185
    .word -792981875, 665566160, 269217722, -1004309694
    .word 9872831, 16574710, -16787302, 21159062
    .word 316046327, 530585018, -537390454, 677338022
    .word 28982381, 18143380, -6752156, 13199140
    .word 927775940, 580800847, -216148145, 422527208
    .word 32410217, 5921575, 21858381, -28316118
    .word 1037506875, 189559816, 699724428, -906447714
    .word 29722286, -9098951, -28338676, 20204146
    .word 951461573, -291273095, -907169834, 646769516
    .word 11425138, -6928320, 31147519, -25924980
    .word 365738348, -221787458, 997085737, -829903267
    .word 28111282, -4652738, 27484261, -29110139
    .word 899890560, -148942158, 879818538, -931865694
    .word -22036761, 7310529, -21315607, 25217507
    .word -705434679, 234022626, -682349298, 807255838
    .word 19704304, 460044, 3932728, 27262634
    .word 630768713, 14726801, 125893398, 872723876
    .word -27542092, 13835027, 21537417, 18559021
    .word -881669808, 442883046, 689449818, 594106231
    .word -1843673, -1805984, -13956120, -6879482
    .word -59019149, -57812659, -446759442, -220224069
    .word -28186709, 10911433, -18886158, -26856247
    .word -902305109, 349293766, -604578450, -859714728
    .word -8941965, -9538745, 27796063, -15740603
    .word -286247703, -305351659, 889799857, -503883816
    .word -1473254, -11498396, 21094595, 16522402
    .word -47161398, -368083463, 675274323, 528910549
    .word -26743667, -21284716, -160464, -12502585
    .word -856110848, -681360423, -5136729, -400229282
    .word -4389292, -7428743, 15380598, -4298272
    .word -140508798, -237806860, 492359436, -137595091
    .word 177147, 24302610, -165506, -7279922
    .word 5670781, 777968409, -5298132, -233042843
    .word 2671513, 15520351, 6680973, 21853276
    .word 85519733, 496833170, 213869454, 699561008
    .word -27037154, -1693356, -2877569, -7717858
    .word -865505873, -54207242, -92115940, -247061929
    .word 3292857, 30495959, 6132580, 23199231
    .word 105410025, 976228179, 196314450, 742647347
    .word 6051517, 22140686, -24292029, -1466406
    .word 193719483, 708761498, -777629693, -46942182
    .word 16428583, -6027275, 27047551, -7663946
    .word 525907241, -192943455, 865838699, -245336113
    .word -967902, -13933484, -32478228, 30834221
    .word -30984210, -446034824, -1039684024, 987056528
    .word -5228300, 3140091, 31888193, -18163044
    .word -167366889, 100519722, 1020795987, -581430325
    .word -15271150, -1582561, -9422259, -23835911
    .word -488855817, -50660504, -301622741, -763028570
    .word 16322482, -20521811, 22712566, -11776558
    .word 522510765, -656938520, 727068362, -376987907
    .word -29730154, 3997975, 33052478, -10614352
    .word -951713442, 127982067, 1058066756, -339783691
    .word -11208933, -10753583, 22909001, -19789522
    .word -358817253, -344240716, 733356584, -633496688
    .word -17918215, -25986141, -12335290, 6143275
    .word -573592927, -831861136, -394873881, 196656815
    .word 6942211, 20599610, 14380472, 8864226
    .word 222232133, 659429000, 460343680, 283759143
    .word -32898783, 1737224, 18111641, 4963539
    .word -1053146714, 55611533, 579784827, 158891433
    .word -29882334, 17257299, 28343546, 31083070
    .word -956584986, 552435868, 907325731, 995022613
    .word 12041581, -14826279, 1942479, -9946880
    .word 385471750, -474614730, 62182099, -318416763
    .word -31351166, -5086117, -2414333, 11549803
    .word -1003604828, -162815366, -77286958, 369729089
    .word -21506476, 22917301, -21091150, 1850264
    .word -688459343, 733622282, -675164042, 59230138
    .word -16590797, -2827420, -17924049, 6739614
    .word -531099991, -90510585, -573779684, 215746654
    .word -29447345, -6279076, -13900836, -32781037
    .word -942660238, -201004039, -444989705, -1049377462
    .word -11900907, 386323, -17779571, 28149328
    .word -380968533, 12366865, -569154694, 901108478
    .word -2939617, -27509973, -20488484, 22509823
    .word -94102204, -880641623, -655871666, 720578209
    .word 7454658, -25264017, -12038510, -26173449
    .word 238636444, -808744703, -385373442, -837857188
    .word -5026161, 25459442, 11296488, -32397122
    .word -160896072, 815000594, 361620040, -1037087681
    .word 2853536, 29723195, -9232960, -29166933
    .word 91346603, 951490672, -295562954, -933683767
    .word -6529561, -23275430, -12525904, 2671537
    .word -209022495, -745086608, -400975764, 85520501
    .word 24677908, 16921915, -29531497, -9279355
    .word 789982344, 541699648, -945354089, -297048138
    .word 10143196, 4644048, -13171879, -28253206
    .word 324701176, 148663976, -421654536, -904433792
    .word 30620377, -21170457, -23409123, 32396552
    .word 980211013, -677702796, -749366351, 1037069435
    .word -9002591, -9342191, 23708670, 33329299
    .word -288188445, -299059626, 758955366, 1066928273
    .word -6981779, 5006694, 31195124, 5143563
    .word -223498772, 160272899, 998609655, 164654312
    .word 29240561, -17610982, -26351493, 19064027
    .word 936040726, -563757870, -843556683, 610272343
    .word 12639443, 2380129, 29312255, -28142970
    .word 404610343, 76192029, 938335775, -900904948
    .word 24000842, -30307282, 15289023, 33500267
    .word 768308295, -970188303, 489427963, 1072401253
    .word 6523245, -26103872, -14175503, 26587178
    .word 208820309, -835629908, -453782269, 851101366
    .word -15239465, 4117340, 30646780, -25666673
    .word -487841526, 131803146, 981056219, -821634415
    .word 12045580, -23761863, 1791870, 5352525
    .word 385599765, -760658166, 57360845, 171343545
    .word -11409680, -30546934, 33382988, -23034211
    .word -365243511, -977859976, 1068646950, -737364772
    .word -3142296, 4668202, -15134658, -20692184
    .word -100590308, 149437187, -484486473, -662392453
    .word 21692506, -8233289, -17953205, -8734556
    .word 694414484, -263561763, -574713018, -279608183
    .word -10039274, 15702310, 21418956, 29280253
    .word -321374454, 502657991, 685657677, 937311336
    .word -21662270, 30473185, -17355965, 611035
    .word -693446577, 975499144, -555594336, 19560283
    .word 7015787, -5557655, -18988608, 22299877
    .word 224587427, -177910110, -607858051, 713857476
    .word 31803961, -17912675, -2769254, 15546470
    .word 1018099576, -573415583, -88648591, 497669285
    .word 24765943, 30757993, 22166431, -32171891
    .word 792800496, 984616339, 709585639, -1029877649
    .word -33453647, 26659087, 32020910, 16229292
    .word -1070908867, 853403297, 1025044487, 519527593
    .word -9749020, 13893768, 3693447, -2582231
    .word -312082924, 444763447, 118233601, -82661662
    .word -26711314, 31103325, -18540261, 27984221
    .word -855075173, 995671011, -593505691, 895823119
    .word -19328803, -19994688, -7606955, 13998903
    .word -618748279, -640064405, -243511733, 448128999
    .word 3157831, -14216993, -31404157, 23171545
    .word 101087610, -455110436, -1005301161, 741761070
    .word -3090009, 22526217, 13826251, 7136761
    .word -98916511, 721103009, 442602111, 228460013
    .word 2703418, 9955569, -29044120, 2198223
    .word 86541067, 318694913, -929752312, 70368905
    .word -6098735, 4146182, 25994382, 22616975
    .word -195231013, 132726428, 832124945, 724008329
    .word -4054750, -19609603, 23654520, -9906399
    .word -129799532, -627737171, 757221932, -317120896
    .word -19960636, -30701538, 17447073, -19842852
    .word -638974342, -982809117, 558510860, -635203873
    .word 6996860, 32821253, 16402245, 15270232
    .word 223981541, 1050664845, 525064116, 488826430
    .word 14262367, -6845090, 19676049, 4656316
    .word 456562936, -219123122, 629864222, 149056696
    .word -20363827, -9333523, 19798839, 21177481
    .word -651881180, -298782149, 633794941, 677927646
    .word 19216934, 4075596, 919174, 17081299
    .word 615167160, 130466848, 29424343, 546801805
    .word -28401000, -29411841, 20547530, 24076523
    .word -909164933, -941523694, 657761830, 770730975
    .word -14725357, -14459458, 14283699, -11734104
    .word -471384043, -462872158, 457245810, -375628882
    .word 18765088, -22797635, -13581440, -28781846
    .word 600702791, -729791567, -434765289, -921356469
    .word 4382789, -9785434, 20186244, -7137985
    .word 140300626, -313248598, 646196443, -228499195
    .word 30985256, -16240168, -12885140, -16685817
    .word 991891419, -519875752, -412475527, -534141745
    .word -18116569, -17575245, 7033848, 13894807
    .word -579942581, -562613867, 225165591, 444796707
    .word -17155612, 12480719, -9487310, -26986639
    .word -549180692, 399529314, -303705136, -863888801
    .word 2349472, 14944177, -31717528, 21459923
    .word 75210646, 478388848, -1015332707, 686969101
    .word -22915250, -25688384, -6785411, -10632666
    .word -733556626, -822329422, -217212694, -340369954
    .word -25941790, 6993578, 2913624, 2548564
    .word -830441384, 223876479, 93270123, 81583924
    .word -30596304, 5551717, 18165576, -17345617
    .word -979440395, 177720024, 581511379, -555263079
    .word 3008913, -13785090, -7352091, 25214758
    .word 96320488, -441284477, -235353097, 807167838
    .word 28923303, 7765606, -4551014, -2628809
    .word 925884751, 248590425, -145685798, -84152704
    .word -7918095, 29778510, -25335912, 1662884
    .word -253471860, 953261401, -811046186, 53231781
    .word -14732436, 19232968, 29591019, 18890207
    .word -471610654, 615680436, 947259491, 604708066
    .word 25366344, 17038004, 30889138, -23940600
    .word 812020367, 545415857, 988814516, -766379845
    .word 13955753, 3501118, 24514400, 5128888
    .word 446747693, 112076818, 784748172, 164184540
    .word 23759927, -13795661, -16136837, -26049610
    .word 760596191, -441622873, -516567949, -833892888
    .word -9566035, 17689002, 699332, 25823001
    .word -306225258, 566255424, 22386822, 826638744
    .word 8025765, -9070694, 23646193, 20790479
    .word 256918563, -290368540, 756955370, 665539046
    .word -22491035, 10270491, 31157486, -12711841
    .word -719976773, 328776109, 997404798, -406927927
    .word -27386814, -19762397, 1643136, -30790562
    .word -876699092, -632628370, 52599614, -985658928
    .word -33456340, 6809013, 28347898, 11294477
    .word -1070995074, 217968235, 907465046, 361555664
    .word -12816753, -15147776, -3569308, -2919112
    .word -410286341, -484906403, -114259697, -93445803
    .word -28277307, 24223263, 31320140, 8723165
    .word -905205307, 775428375, 1002611632, 279243538
    .word -9176862, 32293995, 16233557, 12307751
    .word -293767160, 1033786408, 519664123, 393992310
    .word -25741276, 20228194, -31498073, 5311285
    .word -824022586, 647539334, -1008307574, 170023382
    .word 5864052, 32528109, 9126720, 1256034
    .word 187718406, 1041280801, 292162029, 40207812
    .word 24483668, 28706232, -15929390, 10442058
    .word 783764387, 918935935, -509927213, 334268264
    .word -11591786, 31860689, -32822249, -32346279
    .word -371073037, 1019915537, -1050696729, -1035460109
    .word 13718581, 16424358, -24762566, 23705369
    .word 439155409, 525771992, -792692393, 758849696
    .word -1969190, 13316829, -11894140, 12644722
    .word -63037164, 426294635, -380751910, 404779333
    .word 31543942, 17303472, -31465645, 15226857
    .word 1009775920, 553913945, -1007269498, 487437922
    .word 25344239, 5471222, -8190996, 297939
    .word 811312748, 175143241, -262207891, 9537541
    .word -13383471, -7939737, -23924142, 13575791
    .word -428427961, -254164658, -765852996, 434584455
    .word 10662472, 13428176, 19452782, 194980
    .word 341324096, 429859045, 622717061, 6241646
    .word -27907653, 18045447, 28373158, 24208483
    .word -893372045, 577665843, 908273662, 774955242
    .word 342221, -13866709, 3869878, -20470053
    .word 10955084, -443897241, 123881461, -655281658
    .word 18402333, -4381870, 19243258, 5993065
    .word 589090379, -140271207, 616009836, 191848334
    .word -32314768, 19101795, -12040576, 16728864
    .word -1034451388, 611481362, -385439578, 535519753
    .word -1461987, 14589866, 16964236, 27405973
    .word -46800722, 467046743, 543054416, 877312404
    .word -14570097, 26330622, -6835633, -31400902
    .word -466413903, 842888566, -218820387, -1005196963
    .word 21337341, -2212462, 26705376, 30640200
    .word 683045040, -70824720, 854885088, 980845582
    .word -20497972, -7320031, -11282960, -21740909
    .word -656175393, -234326802, -361186985, -695963947
    .word -7567255, -18052184, -12153978, -33411997
    .word -242240868, -577881506, -389069772, -1069575578
    .word 17717229, -28750549, 8044269, -10458174
    .word 567159019, -920354598, 257510907, -334784165
    .word -10383090, 13938350, -23539464, -14990161
    .word -332380596, 446190593, -753538791, -479860875
    .word -2062927, -28913228, -19852772, -13280817
    .word -66037847, -925562233, -635521429, -425141829
    .word 11886296, 19912699, -6591942, -7123710
    .word 380500810, 637439796, -211019418, -228042228
    .word 26970784, 14443128, -26963360, 17834631
    .word 863381255, 462349407, -863143600, 570917260
    .word 6482262, 33538005, -16760418, -33426752
    .word 207508373, 1073609311, -536529851, -1070047911
    .word -16969522, 13849232, 3629809, -29587617
    .word -543223630, 443337773, 116196439, -947150587
    .word -23742690, 6256922, -20834416, 7528154
    .word -760044405, 200294851, -666945545, 240989177
    .word 7848489, 32691529, -12944962, 11682893
    .word 251243652, 1046512157, -414390532, 373989529
    .word -25049099, 7892581, 11907430, 21997482
    .word -801864808, 252655113, 381177346, 704177291
    .word -27700230, 30912770, -24072734, -13527025
    .word -886732078, 989571017, -770609682, -433023371
.Lwntt_bottom0:
    .word 19587732, 627037042
    .word -21315505, -682346032
    .word 18539412, 593478513
    .word -21315505, -682346032
    .word -18539412, -593478513
    .word 21315505, 682346032
    .word -19587732, -627037042
    .word 21315505, 682346032
.Lwntt_constants1:
    .word 67043329, 67043329, 67043329, 67043329
    .word 4227923969, 4227923969, 4227923969, 4227923969
    .word 26852250, 26852250, 26852250, 26852250
    .word 860111940, 860111940, 860111940, 860111940
    .word 32, 32, 32, 32
    .word 67108863, 67108863, 67108863, 67108863
    .word 65535, 65535, 65535, 65535
.Lwntt_f1_1024:
    .word 1, 32
    .word 23996585, 768641335
    .word 274619, 8796398
    .word 28238718, 904522285
    .word -8149964, -261053779
    .word -13366988, -428161736
    .word -27511709, -881235256
    .word -5484835, -175686286
    .word 8817797, 282445325
    .word 22569778, 722938880
    .word -3405808, -109092390
    .word 1141861, 36575269
    .word 21895727, 701348164
    .word 15076226, 482910817
    .word 561661, 17990721
    .word 24368828, 780564755
    .word -23917870, -766119993
    .word 12162410, 389577561
    .word 443929, 14219614
    .word -2735661, -87626724
    .word 26565929, 850940712
    .word 23056615, 738532893
    .word -12119071, -388189357
    .word 11433938, 366243670
    .word -29264060, -937365302
    .word 2305907, 73861153
    .word 16954090, 543061205
    .word 21632028, 692901547
    .word 24215976, 775668709
    .word -9398700, -301052392
    .word 5222976, 167298607
    .word -27515458, -881355341
    .word 3465518, 111004978
    .word -15078899, -482996437
    .word 17032487, 545572361
    .word -20948796, -671016752
    .word 32613110, 1044639660
    .word -16390563, -525010714
    .word -4579362, -146682827
    .word -4998095, -160095381
    .word 18952304, 607066557
    .word 6223812, 199356665
    .word 22098577, 707845709
    .word -25601898, -820061565
    .word -5980588, -191565889
    .word -757961, -24278461
    .word -22665459, -726003665
    .word 19044686, 610025671
    .word 4022568, 128848002
    .word -17470656, -559607475
    .word 669659, 21450035
    .word -19370166, -620451212
    .word 1233474, 39509751
    .word 3236093, 103656201
    .word 32498298, 1040962085
    .word 33297672, 1066567057
    .word -23771360, -761427090
    .word -342000, -10954698
    .word 8876219, 284316657
    .word 8005929, 256440154
    .word 17029779, 545485621
    .word 28328154, 907387035
    .word 26421477, 846313730
    .word 9599482, 307483696
    .word 8267909, 264831709
    .word -10592251, -339283358
    .word -31521572, -1009676301
    .word -24462046, -783550647
    .word 10929425, 350083473
    .word -1044674, -33462245
    .word 32011403, 1025366215
    .word -8924415, -285860436
    .word 17051990, 546197067
    .word 22012039, 705073786
    .word 25041147, 802099993
    .word 29422185, 942430248
    .word 6405805, 205186134
    .word 30141422, 965468330
    .word 5853664, 187500351
    .word -30403438, -973861038
    .word 29454583, 943467997
    .word 13323551, 426770394
    .word 10485027, 335848836
    .word 10571894, 338631298
    .word 10735821, 343882089
    .word -1360630, -43582721
    .word 30034424, 962041047
    .word -22377453, -716778464
    .word 17934231, 574456376
    .word -15185938, -486425033
    .word 10591320, 339253537
    .word 16129494, 516648340
    .word -30078256, -963445042
    .word -20190915, -646740853
    .word 12764981, 408878681
    .word 9638560, 308735415
    .word 11773816, 377130398
    .word -5963609, -191022030
    .word 14948421, 478817060
    .word 14100841, 451667987
    .word -9651400, -309146696
    .word 3214868, 102976337
    .word 33152086, 1061903752
    .word -29764309, -953388918
    .word -23199650, -743114487
    .word 10855080, 347702108
    .word -4171809, -133628382
    .word -3366136, -107821645
    .word -21609819, -692190165
    .word -11481932, -367780980
    .word 7469132, 239245859
    .word 25165620, 806087022
    .word -25090047, -803666322
    .word -3041198, -97413465
    .word -26609105, -852323695
    .word -12004209, -384510180
    .word 21838360, 699510625
    .word 3658888, 117198866
    .word 1675803, 53678115
    .word 21791949, 698024022
    .word 21933801, 702567723
    .word -5434096, -174061051
    .word -2353857, -75397053
    .word 11450787, 366783365
    .word 17922735, 574088144
    .word 3371737, 108001052
    .word 4607759, 147592419
    .word 7626384, 244282842
    .word 2377275, 76147161
    .word -16606935, -531941386
    .word -23054577, -738467613
    .word -24470869, -783833258
    .word 11892952, 380946476
    .word -10448267, -334671367
    .word 14813053, 474481049
    .word 27759269, 889164920
    .word 24771403, 793459747
    .word -6073763, -194550404
    .word 12456814, 399007698
    .word 260894, 8356769
    .word -8058359, -258119554
    .word -22869315, -732533434
    .word -12286589, -393555173
    .word 2471419, 79162714
    .word 25877321, 828883716
    .word 18994894, 608430770
    .word 12271686, 393077811
    .word -14460788, -463197550
    .word -28881209, -925102094
    .word -29633115, -949186606
    .word 31172987, 998510677
    .word -30090836, -963847995
    .word -1119728, -35866321
    .word -22732260, -728143387
    .word 29166491, 934240042
    .word 29070895, 931177980
    .word 6076299, 194631635
    .word -32459986, -1039734903
    .word 25739600, 824472336
    .word 19171835, 614098416
    .word 3905943, 125112354
    .word -29513834, -945365883
    .word 19940046, 638705198
    .word 9593551, 307293719
    .word 17509741, 560859418
    .word -30317644, -971112946
    .word 25921141, 830287327
    .word -25265771, -809294987
    .word -21722954, -695814024
    .word -12561381, -402357113
    .word -20490106, -656324324
    .word -13481802, -431839376
    .word -25816644, -826940154
    .word -25226071, -808023345
    .word 24039785, 770025086
    .word 28793621, 922296538
    .word 25110285, 804314571
    .word -15946848, -510797955
    .word 19752120, 632685688
    .word 29842697, 955899786
    .word 32822877, 1051358766
    .word -4929517, -157898740
    .word 11204800, 358904087
    .word -129855, -4159422
    .word 30343416, 971938456
    .word 6400783, 205025273
    .word -3846235, -123199830
    .word -32416374, -1038337954
    .word 18438930, 590622531
    .word -4900228, -156960575
    .word 31964958, 1023878522
    .word -2013444, -64493189
    .word 605045, 19380366
    .word -23643573, -757333909
    .word 23483593, 752209544
    .word -29090024, -931790706
    .word 8922899, 285811877
    .word 8652797, 277160164
    .word 30968860, 991972228
    .word 5749596, 184166920
    .word -10049297, -321891847
    .word 10862645, 347944424
    .word -23341216, -747649027
    .word -4216600, -135063096
    .word 4245657, 135993828
    .word 13903088, 445333706
    .word -12454956, -398948184
    .word 1580251, 50617462
    .word -18046171, -578041957
    .word -4519248, -144757298
    .word 21445831, 686937419
    .word -32303393, -1034719028
    .word 11427384, 366033737
    .word -19232316, -616035700
    .word 12622864, 404326492
    .word -20015642, -641126635
    .word 2962871, 94904551
    .word 5824325, 186560585
    .word 22830405, 731287097
    .word 17607222, 563981859
    .word -28007398, -897112809
    .word -21275720, -681488546
    .word -18841824, -603527742
    .word -24914988, -798058959
    .word 14223835, 455607643
    .word -22148477, -709444070
    .word -10133662, -324594166
    .word -20668396, -662035181
    .word 5418683, 173567353
    .word 21035345, 673789027
    .word -20423707, -654197479
    .word -15991401, -512225044
    .word -27175151, -870454873
    .word -3371732, -108000892
    .word -18711492, -599353041
    .word -6253289, -200300851
    .word 4729657, 151496968
    .word -24142885, -773327511
    .word 23262966, 745142579
    .word 20998982, 672624274
    .word 27726202, 888105742
    .word -12506077, -400585655
    .word 30992508, 992729704
    .word 22255020, 712856779
    .word -19062098, -610583400
    .word -18534260, -593676073
    .word -4119013, -131937259
    .word 2547411, 81596835
    .word -4184159, -134023969
    .word -29676706, -950582881
    .word 6055310, 193959331
    .word -251774, -8064644
    .word 27487703, 880466313
    .word -20251907, -648694505
    .word -31075269, -995380645
    .word 20908762, 669734412
    .word 19007570, 608836798
    .word 17399473, 557327393
    .word -19643452, -629204913
    .word -19225372, -615813275
    .word -24806790, -794593238
    .word 9725482, 311519638
    .word -9116662, -292018354
    .word -2956015, -94684944
    .word -9566931, -306441046
    .word -17255753, -552723857
    .word 32952563, 1055512774
    .word -1052729, -33720257
    .word 25436735, 814771183
    .word -8550603, -273886759
    .word 32193797, 1031208528
    .word -32490361, -1040707853
    .word 24543113, 786147326
    .word -9007494, -288521563
    .word 5197919, 166495999
    .word 1671998, 53556236
    .word 27800122, 890473494
    .word -17341559, -555472333
    .word 16700301, 534932019
    .word -32802164, -1050695302
    .word -13046584, -417898786
    .word -21704418, -695220292
    .word 22693593, 726904833
    .word -25445326, -815046364
    .word 12125543, 388396664
    .word 22114218, 708346710
    .word -3571655, -114404682
    .word -1437865, -46056657
    .word -421175, -13490774
    .word 20159375, 645730587
    .word -12914800, -413677576
    .word -22532379, -721740942
    .word 9686229, 310262314
    .word 11704783, 374919182
    .word 11400347, 365167708
    .word 30437101, 974939307
    .word 29558480, 946795951
    .word -20803556, -666364529
    .word -17882884, -572811666
    .word -21507758, -688921020
    .word 11171383, 357833698
    .word 11247369, 360267626
    .word -28706963, -919520772
    .word -11982948, -383829163
    .word 13498355, 432369589
    .word 9563824, 306341525
    .word 12048006, 385913054
    .word -14630519, -468634252
    .word 23073564, 739075791
    .word 21166380, 677986246
    .word -27081661, -867460268
    .word 33484920, 1072564851
    .word -22176189, -710331721
    .word -716831, -22961015
    .word 12029382, 385316504
    .word -16198445, -518856928
    .word 3862312, 123714797
    .word -8844976, -283315903
    .word -28248981, -904851022
    .word -18654474, -597526681
    .word 10772009, 345041237
    .word -25183187, -806649716
    .word -21509225, -688968010
    .word 5928913, 189910673
    .word 10641270, 340853500
    .word -22128947, -708818499
    .word 10301678, 329975933
    .word -20825646, -667072100
    .word 9156869, 293306236
    .word 13101471, 419656887
    .word -10976221, -351582409
    .word 32613764, 1044660609
    .word -10762959, -344751354
    .word -26108523, -836289412
    .word 26208002, 839475852
    .word -14701161, -470897005
    .word -20153570, -645544645
    .word -2946937, -94394164
    .word 7655778, 245224369
    .word -4867644, -155916868
    .word 10344471, 331346648
    .word 29409295, 942017365
    .word 28345161, 907931791
    .word -23444380, -750953502
    .word -12988215, -416029152
    .word 32779308, 1049963195
    .word 28574373, 915273744
    .word -19957849, -639275451
    .word -20703918, -663172996
    .word -12388781, -396828514
    .word -12698068, -406735372
    .word -13876005, -444466202
    .word -6064815, -194263788
    .word -5883393, -188452609
    .word -23051467, -738367995
    .word -14316696, -458582099
    .word -5605235, -179542852
    .word -14796277, -473943693
    .word 10803375, 346045930
    .word 23290569, 746026739
    .word 10644217, 340947896
    .word 32138282, 1029430312
    .word 15083923, 483157362
    .word -2094989, -67105179
    .word -7275257, -233035795
    .word -24978042, -800078659
    .word -32597883, -1044151920
    .word 26247308, 840734874
    .word 29516477, 945450541
    .word -19955125, -639188198
    .word -21252153, -680733665
    .word -1803244, -57760214
    .word 10871401, 348224890
    .word -23036042, -737873913
    .word -13212480, -423212647
    .word 6663113, 213428039
    .word -13079640, -418957612
    .word 3850550, 123338045
    .word -4262656, -136538328
    .word 26805462, 858613261
    .word -29803724, -954651431
    .word -1311893, -42021612
    .word -19276836, -617461733
    .word 20106279, 644029854
    .word 22875685, 732737473
    .word 11742919, 376140727
    .word 3725057, 119318344
    .word -22495368, -720555433
    .word 24314401, 778821388
    .word -14957416, -479105181
    .word 16136464, 516871598
    .word 20056668, 642440750
    .word 16690303, 534611770
    .word -2584503, -82784939
    .word -9910857, -317457436
    .word -32948563, -1055384649
    .word -18654399, -597524279
    .word 346001, 11082855
    .word -4586762, -146919858
    .word 18051426, 578210282
    .word -1928426, -61769953
    .word 13767105, 440977996
    .word -7163923, -229469624
    .word 1199027, 38406370
    .word -29924161, -958509182
    .word 25806994, 826631053
    .word 25839187, 827662236
    .word 7620025, 244079155
    .word -1289936, -41318301
    .word -19782602, -633662065
    .word 16016052, 513014647
    .word -23343110, -747709694
    .word 1628472, 52162043
    .word 20463903, 655485008
    .word 30347738, 972076895
    .word 3611190, 115671038
    .word -23722839, -759872900
    .word -3535958, -113261261
    .word -7957753, -254897015
    .word 14327234, 458919645
    .word -5819023, -186390755
    .word 25868152, 828590022
    .word 30512807, 977364267
    .word -25106752, -804201405
    .word -13929532, -446180741
    .word 11870201, 380217733
    .word -22925555, -734334873
    .word 1985781, 63607107
    .word -22135471, -709027471
    .word 2754353, 88225452
    .word -2270119, -72714817
    .word 14828729, 474983172
    .word 18106710, 579981099
    .word -28117538, -900640735
    .word -23031782, -737737460
    .word -28837105, -923689387
    .word -30239869, -968621713
    .word 8126814, 260312255
    .word 13448332, 430767289
    .word -27845215, -891917880
    .word 18664214, 597838666
    .word 2920997, 93563273
    .word 18239087, 584221304
    .word -12156342, -389383195
    .word -7276737, -233083201
    .word -6959472, -222920797
    .word 30269300, 969564426
    .word 938635, 30065681
    .word 23663977, 757987475
    .word -14594940, -467494611
    .word 776464, 24871136
    .word 3509747, 112421689
    .word -33062333, -1059028848
    .word 28313689, 906923702
    .word -866315, -27749178
    .word -7207942, -230879609
    .word 30215636, 967845499
    .word 16464627, 527383079
    .word -31000988, -993001329
    .word 30251024, 968979022
    .word -30233836, -968428468
    .word 32976808, 1056289373
    .word -5858466, -187654165
    .word -20758510, -664921648
    .word -7308441, -234098721
    .word 13007180, 416636625
    .word -27662035, -886050390
    .word 17238629, 552175354
    .word 25132667, 805031496
    .word -8489997, -271945472
    .word -1711690, -54827622
    .word -15676839, -502149221
    .word -21816491, -698810133
    .word 29522394, 945640071
    .word -29932502, -958776355
    .word -5371426, -172053651
    .word 14715294, 471349703
    .word -8312036, -266245153
    .word -4375818, -140163052
    .word -18791821, -601926081
    .word 1865654, 59759286
    .word 2115247, 67754069
    .word -1084392, -34734464
    .word 23613437, 756368614
    .word 11820770, 378634395
    .word -498693, -15973775
    .word -29953550, -959450549
    .word 18948180, 606934460
    .word 260876, 8356192
    .word 29306414, 938721955
    .word -27812457, -890868600
    .word 15763119, 504912879
    .word 15084113, 483163448
    .word -1690211, -54139622
    .word -22140976, -709203803
    .word -23087942, -739536336
    .word 27948853, 895237538
    .word -32877239, -1053100050
    .word 31671429, 1014476413
    .word 10619489, 340155826
    .word -21953948, -703213057
    .word -4318480, -138326442
    .word -32842158, -1051976361
    .word -7212439, -231023654
    .word -9710748, -311047689
    .word -11717094, -375313520
    .word 26592621, 851795691
    .word 7938169, 254269714
    .word 10288416, 329551134
    .word -8853153, -283577823
    .word -12500543, -400408394
    .word 15259149, 488770075
.Lwntt_f1_512:
    .word 1, 32
    .word 274619, 8796398
    .word -8149964, -261053779
    .word -27511709, -881235256
    .word 8817797, 282445325
    .word -3405808, -109092390
    .word 21895727, 701348164
    .word 561661, 17990721
    .word -23917870, -766119993
    .word 443929, 14219614
    .word 26565929, 850940712
    .word -12119071, -388189357
    .word -29264060, -937365302
    .word 16954090, 543061205
    .word 24215976, 775668709
    .word 5222976, 167298607
    .word 3465518, 111004978
    .word 17032487, 545572361
    .word 32613110, 1044639660
    .word -4579362, -146682827
    .word 18952304, 607066557
    .word 22098577, 707845709
    .word -5980588, -191565889
    .word -22665459, -726003665
    .word 4022568, 128848002
    .word 669659, 21450035
    .word 1233474, 39509751
    .word 32498298, 1040962085
    .word -23771360, -761427090
    .word 8876219, 284316657
    .word 17029779, 545485621
    .word 26421477, 846313730
    .word 8267909, 264831709
    .word -31521572, -1009676301
    .word 10929425, 350083473
    .word 32011403, 1025366215
    .word 17051990, 546197067
    .word 25041147, 802099993
    .word 6405805, 205186134
    .word 5853664, 187500351
    .word 29454583, 943467997
    .word 10485027, 335848836
    .word 10735821, 343882089
    .word 30034424, 962041047
    .word 17934231, 574456376
    .word 10591320, 339253537
    .word -30078256, -963445042
    .word 12764981, 408878681
    .word 11773816, 377130398
    .word 14948421, 478817060
    .word -9651400, -309146696
    .word 33152086, 1061903752
    .word -23199650, -743114487
    .word -4171809, -133628382
    .word -21609819, -692190165
    .word 7469132, 239245859
    .word -25090047, -803666322
    .word -26609105, -852323695
    .word 21838360, 699510625
    .word 1675803, 53678115
    .word 21933801, 702567723
    .word -2353857, -75397053
    .word 17922735, 574088144
    .word 4607759, 147592419
    .word 2377275, 76147161
    .word -23054577, -738467613
    .word 11892952, 380946476
    .word 14813053, 474481049
    .word 24771403, 793459747
    .word 12456814, 399007698
    .word -8058359, -258119554
    .word -12286589, -393555173
    .word 25877321, 828883716
    .word 12271686, 393077811
    .word -28881209, -925102094
    .word 31172987, 998510677
    .word -1119728, -35866321
    .word 29166491, 934240042
    .word 6076299, 194631635
    .word 25739600, 824472336
    .word 3905943, 125112354
    .word 19940046, 638705198
    .word 17509741, 560859418
    .word 25921141, 830287327
    .word -21722954, -695814024
    .word -20490106, -656324324
    .word -25816644, -826940154
    .word 24039785, 770025086
    .word 25110285, 804314571
    .word 19752120, 632685688
    .word 32822877, 1051358766
    .word 11204800, 358904087
    .word 30343416, 971938456
    .word -3846235, -123199830
    .word 18438930, 590622531
    .word 31964958, 1023878522
    .word 605045, 19380366
    .word 23483593, 752209544
    .word 8922899, 285811877
    .word 30968860, 991972228
    .word -10049297, -321891847
    .word -23341216, -747649027
    .word 4245657, 135993828
    .word -12454956, -398948184
    .word -18046171, -578041957
    .word 21445831, 686937419
    .word 11427384, 366033737
    .word 12622864, 404326492
    .word 2962871, 94904551
    .word 22830405, 731287097
    .word -28007398, -897112809
    .word -18841824, -603527742
    .word 14223835, 455607643
    .word -10133662, -324594166
    .word 5418683, 173567353
    .word -20423707, -654197479
    .word -27175151, -870454873
    .word -18711492, -599353041
    .word 4729657, 151496968
    .word 23262966, 745142579
    .word 27726202, 888105742
    .word 30992508, 992729704
    .word -19062098, -610583400
    .word -4119013, -131937259
    .word -4184159, -134023969
    .word 6055310, 193959331
    .word 27487703, 880466313
    .word -31075269, -995380645
    .word 19007570, 608836798
    .word -19643452, -629204913
    .word -24806790, -794593238
    .word -9116662, -292018354
    .word -9566931, -306441046
    .word 32952563, 1055512774
    .word 25436735, 814771183
    .word 32193797, 1031208528
    .word 24543113, 786147326
    .word 5197919, 166495999
    .word 27800122, 890473494
    .word 16700301, 534932019
    .word -13046584, -417898786
    .word 22693593, 726904833
    .word 12125543, 388396664
    .word -3571655, -114404682
    .word -421175, -13490774
    .word -12914800, -413677576
    .word 9686229, 310262314
    .word 11400347, 365167708
    .word 29558480, 946795951
    .word -17882884, -572811666
    .word 11171383, 357833698
    .word -28706963, -919520772
    .word 13498355, 432369589
    .word 12048006, 385913054
    .word 23073564, 739075791
    .word -27081661, -867460268
    .word -22176189, -710331721
    .word 12029382, 385316504
    .word 3862312, 123714797
    .word -28248981, -904851022
    .word 10772009, 345041237
    .word -21509225, -688968010
    .word 10641270, 340853500
    .word 10301678, 329975933
    .word 9156869, 293306236
    .word -10976221, -351582409
    .word -10762959, -344751354
    .word 26208002, 839475852
    .word -20153570, -645544645
    .word 7655778, 245224369
    .word 10344471, 331346648
    .word 28345161, 907931791
    .word -12988215, -416029152
    .word 28574373, 915273744
    .word -20703918, -663172996
    .word -12698068, -406735372
    .word -6064815, -194263788
    .word -23051467, -738367995
    .word -5605235, -179542852
    .word 10803375, 346045930
    .word 10644217, 340947896
    .word 15083923, 483157362
    .word -7275257, -233035795
    .word -32597883, -1044151920
    .word 29516477, 945450541
    .word -21252153, -680733665
    .word 10871401, 348224890
    .word -13212480, -423212647
    .word -13079640, -418957612
    .word -4262656, -136538328
    .word -29803724, -954651431
    .word -19276836, -617461733
    .word 22875685, 732737473
    .word 3725057, 119318344
    .word 24314401, 778821388
    .word 16136464, 516871598
    .word 16690303, 534611770
    .word -9910857, -317457436
    .word -18654399, -597524279
    .word -4586762, -146919858
    .word -1928426, -61769953
    .word -7163923, -229469624
    .word -29924161, -958509182
    .word 25839187, 827662236
    .word -1289936, -41318301
    .word 16016052, 513014647
    .word 1628472, 52162043
    .word 30347738, 972076895
    .word -23722839, -759872900
    .word -7957753, -254897015
    .word -5819023, -186390755
    .word 30512807, 977364267
    .word -13929532, -446180741
    .word -22925555, -734334873
    .word -22135471, -709027471
    .word -2270119, -72714817
    .word 18106710, 579981099
    .word -23031782, -737737460
    .word -30239869, -968621713
    .word 13448332, 430767289
    .word 18664214, 597838666
    .word 18239087, 584221304
    .word -7276737, -233083201
    .word 30269300, 969564426
    .word 23663977, 757987475
    .word 776464, 24871136
    .word -33062333, -1059028848
    .word -866315, -27749178
    .word 30215636, 967845499
    .word -31000988, -993001329
    .word -30233836, -968428468
    .word -5858466, -187654165
    .word -7308441, -234098721
    .word -27662035, -886050390
    .word 25132667, 805031496
    .word -1711690, -54827622
    .word -21816491, -698810133
    .word -29932502, -958776355
    .word 14715294, 471349703
    .word -4375818, -140163052
    .word 1865654, 59759286
    .word -1084392, -34734464
    .word 11820770, 378634395
    .word -29953550, -959450549
    .word 260876, 8356192
    .word -27812457, -890868600
    .word 15084113, 483163448
    .word -22140976, -709203803
    .word 27948853, 895237538
    .word 31671429, 1014476413
    .word -21953948, -703213057
    .word -32842158, -1051976361
    .word -9710748, -311047689
    .word 26592621, 851795691
    .word 10288416, 329551134
    .word -12500543, -400408394
.Lwntt_f1_256:
    .word 1, 32
    .word -8149964, -261053779
    .word 8817797, 282445325
    .word 21895727, 701348164
    .word -23917870, -766119993
    .word 26565929, 850940712
    .word -29264060, -937365302
    .word 24215976, 775668709
    .word 3465518, 111004978
    .word 32613110, 1044639660
    .word 18952304, 607066557
    .word -5980588, -191565889
    .word 4022568, 128848002
    .word 1233474, 39509751
    .word -23771360, -761427090
    .word 17029779, 545485621
    .word 8267909, 264831709
    .word 10929425, 350083473
    .word 17051990, 546197067
    .word 6405805, 205186134
    .word 29454583, 943467997
    .word 10735821, 343882089
    .word 17934231, 574456376
    .word -30078256, -963445042
    .word 11773816, 377130398
    .word -9651400, -309146696
    .word -23199650, -743114487
    .word -21609819, -692190165
    .word -25090047, -803666322
    .word 21838360, 699510625
    .word 21933801, 702567723
    .word 17922735, 574088144
    .word 2377275, 76147161
    .word 11892952, 380946476
    .word 24771403, 793459747
    .word -8058359, -258119554
    .word 25877321, 828883716
    .word -28881209, -925102094
    .word -1119728, -35866321
    .word 6076299, 194631635
    .word 3905943, 125112354
    .word 17509741, 560859418
    .word -21722954, -695814024
    .word -25816644, -826940154
    .word 25110285, 804314571
    .word 32822877, 1051358766
    .word 30343416, 971938456
    .word 18438930, 590622531
    .word 605045, 19380366
    .word 8922899, 285811877
    .word -10049297, -321891847
    .word 4245657, 135993828
    .word -18046171, -578041957
    .word 11427384, 366033737
    .word 2962871, 94904551
    .word -28007398, -897112809
    .word 14223835, 455607643
    .word 5418683, 173567353
    .word -27175151, -870454873
    .word 4729657, 151496968
    .word 27726202, 888105742
    .word -19062098, -610583400
    .word -4184159, -134023969
    .word 27487703, 880466313
    .word 19007570, 608836798
    .word -24806790, -794593238
    .word -9566931, -306441046
    .word 25436735, 814771183
    .word 24543113, 786147326
    .word 27800122, 890473494
    .word -13046584, -417898786
    .word 12125543, 388396664
    .word -421175, -13490774
    .word 9686229, 310262314
    .word 29558480, 946795951
    .word 11171383, 357833698
    .word 13498355, 432369589
    .word 23073564, 739075791
    .word -22176189, -710331721
    .word 3862312, 123714797
    .word 10772009, 345041237
    .word 10641270, 340853500
    .word 9156869, 293306236
    .word -10762959, -344751354
    .word -20153570, -645544645
    .word 10344471, 331346648
    .word -12988215, -416029152
    .word -20703918, -663172996
    .word -6064815, -194263788
    .word -5605235, -179542852
    .word 10644217, 340947896
    .word -7275257, -233035795
    .word 29516477, 945450541
    .word 10871401, 348224890
    .word -13079640, -418957612
    .word -29803724, -954651431
    .word 22875685, 732737473
    .word 24314401, 778821388
    .word 16690303, 534611770
    .word -18654399, -597524279
    .word -1928426, -61769953
    .word -29924161, -958509182
    .word -1289936, -41318301
    .word 1628472, 52162043
    .word -23722839, -759872900
    .word -5819023, -186390755
    .word -13929532, -446180741
    .word -22135471, -709027471
    .word 18106710, 579981099
    .word -30239869, -968621713
    .word 18664214, 597838666
    .word -7276737, -233083201
    .word 23663977, 757987475
    .word -33062333, -1059028848
    .word 30215636, 967845499
    .word -30233836, -968428468
    .word -7308441, -234098721
    .word 25132667, 805031496
    .word -21816491, -698810133
    .word 14715294, 471349703
    .word 1865654, 59759286
    .word 11820770, 378634395
    .word 260876, 8356192
    .word 15084113, 483163448
    .word 27948853, 895237538
    .word -21953948, -703213057
    .word -9710748, -311047689
    .word 10288416, 329551134
.Lwntt_f1_128:
    .word 1, 32
    .word 8817797, 282445325
    .word -23917870, -766119993
    .word -29264060, -937365302
    .word 3465518, 111004978
    .word 18952304, 607066557
    .word 4022568, 128848002
    .word -23771360, -761427090
    .word 8267909, 264831709
    .word 17051990, 546197067
    .word 29454583, 943467997
    .word 17934231, 574456376
    .word 11773816, 377130398
    .word -23199650, -743114487
    .word -25090047, -803666322
    .word 21933801, 702567723
    .word 2377275, 76147161
    .word 24771403, 793459747
    .word 25877321, 828883716
    .word -1119728, -35866321
    .word 3905943, 125112354
    .word -21722954, -695814024
    .word 25110285, 804314571
    .word 30343416, 971938456
    .word 605045, 19380366
    .word -10049297, -321891847
    .word -18046171, -578041957
    .word 2962871, 94904551
    .word 14223835, 455607643
    .word -27175151, -870454873
    .word 27726202, 888105742
    .word -4184159, -134023969
    .word 19007570, 608836798
    .word -9566931, -306441046
    .word 24543113, 786147326
    .word -13046584, -417898786
    .word -421175, -13490774
    .word 29558480, 946795951
    .word 13498355, 432369589
    .word -22176189, -710331721
    .word 10772009, 345041237
    .word 9156869, 293306236
    .word -20153570, -645544645
    .word -12988215, -416029152
    .word -6064815, -194263788
    .word 10644217, 340947896
    .word 29516477, 945450541
    .word -13079640, -418957612
    .word 22875685, 732737473
    .word 16690303, 534611770
    .word -1928426, -61769953
    .word -1289936, -41318301
    .word -23722839, -759872900
    .word -13929532, -446180741
    .word 18106710, 579981099
    .word 18664214, 597838666
    .word 23663977, 757987475
    .word 30215636, 967845499
    .word -7308441, -234098721
    .word -21816491, -698810133
    .word 1865654, 59759286
    .word 260876, 8356192
    .word 27948853, 895237538
    .word -9710748, -311047689
.Lwntt_f1_64:
    .word 1, 32
    .word -23917870, -766119993
    .word 3465518, 111004978
    .word 4022568, 128848002
    .word 8267909, 264831709
    .word 29454583, 943467997
    .word 11773816, 377130398
    .word -25090047, -803666322
    .word 2377275, 76147161
    .word 25877321, 828883716
    .word 3905943, 125112354
    .word 25110285, 804314571
    .word 605045, 19380366
    .word -18046171, -578041957
    .word 14223835, 455607643
    .word 27726202, 888105742
    .word 19007570, 608836798
    .word 24543113, 786147326
    .word -421175, -13490774
    .word 13498355, 432369589
    .word 10772009, 345041237
    .word -20153570, -645544645
    .word -6064815, -194263788
    .word 29516477, 945450541
    .word 22875685, 732737473
    .word -1928426, -61769953
    .word -23722839, -759872900
    .word 18106710, 579981099
    .word 23663977, 757987475
    .word -7308441, -234098721
    .word 1865654, 59759286
    .word 27948853, 895237538
.Lwntt_f1_32:
    .word 1, 32
    .word 3465518, 111004978
    .word 8267909, 264831709
    .word 11773816, 377130398
    .word 2377275, 76147161
    .word 3905943, 125112354
    .word 605045, 19380366
    .word 14223835, 455607643
    .word 19007570, 608836798
    .word -421175, -13490774
    .word 10772009, 345041237
    .word -6064815, -194263788
    .word 22875685, 732737473
    .word -23722839, -759872900
    .word 23663977, 757987475
    .word 1865654, 59759286
.Lwntt_f1_16:
    .word 1, 32
    .word 8267909, 264831709
    .word 2377275, 76147161
    .word 605045, 19380366
    .word 19007570, 608836798
    .word 10772009, 345041237
    .word 22875685, 732737473
    .word 23663977, 757987475
.Lwntt_f1_pair4096:
    .word 1, -23526109, -6919515, 16105655
    .word 32, -753571386, -221640923, 515884746
    .word 19007570, 13665182, 23543806, 4441632
    .word 608836798, 437713272, 754138244, 142271159
    .word 1, -6919515, 23996585, 8124787
    .word 32, -221640923, 768641335, 260247328
    .word 23996585, -11380443, 8124787, -3941714
    .word 768641335, -364530157, 260247328, -126258145
    .word 17399473, -3411629, 26499302, -9664242
    .word 557327393, -109278844, 848806564, -309558042
    .word 274619, -21215938, 28238718, 18892033
    .word 8796398, -679573652, 904522285, 605136000
    .word 274619, -19085057, -21215938, 3412986
    .word 8796398, -611318806, -679573652, 109322310
    .word -19643452, -31725117, -15145517, -29789618
    .word -629204913, -1016196108, -485130297, -954199597
    .word -8149964, -33257535, -13366988, 30239091
    .word -261053779, -1065281418, -428161736, 968596793
    .word 28238718, 5948447, 18892033, 12033068
    .word 904522285, 190536372, 605136000, 385434571
    .word -19225372, 32378424, -6330367, -7252004
    .word -615813275, 1037122367, -202769758, -232290971
    .word -27511709, 27618847, -5484835, -25971927
    .word -881235256, 884667023, -175686286, -831914068
    .word -8149964, -7023708, -33257535, 5062914
    .word -261053779, -224978358, -1065281418, 162171616
    .word -24806790, 27741456, -12688521, 33029025
    .word -794593238, 888594347, -406429570, 1057961950
    .word 8817797, -18708806, 22569778, 19934852
    .word 282445325, -599267005, 722938880, 638538828
    .word -13366988, -21187721, 30239091, 10458011
    .word -428161736, -678669825, 968596793, 334983479
    .word 9725482, -25174827, -5534203, -15998531
    .word 311519638, -806381934, -177267606, -512453427
    .word -3405808, 4879672, 1141861, -951436
    .word -109092390, 156302140, 36575269, -30475713
    .word -27511709, -7091922, 27618847, 27822964
    .word -881235256, -227163340, 884667023, 891205152
    .word -9116662, -3698993, 1032947, -28250593
    .word -292018354, -118483481, 33086615, -904902657
    .word 21895727, -11415084, 15076226, -14549771
    .word 701348164, -365639753, 482910817, -466047790
    .word -5484835, 5683953, -25971927, 33438436
    .word -175686286, 182064290, -831914068, 1071075909
    .word -2956015, 22270567, 7931444, -17148661
    .word -94684944, 713354769, 254054304, -549293563
    .word 561661, 13024386, 24368828, 4759493
    .word 17990721, 417187756, 780564755, 152452653
    .word 8817797, 32179732, -18708806, -12525427
    .word 282445325, 1030758008, -599267005, -401205460
    .word -9566931, 26762341, 6547194, -29653845
    .word -306441046, 857232040, 209715005, -949850614
    .word -23917870, -17743216, 12162410, -29534017
    .word -766119993, -568337921, 389577561, -946012370
    .word 22569778, 18703129, 19934852, -27873917
    .word 722938880, 599085163, 638538828, -892837242
    .word -17255753, 27237606, 21547284, -23576212
    .word -552723857, 872455386, 690187089, -755176250
    .word 443929, 17873687, -2735661, 31554581
    .word 14219614, 572517074, -87626724, 1010733621
    .word -3405808, -16503369, 4879672, 4800361
    .word -109092390, -528624035, 156302140, 153761708
    .word 32952563, 23511441, 15871964, -24259741
    .word 1055512774, 753101552, 508399324, -777070558
    .word 26565929, 10804176, 23056615, 3119731
    .word 850940712, 346071587, 738532893, 99928977
    .word 1141861, -21895168, -951436, 31919281
    .word 36575269, -701330258, -30475713, 1022415429
    .word -1052729, 6948913, -17676073, 32604960
    .word -33720257, 222582578, -566187245, 1044378605
    .word -12119071, 29484049, 11433938, -9293802
    .word -388189357, 944411831, 366243670, -297692375
    .word 21895727, -9651011, -11415084, -2640668
    .word 701348164, -309134236, -365639753, -84583976
    .word 25436735, 13573305, -12109890, -23167620
    .word 814771183, 434770334, -387895278, -742088525
    .word -29264060, -9834328, 2305907, 17880263
    .word -937365302, -315006114, 73861153, 572727712
    .word 15076226, 18863702, -14549771, -6064495
    .word 482910817, 604228522, -466047790, -194253538
    .word -8550603, -17777509, 19701729, -30294355
    .word -273886759, -569436370, 631071599, -970366970
    .word 16954090, 13101075, 21632028, 6528837
    .word 543061205, 419644203, 692901547, 209127006
    .word 561661, 5892219, 13024386, 30084301
    .word 17990721, 188735317, 417187756, 963638671
    .word 32193797, 12440053, 11409806, 9198662
    .word 1031208528, 398470822, 365470692, 294644919
    .word 24215976, -9092031, -9398700, 2940656
    .word 775668709, -291229391, -301052392, 94192976
    .word 24368828, 27034366, 4759493, -2216716
    .word 780564755, 865945349, 152452653, -71004251
    .word -32490361, -13569620, 5422622, 1219865
    .word -1040707853, -434652299, 173693524, 39073837
    .word 5222976, -16802571, -27515458, 23112259
    .word 167298607, -538207858, -881355341, 740315241
    .word -23917870, 24544146, -17743216, -28776351
    .word -766119993, 786180415, -568337921, -921743358
    .word 24543113, 15042283, 12489770, 1766387
    .word 786147326, 481823580, 400063321, 56579637
    .word 3465518, 18916305, -15078899, 6454562
    .word 111004978, 605913463, -482996437, 206747883
    .word 12162410, -26566919, -29534017, 1096116
    .word 389577561, -850972423, -946012370, 35109999
    .word -9007494, -6118973, -11392730, -17408578
    .word -288521563, -195998538, -364923725, -557619038
    .word 17032487, -8541441, -20948796, -13213553
    .word 545572361, -273593289, -671016752, -423247017
    .word 443929, 20706030, 17873687, -1459381
    .word 14219614, 663240646, 572517074, -46745842
    .word 5197919, 21998842, -8564010, 24946238
    .word 166495999, 704651069, -274316203, 799059936
    .word 32613110, 2965744, -16390563, 27470818
    .word 1044639660, 94996577, -525010714, 879925465
    .word -2735661, 8419577, 31554581, -10267406
    .word -87626724, 269689829, 1010733621, -328878157
    .word 1671998, -12248231, -16128756, -577450
    .word 53556236, -392326518, -516624701, -18496463
    .word -4579362, 7290844, -4998095, 25015946
    .word -146682827, 233535066, -160095381, 801292773
    .word 26565929, -10696565, 10804176, 11269923
    .word 850940712, -342624669, 346071587, 360990060
    .word 27800122, 25615008, -26924199, 22446115
    .word 890473494, 820481495, -862416559, 718977796
    .word 18952304, 22311180, 6223812, -8804727
    .word 607066557, 714655655, 199356665, -282026676
    .word 23056615, -14514389, 3119731, 16519439
    .word 738532893, -464914459, 99928977, 529138777
    .word -17341559, -33133059, 21729750, -21268465
    .word -555472333, -1061294292, 696031708, -681256159
    .word 22098577, -15896890, -25601898, -27663628
    .word 707845709, -509197736, -820061565, -886101416
    .word -12119071, 23476400, 29484049, 13787710
    .word -388189357, 751979143, 944411831, 441638001
    .word 16700301, -19326715, -23066416, 31900267
    .word 534932019, -619059421, -738846831, 1021806387
    .word -5980588, 5376254, -757961, -10075426
    .word -191565889, 172208298, -24278461, -322728792
    .word 11433938, 46246, -9293802, -2081373
    .word 366243670, 1481319, -297692375, -66669041
    .word -32802164, 18995701, 9587618, 23189316
    .word -1050695302, 608456619, 307103677, 742783475
    .word -22665459, -6694012, 19044686, -25224864
    .word -726003665, -214417773, 610025671, -807984684
    .word -29264060, -22155027, -9834328, 28083886
    .word -937365302, -709653875, -315006114, 899562818
    .word -13046584, 1993700, -21241597, 1709501
    .word -417898786, 63860763, -680395543, 54757505
    .word 4022568, 25199752, -17470656, 25042109
    .word 128848002, 807180314, -559607475, 802130807
    .word 2305907, 28841093, 17880263, 26851167
    .word 73861153, 923817127, 572727712, 860077250
    .word -21704418, 6026758, 16451054, -17921119
    .word -695220292, 193044773, 526948318, -574036382
    .word 669659, -15811550, -19370166, 2415967
    .word 21450035, -506464186, -620451212, 77386516
    .word 16954090, -9252963, 13101075, -27705410
    .word 543061205, -296384249, 419644203, -887439747
    .word 22693593, 32075686, 26886418, 24065461
    .word 726904833, 1027425282, 861206385, 770847521
    .word 1233474, -23803436, 3236093, 9657789
    .word 39509751, -762454525, 103656201, 309351344
    .word 21632028, 14360494, 6528837, 13046979
    .word 692901547, 459985005, 209127006, 417911438
    .word -25445326, 30635508, -9769568, -30126758
    .word -815046364, 981294537, -312931769, -964998623
    .word 32498298, -17126726, 33297672, -21737849
    .word 1040962085, -548590957, 1066567057, -696291129
    .word 24215976, -30233668, -9092031, -19797225
    .word 775668709, -968423087, -291229391, -634130459
    .word 12125543, -29053689, -27641357, -30365145
    .word 388396664, -930626849, -885388048, -972634464
    .word -23771360, 33335272, -342000, -21297042
    .word -761427090, 1067771434, -10954698, -682171517
    .word -9398700, -25239981, 2940656, 18737583
    .word -301052392, -808468900, 94192976, 600188769
    .word 22114218, 26345229, 30945330, -32226615
    .word 708346710, 843871409, 991218532, -1032259731
    .word 8876219, 659734, 8005929, 19471646
    .word 284316657, 21132125, 256440154, 623701746
    .word 5222976, -26765803, -16802571, -16497007
    .word 167298607, -857342932, -538207858, -528420252
    .word -3571655, -2521859, 5021384, 3506265
    .word -114404682, -80778372, 160841357, 112310156
    .word 17029779, 24416388, 28328154, -24924837
    .word 545485621, 782088162, 907387035, -798374435
    .word -27515458, 30313084, 23112259, -13281531
    .word -881355341, 970966883, 740315241, -425424439
    .word -1437865, -13362955, 31368546, 13859960
    .word -46056657, -428032554, 1004774682, 443952261
    .word 26421477, -407105, 9599482, 21905481
    .word 846313730, -13040094, 307483696, 701660597
    .word 3465518, 31407516, 18916305, -5651487
    .word 111004978, 1006022941, 605913463, -181024363
    .word -421175, 7191849, 20261824, 10696937
    .word -13490774, 230364130, 649012159, 342636585
    .word 8267909, 29504777, -10592251, -2537773
    .word 264831709, 945075775, -339283358, -81288118
    .word -15078899, -20216947, 6454562, -2534102
    .word -482996437, -647574692, 206747883, -81170531
    .word 20159375, 29360328, 1390764, 24481252
    .word 645730587, 940448889, 44547951, 784165839
    .word -31521572, -16214661, -24462046, -5278532
    .word -1009676301, -519376348, -783550647, -169078137
    .word 17032487, -23639446, -8541441, -19685432
    .word 545572361, -757201716, -273593289, -630549586
    .word -12914800, -11048480, 20754701, 11638539
    .word -413677576, -353896957, 664799640, 372797302
    .word 10929425, 29836363, -1044674, 25680330
    .word 350083473, 955696900, -33462245, 822573843
    .word -20948796, -32650374, -13213553, -2802118
    .word -671016752, -1045833274, -423247017, -89755426
    .word -22532379, 4996176, -15626397, -21045803
    .word -721740942, 160033913, -500533499, -674124010
    .word 32011403, -1239709, -8924415, 18766760
    .word 1025366215, -39709466, -285860436, 601123346
    .word 32613110, 31569325, 2965744, -21859822
    .word 1044639660, 1011205891, 94996577, -700198081
    .word 9686229, -9631896, 13662313, 7318224
    .word 310262314, -308521958, 437621374, 234412083
    .word 17051990, -1621209, 22012039, 21120881
    .word 546197067, -51929400, 705073786, 676528855
    .word -16390563, 28806283, 27470818, 8487220
    .word -525010714, 922702119, 879925465, 271856521
    .word 11704783, 3128959, 3884889, 26889046
    .word 374919182, 100224562, 124437968, 861290563
    .word 25041147, 19953518, 29422185, 8654233
    .word 802099993, 639136723, 942430248, 277206161
    .word -4579362, 29502527, 7290844, 4264171
    .word -146682827, 945003705, 233535066, 136586856
    .word 11400347, 25854742, -15087080, 32526552
    .word 365167708, 828160482, -483258485, 1041867097
    .word 6405805, 29793814, 30141422, -2157494
    .word 205186134, 954334001, 965468330, -69107295
    .word -4998095, -24974178, 25015946, -9463505
    .word -160095381, -799954890, 801292773, -303128179
    .word 30437101, -22756172, 3837914, 23624085
    .word 974939307, -728909319, 122933298, 756709683
    .word 5853664, -20464294, -30403438, -26946413
    .word 187500351, -655497533, -973861038, -863128102
    .word 18952304, -30717450, 22311180, -23451794
    .word 607066557, -983919244, 714655655, -751190982
    .word 29558480, -20364447, 11866351, 25331031
    .word 946795951, -652299305, 380094412, 811385348
    .word 29454583, 23099439, 13323551, -22509943
    .word 943467997, 739904600, 426770394, -721022289
    .word 6223812, 14681860, -8804727, 9325761
    .word 199356665, 470278770, -282026676, 298716062
    .word -20803556, 32627609, -24070443, -26262057
    .word -666364529, 1045104082, -771007101, -841207303
    .word 10485027, -27907910, 10571894, 5070399
    .word 335848836, -893926081, 338631298, 162411370
    .word 22098577, -2616783, -15896890, 8053912
    .word 707845709, -83818909, -509197736, 257977111
    .word -17882884, 22261171, 17395895, -33414851
    .word -572811666, 713053803, 557212785, -1070320451
    .word 10735821, 15818345, -1360630, 5002980
    .word 343882089, 506681839, -43582721, 160251854
    .word -25601898, -1051391, -27663628, -24007741
    .word -820061565, -33677400, -886101416, -768998676
    .word -21507758, 21565108, 3079867, -7800766
    .word -688921020, 690758014, 98652082, -249868521
    .word 30034424, 12626329, -22377453, -5576577
    .word 962041047, 404437480, -716778464, -178624900
    .word -5980588, 19112874, 5376254, -2164182
    .word -191565889, 612209820, 172208298, -69321520
    .word 11171383, -5436016, 3837781, 1560119
    .word 357833698, -174122551, 122929038, 49972609
    .word 17934231, 15911100, -15185938, -30278145
    .word 574456376, 509652900, -486425033, -969847742
    .word -757961, 23672974, -10075426, -7895148
    .word -24278461, 758275660, -322728792, -252891697
    .word 11247369, -17030034, -28642991, -3066617
    .word 360267626, -545493789, -917471667, -98227668
    .word 10591320, 8446654, 16129494, 27934141
    .word 339253537, 270557140, 516648340, 894766294
    .word -22665459, 3160925, -6694012, 13614927
    .word -726003665, 101248474, -214417773, 436103540
    .word -28706963, 20528939, 6448559, 31447351
    .word -919520772, 657568195, 206555599, 1007298907
    .word -30078256, -20465245, -20190915, 14076441
    .word -963445042, -655527994, -646740853, 450886424
    .word 19044686, -9079566, -25224864, 23611248
    .word 610025671, -290830121, -807984684, 756298497
    .word -11982948, -29405993, 16072825, -20038354
    .word -383829163, -941911598, 514833159, -641854129
    .word 12764981, 30110086, 9638560, 6844168
    .word 408878681, 964464598, 308735415, 219227462
    .word 4022568, -26961317, 25199752, -21777188
    .word 128848002, -863605496, 807180314, -697551208
    .word 13498355, 30206960, 14331815, -12254208
    .word 432369589, 967567596, 459066380, -392517968
    .word 11773816, 12725019, -5963609, -21156523
    .word 377130398, 407598647, -191022030, -677670514
    .word -17470656, -12886515, 25042109, 1750277
    .word -559607475, -412771571, 802130807, 56063613
    .word 9563824, -8370288, -28522698, 3707194
    .word 306341525, -268111039, -913618528, 118746169
    .word 14948421, 32555294, 14100841, -8298597
    .word 478817060, 1042787740, 451667987, -265814685
    .word 669659, -25788450, -15811550, -30557914
    .word 21450035, -826037065, -506464186, -978809102
    .word 12048006, -35588, 10074540, 1552403
    .word 385913054, -1139929, 322700412, 49725455
    .word -9651400, 7317507, 3214868, -15570175
    .word -309146696, 234389116, 102976337, -498732636
    .word -19370166, 258480, 2415967, 25693862
    .word -620451212, 8279445, 77386516, 823007290
    .word -14630519, 7457822, -1545005, 12958221
    .word -468634252, 238883585, -49488488, 415068406
    .word 33152086, -30288613, -29764309, 23548637
    .word 1061903752, -970183046, -953388918, 754292987
    .word 1233474, -10378293, -23803436, 29706164
    .word 39509751, -332430010, -762454525, 951526459
    .word 23073564, 15185062, -16957583, -9169654
    .word 739075791, 486396974, -543173090, -293715755
    .word -23199650, -30957733, 10855080, -29327708
    .word -743114487, -991615816, 347702108, -939404029
    .word 3236093, -15366291, 9657789, -19515356
    .word 103656201, -492201971, 309351344, -625101834
    .word 21166380, 20005526, 29501146, -19167192
    .word 677986246, 640802606, 944959470, -613949695
    .word -4171809, -18258224, -3366136, -30730482
    .word -133628382, -584834287, -107821645, -984336676
    .word 32498298, 2513752, -17126726, -22264533
    .word 1040962085, 80518694, -548590957, -713161492
    .word -27081661, 11477578, 22189792, -13774586
    .word -867460268, 367641515, 710767442, -441217622
    .word -21609819, -18727404, -11481932, -28155154
    .word -692190165, -599862723, -367780980, -901845623
    .word 33297672, 32789118, -21737849, 22084238
    .word 1066567057, 1050277422, -696291129, 707386413
    .word 33484920, 31949689, -7706315, 30746600
    .word 1072564851, 1023389436, -246843134, 984852956
    .word 7469132, -7191486, 25165620, 32810586
    .word 239245859, -230352502, 806087022, 1050965069
    .word -23771360, -21098225, 33335272, 20773544
    .word -761427090, -675803154, 1067771434, 665403206
    .word -22176189, -14076824, -30813549, 22719433
    .word -710331721, -450898692, -986997418, 727732521
    .word -25090047, -23351481, -3041198, -11970879
    .word -803666322, -747977828, -97413465, -383442578
    .word -342000, -7678619, -21297042, 11813982
    .word -10954698, -245955996, -682171517, 378416966
    .word -716831, 31177261, -10795771, 29604482
    .word -22961015, 998647579, -345802364, 948269454
    .word -26609105, 1101440, -12004209, -28225915
    .word -852323695, 35280533, -384510180, -904112189
    .word 8876219, -21915766, 659734, 25971797
    .word 284316657, -701990039, 21132125, 831909904
    .word 12029382, 22063413, 21843562, 1687629
    .word 385316504, 706719361, 699677252, 54056917
    .word 21838360, -23149088, 3658888, -23982392
    .word 699510625, -741494921, 117198866, -768186715
    .word 8005929, 19155876, 19471646, -16854110
    .word 256440154, 613587229, 623701746, -539858718
    .word -16198445, 32865285, -784540, 10994502
    .word -518856928, 1052717148, -25129820, 352167973
    .word 1675803, 3144966, 21791949, -19084333
    .word 53678115, 100737287, 698024022, -611295615
    .word 17029779, -6098824, 24416388, 11408007
    .word 545485621, -195353140, 782088162, 365413067
    .word 3862312, -8443728, 22333932, -15545026
    .word 123714797, -270463416, 715384431, -497927081
    .word 21933801, 15253776, -5434096, -9329539
    .word 702567723, 488597971, -174061051, -298837077
    .word 28328154, 12701259, -24924837, 11470083
    .word 907387035, 406837584, -798374435, 367401441
    .word -8844976, -8291894, 27669146, 2823223
    .word -283315903, -265599979, 886278165, 90431447
    .word -2353857, -24571234, 11450787, -7852906
    .word -75397053, -787048078, 366783365, -251538631
    .word 26421477, 23497022, -407105, -12246508
    .word 846313730, 752639692, -13040094, -392271328
    .word -28248981, 19480491, -2794999, 24478981
    .word -904851022, 623985063, -89527396, 784093096
    .word 17922735, -17775983, 3371737, 25571129
    .word 574088144, -569387490, 108001052, 819075995
    .word 9599482, 10810767, 21905481, 5996970
    .word 307483696, 346282706, 701660597, 192090626
    .word -18654474, 15031099, -16573499, 21620481
    .word -597526681, 481465342, -530870388, 692531682
    .word 4607759, 3239000, 7626384, -1534596
    .word 147592419, 103749316, 244282842, -49155074
    .word 8267909, 9398355, 29504777, -29267825
    .word 264831709, 301041341, 945075775, -937485900
    .word 10772009, -9479626, 19243340, 25727738
    .word 345041237, -303644555, 616388813, 824092381
    .word 2377275, 27095157, -16606935, 5147170
    .word 76147161, 867892562, -531941386, 164870444
    .word -10592251, 29327995, -2537773, 29570874
    .word -339283358, 939413222, -81288118, 947192947
    .word -25183187, -32390249, -27246058, -29387830
    .word -806649716, -1037501137, -872726115, -941329813
    .word -23054577, -25992211, -24470869, -30870406
    .word -738467613, -832563790, -783833258, -988818620
    .word -31521572, -184768, -16214661, -11336510
    .word -1009676301, -5918356, -519376348, -363122927
    .word -21509225, 7052576, 30465693, 31498486
    .word -688968010, 225903037, 975855145, 1008936827
    .word 11892952, 14159363, -10448267, 28926736
    .word 380946476, 453542522, -334671367, 926560382
    .word -24462046, -24540523, -5278532, -33464777
    .word -783550647, -786064365, -169078137, -1071919645
    .word 5928913, -4115056, 18487814, 18328263
    .word 189910673, -131810511, 592188348, 587077725
    .word 14813053, -15930974, 27759269, 1347032
    .word 474481049, -510289490, 889164920, 43147159
    .word 10929425, 10996661, 29836363, 2985754
    .word 350083473, 352237128, 955696900, 95637523
    .word 10641270, 23680392, -12966601, 18332596
    .word 340853500, 758513268, -415336828, 587216517
    .word 24771403, 31328318, -6073763, -24508614
    .word 793459747, 1003486128, -194550404, -785042279
    .word -1044674, -31411328, 25680330, -32228959
    .word -33462245, -1006145045, 822573843, -1032334812
    .word -22128947, 9789960, -19268975, 11332122
    .word -708818499, 313584951, -617209935, 362982374
    .word 12456814, 16166917, 260894, 15773573
    .word 399007698, 517847046, 8356769, 505247734
    .word 32011403, -7664317, -1239709, 4864056
    .word 1025366215, -245497884, -39709466, 155801940
    .word 10301678, 16744306, -2666842, -5523673
    .word 329975933, 536341555, -85422363, -176930317
    .word -8058359, -753415, -22869315, -13686332
    .word -258119554, -24132847, -732533434, -438390733
    .word -8924415, -17558247, 18766760, -26457015
    .word -285860436, -562413127, 601123346, -847452057
    .word -20825646, 4489011, -30774213, -1234004
    .word -667072100, 143788769, -985737436, -39526728
    .word -12286589, -6360591, 2471419, -10740439
    .word -393555173, -203737872, 79162714, -344030010
    .word 17051990, -8799597, -1621209, -9092332
    .word 546197067, -281862356, -51929400, -291239033
    .word 9156869, 3763291, 15842798, 16806367
    .word 293306236, 120543028, 507465100, 538329448
    .word 25877321, 7753937, 18994894, -24401715
    .word 828883716, 248368528, 608430770, -781618167
    .word 22012039, -4967884, 21120881, 20648103
    .word 705073786, -159127684, 676528855, 661385170
    .word 13101471, -25021843, 30280577, 23083619
    .word 419656887, -801481661, 969925643, 739397865
    .word 12271686, 15252634, -14460788, 7291952
    .word 393077811, 488561391, -463197550, 233570557
    .word 25041147, -26778067, 19953518, -32419561
    .word 802099993, -857735764, 639136723, -1038440038
    .word -10976221, -1705406, 23551836, 17887484
    .word -351582409, -54626337, 754395455, 572959010
    .word -28881209, -2969487, -29633115, -8627613
    .word -925102094, -95116470, -949186606, -276353488
    .word 29422185, -10634375, 8654233, -29282405
    .word 942430248, -340632644, 277206161, -937952916
    .word 32613764, -1583620, -30494023, -14564105
    .word 1044660609, -50725376, -976762591, -466506926
    .word 31172987, -29539826, -30090836, 4792413
    .word 998510677, -946198440, -963847995, 153507123
    .word 6405805, 15646550, 29793814, -8547704
    .word 205186134, 501179025, 954334001, -273793901
    .word -10762959, 27806080, -22384804, -21747234
    .word -344751354, 890664336, -717013926, -696591743
    .word -1119728, -21710623, -22732260, 27117377
    .word -35866321, -695419046, -728143387, 868604297
    .word 30141422, 5983115, -2157494, 7318210
    .word 965468330, 191646832, -69107295, 234411634
    .word -26108523, 17934443, 10036495, 23927158
    .word -836289412, 574463167, 321481782, 766417499
    .word 29166491, 13670333, 29070895, -24900970
    .word 934240042, 437878265, 931177980, -797609944
    .word 5853664, 32958840, -20464294, 26153501
    .word 187500351, 1055713835, -655497533, 837730115
    .word 26208002, -23202922, -22610337, 16093474
    .word 839475852, -743219293, -724238037, 515494573
    .word 6076299, -25072557, -32459986, 5990912
    .word 194631635, -803106095, -1039734903, 191896580
    .word -30403438, -20848947, -26946413, 28681886
    .word -973861038, -667818461, -863128102, 918717523
    .word -14701161, 1767219, -6078114, 2570841
    .word -470897005, 56606287, -194689772, 82347328
    .word 25739600, 16400846, 19171835, -25031132
    .word 824472336, 525340092, 614098416, -801779200
    .word 29454583, 6093644, 23099439, 30542007
    .word 943467997, 195187218, 739904600, 978299580
    .word -20153570, -31161900, -10221268, 10445397
    .word -645544645, -998155546, -327400298, 334579437
    .word 3905943, 13085454, -29513834, -4873009
    .word 125112354, 419143842, -945365883, -156088716
    .word 13323551, -16679593, -22509943, 5343869
    .word 426770394, -534268715, -721022289, 171170965
    .word -2946937, -14744070, 12173547, -31513120
    .word -94394164, -472271436, 389934293, -1009405573
    .word 19940046, -8142374, 9593551, 31031598
    .word 638705198, -260810662, 307293719, 993981807
    .word 10485027, 28929796, -27907910, 26789117
    .word 335848836, 926658398, -893926081, 858089709
    .word 7655778, 28870776, 15701680, -11395851
    .word 245224369, 924767912, 502944910, -365023695
    .word 17509741, -21496698, -30317644, -11138028
    .word 560859418, -688566754, -971112946, -356765294
    .word 10571894, 1173871, 5070399, 16532430
    .word 338631298, 37600591, 162411370, 529554896
    .word -4867644, 13052296, -28296992, -14507302
    .word -155916868, 418081749, -906388876, -464687453
    .word 25921141, 31583704, -25265771, 3687635
    .word 830287327, 1011666468, -809294987, 118119669
    .word 10735821, -29882105, 15818345, 1943595
    .word 343882089, -957162074, 506681839, 62255836
    .word 10344471, -13409867, 20911956, -1651378
    .word 331346648, -429535206, 669836719, -52895751
    .word -21722954, 22692717, -12561381, 5151520
    .word -695814024, 726876774, -402357113, 165009780
    .word -1360630, 22954317, 5002980, 12197619
    .word -43582721, 735256157, 160251854, 390705350
    .word 29409295, 3933568, -33468316, 2014558
    .word 942017365, 125997218, -1072033003, 64528872
    .word -20490106, -27310714, -13481802, 23985651
    .word -656324324, -874797129, -431839376, 768291105
    .word 30034424, -23280066, 12626329, 16173136
    .word 962041047, -745690314, 404437480, 518046249
    .word 28345161, 18752968, 22969282, -18697626
    .word 907931791, 600681570, 735735505, -598908895
    .word -25816644, 29203935, -25226071, -24538952
    .word -826940154, 935439421, -808023345, -786014044
    .word -22377453, 9614327, -5576577, 12085334
    .word -716778464, 307959201, -178624900, 387108718
    .word -23444380, 30393744, 1544335, -5647506
    .word -750953502, 973550526, 49467027, -180896846
    .word 24039785, 31280798, 28793621, -2244853
    .word 770025086, 1001964002, 922296538, -71905515
    .word 17934231, -30678072, 15911100, 31018921
    .word 574456376, -982657916, 509652900, 993575746
    .word -12988215, -11997943, 29644593, -8873042
    .word -416029152, -384309472, 949554261, -284214893
    .word 25110285, -27322137, -15946848, -15875852
    .word 804314571, -875163022, -510797955, -508523862
    .word -15185938, -23516265, -30278145, 16422259
    .word -486425033, -753256070, -969847742, 526025977
    .word 32779308, 6253023, -12365889, 879543
    .word 1049963195, 200292331, -396095254, 28172888
    .word 19752120, -23775768, 29842697, 17084482
    .word 632685688, -761568284, 955899786, 547237828
    .word 10591320, 17354230, 8446654, -6229983
    .word 339253537, 555878202, 270557140, -199554330
    .word 28574373, -18705012, 31131255, -16128493
    .word 915273744, -599145478, 997173948, -516616276
    .word 32822877, 5135589, -4929517, 31198938
    .word 1051358766, 164499490, -157898740, 999341921
    .word 16129494, 2531219, 27934141, -6310851
    .word 516648340, 81078185, 894766294, -202144636
    .word -19957849, 18137560, -29370783, -17895270
    .word -639275451, 580969264, -940783776, -573208405
    .word 11204800, 6846747, -129855, 18925067
    .word 358904087, 219310071, -4159422, 606194121
    .word -30078256, 26246405, -20465245, 7011274
    .word -963445042, 840705949, -655527994, 224580081
    .word -20703918, -25909106, 2889423, 26911218
    .word -663172996, -829901831, 92551917, 862000761
    .word 30343416, 16652588, 6400783, -15889607
    .word 971938456, 533403710, 205025273, -508964452
    .word -20190915, 15595489, 14076441, -9536119
    .word -646740853, 499543476, 450886424, -305454098
    .word -12388781, 1504914, 6725326, 28950228
    .word -396828514, 48204322, 215420801, 927312861
    .word -3846235, 24549553, -32416374, -5873439
    .word -123199830, 786353608, -1038337954, -188133770
    .word 12764981, 237234, 30110086, 11689055
    .word 408878681, 7598909, 964464598, 374415394
    .word -12698068, -25403831, 32656122, 11533614
    .word -406735372, -813717226, 1046017390, 369436420
    .word 18438930, 30617725, -4900228, -29535659
    .word 590622531, 980724925, -156960575, -946064965
    .word 9638560, 22693842, 6844168, -19989592
    .word 308735415, 726912809, 219227462, -640292220
    .word -13876005, 22897810, -7326498, 16536996
    .word -444466202, 733446165, -234677109, 529701150
    .word 31964958, -30084760, -2013444, -17109843
    .word 1023878522, -963653373, -64493189, -548050173
    .word 11773816, -17151942, 12725019, 2002525
    .word 377130398, -549398658, 407598647, 64143439
    .word -6064815, 20063693, 7707162, 21551119
    .word -194263788, 642665770, 246870265, 690309929
    .word 605045, -30230441, -23643573, -23305181
    .word 19380366, -968319722, -757333909, -746494780
    .word -5963609, 13462345, -21156523, -13986928
    .word -191022030, 431216143, -677670514, -448019208
    .word -5883393, -21272507, -25250972, -7715278
    .word -188452609, -681385630, -808820956, -247130230
    .word 23483593, -12133567, -29090024, -22271370
    .word 752209544, -388653683, -931790706, -713380490
    .word 14948421, 14005455, 32555294, -25014812
    .word 478817060, 448612652, 1042787740, -801256449
    .word -23051467, -17642569, -24775252, 29837857
    .word -738367995, -565114069, -793583036, 955744754
    .word 8922899, 12458656, 8652797, 20416653
    .word 285811877, 399066700, 277160164, 653971530
    .word 14100841, -21612821, -8298597, -29775364
    .word 451667987, -692286323, -265814685, -953743023
    .word -14316696, -14127418, 28925460, 8397305
    .word -458582099, -452519283, 926519510, 268976428
    .word 30968860, 28486536, 5749596, -32774063
    .word 991972228, 912460213, 184166920, -1049795191
    .word -9651400, 22348573, 7317507, -14993972
    .word -309146696, 715853401, 234389116, -480276116
    .word -5605235, -31442697, 3227919, 6781103
    .word -179542852, -1007149834, 103394378, 217207409
    .word -10049297, -6814581, 10862645, -14618734
    .word -321891847, -218279753, 347944424, -468256763
    .word 3214868, -12417158, -15570175, -8108160
    .word 102976337, -397737466, -498732636, -259714744
    .word -14796277, 5958830, -13850167, -29885818
    .word -473943693, 190868953, -443638578, -957281006
    .word -23341216, -32977262, -4216600, -27571826
    .word -747649027, -1056303915, -135063096, -883160881
    .word 33152086, -4697960, -30288613, -29459475
    .word 1061903752, -150481673, -970183046, -943624694
    .word 10803375, 16507783, 991823, 24218453
    .word 346045930, 528765421, 31769360, 775748051
    .word 4245657, 30168142, 13903088, -7793692
    .word 135993828, 966324206, 445333706, -249641931
    .word -29764309, -29713204, 23548637, -11748292
    .word -953388918, -951751959, 754292987, -376312831
    .word 23290569, 14361538, -16870545, 29752851
    .word 746026739, 460018446, -540385152, 953021903
    .word -12454956, -306619, 1580251, -4668352
    .word -398948184, -9821399, 50617462, -149533290
    .word -23199650, 32746036, -30957733, -13054595
    .word -743114487, 1048897450, -991615816, -418155389
    .word 10644217, 15039355, -23605290, 15020949
    .word 340947896, 481729792, -756107655, 481140224
    .word -18046171, 3018063, -4519248, -15620750
    .word -578041957, 96672421, -144757298, -500352618
    .word 10855080, 33203314, -29327708, 21920719
    .word 347702108, 1063544650, -939404029, 702148690
    .word 32138282, -6711061, -9990139, -6403119
    .word 1029430312, -214963874, -319996940, -205100098
    .word 21445831, 27809899, -32303393, 12661815
    .word 686937419, 890786664, -1034719028, 405574142
    .word -4171809, 27854856, -18258224, -31892688
    .word -133628382, 892226694, -584834287, -1021563622
    .word 15083923, 22434358, 25389829, -3953281
    .word 483157362, 718601204, 813268724, -126628651
    .word 11427384, 19917104, -19232316, -27285100
    .word 366033737, 637970336, -616035700, -873976680
    .word -3366136, 32926721, -30730482, 25420151
    .word -107821645, 1054685022, -984336676, 814239976
    .word -2094989, -30789878, -1916032, -5703649
    .word -67105179, -986239206, -61372958, -182695179
    .word 12622864, 19273569, -20015642, 23745456
    .word 404326492, 617357087, -641126635, 760597352
    .word -21609819, 29990951, -18727404, 1284701
    .word -692190165, 960648551, -599862723, 41150618
    .word -7275257, 21284476, 23234151, -13448442
    .word -233035795, 681769012, 744219598, -430770812
    .word 2962871, 18550648, 5824325, -16013921
    .word 94904551, 594201002, 186560585, -512946389
    .word -11481932, -31717918, -28155154, -30184656
    .word -367780980, -1015965515, -901845623, -966853170
    .word -24978042, 19146998, -22745816, 2910696
    .word -800078659, 613302855, -728577603, 93233319
    .word 22830405, 6005718, 17607222, -19805344
    .word 731287097, 192370835, 563981859, -634390521
    .word 7469132, 13135006, -7191486, 21306721
    .word 239245859, 420731056, -230352502, 682481548
    .word -32597883, 15919108, 25692539, 18171025
    .word -1044151920, 509909407, 822964912, 582041191
    .word -28007398, 18378042, -21275720, 33344518
    .word -897112809, 588672210, -681488546, 1068067595
    .word 25165620, -6576233, 32810586, 24194825
    .word 806087022, -210645161, 1050965069, 774991216
    .word 26247308, -11806379, -6281174, -25186843
    .word 840734874, -378173432, -201194044, -806766822
    .word -18841824, 4752207, -24914988, -7859494
    .word -603527742, 152219273, -798058959, -251749654
    .word -25090047, -10017473, -23351481, 23875824
    .word -803666322, -320872483, -747977828, 764773205
    .word 29516477, -4834251, 19423681, 6693676
    .word 945450541, -154847248, 622165366, 214407011
    .word 14223835, -19108181, -22148477, 26551040
    .word 455607643, -612059497, -709444070, 850463798
    .word -3041198, -12376954, -11970879, 29526130
    .word -97413465, -396449680, -383442578, 945759739
    .word -19955125, 26439168, 28089135, 7571784
    .word -639188198, 846880395, 899730950, 242533934
    .word -10133662, 11802791, -20668396, -11278293
    .word -324594166, 378058504, -662035181, -361258162
    .word -26609105, 501070, 1101440, -15621815
    .word -852323695, 16049914, 35280533, -500386731
    .word -21252153, 14825489, 10510641, 16614922
    .word -680733665, 474879390, 336669286, 532197220
    .word 5418683, -6122205, 21035345, -32875554
    .word 173567353, -196102063, 673789027, -1053046078
    .word -12004209, 15963116, -28225915, 14955223
    .word -384510180, 511319039, -904112189, 479034936
    .word -1803244, -27610379, 5859812, 6901361
    .word -57760214, -884395783, 187697279, 221059427
    .word -20423707, -28253562, -15991401, 4049201
    .word -654197479, -904997757, -512225044, 129701091
    .word 21838360, 30431222, -23149088, -11634104
    .word 699510625, 974750995, -741494921, -372655244
    .word 10871401, 20723508, 5277342, 5422965
    .word 348224890, 663800489, 169040020, 173704511
    .word -27175151, 26565621, -3371732, 6874625
    .word -870454873, 850930846, -108000892, 220203039
    .word 3658888, 12799481, -23982392, -18906174
    .word 117198866, 409983761, -768186715, -605588954
    .word -23036042, -2334017, -25314359, -3011042
    .word -737873913, -74761552, -810851323, -96447530
    .word -18711492, -29658394, -6253289, 29541564
    .word -599353041, -949996325, -200300851, 946254110
    .word 1675803, -26248761, 3144966, 3837119
    .word 53678115, -840781415, 100737287, 122907833
    .word -13212480, 29017958, -17260295, 15758258
    .word -423212647, 929482340, -552869343, 504757175
    .word 4729657, 321679, -24142885, 29695142
    .word 151496968, 10303790, -773327511, 951173410
    .word 21791949, 33019927, -19084333, -25113288
    .word 698024022, 1057670530, -611295615, -804410761
    .word 6663113, -31189283, -14126882, 23076888
    .word 213428039, -999032659, -452502114, 739182263
    .word 23262966, -23942321, 20998982, -32165346
    .word 745142579, -766903189, 672624274, -1030297206
    .word 21933801, 23193692, 15253776, 25780768
    .word 702567723, 742923644, 488597971, 825791000
    .word -13079640, -21563596, 25451024, 4253410
    .word -418957612, -690709583, 815228878, 136242167
    .word 27726202, -9932340, -12506077, 11615892
    .word 888105742, -318145564, -400585655, 372071890
    .word -5434096, 20912247, -9329539, 27130300
    .word -174061051, 669846041, -298837077, 869018238
    .word 3850550, 17831547, 19067956, 14188618
    .word 123338045, 571167276, 610771039, 454479597
    .word 30992508, -18481424, 22255020, 23051328
    .word 992729704, -591983668, 712856779, 738363543
    .word -2353857, -22968297, -24571234, -20901666
    .word -75397053, -735703954, -787048078, -669507118
    .word -4262656, 29993988, 668277, -28720377
    .word -136538328, 960745830, 21405768, -919950439
    .word -19062098, 30957831, -18534260, -32566806
    .word -610583400, 991618955, -593676073, -1043156484
    .word 11450787, -31203247, -7852906, -29296070
    .word 366783365, -999479944, -251538631, -938390623
    .word 26805462, -30187896, 3797219, -27151609
    .word 858613261, -966956951, 121629785, -869700792
    .word -4119013, -21872443, 2547411, -17694972
    .word -131937259, -700602348, 81596835, -566792604
    .word 17922735, -27318194, -17775983, -12959590
    .word 574088144, -875036723, -569387490, -415112257
    .word -29803724, -24410368, 23969990, 17142184
    .word -954651431, -781895334, 767789463, 549086097
    .word -4184159, 24550880, -29676706, -7986419
    .word -134023969, 786396113, -950582881, -255815224
    .word 3371737, 4521584, 25571129, 9075999
    .word 108001052, 144832123, 819075995, 290715866
    .word -1311893, 5992542, -3454705, 10209422
    .word -42021612, 191948791, -110658623, 327020855
    .word 6055310, -7222836, -251774, 33065545
    .word 193959331, -231356683, -8064644, 1059131733
    .word 4607759, -13646315, 3239000, -21569574
    .word 147592419, -437108938, 103749316, -690901066
    .word -19276836, -22469740, 32469274, -12004497
    .word -617461733, -719734535, 1040032409, -384519406
    .word 27487703, 15932310, -20251907, 11379266
    .word 880466313, 510332284, -648694505, 364492456
    .word 7626384, 3380087, -1534596, -28072852
    .word 244282842, 108268513, -49155074, -899209385
    .word 20106279, 20337864, 2516284, 16284767
    .word 644029854, 651447818, 80599798, 521621933
    .word -31075269, 346021, 20908762, 6041635
    .word -995380645, 11083496, 669734412, 193521303
    .word 2377275, -16417872, 27095157, -2638498
    .word 76147161, -525885456, 867892562, -84514468
    .word 22875685, -16571229, -16157065, -8388055
    .word 732737473, -530797677, -517531474, -268680139
    .word 19007570, 23543806, 17399473, 26499302
    .word 608836798, 754138244, 557327393, 848806564
    .word -16606935, 21221848, 5147170, -26141678
    .word -531941386, 679762957, 164870444, -837351410
    .word 11742919, -14735187, 3803793, -18832172
    .word 376140727, -471986902, 121840359, -603218576
    .word -19643452, -15145517, -19225372, -6330367
    .word -629204913, -485130297, -615813275, -202769758
    .word -23054577, 4284482, -25992211, 22617570
    .word -738467613, 137237443, -832563790, 724469719
    .word 3725057, -7250889, 24566643, 22465066
    .word 119318344, -232255256, 786901022, 719584821
    .word -24806790, -12688521, 9725482, -5534203
    .word -794593238, -406429570, 311519638, -177267606
    .word -24470869, -19827400, -30870406, -1801362
    .word -783833258, -635097002, -988818620, -57699931
    .word -22495368, -28110300, -8279282, -16886737
    .word -720555433, -900408892, -265196001, -540903802
    .word -9116662, 1032947, -2956015, 7931444
    .word -292018354, 33086615, -94684944, 254054304
    .word 11892952, -10261592, 14159363, -14759375
    .word 380946476, -328691927, 453542522, -472761674
    .word 24314401, 22028338, 30823405, 6825274
    .word 778821388, 705595864, 987313118, 218622263
    .word -9566931, 6547194, -17255753, 21547284
    .word -306441046, 209715005, -552723857, 690187089
    .word -10448267, 10247464, 28926736, 24493613
    .word -334671367, 328239389, 926560382, 784561778
    .word -14957416, 14598676, -7727181, -31761273
    .word -479105181, 467614280, -247511499, -1017354231
    .word 32952563, 15871964, -1052729, -17676073
    .word 1055512774, 508399324, -33720257, -566187245
    .word 14813053, 4114409, -15930974, -33305101
    .word 474481049, 131789787, -510289490, -1066805018
    .word 16136464, 13534223, 3068142, 19571753
    .word 516871598, 433518487, 98276516, 626908302
    .word 25436735, -12109890, -8550603, 19701729
    .word 814771183, -387895278, -273886759, 631071599
    .word 27759269, 4581441, 1347032, 21353206
    .word 889164920, 146749420, 43147159, 683970522
    .word 20056668, 16816902, 24730469, 21029584
    .word 642440750, 538666898, 792148579, 673604495
    .word 32193797, 11409806, -32490361, 5422622
    .word 1031208528, 365470692, -1040707853, 173693524
    .word 24771403, 13661534, 31328318, -28502681
    .word 793459747, 437596422, 1003486128, -912977358
    .word 16690303, 6712935, -30470974, -21405494
    .word 534611770, 215023901, -976024302, -685645373
    .word 24543113, 12489770, -9007494, -11392730
    .word 786147326, 400063321, -288521563, -364923725
    .word -6073763, 15633965, -24508614, -15735800
    .word -194550404, 500775912, -785042279, -504037817
    .word -2584503, 28135502, -32561389, 10968436
    .word -82784939, 901216144, -1042982971, 351333045
    .word 5197919, -8564010, 1671998, -16128756
    .word 166495999, -274316203, 53556236, -516624701
    .word 12456814, -27885294, 16166917, -2049460
    .word 399007698, -893201662, 517847046, -65646827
    .word -9910857, 9079252, -29386429, 3729934
    .word -317457436, 290820064, -941284938, 119474561
    .word 27800122, -26924199, -17341559, 21729750
    .word 890473494, -862416559, -555472333, 696031708
    .word 260894, -3911496, 15773573, -4846176
    .word 8356769, -125290224, 505247734, -155229221
    .word -32948563, 886475, -5037087, 18240572
    .word -1055384649, 28394929, -161344344, 584268870
    .word 16700301, -23066416, -32802164, 9587618
    .word 534932019, -738846831, -1050695302, 307103677
    .word -8058359, -8427948, -753415, 8091215
    .word -258119554, -269957963, -24132847, 259171974
    .word -18654399, -6300522, 809508, 22764684
    .word -597524279, -201813785, 25929577, 729181969
    .word -13046584, -21241597, -21704418, 16451054
    .word -417898786, -680395543, -695220292, 526948318
    .word -22869315, -2902786, -13686332, 25117035
    .word -732533434, -92979951, -438390733, 804530783
    .word 346001, 8550426, 25212404, -1727496
    .word 11082855, 273881090, 807585574, -55333908
    .word 22693593, 26886418, -25445326, -9769568
    .word 726904833, 861206385, -815046364, -312931769
    .word -12286589, -4848074, -6360591, -15680962
    .word -393555173, -155290016, -203737872, -502281286
    .word -4586762, 11183714, -9401512, 25456133
    .word -146919858, 358228675, -301142464, 815392526
    .word 12125543, -27641357, 22114218, 30945330
    .word 388396664, -885388048, 708346710, 991218532
    .word 2471419, -15006724, -10740439, -3782842
    .word 79162714, -480684579, -344030010, -121169272
    .word 18051426, -16117202, -27585070, -4628020
    .word 578210282, -516254611, -883585103, -148241405
    .word -3571655, 5021384, -1437865, 31368546
    .word -114404682, 160841357, -46056657, 1004774682
    .word 25877321, -26806524, 7753937, -30038479
    .word 828883716, -858647278, 248368528, -962170934
    .word -1928426, 5453476, 4775862, -4213161
    .word -61769953, 174681817, 152976973, -134952940
    .word -421175, 20261824, 20159375, 1390764
    .word -13490774, 649012159, 645730587, 44547951
    .word 18994894, 21895474, -24401715, -3904343
    .word 608430770, 701340060, -781618167, -125061104
    .word 13767105, -23402116, -24507962, -1836527
    .word 440977996, -749599732, -785021395, -58826311
    .word -12914800, 20754701, -22532379, -15626397
    .word -413677576, 664799640, -721740942, -500533499
    .word 12271686, -22160169, 15252634, 8222317
    .word 393077811, -709818580, 488561391, 263371339
    .word -7163923, 14242442, -26198649, 19711223
    .word -229469624, 456203649, -839176264, 631375704
    .word 9686229, 13662313, 11704783, 3884889
    .word 310262314, 437621374, 374919182, 124437968
    .word -14460788, -1873617, 7291952, 17190380
    .word -463197550, -60014351, 233570557, 550629876
    .word 1199027, -26262522, -6304826, 21755854
    .word 38406370, -841222198, -201951647, 696867853
    .word 11400347, -15087080, 30437101, 3837914
    .word 365167708, -483258485, 974939307, 122933298
    .word -28881209, -13433952, -2969487, -14848497
    .word -925102094, -430306679, -95116470, -475616366
    .word -29924161, 4409067, -26024754, -2034423
    .word -958509182, 141228060, -833606184, -65165173
    .word 29558480, 11866351, -20803556, -24070443
    .word 946795951, 380094412, -666364529, -771007101
    .word -29633115, 26723152, -8627613, 15997014
    .word -949186606, 855976766, -276353488, 512404836
    .word 25806994, -1411943, -31039869, 4605791
    .word 826631053, -45226342, -994246737, 147529381
    .word -17882884, 17395895, -21507758, 3079867
    .word -572811666, 557212785, -688921020, 98652082
    .word 31172987, -25199405, -29539826, 29958795
    .word 998510677, -807169199, -946198440, 959618553
    .word 25839187, 11048733, -6003997, -19149280
    .word 827662236, 353905061, -192315709, -613375951
    .word 11171383, 3837781, 11247369, -28642991
    .word 357833698, 122929038, 360267626, -917471667
    .word -30090836, -11599910, 4792413, 2811612
    .word -963847995, -371559966, 153507123, 90059531
    .word 7620025, 32240219, 19237465, -1726285
    .word 244079155, 1032695484, 616200629, -55295118
    .word -28706963, 6448559, -11982948, 16072825
    .word -919520772, 206555599, -383829163, 514833159
    .word -1119728, -22982315, -21710623, 32205870
    .word -35866321, -736152968, -695419046, 1031595242
    .word -1289936, 12067174, -15062046, -11484218
    .word -41318301, 386527030, -482456614, -367854203
    .word 13498355, 14331815, 9563824, -28522698
    .word 432369589, 459066380, 306341525, -913618528
    .word -22732260, 8093145, 27117377, -15944265
    .word -728143387, 259233794, 868604297, -510715218
    .word -19782602, -32369508, 26118964, -7281056
    .word -633662065, -1036836776, 836623851, -233221544
    .word 12048006, 10074540, -14630519, -1545005
    .word 385913054, 322700412, -468634252, -49488488
    .word 29166491, 11585746, 13670333, -12148150
    .word 934240042, 371106275, 437878265, -389120795
    .word 16016052, -9452435, -18784490, 776547
    .word 513014647, -302773593, -601691260, 24873794
    .word 23073564, -16957583, 21166380, 29501146
    .word 739075791, -543173090, 677986246, 944959470
    .word 29070895, -22012924, -24900970, 1706955
    .word 931177980, -705102134, -797609944, 54675954
    .word -23343110, -6925342, -865007, -16073568
    .word -747709694, -221827569, -27707281, -514856958
    .word -27081661, 22189792, 33484920, -7706315
    .word -867460268, 710767442, 1072564851, -246843134
    .word 6076299, -9283579, -25072557, 30289519
    .word 194631635, -297364919, -803106095, 970212066
    .word 1628472, 32408286, 4047266, -10268956
    .word 52162043, 1038078885, 129639111, -328927806
    .word -22176189, -30813549, -716831, -10795771
    .word -710331721, -986997418, -22961015, -345802364
    .word -32459986, -4286684, 5990912, -4681223
    .word -1039734903, -137307976, 191896580, -149945565
    .word 20463903, -12380955, -12842686, 25610768
    .word 655485008, -396577837, -411367672, 820345683
    .word 12029382, 21843562, -16198445, -784540
    .word 385316504, 699677252, -518856928, -25129820
    .word 25739600, 9490482, 16400846, 11589231
    .word 824472336, 303992287, 525340092, 371217904
    .word 30347738, -3788387, 11833492, -6880037
    .word 972076895, -121346885, 379041896, -220376392
    .word 3862312, 22333932, -8844976, 27669146
    .word 123714797, 715384431, -283315903, 886278165
    .word 19171835, 8940515, -25031132, 3054538
    .word 614098416, 286376140, -801779200, 97840762
    .word 3611190, -10094239, -31264589, 23068647
    .word 115671038, -323331396, -1001444807, 738918293
    .word -28248981, -2794999, -18654474, -16573499
    .word -904851022, -89527396, -597526681, -530870388
    .word 3905943, 24304812, 13085454, 9157030
    .word 125112354, 778514240, 419143842, 293311393
    .word -23722839, 15329869, -22503740, 26216975
    .word -759872900, 491035327, -720823599, 839763269
    .word 10772009, 19243340, -25183187, -27246058
    .word 345041237, 616388813, -806649716, -872726115
    .word -29513834, -25505853, -4873009, -11961426
    .word -945365883, -816985121, -156088716, -383139786
    .word -3535958, -29295778, -13281535, 30526625
    .word -113261261, -938381270, -425424567, 977806875
    .word -21509225, 30465693, 5928913, 18487814
    .word -688968010, 975855145, 189910673, 592188348
    .word 19940046, -2495296, -8142374, 33237438
    .word 638705198, -79927525, -260810662, 1064637685
    .word -7957753, 21537014, 32448831, 30442873
    .word -254897015, 689858127, 1039377594, 975124191
    .word 10641270, -12966601, -22128947, -19268975
    .word 340853500, -415336828, -708818499, -617209935
    .word 9593551, 26995597, 31031598, 20100990
    .word 307293719, 864703528, 993981807, 643860440
    .word 14327234, 22221418, -3632578, 26329386
    .word 458919645, 711780464, -116356123, 843363937
    .word 10301678, -2666842, -20825646, -30774213
    .word 329975933, -85422363, -667072100, -985737436
    .word 17509741, -5826515, -21496698, 17959417
    .word 560859418, -186630734, -688566754, 575263116
    .word -5819023, -22193385, 1446354, 22300745
    .word -186390755, -710882531, 46328570, 714321409
    .word 9156869, 15842798, 13101471, 30280577
    .word 293306236, 507465100, 419656887, 969925643
    .word -30317644, -13381619, -11138028, -32807063
    .word -971112946, -428630386, -356765294, -1050852223
    .word 25868152, 5697504, 29797738, -6335387
    .word 828590022, 182498346, 954459691, -202930555
    .word -10976221, 23551836, 32613764, -30494023
    .word -351582409, 754395455, 1044660609, -976762591
    .word 25921141, -15632871, 31583704, 21682567
    .word 830287327, -500740869, 1011666468, 694520376
    .word 30512807, -17285912, 31608130, 1316992
    .word 977364267, -553689889, 1012448865, 42184940
    .word -10762959, -22384804, -26108523, 10036495
    .word -344751354, -717013926, -836289412, 321481782
    .word -25265771, -835684, 3687635, -26196319
    .word -809294987, -26768028, 118119669, -839101631
    .word -25106752, -14361226, -15552602, 23788326
    .word -804201405, -460008452, -498169750, 761970532
    .word 26208002, -22610337, -14701161, -6078114
    .word 839475852, -724238037, -470897005, -194689772
    .word -21722954, -30871963, 22692717, -8398162
    .word -695814024, -988868493, 726876774, -269003879
    .word -13929532, 30085646, 26203511, -27733907
    .word -446180741, 963681753, 839332000, -888352543
    .word -20153570, -10221268, -2946937, 12173547
    .word -645544645, -327400298, -94394164, 389934293
    .word -12561381, -5389229, 5151520, 10447555
    .word -402357113, -172623903, 165009780, 334648560
    .word 11870201, 25348860, 22308636, 24320034
    .word 380217733, 811956434, 714574168, 779001820
    .word 7655778, 15701680, -4867644, -28296992
    .word 245224369, 502944910, -155916868, -906388876
    .word -20490106, 3604927, -27310714, -4332678
    .word -656324324, 115470426, -874797129, -138781222
    .word -22925555, 5369559, 20355752, -1545375
    .word -734334873, 171993848, 652020793, -49500339
    .word 10344471, 20911956, 29409295, -33468316
    .word 331346648, 669836719, 942017365, -1072033003
    .word -13481802, -3191076, 23985651, -22158010
    .word -431839376, -102214249, 768291105, -709749424
    .word 1985781, -31395717, 22948993, 21068724
    .word 63607107, -1005645004, 735085622, 674858199
    .word 28345161, 22969282, -23444380, 1544335
    .word 907931791, 735735505, -750953502, 49467027
    .word -25816644, 19651799, 29203935, -17739919
    .word -826940154, 629472278, 935439421, -568232314
    .word -22135471, 31944995, 3486468, -5064555
    .word -709027471, 1023239082, 111676033, -162224180
    .word -12988215, 29644593, 32779308, -12365889
    .word -416029152, 949554261, 1049963195, -396095254
    .word -25226071, -6746685, -24538952, -23921492
    .word -808023345, -216104957, -786014044, -766236010
    .word 2754353, -21254094, 22496009, 32623456
    .word 88225452, -680795838, 720575965, 1044971056
    .word 28574373, 31131255, -19957849, -29370783
    .word 915273744, 997173948, -639275451, -940783776
    .word 24039785, -29464932, 31280798, -15314076
    .word 770025086, -943799489, 1001964002, -490529457
    .word -2270119, 15938926, 4574243, -9169440
    .word -72714817, 510544203, 146518859, -293708901
    .word -20703918, 2889423, -12388781, 6725326
    .word -663172996, 92551917, -396828514, 215420801
    .word 28793621, -25491100, -2244853, 11423846
    .word 922296538, -816512563, -71905515, 365920411
    .word 14828729, 14182554, -10141792, 20808994
    .word 474983172, 454285359, -324854580, 666538715
    .word -12698068, 32656122, -13876005, -7326498
    .word -406735372, 1046017390, -444466202, -234677109
    .word 25110285, 30346089, -27322137, 24747797
    .word 804314571, 972024076, -875163022, 792703617
    .word 18106710, 7055442, -16817056, -22049449
    .word 579981099, 225994839, -538671831, -706272076
    .word -6064815, 7707162, -5883393, -25250972
    .word -194263788, 246870265, -188452609, -808820956
    .word -15946848, -11193365, -15875852, -20372552
    .word -510797955, -358537809, -508523862, -652558919
    .word -28117538, -16358000, -14803930, -27110687
    .word -900640735, -523967679, -474188828, -868390008
    .word -23051467, -24775252, -14316696, 28925460
    .word -738367995, -793583036, -458582099, 926519510
    .word 19752120, -7266267, -23775768, 33003613
    .word 632685688, -232747833, -761568284, 1057147971
    .word -23031782, 6218498, -3383499, 21753691
    .word -737737460, 199186451, -108377804, 696798569
    .word -5605235, 3227919, -14796277, -13850167
    .word -179542852, 103394378, -473943693, -443638578
    .word 29842697, 25931715, 17084482, 8904033
    .word 955899786, 830626026, 547237828, 285207575
    .word -28837105, 20657645, -25439, -15111132
    .word -923689387, 661690813, -814844, -484028901
    .word 10803375, 991823, 23290569, -16870545
    .word 346045930, 31769360, 746026739, -540385152
    .word 32822877, 22667083, 5135589, 32680924
    .word 1051358766, 726055684, 164499490, 1046811830
    .word -30239869, -9974026, -19615270, 13994855
    .word -968621713, -319480820, -628302207, 448273120
    .word 10644217, -23605290, 32138282, -9990139
    .word 340947896, -756107655, 1029430312, -319996940
    .word -4929517, -764795, 31198938, 12343139
    .word -157898740, -24497363, 999341921, 395366542
    .word 8126814, -23557738, -13526525, -23023595
    .word 260312255, -754584504, -433271911, -737475220
    .word 15083923, 25389829, -2094989, -1916032
    .word 483157362, 813268724, -67105179, -61372958
    .word 11204800, -27344615, 6846747, -19611958
    .word 358904087, -875883021, 219310071, -628196119
    .word 13448332, -1839799, 4523033, -5749680
    .word 430767289, -58931117, 144878537, -184169610
    .word -7275257, 23234151, -24978042, -22745816
    .word -233035795, 744219598, -800078659, -728577603
    .word -129855, 19511652, 18925067, 16818130
    .word -4159422, 624983190, 606194121, 538706232
    .word -27845215, 10623362, 28960928, 5636027
    .word -891917880, 340279884, 927655596, 180529159
    .word -32597883, 25692539, 26247308, -6281174
    .word -1044151920, 822964912, 840734874, -201194044
    .word 30343416, -28675382, 16652588, -24545445
    .word 971938456, -918509192, 533403710, -786222023
    .word 18664214, -5234237, -956956, 33112688
    .word 597838666, -167659311, -30652526, 1060641783
    .word 29516477, 19423681, -19955125, 28089135
    .word 945450541, 622165366, -639188198, 899730950
    .word 6400783, 33420250, -15889607, 30150989
    .word 205025273, 1070493388, -508964452, 965774773
    .word 2920997, -13412357, 5053820, -2194581
    .word 93563273, -429614963, 161880324, -70295239
    .word -21252153, 10510641, -1803244, 5859812
    .word -680733665, 336669286, -57760214, 187697279
    .word -3846235, -29391776, 24549553, 24823863
    .word -123199830, -941456209, 786353608, 795140108
    .word 18239087, -11956943, 11549916, 18380286
    .word 584221304, -382996190, 369958594, 588744089
    .word 10871401, 5277342, -23036042, -25314359
    .word 348224890, 169040020, -737873913, -810851323
    .word -32416374, 6154624, -5873439, -17813296
    .word -1038337954, 197140485, -188133770, -570582673
    .word -12156342, 5384948, 11040951, -21155258
    .word -389383195, 172486778, 353655794, -677629994
    .word -13212480, -17260295, 6663113, -14126882
    .word -423212647, -552869343, 213428039, -452502114
    .word 18438930, 7374953, 30617725, 4653819
    .word 590622531, 236229185, 980724925, 149067780
    .word -7276737, -22605284, 6487014, 17607282
    .word -233083201, -724076183, 207787362, 563983781
    .word -13079640, 25451024, 3850550, 19067956
    .word -418957612, 815228878, 123338045, 610771039
    .word -4900228, 14364166, -29535659, 14009590
    .word -156960575, 460102624, -946064965, 448745101
    .word -6959472, -32716270, 20368644, 3877793
    .word -222920797, -1047944007, 652433741, 124210674
    .word -4262656, 668277, 26805462, 3797219
    .word -136538328, 21405768, 858613261, 121629785
    .word 31964958, -9707854, -30084760, -19860766
    .word 1023878522, -310954990, -963653373, -636165758
    .word 30269300, -30481370, -18040522, -4798580
    .word 969564426, -976357299, -577861013, -153704660
    .word -29803724, 23969990, -1311893, -3454705
    .word -954651431, 767789463, -42021612, -110658623
    .word -2013444, -22488948, -17109843, 18161545
    .word -64493189, -720349792, -548050173, 581737534
    .word 938635, -32831840, -9421821, -601969
    .word 30065681, -1051645862, -301792987, -19281838
    .word -19276836, 32469274, 20106279, 2516284
    .word -617461733, 1040032409, 644029854, 80599798
    .word 605045, 16820059, -30230441, 32245983
    .word 19380366, 538768021, -968319722, 1032880113
    .word 23663977, -1462406, 30771995, 22433804
    .word 757987475, -46842736, 985666390, 718583459
    .word 22875685, -16157065, 11742919, 3803793
    .word 732737473, -517531474, 376140727, 121840359
    .word -23643573, 4970010, -23305181, 17995387
    .word -757333909, 159195782, -746494780, 576415281
    .word -14594940, 7988276, -7865102, 16724503
    .word -467494611, 255874706, -251929285, 535707240
    .word 3725057, 24566643, -22495368, -8279282
    .word 119318344, 786901022, -720555433, -265196001
    .word 23483593, 23544408, -12133567, 8537841
    .word 752209544, 754157527, -388653683, 273477976
    .word 776464, -14932604, 31047771, 3232208
    .word 24871136, -478310421, 994499848, 103531760
    .word 24314401, 30823405, -14957416, -7727181
    .word 778821388, 987313118, -479105181, -247511499
    .word -29090024, -8915592, -22271370, -22684695
    .word -931790706, -285577824, -713380490, -726619819
    .word 3509747, 7598635, 28484255, -4007117
    .word 112421689, 243394006, 912387149, -128353087
    .word 16136464, 3068142, 20056668, 24730469
    .word 516871598, 98276516, 642440750, 792148579
    .word 8922899, 16088463, 12458656, 14055791
    .word 285811877, 515334064, 399066700, 450224978
    .word -33062333, -4516262, 5415345, -27947208
    .word -1059028848, -144661653, 173460432, -895184847
    .word 16690303, -30470974, -2584503, -32561389
    .word 534611770, -976024302, -82784939, -1042982971
    .word 8652797, 31415632, 20416653, 17874475
    .word 277160164, 1006282907, 653971530, 572542315
    .word 28313689, 5929940, -29830559, 18738783
    .word 906923702, 189943569, -955510990, 600227206
    .word -9910857, -29386429, -32948563, -5037087
    .word -317457436, -941284938, -1055384649, -161344344
    .word 30968860, -24803832, 28486536, -32398546
    .word 991972228, -794498490, 912460213, -1037766901
    .word -866315, -16811007, 1504677, 17816852
    .word -27749178, -538478073, 48196730, 570696576
    .word -18654399, 809508, 346001, 25212404
    .word -597524279, 25929577, 11082855, 807585574
    .word 5749596, -7261499, -32774063, 26073961
    .word 184166920, -232595108, -1049795191, 835182347
    .word -7207942, -8268550, -13911511, -18955376
    .word -230879609, -264852241, -445603505, -607164957
    .word -4586762, -9401512, 18051426, -27585070
    .word -146919858, -301142464, 578210282, -883585103
    .word -10049297, -1313608, -6814581, -3155713
    .word -321891847, -42076546, -218279753, -101081527
    .word 30215636, -18296393, 24856436, 23928968
    .word 967845499, -586056888, 796183463, 766475476
    .word -1928426, 4775862, 13767105, -24507962
    .word -61769953, 152976973, 440977996, -785021395
    .word 10862645, -8816105, -14618734, -23571328
    .word 347944424, -282391128, -468256763, -755019809
    .word 16464627, -10422549, 31820427, 5835132
    .word 527383079, -333847586, 1019249009, 186906747
    .word -7163923, -26198649, 1199027, -6304826
    .word -229469624, -839176264, 38406370, -201951647
    .word -23341216, 18437997, -32977262, -16677693
    .word -747649027, 590592646, -1056303915, -534207855
    .word -31000988, 25142638, 33055749, 30327928
    .word -993001329, 805350879, 1058817954, 971442356
    .word -29924161, -26024754, 25806994, -31039869
    .word -958509182, -833606184, 826631053, -994246737
    .word -4216600, -1242147, -27571826, 32977576
    .word -135063096, -39787558, -883160881, 1056313973
    .word 30251024, -16182163, -702876, -31535050
    .word 968979022, -518335395, -22514018, -1010108019
    .word 25839187, -6003997, 7620025, 19237465
    .word 827662236, -192315709, 244079155, 616200629
    .word 4245657, -23124582, 30168142, -13396661
    .word 135993828, -740709963, 966324206, -429112200
    .word -30233836, -12262130, 2944702, -33415580
    .word -968428468, -392771720, 94322574, -1070343802
    .word -1289936, -15062046, -19782602, 26118964
    .word -41318301, -482456614, -633662065, 836623851
    .word 13903088, -709041, -7793692, -10981105
    .word 445333706, -22711491, -249641931, -351738850
    .word 32976808, -29401461, -5360053, -3002362
    .word 1056289373, -941766432, -171689359, -96169498
    .word 16016052, -18784490, -23343110, -865007
    .word 513014647, -601691260, -747709694, -27707281
    .word -12454956, 28625280, -306619, 25031716
    .word -398948184, 916904361, -9821399, 801797906
    .word -5858466, -28592787, -5515860, 2492855
    .word -187654165, -915863568, -176680056, 79849337
    .word 1628472, 4047266, 20463903, -12842686
    .word 52162043, 129639111, 655485008, -411367672
    .word 1580251, -22302963, -4668352, -11135575
    .word 50617462, -714392454, -149533290, -356686722
    .word -20758510, 29423098, 30936717, -6790036
    .word -664921648, 942459493, 990942647, -217493545
    .word 30347738, 11833492, 3611190, -31264589
    .word 972076895, 379041896, 115671038, -1001444807
    .word -18046171, 14313083, 3018063, 31163847
    .word -578041957, 458466370, 96672421, 998217911
    .word -7308441, -7880673, 17018086, 5914826
    .word -234098721, -252428044, 545111079, 189459448
    .word -23722839, -22503740, -3535958, -13281535
    .word -759872900, -720823599, -113261261, -425424567
    .word -4519248, -7031973, -15620750, 6894752
    .word -144757298, -225243097, -500352618, 220847732
    .word 13007180, 12695253, 12591614, 3213193
    .word 416636625, 406645204, 403325515, 102922685
    .word -7957753, 32448831, 14327234, -3632578
    .word -254897015, 1039377594, 458919645, -116356123
    .word 21445831, 28247765, 27809899, -30534215
    .word 686937419, 904812072, 890786664, -978049992
    .word -27662035, -23878467, 33381302, -2173718
    .word -886050390, -764857864, 1069245833, -69626970
    .word -5819023, 1446354, 25868152, 29797738
    .word -186390755, 46328570, 828590022, 954459691
    .word -32303393, 2655229, 12661815, -7798130
    .word -1034719028, 85050384, 405574142, -249784086
    .word 17238629, -29511051, 2665233, -20447831
    .word 552175354, -945276740, 85370825, -654970202
    .word 30512807, 31608130, -25106752, -15552602
    .word 977364267, 1012448865, -804201405, -498169750
    .word 11427384, -9492068, 19917104, -32344397
    .word 366033737, -304043089, 637970336, -1036032439
    .word 25132667, 27280417, -29816877, 9537974
    .word 805031496, 873826677, -955072738, 305513516
    .word -13929532, 26203511, 11870201, 22308636
    .word -446180741, 839332000, 380217733, 714574168
    .word -19232316, 13086547, -27285100, -16647552
    .word -616035700, 419178852, -873976680, -533242401
    .word -8489997, -30661720, 11598534, -14794336
    .word -271945472, -982134141, 371515891, -473881520
    .word -22925555, 20355752, 1985781, 22948993
    .word -734334873, 652020793, 63607107, 735085622
    .word 12622864, 9452757, 19273569, -16430520
    .word 404326492, 302783907, 617357087, -526290588
    .word -1711690, 31080347, -11000777, -6938795
    .word -54827622, 995543299, -352368969, -222258486
    .word -22135471, 3486468, 2754353, 22496009
    .word -709027471, 111676033, 88225452, 720575965
    .word -20015642, 23842877, 23745456, 17565151
    .word -641126635, 763717871, 760597352, 562634271
    .word -15676839, 16021075, 16291085, 19979416
    .word -502149221, 513175540, 521824306, 639966270
    .word -2270119, 4574243, 14828729, -10141792
    .word -72714817, 146518859, 474983172, -324854580
    .word 2962871, -11024297, 18550648, 17156478
    .word 94904551, -353122345, 594201002, 549543952
    .word -21816491, -32402197, 17069106, -19447267
    .word -698810133, -1037883847, 546745315, -622920856
    .word 18106710, -16817056, -28117538, -14803930
    .word 579981099, -538671831, -900640735, -474188828
    .word 5824325, -12644593, -16013921, 23724248
    .word 186560585, -405022500, -512946389, 759918032
    .word 29522394, -26870200, -26915884, -31759527
    .word 945640071, -860686902, -862150219, -1017298304
    .word -23031782, -3383499, -28837105, -25439
    .word -737737460, -108377804, -923689387, -814844
    .word 22830405, -5810190, 6005718, 24886407
    .word 731287097, -186107823, 192370835, 797143473
    .word -29932502, -139747, 32386921, 15528538
    .word -958776355, -4476275, 1037394537, 497398950
    .word -30239869, -19615270, 8126814, -13526525
    .word -968621713, -628302207, 260312255, -433271911
    .word 17607222, -3302841, -19805344, -7364050
    .word 563981859, -105794225, -634390521, -235879948
    .word -5371426, -10490744, -19082617, 31211055
    .word -172053651, -336031959, -611240650, 999730044
    .word 13448332, 4523033, -27845215, 28960928
    .word 430767289, 144878537, -891917880, 927655596
    .word -28007398, -24380739, 18378042, 17332331
    .word -897112809, -780946279, 588672210, 555176749
    .word 14715294, -28397205, 28789630, 6549319
    .word 471349703, -909598827, 922168702, 209783071
    .word 18664214, -956956, 2920997, 5053820
    .word 597838666, -30652526, 93563273, 161880324
    .word -21275720, 6305462, 33344518, -13070994
    .word -681488546, 201972019, 1068067595, -418680670
    .word -8312036, 28307252, -7386638, -5682960
    .word -266245153, 906717517, -236603471, -182032483
    .word 18239087, 11549916, -12156342, 11040951
    .word 584221304, 369958594, -389383195, 353655794
    .word -18841824, 1973802, 4752207, -20778795
    .word -603527742, 63223405, 152219273, -665571402
    .word -4375818, 946056, 27785316, -3952622
    .word -140163052, 30303385, 889999239, -126607542
    .word -7276737, 6487014, -6959472, 20368644
    .word -233083201, 207787362, -222920797, 652433741
    .word -24914988, 4567566, -7859494, 23576703
    .word -798058959, 146304986, -251749654, 755191977
    .word -18791821, -31803891, 18864631, -14179778
    .word -601926081, -1018719340, 604258279, -454196440
    .word 30269300, -18040522, 938635, -9421821
    .word 969564426, -577861013, 30065681, -301792987
    .word 14223835, -1783527, -19108181, 6957072
    .word 455607643, -57128653, -612059497, 222843922
    .word 1865654, 12052789, -26708873, 33438821
    .word 59759286, 386066260, -855519391, 1071088241
    .word 23663977, 30771995, -14594940, -7865102
    .word 757987475, 985666390, -467494611, -251929285
    .word -22148477, 26765093, 26551040, -31853689
    .word -709444070, 857320190, 850463798, -1020314434
    .word 2115247, -17143712, 13982101, -25819604
    .word 67754069, -549135041, 447864593, -827034967
    .word 776464, 31047771, 3509747, 28484255
    .word 24871136, 994499848, 112421689, 912387149
    .word -10133662, 28160461, 11802791, 10409055
    .word -324594166, 902015613, 378058504, 333415356
    .word -1084392, -4290339, -22671800, 10811069
    .word -34734464, -137425050, -726206775, 346292379
    .word -33062333, 5415345, 28313689, -29830559
    .word -1059028848, 173460432, 906923702, -955510990
    .word -20668396, -25257019, -11278293, -15781558
    .word -662035181, -809014649, -361258162, -505503504
    .word 23613437, -5353361, -21987298, 15687493
    .word 756368614, -171475006, -704281300, 502490482
    .word -866315, 1504677, -7207942, -13911511
    .word -27749178, 48196730, -230879609, -445603505
    .word 5418683, 16682538, -6122205, -2143528
    .word 173567353, 534363047, -196102063, -68659946
    .word 11820770, 10858005, 5790043, -21823725
    .word 378634395, 347795799, 185462489, -699041848
    .word 30215636, 24856436, 16464627, 31820427
    .word 967845499, 796183463, 527383079, 1019249009
    .word 21035345, -22655737, -32875554, 33283474
    .word 673789027, -725692257, -1053046078, 1066112277
    .word -498693, -8526147, -6449735, 13405285
    .word -15973775, -273103402, -206593268, 429388438
    .word -31000988, 33055749, 30251024, -702876
    .word -993001329, 1058817954, 968979022, -22514018
    .word -20423707, 3059136, -28253562, -13087212
    .word -654197479, 97988042, -904997757, -419200153
    .word -29953550, -4625509, -10815276, -5226478
    .word -959450549, -148160974, -346427135, -167410781
    .word -30233836, 2944702, 32976808, -5360053
    .word -968428468, 94322574, 1056289373, -171689359
    .word -15991401, -7864674, 4049201, -10869480
    .word -512225044, -251915576, 129701091, -348163358
    .word 18948180, -20740997, -2067114, -3233975
    .word 606934460, -664360684, -66212307, -103588359
    .word -5858466, -5515860, -20758510, 30936717
    .word -187654165, -176680056, -664921648, 990942647
    .word -27175151, -23086515, 26565621, -5334525
    .word -870454873, -739490628, 850930846, -170871664
    .word 260876, 17298492, 6238185, -26574650
    .word 8356192, 554092842, 199817051, -851220057
    .word -7308441, 17018086, 13007180, 12591614
    .word -234098721, 545111079, 416636625, 403325515
    .word -3371732, 11934529, 6874625, 4408947
    .word -108000892, 382278241, 220203039, 141224216
    .word 29306414, -4709961, -12912923, 11998738
    .word 938721955, -150866080, -413617453, 384334937
    .word -27662035, 33381302, 17238629, 2665233
    .word -886050390, 1069245833, 552175354, 85370825
    .word -18711492, 23787429, -29658394, 1861004
    .word -599353041, 761941800, -949996325, 59610340
    .word -27812457, 5411595, 32983907, 30726616
    .word -890868600, 173340315, 1056516763, 984212843
    .word 25132667, -29816877, -8489997, 11598534
    .word 805031496, -955072738, -271945472, 371515891
    .word -6253289, -31762043, 29541564, -21905547
    .word -200300851, -1017378895, 946254110, -701662711
    .word 15763119, 22166538, -11200540, -31146199
    .word 504912879, 710022587, -358767634, -997652623
    .word -1711690, -11000777, -15676839, 16291085
    .word -54827622, -352368969, -502149221, 521824306
    .word 4729657, -20883222, 321679, -4239491
    .word 151496968, -668916333, 10303790, -135796324
    .word 15084113, -22666638, -15494770, -27871965
    .word 483163448, -726041430, -496317317, -892774717
    .word -21816491, 17069106, 29522394, -26915884
    .word -698810133, 546745315, 945640071, -862150219
    .word -24142885, 10702941, 29695142, -15587081
    .word -773327511, 342828901, 951173410, -499274157
    .word -1690211, 19355809, -203069, -17152690
    .word -54139622, 619991339, -6504560, -549422617
    .word -29932502, 32386921, -5371426, -19082617
    .word -958776355, 1037394537, -172053651, -611240650
    .word 23262966, 23863571, -23942321, 29672485
    .word 745142579, 764380726, -766903189, 950447677
    .word -22140976, 15463412, 14805671, 31628937
    .word -709203803, 495312881, 474244594, 1013115339
    .word 14715294, 28789630, -8312036, -7386638
    .word 471349703, 922168702, -266245153, -236603471
    .word 20998982, -15632210, -32165346, 6829524
    .word 672624274, -500719697, -1030297206, 218758396
    .word -23087942, 9615335, 13444017, 9720430
    .word -739536336, 307991488, 430629074, 311357816
    .word -4375818, 27785316, -18791821, 18864631
    .word -140163052, 889999239, -601926081, 604258279
    .word 27726202, -28361972, -9932340, -19178432
    .word 888105742, -908470268, -318145564, -614309727
    .word 27948853, 22281168, 8833815, -25525250
    .word 895237538, 713694332, 282958402, -817606432
    .word 1865654, -26708873, 2115247, 13982101
    .word 59759286, -855519391, 67754069, 447864593
    .word -12506077, 16564538, 11615892, -20077419
    .word -400585655, 530583356, 372071890, -643105431
    .word -32877239, -14873629, -26580178, 17578706
    .word -1053100050, -476421376, -851397126, 563068455
    .word -1084392, -22671800, 23613437, -21987298
    .word -34734464, -726206775, 756368614, -704281300
    .word 30992508, 22357907, -18481424, 28022174
    .word 992729704, 716152381, -591983668, 897586104
    .word 31671429, -11432851, -29418380, -3366155
    .word 1014476413, -366208852, -942308369, -107822254
    .word 11820770, 5790043, -498693, -6449735
    .word 378634395, 185462489, -15973775, -206593268
    .word 22255020, -20054957, 23051328, 2648599
    .word 712856779, -642385944, 738363543, 84838016
    .word 10619489, -33346355, -12413978, -8241631
    .word 340155826, -1068126436, -397635606, -263989991
    .word -29953550, -10815276, 18948180, -2067114
    .word -959450549, -346427135, 606934460, -66212307
    .word -19062098, 10949284, 30957831, -13030901
    .word -610583400, 350719582, 991618955, -417396439
    .word -21953948, 28031630, 9133938, -16699693
    .word -703213057, 897888991, 292571726, -534912544
    .word 260876, 6238185, 29306414, -12912923
    .word 8356192, 199817051, 938721955, -413617453
    .word -18534260, 3154309, -32566806, 2532460
    .word -593676073, 101036555, -1043156484, 81117936
    .word -4318480, -27312306, -27988061, 7280122
    .word -138326442, -874848123, -896493420, 233191627
    .word -27812457, 32983907, 15763119, -11200540
    .word -890868600, 1056516763, 504912879, -358767634
    .word -4119013, -11882854, -21872443, -28273015
    .word -131937259, -380623025, -700602348, -905620862
    .word -32842158, -30923468, -6191584, -21115051
    .word -1051976361, -990518264, -198324361, -676342112
    .word 15084113, -15494770, -1690211, -203069
    .word 483163448, -496317317, -54139622, -6504560
    .word 2547411, 33372591, -17694972, 21181023
    .word 81596835, 1068966809, -566792604, 678455280
    .word -7212439, -5729539, -4957212, 27752738
    .word -231023654, -183524468, -158785846, 888955724
    .word -22140976, 14805671, -23087942, 13444017
    .word -709203803, 474244594, -739536336, 430629074
    .word -4184159, 9513120, 24550880, -19174795
    .word -134023969, 304717411, 786396113, -614193229
    .word -9710748, 5495751, 26303602, -16665359
    .word -311047689, 176035939, 842538043, -533812782
    .word 27948853, 8833815, -32877239, -26580178
    .word 895237538, 282958402, -1053100050, -851397126
    .word -29676706, -8463142, -7986419, 32131197
    .word -950582881, -271085272, -255815224, 1029203370
    .word -11717094, -382340, -29806883, 10559431
    .word -375313520, -12246840, -954752617, 338232092
    .word 31671429, -29418380, 10619489, -12413978
    .word 1014476413, -942308369, 340155826, -397635606
    .word 6055310, 6100137, -7222836, 21161542
    .word 193959331, 195395197, -231356683, 677831279
    .word 26592621, 25264750, 19481191, 21587635
    .word 851795691, 809262283, 624007485, 691479583
    .word -21953948, 9133938, -4318480, -27988061
    .word -703213057, 292571726, -138326442, -896493420
    .word -251774, -15549784, 33065545, -3514063
    .word -8064644, -498079486, 1059131733, -112559936
    .word 7938169, -7975246, -15234980, -4727448
    .word 254269714, -255457338, -487995911, -151426211
    .word -32842158, -6191584, -7212439, -4957212
    .word -1051976361, -198324361, -231023654, -158785846
    .word 27487703, 1861080, 15932310, -21298551
    .word 880466313, 59612775, 510332284, -682219852
    .word 10288416, 348698, -18376313, 1325911
    .word 329551134, 11169243, -588616828, 42470627
    .word -9710748, 26303602, -11717094, -29806883
    .word -311047689, 842538043, -375313520, -954752617
    .word -20251907, -8334970, 11379266, -6789371
    .word -648694505, -266979758, 364492456, -217472244
    .word -8853153, 17390498, 23973625, -20019556
    .word -283577823, 557039912, 767905897, -641252005
    .word 26592621, 19481191, 7938169, -15234980
    .word 851795691, 624007485, 254269714, -487995911
    .word -31075269, 16631553, 346021, 7331549
    .word -995380645, 532729932, 11083496, 234838899
    .word -12500543, 21222250, 760741, 8033110
    .word -400408394, 679775833, 24367508, 257310796
    .word 10288416, -18376313, -8853153, 23973625
    .word 329551134, -588616828, -283577823, 767905897
    .word 20908762, -14831041, 6041635, -15295159
    .word 669734412, -475057228, 193521303, -489923522
    .word 15259149, -3327724, 25059404, 3658823
    .word 488770075, -106591259, 802684788, 117196784
    .word -12500543, 760741, 15259149, 25059404
    .word -400408394, 24367508, 488770075, 802684788
.Lwntt_i1_1024:
    .word 1, 32
    .word -15259149, -488770075
    .word 12500543, 400408394
    .word 8853153, 283577823
    .word -10288416, -329551134
    .word -7938169, -254269714
    .word -26592621, -851795691
    .word 11717094, 375313520
    .word 9710748, 311047689
    .word 7212439, 231023654
    .word 32842158, 1051976361
    .word 4318480, 138326442
    .word 21953948, 703213057
    .word -10619489, -340155826
    .word -31671429, -1014476413
    .word 32877239, 1053100050
    .word -27948853, -895237538
    .word 23087942, 739536336
    .word 22140976, 709203803
    .word 1690211, 54139622
    .word -15084113, -483163448
    .word -15763119, -504912879
    .word 27812457, 890868600
    .word -29306414, -938721955
    .word -260876, -8356192
    .word -18948180, -606934460
    .word 29953550, 959450549
    .word 498693, 15973775
    .word -11820770, -378634395
    .word -23613437, -756368614
    .word 1084392, 34734464
    .word -2115247, -67754069
    .word -1865654, -59759286
    .word 18791821, 601926081
    .word 4375818, 140163052
    .word 8312036, 266245153
    .word -14715294, -471349703
    .word 5371426, 172053651
    .word 29932502, 958776355
    .word -29522394, -945640071
    .word 21816491, 698810133
    .word 15676839, 502149221
    .word 1711690, 54827622
    .word 8489997, 271945472
    .word -25132667, -805031496
    .word -17238629, -552175354
    .word 27662035, 886050390
    .word -13007180, -416636625
    .word 7308441, 234098721
    .word 20758510, 664921648
    .word 5858466, 187654165
    .word -32976808, -1056289373
    .word 30233836, 968428468
    .word -30251024, -968979022
    .word 31000988, 993001329
    .word -16464627, -527383079
    .word -30215636, -967845499
    .word 7207942, 230879609
    .word 866315, 27749178
    .word -28313689, -906923702
    .word 33062333, 1059028848
    .word -3509747, -112421689
    .word -776464, -24871136
    .word 14594940, 467494611
    .word -23663977, -757987475
    .word -938635, -30065681
    .word -30269300, -969564426
    .word 6959472, 222920797
    .word 7276737, 233083201
    .word 12156342, 389383195
    .word -18239087, -584221304
    .word -2920997, -93563273
    .word -18664214, -597838666
    .word 27845215, 891917880
    .word -13448332, -430767289
    .word -8126814, -260312255
    .word 30239869, 968621713
    .word 28837105, 923689387
    .word 23031782, 737737460
    .word 28117538, 900640735
    .word -18106710, -579981099
    .word -14828729, -474983172
    .word 2270119, 72714817
    .word -2754353, -88225452
    .word 22135471, 709027471
    .word -1985781, -63607107
    .word 22925555, 734334873
    .word -11870201, -380217733
    .word 13929532, 446180741
    .word 25106752, 804201405
    .word -30512807, -977364267
    .word -25868152, -828590022
    .word 5819023, 186390755
    .word -14327234, -458919645
    .word 7957753, 254897015
    .word 3535958, 113261261
    .word 23722839, 759872900
    .word -3611190, -115671038
    .word -30347738, -972076895
    .word -20463903, -655485008
    .word -1628472, -52162043
    .word 23343110, 747709694
    .word -16016052, -513014647
    .word 19782602, 633662065
    .word 1289936, 41318301
    .word -7620025, -244079155
    .word -25839187, -827662236
    .word -25806994, -826631053
    .word 29924161, 958509182
    .word -1199027, -38406370
    .word 7163923, 229469624
    .word -13767105, -440977996
    .word 1928426, 61769953
    .word -18051426, -578210282
    .word 4586762, 146919858
    .word -346001, -11082855
    .word 18654399, 597524279
    .word 32948563, 1055384649
    .word 9910857, 317457436
    .word 2584503, 82784939
    .word -16690303, -534611770
    .word -20056668, -642440750
    .word -16136464, -516871598
    .word 14957416, 479105181
    .word -24314401, -778821388
    .word 22495368, 720555433
    .word -3725057, -119318344
    .word -11742919, -376140727
    .word -22875685, -732737473
    .word -20106279, -644029854
    .word 19276836, 617461733
    .word 1311893, 42021612
    .word 29803724, 954651431
    .word -26805462, -858613261
    .word 4262656, 136538328
    .word -3850550, -123338045
    .word 13079640, 418957612
    .word -6663113, -213428039
    .word 13212480, 423212647
    .word 23036042, 737873913
    .word -10871401, -348224890
    .word 1803244, 57760214
    .word 21252153, 680733665
    .word 19955125, 639188198
    .word -29516477, -945450541
    .word -26247308, -840734874
    .word 32597883, 1044151920
    .word 24978042, 800078659
    .word 7275257, 233035795
    .word 2094989, 67105179
    .word -15083923, -483157362
    .word -32138282, -1029430312
    .word -10644217, -340947896
    .word -23290569, -746026739
    .word -10803375, -346045930
    .word 14796277, 473943693
    .word 5605235, 179542852
    .word 14316696, 458582099
    .word 23051467, 738367995
    .word 5883393, 188452609
    .word 6064815, 194263788
    .word 13876005, 444466202
    .word 12698068, 406735372
    .word 12388781, 396828514
    .word 20703918, 663172996
    .word 19957849, 639275451
    .word -28574373, -915273744
    .word -32779308, -1049963195
    .word 12988215, 416029152
    .word 23444380, 750953502
    .word -28345161, -907931791
    .word -29409295, -942017365
    .word -10344471, -331346648
    .word 4867644, 155916868
    .word -7655778, -245224369
    .word 2946937, 94394164
    .word 20153570, 645544645
    .word 14701161, 470897005
    .word -26208002, -839475852
    .word 26108523, 836289412
    .word 10762959, 344751354
    .word -32613764, -1044660609
    .word 10976221, 351582409
    .word -13101471, -419656887
    .word -9156869, -293306236
    .word 20825646, 667072100
    .word -10301678, -329975933
    .word 22128947, 708818499
    .word -10641270, -340853500
    .word -5928913, -189910673
    .word 21509225, 688968010
    .word 25183187, 806649716
    .word -10772009, -345041237
    .word 18654474, 597526681
    .word 28248981, 904851022
    .word 8844976, 283315903
    .word -3862312, -123714797
    .word 16198445, 518856928
    .word -12029382, -385316504
    .word 716831, 22961015
    .word 22176189, 710331721
    .word -33484920, -1072564851
    .word 27081661, 867460268
    .word -21166380, -677986246
    .word -23073564, -739075791
    .word 14630519, 468634252
    .word -12048006, -385913054
    .word -9563824, -306341525
    .word -13498355, -432369589
    .word 11982948, 383829163
    .word 28706963, 919520772
    .word -11247369, -360267626
    .word -11171383, -357833698
    .word 21507758, 688921020
    .word 17882884, 572811666
    .word 20803556, 666364529
    .word -29558480, -946795951
    .word -30437101, -974939307
    .word -11400347, -365167708
    .word -11704783, -374919182
    .word -9686229, -310262314
    .word 22532379, 721740942
    .word 12914800, 413677576
    .word -20159375, -645730587
    .word 421175, 13490774
    .word 1437865, 46056657
    .word 3571655, 114404682
    .word -22114218, -708346710
    .word -12125543, -388396664
    .word 25445326, 815046364
    .word -22693593, -726904833
    .word 21704418, 695220292
    .word 13046584, 417898786
    .word 32802164, 1050695302
    .word -16700301, -534932019
    .word 17341559, 555472333
    .word -27800122, -890473494
    .word -1671998, -53556236
    .word -5197919, -166495999
    .word 9007494, 288521563
    .word -24543113, -786147326
    .word 32490361, 1040707853
    .word -32193797, -1031208528
    .word 8550603, 273886759
    .word -25436735, -814771183
    .word 1052729, 33720257
    .word -32952563, -1055512774
    .word 17255753, 552723857
    .word 9566931, 306441046
    .word 2956015, 94684944
    .word 9116662, 292018354
    .word -9725482, -311519638
    .word 24806790, 794593238
    .word 19225372, 615813275
    .word 19643452, 629204913
    .word -17399473, -557327393
    .word -19007570, -608836798
    .word -20908762, -669734412
    .word 31075269, 995380645
    .word 20251907, 648694505
    .word -27487703, -880466313
    .word 251774, 8064644
    .word -6055310, -193959331
    .word 29676706, 950582881
    .word 4184159, 134023969
    .word -2547411, -81596835
    .word 4119013, 131937259
    .word 18534260, 593676073
    .word 19062098, 610583400
    .word -22255020, -712856779
    .word -30992508, -992729704
    .word 12506077, 400585655
    .word -27726202, -888105742
    .word -20998982, -672624274
    .word -23262966, -745142579
    .word 24142885, 773327511
    .word -4729657, -151496968
    .word 6253289, 200300851
    .word 18711492, 599353041
    .word 3371732, 108000892
    .word 27175151, 870454873
    .word 15991401, 512225044
    .word 20423707, 654197479
    .word -21035345, -673789027
    .word -5418683, -173567353
    .word 20668396, 662035181
    .word 10133662, 324594166
    .word 22148477, 709444070
    .word -14223835, -455607643
    .word 24914988, 798058959
    .word 18841824, 603527742
    .word 21275720, 681488546
    .word 28007398, 897112809
    .word -17607222, -563981859
    .word -22830405, -731287097
    .word -5824325, -186560585
    .word -2962871, -94904551
    .word 20015642, 641126635
    .word -12622864, -404326492
    .word 19232316, 616035700
    .word -11427384, -366033737
    .word 32303393, 1034719028
    .word -21445831, -686937419
    .word 4519248, 144757298
    .word 18046171, 578041957
    .word -1580251, -50617462
    .word 12454956, 398948184
    .word -13903088, -445333706
    .word -4245657, -135993828
    .word 4216600, 135063096
    .word 23341216, 747649027
    .word -10862645, -347944424
    .word 10049297, 321891847
    .word -5749596, -184166920
    .word -30968860, -991972228
    .word -8652797, -277160164
    .word -8922899, -285811877
    .word 29090024, 931790706
    .word -23483593, -752209544
    .word 23643573, 757333909
    .word -605045, -19380366
    .word 2013444, 64493189
    .word -31964958, -1023878522
    .word 4900228, 156960575
    .word -18438930, -590622531
    .word 32416374, 1038337954
    .word 3846235, 123199830
    .word -6400783, -205025273
    .word -30343416, -971938456
    .word 129855, 4159422
    .word -11204800, -358904087
    .word 4929517, 157898740
    .word -32822877, -1051358766
    .word -29842697, -955899786
    .word -19752120, -632685688
    .word 15946848, 510797955
    .word -25110285, -804314571
    .word -28793621, -922296538
    .word -24039785, -770025086
    .word 25226071, 808023345
    .word 25816644, 826940154
    .word 13481802, 431839376
    .word 20490106, 656324324
    .word 12561381, 402357113
    .word 21722954, 695814024
    .word 25265771, 809294987
    .word -25921141, -830287327
    .word 30317644, 971112946
    .word -17509741, -560859418
    .word -9593551, -307293719
    .word -19940046, -638705198
    .word 29513834, 945365883
    .word -3905943, -125112354
    .word -19171835, -614098416
    .word -25739600, -824472336
    .word 32459986, 1039734903
    .word -6076299, -194631635
    .word -29070895, -931177980
    .word -29166491, -934240042
    .word 22732260, 728143387
    .word 1119728, 35866321
    .word 30090836, 963847995
    .word -31172987, -998510677
    .word 29633115, 949186606
    .word 28881209, 925102094
    .word 14460788, 463197550
    .word -12271686, -393077811
    .word -18994894, -608430770
    .word -25877321, -828883716
    .word -2471419, -79162714
    .word 12286589, 393555173
    .word 22869315, 732533434
    .word 8058359, 258119554
    .word -260894, -8356769
    .word -12456814, -399007698
    .word 6073763, 194550404
    .word -24771403, -793459747
    .word -27759269, -889164920
    .word -14813053, -474481049
    .word 10448267, 334671367
    .word -11892952, -380946476
    .word 24470869, 783833258
    .word 23054577, 738467613
    .word 16606935, 531941386
    .word -2377275, -76147161
    .word -7626384, -244282842
    .word -4607759, -147592419
    .word -3371737, -108001052
    .word -17922735, -574088144
    .word -11450787, -366783365
    .word 2353857, 75397053
    .word 5434096, 174061051
    .word -21933801, -702567723
    .word -21791949, -698024022
    .word -1675803, -53678115
    .word -3658888, -117198866
    .word -21838360, -699510625
    .word 12004209, 384510180
    .word 26609105, 852323695
    .word 3041198, 97413465
    .word 25090047, 803666322
    .word -25165620, -806087022
    .word -7469132, -239245859
    .word 11481932, 367780980
    .word 21609819, 692190165
    .word 3366136, 107821645
    .word 4171809, 133628382
    .word -10855080, -347702108
    .word 23199650, 743114487
    .word 29764309, 953388918
    .word -33152086, -1061903752
    .word -3214868, -102976337
    .word 9651400, 309146696
    .word -14100841, -451667987
    .word -14948421, -478817060
    .word 5963609, 191022030
    .word -11773816, -377130398
    .word -9638560, -308735415
    .word -12764981, -408878681
    .word 20190915, 646740853
    .word 30078256, 963445042
    .word -16129494, -516648340
    .word -10591320, -339253537
    .word 15185938, 486425033
    .word -17934231, -574456376
    .word 22377453, 716778464
    .word -30034424, -962041047
    .word 1360630, 43582721
    .word -10735821, -343882089
    .word -10571894, -338631298
    .word -10485027, -335848836
    .word -13323551, -426770394
    .word -29454583, -943467997
    .word 30403438, 973861038
    .word -5853664, -187500351
    .word -30141422, -965468330
    .word -6405805, -205186134
    .word -29422185, -942430248
    .word -25041147, -802099993
    .word -22012039, -705073786
    .word -17051990, -546197067
    .word 8924415, 285860436
    .word -32011403, -1025366215
    .word 1044674, 33462245
    .word -10929425, -350083473
    .word 24462046, 783550647
    .word 31521572, 1009676301
    .word 10592251, 339283358
    .word -8267909, -264831709
    .word -9599482, -307483696
    .word -26421477, -846313730
    .word -28328154, -907387035
    .word -17029779, -545485621
    .word -8005929, -256440154
    .word -8876219, -284316657
    .word 342000, 10954698
    .word 23771360, 761427090
    .word -33297672, -1066567057
    .word -32498298, -1040962085
    .word -3236093, -103656201
    .word -1233474, -39509751
    .word 19370166, 620451212
    .word -669659, -21450035
    .word 17470656, 559607475
    .word -4022568, -128848002
    .word -19044686, -610025671
    .word 22665459, 726003665
    .word 757961, 24278461
    .word 5980588, 191565889
    .word 25601898, 820061565
    .word -22098577, -707845709
    .word -6223812, -199356665
    .word -18952304, -607066557
    .word 4998095, 160095381
    .word 4579362, 146682827
    .word 16390563, 525010714
    .word -32613110, -1044639660
    .word 20948796, 671016752
    .word -17032487, -545572361
    .word 15078899, 482996437
    .word -3465518, -111004978
    .word 27515458, 881355341
    .word -5222976, -167298607
    .word 9398700, 301052392
    .word -24215976, -775668709
    .word -21632028, -692901547
    .word -16954090, -543061205
    .word -2305907, -73861153
    .word 29264060, 937365302
    .word -11433938, -366243670
    .word 12119071, 388189357
    .word -23056615, -738532893
    .word -26565929, -850940712
    .word 2735661, 87626724
    .word -443929, -14219614
    .word -12162410, -389577561
    .word 23917870, 766119993
    .word -24368828, -780564755
    .word -561661, -17990721
    .word -15076226, -482910817
    .word -21895727, -701348164
    .word -1141861, -36575269
    .word 3405808, 109092390
    .word -22569778, -722938880
    .word -8817797, -282445325
    .word 5484835, 175686286
    .word 27511709, 881235256
    .word 13366988, 428161736
    .word 8149964, 261053779
    .word -28238718, -904522285
    .word -274619, -8796398
    .word -23996585, -768641335
.Lwntt_i1_512:
    .word 1, 32
    .word 12500543, 400408394
    .word -10288416, -329551134
    .word -26592621, -851795691
    .word 9710748, 311047689
    .word 32842158, 1051976361
    .word 21953948, 703213057
    .word -31671429, -1014476413
    .word -27948853, -895237538
    .word 22140976, 709203803
    .word -15084113, -483163448
    .word 27812457, 890868600
    .word -260876, -8356192
    .word 29953550, 959450549
    .word -11820770, -378634395
    .word 1084392, 34734464
    .word -1865654, -59759286
    .word 4375818, 140163052
    .word -14715294, -471349703
    .word 29932502, 958776355
    .word 21816491, 698810133
    .word 1711690, 54827622
    .word -25132667, -805031496
    .word 27662035, 886050390
    .word 7308441, 234098721
    .word 5858466, 187654165
    .word 30233836, 968428468
    .word 31000988, 993001329
    .word -30215636, -967845499
    .word 866315, 27749178
    .word 33062333, 1059028848
    .word -776464, -24871136
    .word -23663977, -757987475
    .word -30269300, -969564426
    .word 7276737, 233083201
    .word -18239087, -584221304
    .word -18664214, -597838666
    .word -13448332, -430767289
    .word 30239869, 968621713
    .word 23031782, 737737460
    .word -18106710, -579981099
    .word 2270119, 72714817
    .word 22135471, 709027471
    .word 22925555, 734334873
    .word 13929532, 446180741
    .word -30512807, -977364267
    .word 5819023, 186390755
    .word 7957753, 254897015
    .word 23722839, 759872900
    .word -30347738, -972076895
    .word -1628472, -52162043
    .word -16016052, -513014647
    .word 1289936, 41318301
    .word -25839187, -827662236
    .word 29924161, 958509182
    .word 7163923, 229469624
    .word 1928426, 61769953
    .word 4586762, 146919858
    .word 18654399, 597524279
    .word 9910857, 317457436
    .word -16690303, -534611770
    .word -16136464, -516871598
    .word -24314401, -778821388
    .word -3725057, -119318344
    .word -22875685, -732737473
    .word 19276836, 617461733
    .word 29803724, 954651431
    .word 4262656, 136538328
    .word 13079640, 418957612
    .word 13212480, 423212647
    .word -10871401, -348224890
    .word 21252153, 680733665
    .word -29516477, -945450541
    .word 32597883, 1044151920
    .word 7275257, 233035795
    .word -15083923, -483157362
    .word -10644217, -340947896
    .word -10803375, -346045930
    .word 5605235, 179542852
    .word 23051467, 738367995
    .word 6064815, 194263788
    .word 12698068, 406735372
    .word 20703918, 663172996
    .word -28574373, -915273744
    .word 12988215, 416029152
    .word -28345161, -907931791
    .word -10344471, -331346648
    .word -7655778, -245224369
    .word 20153570, 645544645
    .word -26208002, -839475852
    .word 10762959, 344751354
    .word 10976221, 351582409
    .word -9156869, -293306236
    .word -10301678, -329975933
    .word -10641270, -340853500
    .word 21509225, 688968010
    .word -10772009, -345041237
    .word 28248981, 904851022
    .word -3862312, -123714797
    .word -12029382, -385316504
    .word 22176189, 710331721
    .word 27081661, 867460268
    .word -23073564, -739075791
    .word -12048006, -385913054
    .word -13498355, -432369589
    .word 28706963, 919520772
    .word -11171383, -357833698
    .word 17882884, 572811666
    .word -29558480, -946795951
    .word -11400347, -365167708
    .word -9686229, -310262314
    .word 12914800, 413677576
    .word 421175, 13490774
    .word 3571655, 114404682
    .word -12125543, -388396664
    .word -22693593, -726904833
    .word 13046584, 417898786
    .word -16700301, -534932019
    .word -27800122, -890473494
    .word -5197919, -166495999
    .word -24543113, -786147326
    .word -32193797, -1031208528
    .word -25436735, -814771183
    .word -32952563, -1055512774
    .word 9566931, 306441046
    .word 9116662, 292018354
    .word 24806790, 794593238
    .word 19643452, 629204913
    .word -19007570, -608836798
    .word 31075269, 995380645
    .word -27487703, -880466313
    .word -6055310, -193959331
    .word 4184159, 134023969
    .word 4119013, 131937259
    .word 19062098, 610583400
    .word -30992508, -992729704
    .word -27726202, -888105742
    .word -23262966, -745142579
    .word -4729657, -151496968
    .word 18711492, 599353041
    .word 27175151, 870454873
    .word 20423707, 654197479
    .word -5418683, -173567353
    .word 10133662, 324594166
    .word -14223835, -455607643
    .word 18841824, 603527742
    .word 28007398, 897112809
    .word -22830405, -731287097
    .word -2962871, -94904551
    .word -12622864, -404326492
    .word -11427384, -366033737
    .word -21445831, -686937419
    .word 18046171, 578041957
    .word 12454956, 398948184
    .word -4245657, -135993828
    .word 23341216, 747649027
    .word 10049297, 321891847
    .word -30968860, -991972228
    .word -8922899, -285811877
    .word -23483593, -752209544
    .word -605045, -19380366
    .word -31964958, -1023878522
    .word -18438930, -590622531
    .word 3846235, 123199830
    .word -30343416, -971938456
    .word -11204800, -358904087
    .word -32822877, -1051358766
    .word -19752120, -632685688
    .word -25110285, -804314571
    .word -24039785, -770025086
    .word 25816644, 826940154
    .word 20490106, 656324324
    .word 21722954, 695814024
    .word -25921141, -830287327
    .word -17509741, -560859418
    .word -19940046, -638705198
    .word -3905943, -125112354
    .word -25739600, -824472336
    .word -6076299, -194631635
    .word -29166491, -934240042
    .word 1119728, 35866321
    .word -31172987, -998510677
    .word 28881209, 925102094
    .word -12271686, -393077811
    .word -25877321, -828883716
    .word 12286589, 393555173
    .word 8058359, 258119554
    .word -12456814, -399007698
    .word -24771403, -793459747
    .word -14813053, -474481049
    .word -11892952, -380946476
    .word 23054577, 738467613
    .word -2377275, -76147161
    .word -4607759, -147592419
    .word -17922735, -574088144
    .word 2353857, 75397053
    .word -21933801, -702567723
    .word -1675803, -53678115
    .word -21838360, -699510625
    .word 26609105, 852323695
    .word 25090047, 803666322
    .word -7469132, -239245859
    .word 21609819, 692190165
    .word 4171809, 133628382
    .word 23199650, 743114487
    .word -33152086, -1061903752
    .word 9651400, 309146696
    .word -14948421, -478817060
    .word -11773816, -377130398
    .word -12764981, -408878681
    .word 30078256, 963445042
    .word -10591320, -339253537
    .word -17934231, -574456376
    .word -30034424, -962041047
    .word -10735821, -343882089
    .word -10485027, -335848836
    .word -29454583, -943467997
    .word -5853664, -187500351
    .word -6405805, -205186134
    .word -25041147, -802099993
    .word -17051990, -546197067
    .word -32011403, -1025366215
    .word -10929425, -350083473
    .word 31521572, 1009676301
    .word -8267909, -264831709
    .word -26421477, -846313730
    .word -17029779, -545485621
    .word -8876219, -284316657
    .word 23771360, 761427090
    .word -32498298, -1040962085
    .word -1233474, -39509751
    .word -669659, -21450035
    .word -4022568, -128848002
    .word 22665459, 726003665
    .word 5980588, 191565889
    .word -22098577, -707845709
    .word -18952304, -607066557
    .word 4579362, 146682827
    .word -32613110, -1044639660
    .word -17032487, -545572361
    .word -3465518, -111004978
    .word -5222976, -167298607
    .word -24215976, -775668709
    .word -16954090, -543061205
    .word 29264060, 937365302
    .word 12119071, 388189357
    .word -26565929, -850940712
    .word -443929, -14219614
    .word 23917870, 766119993
    .word -561661, -17990721
    .word -21895727, -701348164
    .word 3405808, 109092390
    .word -8817797, -282445325
    .word 27511709, 881235256
    .word 8149964, 261053779
    .word -274619, -8796398
.Lwntt_i1_256:
    .word 1, 32
    .word -10288416, -329551134
    .word 9710748, 311047689
    .word 21953948, 703213057
    .word -27948853, -895237538
    .word -15084113, -483163448
    .word -260876, -8356192
    .word -11820770, -378634395
    .word -1865654, -59759286
    .word -14715294, -471349703
    .word 21816491, 698810133
    .word -25132667, -805031496
    .word 7308441, 234098721
    .word 30233836, 968428468
    .word -30215636, -967845499
    .word 33062333, 1059028848
    .word -23663977, -757987475
    .word 7276737, 233083201
    .word -18664214, -597838666
    .word 30239869, 968621713
    .word -18106710, -579981099
    .word 22135471, 709027471
    .word 13929532, 446180741
    .word 5819023, 186390755
    .word 23722839, 759872900
    .word -1628472, -52162043
    .word 1289936, 41318301
    .word 29924161, 958509182
    .word 1928426, 61769953
    .word 18654399, 597524279
    .word -16690303, -534611770
    .word -24314401, -778821388
    .word -22875685, -732737473
    .word 29803724, 954651431
    .word 13079640, 418957612
    .word -10871401, -348224890
    .word -29516477, -945450541
    .word 7275257, 233035795
    .word -10644217, -340947896
    .word 5605235, 179542852
    .word 6064815, 194263788
    .word 20703918, 663172996
    .word 12988215, 416029152
    .word -10344471, -331346648
    .word 20153570, 645544645
    .word 10762959, 344751354
    .word -9156869, -293306236
    .word -10641270, -340853500
    .word -10772009, -345041237
    .word -3862312, -123714797
    .word 22176189, 710331721
    .word -23073564, -739075791
    .word -13498355, -432369589
    .word -11171383, -357833698
    .word -29558480, -946795951
    .word -9686229, -310262314
    .word 421175, 13490774
    .word -12125543, -388396664
    .word 13046584, 417898786
    .word -27800122, -890473494
    .word -24543113, -786147326
    .word -25436735, -814771183
    .word 9566931, 306441046
    .word 24806790, 794593238
    .word -19007570, -608836798
    .word -27487703, -880466313
    .word 4184159, 134023969
    .word 19062098, 610583400
    .word -27726202, -888105742
    .word -4729657, -151496968
    .word 27175151, 870454873
    .word -5418683, -173567353
    .word -14223835, -455607643
    .word 28007398, 897112809
    .word -2962871, -94904551
    .word -11427384, -366033737
    .word 18046171, 578041957
    .word -4245657, -135993828
    .word 10049297, 321891847
    .word -8922899, -285811877
    .word -605045, -19380366
    .word -18438930, -590622531
    .word -30343416, -971938456
    .word -32822877, -1051358766
    .word -25110285, -804314571
    .word 25816644, 826940154
    .word 21722954, 695814024
    .word -17509741, -560859418
    .word -3905943, -125112354
    .word -6076299, -194631635
    .word 1119728, 35866321
    .word 28881209, 925102094
    .word -25877321, -828883716
    .word 8058359, 258119554
    .word -24771403, -793459747
    .word -11892952, -380946476
    .word -2377275, -76147161
    .word -17922735, -574088144
    .word -21933801, -702567723
    .word -21838360, -699510625
    .word 25090047, 803666322
    .word 21609819, 692190165
    .word 23199650, 743114487
    .word 9651400, 309146696
    .word -11773816, -377130398
    .word 30078256, 963445042
    .word -17934231, -574456376
    .word -10735821, -343882089
    .word -29454583, -943467997
    .word -6405805, -205186134
    .word -17051990, -546197067
    .word -10929425, -350083473
    .word -8267909, -264831709
    .word -17029779, -545485621
    .word 23771360, 761427090
    .word -1233474, -39509751
    .word -4022568, -128848002
    .word 5980588, 191565889
    .word -18952304, -607066557
    .word -32613110, -1044639660
    .word -3465518, -111004978
    .word -24215976, -775668709
    .word 29264060, 937365302
    .word -26565929, -850940712
    .word 23917870, 766119993
    .word -21895727, -701348164
    .word -8817797, -282445325
    .word 8149964, 261053779
.Lwntt_i1_128:
    .word 1, 32
    .word 9710748, 311047689
    .word -27948853, -895237538
    .word -260876, -8356192
    .word -1865654, -59759286
    .word 21816491, 698810133
    .word 7308441, 234098721
    .word -30215636, -967845499
    .word -23663977, -757987475
    .word -18664214, -597838666
    .word -18106710, -579981099
    .word 13929532, 446180741
    .word 23722839, 759872900
    .word 1289936, 41318301
    .word 1928426, 61769953
    .word -16690303, -534611770
    .word -22875685, -732737473
    .word 13079640, 418957612
    .word -29516477, -945450541
    .word -10644217, -340947896
    .word 6064815, 194263788
    .word 12988215, 416029152
    .word 20153570, 645544645
    .word -9156869, -293306236
    .word -10772009, -345041237
    .word 22176189, 710331721
    .word -13498355, -432369589
    .word -29558480, -946795951
    .word 421175, 13490774
    .word 13046584, 417898786
    .word -24543113, -786147326
    .word 9566931, 306441046
    .word -19007570, -608836798
    .word 4184159, 134023969
    .word -27726202, -888105742
    .word 27175151, 870454873
    .word -14223835, -455607643
    .word -2962871, -94904551
    .word 18046171, 578041957
    .word 10049297, 321891847
    .word -605045, -19380366
    .word -30343416, -971938456
    .word -25110285, -804314571
    .word 21722954, 695814024
    .word -3905943, -125112354
    .word 1119728, 35866321
    .word -25877321, -828883716
    .word -24771403, -793459747
    .word -2377275, -76147161
    .word -21933801, -702567723
    .word 25090047, 803666322
    .word 23199650, 743114487
    .word -11773816, -377130398
    .word -17934231, -574456376
    .word -29454583, -943467997
    .word -17051990, -546197067
    .word -8267909, -264831709
    .word 23771360, 761427090
    .word -4022568, -128848002
    .word -18952304, -607066557
    .word -3465518, -111004978
    .word 29264060, 937365302
    .word 23917870, 766119993
    .word -8817797, -282445325
.Lwntt_i1_64:
    .word 1, 32
    .word -27948853, -895237538
    .word -1865654, -59759286
    .word 7308441, 234098721
    .word -23663977, -757987475
    .word -18106710, -579981099
    .word 23722839, 759872900
    .word 1928426, 61769953
    .word -22875685, -732737473
    .word -29516477, -945450541
    .word 6064815, 194263788
    .word 20153570, 645544645
    .word -10772009, -345041237
    .word -13498355, -432369589
    .word 421175, 13490774
    .word -24543113, -786147326
    .word -19007570, -608836798
    .word -27726202, -888105742
    .word -14223835, -455607643
    .word 18046171, 578041957
    .word -605045, -19380366
    .word -25110285, -804314571
    .word -3905943, -125112354
    .word -25877321, -828883716
    .word -2377275, -76147161
    .word 25090047, 803666322
    .word -11773816, -377130398
    .word -29454583, -943467997
    .word -8267909, -264831709
    .word -4022568, -128848002
    .word -3465518, -111004978
    .word 23917870, 766119993
.Lwntt_i1_32:
    .word 1, 32
    .word -1865654, -59759286
    .word -23663977, -757987475
    .word 23722839, 759872900
    .word -22875685, -732737473
    .word 6064815, 194263788
    .word -10772009, -345041237
    .word 421175, 13490774
    .word -19007570, -608836798
    .word -14223835, -455607643
    .word -605045, -19380366
    .word -3905943, -125112354
    .word -2377275, -76147161
    .word -11773816, -377130398
    .word -8267909, -264831709
    .word -3465518, -111004978
.Lwntt_i1_16:
    .word 1, 32
    .word -23663977, -757987475
    .word -22875685, -732737473
    .word -10772009, -345041237
    .word -19007570, -608836798
    .word -605045, -19380366
    .word -2377275, -76147161
    .word -8267909, -264831709
.Lwntt_i1_pair4096:
    .word 26852250, 10931365, -24988523, -14108767
    .word 860111940, 350145614, -800414379, -451921867
    .word 15024812, -11496120, 21128779, -6677139
    .word 481263961, -368235439, 676781838, -213877309
    .word 1, -25059404, -15259149, -760741
    .word 32, -802684788, -488770075, -24367508
    .word -4915547, 5940312, 25525747, -17098963
    .word -157451263, 190275797, 817622351, -547701673
    .word 14746455, -7713148, 25525531, -31313143
    .word 472347830, -247062004, 817615432, -1003000053
    .word 12500543, -23973625, 8853153, 18376313
    .word 400408394, -767905897, 283577823, 588616828
    .word -6745762, 16890079, -17621306, 16700053
    .word -216075392, 541010851, -564432988, 534924075
    .word -24424147, -31465015, -6768243, 8725259
    .word -782336693, -1007864708, -216795487, 279481215
    .word -10288416, 15234980, -7938169, -19481191
    .word -329551134, 487995911, -254269714, -624007485
    .word 14556362, 1432345, 13154666, 12500969
    .word 466258908, 45879844, 421360791, 400422039
    .word -22253569, 26491973, -5229462, -20950071
    .word -712810301, 848571807, -167506362, -671057592
    .word -26592621, 29806883, 11717094, -26303602
    .word -851795691, 954752617, 375313520, -842538043
    .word 3357525, 27652911, -7689983, 11658592
    .word 107545824, 885758137, -246319999, 373439626
    .word 19324192, 29574055, 24285510, 29882052
    .word 618978606, 947294838, 777895972, 957160377
    .word 9710748, 4957212, 7212439, 6191584
    .word 311047689, 158785846, 231023654, 198324361
    .word -4220992, 29517292, 9822217, 18519911
    .word -135203777, 945476647, 314618184, 593216456
    .word -17948189, -29250598, 19690216, 3041078
    .word -574903469, -936934097, 630702823, 97409621
    .word 32842158, 27988061, 4318480, -9133938
    .word 1051976361, 896493420, 138326442, -292571726
    .word 18555521, -6943262, -25610712, 9078585
    .word 594357090, -222401570, -820343889, 290798699
    .word 12922962, 13530156, 12950567, -21025285
    .word 413939015, 433388216, 414823239, -673466792
    .word 21953948, 12413978, -10619489, 29418380
    .word 703213057, 397635606, -340155826, 942308369
    .word 16964240, 31801983, 27319889, 15401877
    .word 543386323, 1018658224, 875091016, 493341836
    .word 1171769, -8564995, 5599731, 16765787
    .word 37533261, -274347754, 179366552, 537029619
    .word -31671429, 26580178, 32877239, -8833815
    .word -1014476413, 851397126, 1053100050, -282958402
    .word -7966453, 16705450, -21372643, -17776450
    .word -255175687, 535096948, -684593114, -569402449
    .word -10093597, 1163339, -4618445, 2845772
    .word -323310832, 37263237, -147934705, 91153720
    .word -27948853, -13444017, 23087942, -14805671
    .word -895237538, -430629074, 739536336, -474244594
    .word 5268922, -11918172, 25696718, 11576803
    .word 168770316, -381754305, 823098771, 370819819
    .word -11836011, -31615878, 6518349, -27731399
    .word -379122583, -1012697043, 208791062, -888272208
    .word 22140976, 203069, 1690211, 15494770
    .word 709203803, 6504560, 54139622, 496317317
    .word 32876028, 31500189, -32523608, -29555192
    .word 1053061260, 1008991376, -1041772797, -946690632
    .word -32231829, 699687, 18629464, -31459836
    .word -1032426742, 22411870, 596725579, -1007698818
    .word -15084113, 11200540, -15763119, -32983907
    .word -483163448, 358767634, -504912879, -1056516763
    .word 13965111, -2906925, -30793272, 12934408
    .word 447320382, -93112529, -986347920, 414305645
    .word 17449547, 21956887, -18106526, -23599136
    .word 558931327, 703307197, -579975205, -755910535
    .word 27812457, 12912923, -29306414, -6238185
    .word 890868600, 413617453, -938721955, -199817051
    .word -30320606, -5626155, -12507253, -7175640
    .word -971207823, -180212947, -400623324, -229844935
    .word 25201157, -5271299, -6692327, 6030438
    .word 807225318, -168846455, -214363800, 193162649
    .word -260876, 2067114, -18948180, 10815276
    .word -8356192, 66212307, -606934460, 346427135
    .word 27905333, 13791015, 4873254, 657495
    .word 893843537, 441743864, 156096564, 21060406
    .word -10463929, -32319844, 22896845, 30635082
    .word -335173040, -1035245975, 733415255, 981280891
    .word 29953550, 6449735, 498693, -5790043
    .word 959450549, 206593268, 15973775, -185462489
    .word -9097207, 1615402, 2849465, 18883108
    .word -291395185, 51743394, 91272011, 604850121
    .word -8783295, -27561075, 17185903, 29270247
    .word -281340182, -882816512, 550486472, 937563479
    .word -11820770, 21987298, -23613437, 22671800
    .word -378634395, 704281300, -756368614, 726206775
    .word 10842499, 26873874, 3671033, 1687688
    .word 347299122, 860804585, 117587886, 54058807
    .word 25588674, -29062098, 6280139, -22781569
    .word 819637984, -930896200, 201160891, -729722817
    .word 1084392, -13982101, -2115247, 26708873
    .word 34734464, -447864593, -67754069, 855519391
    .word 7102992, 18511815, 7235111, 877968
    .word 227517926, 592957131, 231749867, 28122439
    .word 31510838, 23887743, 12344361, -15023054
    .word 1009332477, 765154986, 395405684, -481207650
    .word -1865654, -18864631, 18791821, -27785316
    .word -59759286, -604258279, 601926081, -889999239
    .word -15445958, -13706458, 20993670, 22774851
    .word -494753807, -439035395, 672454123, 729507631
    .word 15444870, -28093858, 24046308, -22998797
    .word 494718957, -899882234, 770234026, -736680908
    .word 4375818, 7386638, 8312036, -28789630
    .word 140163052, 236603471, 266245153, -922168702
    .word 10603662, -20610790, 24477693, 16735995
    .word 339648867, -660189987, 784051840, 536075343
    .word 31648187, -22041629, -1311433, 10166829
    .word 1013731941, -706021592, -42006878, 325656547
    .word -14715294, 19082617, 5371426, -32386921
    .word -471349703, 611240650, 172053651, -1037394537
    .word -18891735, -23584437, 12911738, -17401169
    .word -605126455, -755439707, 413579496, -557381718
    .word 28096738, 31389434, -9462719, 32044215
    .word 899974484, 1005443752, -303103003, 1026417225
    .word 29932502, 26915884, -29522394, -17069106
    .word 958776355, 862150219, -945640071, -546745315
    .word 32935908, -28265208, -25845450, -18215860
    .word 1054979293, -905370794, -827862847, -583477313
    .word -10926996, -4096862, 11328948, -4660690
    .word -350005669, -131227734, 362880706, -149287867
    .word 21816491, -16291085, 15676839, 11000777
    .word 698810133, -521824306, 502149221, 352368969
    .word 29653932, 10351850, 5499368, 30905603
    .word 949853401, 331583007, 176151797, 989946025
    .word -32093267, 8521059, -21455345, 7659519
    .word -1027988424, 272940427, -687242165, 245344198
    .word 1711690, -11598534, 8489997, 29816877
    .word 54827622, -371515891, 271945472, 955072738
    .word 30469278, 30664605, -21411705, -33209852
    .word 975969977, 982226551, -685844320, -1063754070
    .word 24712482, -8482875, 31255549, 33492962
    .word 791572432, -271717345, 1001155244, 1072822446
    .word -25132667, -2665233, -17238629, -33381302
    .word -805031496, -85370825, -552175354, -1069245833
    .word -23938759, -2458129, -3663183, -28903426
    .word -766789094, -78737018, -117336441, -925813733
    .word -6007721, 26709798, 22745715, 15177480
    .word -192434994, 855549020, 728574368, 486154113
    .word 27662035, -12591614, -13007180, -17018086
    .word 886050390, -403325515, -416636625, -545111079
    .word -18297106, 24266604, 14874162, 26981121
    .word -586079727, 777290389, 476438449, 864239843
    .word 8331344, 12564963, -24056669, -14460314
    .word 266863613, 402471849, -770565902, -463182368
    .word 7308441, -30936717, 20758510, 5515860
    .word 234098721, -990942647, 664921648, 176680056
    .word 10485389, 21716523, 23878553, -18823427
    .word 335860432, 695608030, 764860619, -602938462
    .word 17066769, 3764371, 13184440, 20114592
    .word 546670458, 120577622, 422314490, 644296130
    .word 5858466, 5360053, -32976808, -2944702
    .word 187654165, 171689359, -1056289373, -94322574
    .word -12935409, 5419334, 15884513, -33421350
    .word -414337708, 173588205, 508801285, -1070528622
    .word 9871270, 17267025, 19048324, -22604005
    .word 316189414, 553084914, 610142201, -724035215
    .word 30233836, 702876, -30251024, -33055749
    .word 968428468, 22514018, -968979022, -1058817954
    .word -4295223, -31961703, 10234107, -14136297
    .word -137581491, -1023774260, 327811548, -452803688
    .word 6121676, -25421712, -23573109, -1457884
    .word 196085118, -814289977, -755076856, -46697891
    .word 31000988, -31820427, -16464627, -24856436
    .word 993001329, -1019249009, -527383079, -796183463
    .word 23401485, 15477022, -5528559, -26226507
    .word 749579520, 495748826, -177086822, -840068591
    .word -28874695, -16000847, 20840411, 19925252
    .word -924893442, -512527612, 667545042, 638231327
    .word -30215636, 13911511, 7207942, -1504677
    .word -967845499, 445603505, 230879609, -48196730
    .word -31169833, -24472168, 15352288, 10159020
    .word -998409651, -783874867, 491753437, 325406415
    .word 12699533, -25659603, 20992106, -20552271
    .word 406782298, -821909930, 672404027, -658315548
    .word 866315, 29830559, -28313689, -5415345
    .word 27749178, 955510990, -906923702, -173460432
    .word -27655938, 20797919, 17152217, -12300206
    .word -885855096, 666183968, 549407467, -393991343
    .word -16835947, 4208536, 22361605, -23625817
    .word -539276934, 134804795, 716270833, -756765161
    .word 33062333, -28484255, -3509747, -31047771
    .word 1059028848, -912387149, -112421689, -994499848
    .word -32926950, -30326674, 4769910, -6313953
    .word -1054692357, -971402188, 152786323, -202243997
    .word 31170596, -18433292, -28328775, -18752110
    .word 998434090, -590441939, -907406926, -600654087
    .word -776464, 7865102, 14594940, -30771995
    .word -24871136, 251929285, 467494611, -985666390
    .word -19762843, -33459213, 18202312, -4940059
    .word -633029159, -1071741423, 583043354, -158236413
    .word -16578832, 17925419, 5792361, -22834255
    .word -531041211, 574174116, 185536737, -731410417
    .word -23663977, 9421821, -938635, 18040522
    .word -757987475, 301792987, -30065681, 577861013
    .word -12964514, 30656297, 5461742, -9217965
    .word -415269979, 981960435, 174946588, -295263219
    .word -16354788, 19368890, 6183032, 11943121
    .word -523864795, 620410340, 198050430, 382553454
    .word -30269300, -20368644, 6959472, -6487014
    .word -969564426, -652433741, 222920797, -207787362
    .word 18225126, -8383376, 27302342, -10740124
    .word 583774115, -268530265, 874528963, -344019920
    .word 3342353, 27439055, -9131254, 7056801
    .word 107059845, 878908056, -292485754, 226038369
    .word 7276737, -11040951, 12156342, -11549916
    .word 233083201, -353655794, 389383195, -369958594
    .word -27799376, 19871981, 26902163, 14127162
    .word -890449598, 636524989, 861710718, 452511083
    .word 6972599, 23090090, 20332081, -6612276
    .word 223341271, 739605140, 651262581, -211799664
    .word -18239087, -5053820, -2920997, 956956
    .word -584221304, -161880324, -93563273, 30652526
    .word 12368778, 16253312, -22602144, -31571698
    .word 396187792, 520614389, -723975605, -1011281901
    .word 25894866, 29676805, -7832037, -24828703
    .word 829445705, 950586053, -250870171, -795295140
    .word -18664214, -28960928, 27845215, -4523033
    .word -597838666, -927655596, 891917880, -144878537
    .word 1184428, 1334987, 27637323, -27830038
    .word 37938745, 42761342, 885258833, -891431742
    .word -15285089, -31518354, -11938965, 9424942
    .word -489600967, -1009573224, -382420332, 301892957
    .word -13448332, 13526525, -8126814, 19615270
    .word -430767289, 433271911, -260312255, 628302207
    .word -23829939, 14753942, 19400612, -6997675
    .word -763303450, 472587648, 621426436, -224144488
    .word 11011187, 28226424, -1090811, -4999917
    .word 352702415, 904128493, -34940073, -160153742
    .word 30239869, 25439, 28837105, 3383499
    .word 968621713, 814844, 923689387, 108377804
    .word 10281386, -27840094, 29549857, -3753145
    .word 329325954, -891753848, 946519746, -120218039
    .word 33350106, 9017883, 289009, -25391419
    .word 1068246586, 288854336, 9257328, -813319653
    .word 23031782, 14803930, 28117538, 16817056
    .word 737737460, 474188828, 900640735, 538671831
    .word 10429239, -23175412, 4024101, -20768104
    .word 334061875, -742338113, 128897106, -665228956
    .word 29367918, 5631011, 11744950, 2351951
    .word 940692007, 180368490, 376205783, 75336001
    .word -18106710, 10141792, -14828729, -4574243
    .word -579981099, 324854580, -474983172, -146518859
    .word -25463679, -2971678, 24891090, -32213496
    .word -815634234, -95186650, 797293475, -1031839512
    .word -25919878, -29340014, 5562064, -7432696
    .word -830246872, -939798206, 178160030, -238078767
    .word 2270119, -22496009, -2754353, -3486468
    .word 72714817, -720575965, -88225452, -111676033
    .word -33173372, -14533760, 33318195, -23760482
    .word -1062585569, -465534937, 1067224435, -761078654
    .word -552120, 26808661, -712579, 19456365
    .word -17685110, 858715729, -22824818, 623212276
    .word 22135471, -22948993, -1985781, -20355752
    .word 709027471, -735085622, -63607107, -652020793
    .word -21898259, -19758847, 28373130, -23485875
    .word -701429267, -632901162, 908827673, -752282640
    .word 15493753, -10736795, -6135265, -982659
    .word 496284742, -343913288, -196520392, -31475826
    .word 22925555, -22308636, -11870201, -26203511
    .word 734334873, -714574168, -380217733, -839332000
    .word 18065903, 20905472, -22940001, -17509489
    .word 578673999, 669629029, -734797597, -560851346
    .word -24297255, -31779806, 20433859, 31393025
    .word -778272180, -1017947867, 654522661, 1005558776
    .word 13929532, 15552602, 25106752, -31608130
    .word 446180741, 498169750, 804201405, -1012448865
    .word -3517780, 23114849, 7070903, -33429346
    .word -112678996, 740398202, 226490074, -1070784744
    .word -7803628, 15871969, 5217326, -25301128
    .word -249960194, 508399484, 167117630, -810427517
    .word -30512807, -29797738, -25868152, -1446354
    .word -977364267, -954459691, -828590022, -46328570
    .word 20762041, 17565629, 17954616, -20839673
    .word 665034750, 562649582, 575109334, -667521402
    .word -6937592, 12294868, -12927944, -21059458
    .word -222219952, 393820360, -414098595, -674561397
    .word 5819023, 3632578, -14327234, -32448831
    .word 186390755, 116356123, -458919645, -1039377594
    .word 28639863, -2580881, 916742, -18964796
    .word 917371473, -82668922, 29364420, -607466692
    .word -1678437, 2006580, -7226537, 4651602
    .word -53762486, 64273326, -231475231, 148996766
    .word 7957753, 13281535, 3535958, 22503740
    .word 254897015, 425424567, 113261261, 720823599
    .word -8069957, -8244279, 21909950, 18103056
    .word -258491053, -264074810, 701803745, 579864057
    .word 29985507, -14846120, 15641012, 21882221
    .word 960474173, -475540228, 501001636, 700915549
    .word 23722839, 31264589, -3611190, -11833492
    .word 759872900, 1001444807, -115671038, -379041896
    .word -18517564, -24266990, -10478393, -8290553
    .word -593141279, -777302753, -335636341, -265557025
    .word -29994083, 16634196, 19938247, 14909
    .word -960748873, 532814591, 638647574, 477554
    .word -30347738, 12842686, -20463903, -4047266
    .word -972076895, 411367672, -655485008, -129639111
    .word -21163602, -31497961, -7091227, -22747192
    .word -677897263, -1008920010, -227141078, -728621678
    .word 23877699, 21818281, 973656, -20637144
    .word 764833264, 698867469, 31187448, -661034139
    .word -1628472, 865007, 23343110, 18784490
    .word -52162043, 27707281, 747709694, 601691260
    .word 25437771, -3509244, -33450294, -31782131
    .word 814804367, -112405577, -1071455736, -1018022339
    .word -26251396, -11564968, -25055699, -9859033
    .word -840865817, -370440729, -802566112, -315797447
    .word -16016052, -26118964, 19782602, 15062046
    .word -513014647, -836623851, 633662065, 482456614
    .word 12694551, -33188905, 32264236, 27472353
    .word 406622718, -1063083111, 1033464780, 879974633
    .word -5340304, -14788226, -18381439, -16656724
    .word -171056773, -473685809, -588781021, -533536191
    .word 1289936, -19237465, -7620025, 6003997
    .word 41318301, -616200629, -244079155, 192315709
    .word -22890715, 295143, -9096486, -21706150
    .word -733218903, 9453808, -291372091, -695275770
    .word 9774956, 33408223, 30641180, 5142608
    .word 313104353, 1070108148, 981476218, 164724317
    .word -25839187, 31039869, -25806994, 26024754
    .word -827662236, 994246737, -826631053, 833606184
    .word -30325318, 4612268, 4102026, 727858
    .word -971358754, 147736848, 131393144, 23314223
    .word 18983453, -4481832, -31923032, -18685936
    .word 608064300, -143558816, -1022535579, -598534449
    .word 29924161, 6304826, -1199027, 26198649
    .word 958509182, 201951647, -38406370, 839176264
    .word -8476596, -13675550, -30854920, -28747373
    .word -271516221, -438045372, -988322584, -920815156
    .word 24972314, -13375391, -22735428, 24861217
    .word 799895184, -428430895, -728244862, 796336605
    .word 7163923, 24507962, -13767105, -4775862
    .word 229469624, 785021395, -440977996, -152976973
    .word 19430368, -568567, -1438900, -31081683
    .word 622379559, -18211929, -46089809, -995586093
    .word -12820287, 27634035, 1624095, -24760928
    .word -410650203, 885153515, 52021842, -793124220
    .word 1928426, 27585070, -18051426, 9401512
    .word 61769953, 883585103, -578210282, 301142464
    .word -4263799, -27506420, -32578084, -31330561
    .word -136574940, -881065843, -1043517733, -1003557974
    .word 1260057, -23970897, -9203621, 30994621
    .word 40361239, -767818515, -294803762, 992797386
    .word 4586762, -25212404, -346001, -809508
    .word 146919858, -807585574, -11082855, -25929577
    .word 13792317, 1162067, 23414710, 32826385
    .word 441785569, 37222494, 750003134, 1051471132
    .word 25855746, 25325150, 8495805, -7246665
    .word 828192642, 811196972, 272131509, -232119956
    .word 18654399, 5037087, 32948563, 29386429
    .word 597524279, 161344344, 1055384649, 941284938
    .word -20971212, 2499569, -32995068, 1324547
    .word -671734765, 80064395, -1056874264, 42426936
    .word -31177625, -8338177, -18989121, 26301935
    .word -998659238, -267082483, -608245853, 842484646
    .word 9910857, 32561389, 2584503, 30470974
    .word 317457436, 1042982971, 82784939, 976024302
    .word 11051913, -10722036, 30219252, 25319798
    .word 354006921, -343440538, 967961324, 811025541
    .word 3810753, -3678247, -22010192, 22622480
    .word 122063297, -117818960, -705014624, 724626993
    .word -16690303, -24730469, -20056668, -3068142
    .word -534611770, -792148579, -642440750, -98276516
    .word 13864433, 24025543, -7630959, -147451
    .word 444095536, 769568897, -244429385, -4723044
    .word -23200969, -12880443, 24541316, 5878554
    .word -743156736, -412577077, 786089766, 188297610
    .word -16136464, 7727181, 14957416, -30823405
    .word -516871598, 247511499, 479105181, -987313118
    .word -558290, 8144698, 13893427, 2657959
    .word -17882743, 260885103, 445024251, 85137829
    .word -15945478, -26633367, -32521169, 30381597
    .word -510754072, -853100838, -1041694672, 973161442
    .word -24314401, 8279282, 22495368, -24566643
    .word -778821388, 265196001, 720555433, -786901022
    .word -31434162, 8531774, -5396325, 4678304
    .word -1006876447, 273283642, -172851197, 149852066
    .word -29448526, 1169102, 28233241, -3168814
    .word -943273984, 37447834, 904346850, -101501169
    .word -3725057, -3803793, -11742919, 16157065
    .word -119318344, -121840359, -376140727, 517531474
    .word 14224114, 8415021, -26926994, -5604044
    .word 455616579, 269543894, -862506086, -179504703
    .word -8554693, -9243917, -28397571, 12977932
    .word -274017767, -296094494, -909610550, 415699775
    .word -22875685, -2516284, -20106279, -32469274
    .word -732737473, -80599798, -644029854, -1040032409
    .word 8555497, 17456701, -6364545, -19220996
    .word 274043521, 559160479, -203864523, -615673106
    .word 18016846, -30249679, 9761483, -15159642
    .word 577102640, -968935940, 312672796, -485582739
    .word 19276836, 3454705, 1311893, -23969990
    .word 617461733, 110658623, 42021612, -767789463
    .word -17443435, 7788823, -18007286, -18523792
    .word -558735552, 249485971, -576796421, -593340770
    .word 25786428, 22704257, -16392113, 17676192
    .word 825972297, 727246415, -525060362, 566191057
    .word 29803724, -3797219, -26805462, -668277
    .word 954651431, -121629785, -858613261, -21405768
    .word -31849206, -17380193, -16966964, 12419177
    .word -1020170837, -556709830, -543473576, 397802137
    .word 26954453, -31109871, 17998923, -21540812
    .word 863385633, -996488991, 576528544, -689979782
    .word 4262656, -19067956, -3850550, -25451024
    .word 136538328, -610771039, -123338045, -815228878
    .word -15612315, -29272638, 7024349, 9360936
    .word -500082434, -937640066, 224998890, 299842763
    .word 26198404, 10605916, -21268365, -8935905
    .word 839168416, 339721066, -681252956, -286228476
    .word 13079640, 14126882, -6663113, 17260295
    .word 418957612, 452502114, -213428039, 552869343
    .word 15287928, -31207477, 1263078, -15125895
    .word 489691903, -999615436, 40458005, -484501779
    .word 8573043, -19785804, -28515547, -25715251
    .word 274605541, -633764629, -913389472, -823692407
    .word 13212480, 25314359, 23036042, -5277342
    .word 423212647, 810851323, 737873913, -169040020
    .word -21744664, 27549475, -13266360, 26984938
    .word -696509423, 882444949, -424938493, 864362107
    .word 16584237, -16081679, -24346401, -25473026
    .word 531214340, -515116764, -779846389, -815933630
    .word -10871401, -5859812, 1803244, -10510641
    .word -348224890, -187697279, 57760214, -336669286
    .word -10229570, -26241391, -12431449, -2342259
    .word -327666222, -840545345, -398195225, -75025554
    .word 3949113, 5748752, -28345068, -7068452
    .word 126495145, 184139885, -907928812, -226411566
    .word 21252153, -28089135, 19955125, -19423681
    .word 680733665, -899730950, 639188198, -622165366
    .word 30528403, -15465916, -1102305, 13344362
    .word 977863827, -495393087, -35308240, 427436997
    .word -17583070, -29671881, 26443086, -7951233
    .word -563208240, -950428331, 847005894, -254688171
    .word -29516477, 6281174, -26247308, -25692539
    .word -945450541, 201194044, -840734874, -822964912
    .word -19045031, -25144243, 3598951, -11489112
    .word -610036722, -805402290, 115279007, -368010964
    .word -24617540, -16002842, 12469435, -887202
    .word -788531318, -512591514, 399411965, -28418216
    .word 32597883, 22745816, 24978042, -23234151
    .word 1044151920, 728577603, 800078659, -744219598
    .word -9351127, 30541609, 4357755, -9719585
    .word -299528568, 978286832, 139584471, -311330749
    .word 11179724, -21328714, 23690925, 22172786
    .word 358100871, -683186012, 758850654, 710222718
    .word 7275257, 1916032, 2094989, -25389829
    .word 233035795, 61372958, 67105179, -813268724
    .word -21156318, 880249, 19194904, 13752655
    .word -677663947, 28195502, 614837346, 440515144
    .word 17212204, 5743639, -25871860, 1862481
    .word 551328927, 183976109, -828708794, 59657651
    .word -15083923, 9990139, -32138282, 23605290
    .word -483157362, 319996940, -1029430312, 756107655
    .word -31407392, 12143733, -10091431, -12734457
    .word -1006018969, 388979313, -323241453, -407900959
    .word -3230316, 18965329, 2173839, -6795582
    .word -103471157, 607483765, 69630846, -217671190
    .word -10644217, 16870545, -23290569, -991823
    .word -340947896, 540385152, -746026739, -31769360
    .word 21808981, -29983576, -10791548, -66598
    .word 698569578, -960412320, -345667096, -2133219
    .word 8640388, 28056665, 27642990, 21052011
    .word 276762688, 898690894, 885440355, 674322860
    .word -10803375, 13850167, 14796277, -3227919
    .word -346045930, 443638578, 473943693, -103394378
    .word -32206761, -3401205, 25482722, -13975880
    .word -1031623782, -108944950, 816244205, -447665326
    .word 29341744, -33252928, 31697639, -8211654
    .word 939853620, -1065133850, 1015315952, -263029789
    .word 5605235, -28925460, 14316696, 24775252
    .word 179542852, -926519510, 458582099, 793583036
    .word -16705640, -20927606, 18986851, 32896808
    .word -535103034, -670338009, 608173142, 1053726870
    .word -10064805, -18598618, 5328285, 9758039
    .word -322388588, -595737542, 170671789, 312562480
    .word 23051467, 25250972, 5883393, -7707162
    .word 738367995, 808820956, 188452609, -246870265
    .word 28293335, 25640944, -1122671, -23248268
    .word 906271737, 821312259, -35960589, -744671783
    .word -18319082, -21433948, 26432060, -25852893
    .word -586783646, -686556791, 846652717, -828101256
    .word 6064815, 7326498, 13876005, -32656122
    .word 194263788, 234677109, 444466202, -1046017390
    .word 6956485, -16765608, 25597570, 5106388
    .word 222825119, -537023885, 819922934, 163564144
    .word -5187845, 32256626, -18909481, 7946049
    .word -166173316, 1033221022, -605694882, 254522121
    .word 12698068, -6725326, 12388781, -2889423
    .word 406735372, -215420801, 396828514, -92551917
    .word -3108920, 14543046, -18180770, 29529897
    .word -99582687, 465832379, -582353336, 945880401
    .word 18693865, -6018424, -33255098, -6812602
    .word 598788425, -192777825, -1065203358, -218216363
    .word 20703918, 29370783, 19957849, -31131255
    .word 663172996, 940783776, 639275451, -997173948
    .word 16168654, -14144590, -4607413, -1205506
    .word 517902685, -453069324, -147581336, -38613900
    .word -1444793, 9453647, -25649814, 5911445
    .word -46278569, 302812415, -821596376, 189351150
    .word -28574373, 12365889, -32779308, -29644593
    .word -915273744, 396095254, -1049963195, -949554261
    .word 19507857, 7134327, 13385700, -17719981
    .word 624861631, 228521626, 428761106, -567593674
    .word -15517216, -24803605, 4935987, 28072732
    .word -497036292, -794491218, 158105982, 899205541
    .word 12988215, -1544335, 23444380, -22969282
    .word 416029152, -49467027, 750953502, -735735505
    .word 22732913, -7857445, 16492087, -16443770
    .word 728164303, -251684021, 528262658, -526715002
    .word -28709947, -13201412, -4693290, -24545758
    .word -919616353, -422858125, -150332086, -786232049
    .word -28345161, 33468316, -29409295, -20911956
    .word -907931791, 1072033003, -942017365, -669836719
    .word 26351452, -19052780, -32252983, 31439763
    .word 844070739, -610284932, -1033104332, 1007055854
    .word 22127594, -29151423, -5584261, 32855408
    .word 708775161, -933757395, -178871028, 1052400775
    .word -10344471, 28296992, 4867644, -15701680
    .word -331346648, 906388876, 155916868, -502944910
    .word 13659277, -30637882, -4141642, -473188
    .word 437524127, -981370579, -132662095, -15156817
    .word -14358005, -10549731, 5144824, 23274494
    .word -459905279, -337921388, 164795298, 745511836
    .word -7655778, -12173547, 2946937, 10221268
    .word -245224369, -389934293, 94394164, 327400298
    .word -15790372, -10253620, 7604111, 13750370
    .word -505785828, -328436574, 243569409, 440441953
    .word -24244684, -32452838, 23921025, -9917261
    .word -776588263, -1039505943, 766221051, -317662565
    .word 20153570, 6078114, 14701161, 22610337
    .word 645544645, 194689772, 470897005, 724238037
    .word 15630367, 17878907, 28998735, -8110072
    .word 500660663, 572684277, 928866602, -259775988
    .word -23094222, 13175530, -29873701, -32167989
    .word -739737493, 422029091, -956892883, -1030381865
    .word -26208002, -10036495, 26108523, 22384804
    .word -839475852, -321481782, 836289412, 717013926
    .word 7593185, 32226384, 9722835, -3349199
    .word 243219435, 1032252332, 311434851, -107279131
    .word 397603, 14194702, 17174052, 12947757
    .word 12735733, 454674475, 550106870, 414733231
    .word 10762959, 30494023, -32613764, -23551836
    .word 344751354, 976762591, -1044660609, -754395455
    .word 13701486, 1932127, 6076555, 3654873
    .word 438876135, 61888501, 194639835, 117070261
    .word 2638008, 22601559, 26596625, -23922139
    .word 84498773, 723956866, 851923944, -766256734
    .word 10976221, -30280577, -13101471, -15842798
    .word 351582409, -969925643, -419656887, -507465100
    .word -3948810, 25364472, 11241833, 9718889
    .word -126485439, 812456506, 360090301, 311308456
    .word -3796986, -17797915, -32876971, -439879
    .word -121622322, -570090000, -1053091466, -14089887
    .word -9156869, 30774213, 20825646, 2666842
    .word -293306236, 985737436, 667072100, 85422363
    .word 20050624, 9199395, 11225707, 13769067
    .word 642247153, 294668398, 359573765, 441040841
    .word -2753557, -24495406, 28139990, 2233478
    .word -88199955, -784619210, 901359901, 71541159
    .word -10301678, 19268975, 22128947, 12966601
    .word -329975933, 617209935, 708818499, 415336828
    .word -9187684, -19014629, 31245051, 27989299
    .word -294293279, -609062907, 1000818979, 896533075
    .word 10695416, 20735300, -25108868, 33403625
    .word 342587865, 664178202, -804269183, 1069960868
    .word -10641270, -18487814, -5928913, -30465693
    .word -340853500, -592188348, -189910673, -975855145
    .word -10407525, 21837655, -20264393, 6258378
    .word -333366348, 699488043, -649094448, 200463858
    .word 26033755, -19200351, 3987513, 29763136
    .word 833894498, -615011820, 127725146, 953351345
    .word 21509225, 27246058, 25183187, -19243340
    .word 688968010, 872726115, 806649716, -616388813
    .word 16434211, 18763196, 16081099, 1077213
    .word 526408815, 601009186, 515098186, 34504511
    .word 30485798, -7051926, -10209210, 32304177
    .word 976499134, -225882217, -327014065, 1034744141
    .word -10772009, 16573499, 18654474, 2794999
    .word -345041237, 530870388, 597526681, 89527396
    .word 11524953, 10227508, -5161760, -5484162
    .word 369158997, 327600173, -165337780, -175664729
    .word -22163199, -30687238, 33041349, 16137244
    .word -709915634, -982951515, 1058356704, 516896582
    .word 28248981, -27669146, 8844976, -22333932
    .word 904851022, -886278165, 283315903, -715384431
    .word -21005071, -9484466, 20036473, 27753680
    .word -672819312, -303799587, 641793878, 888985897
    .word -2780066, 22589767, -4466435, 16618926
    .word -89049073, 723579153, -143065630, 532325473
    .word -3862312, 784540, 16198445, -21843562
    .word -123714797, 25129820, 518856928, -699677252
    .word -32358699, -12436299, -23532894, 19082326
    .word -1036490550, -398350576, -753788719, 611231328
    .word -23970929, -26207943, 28375601, -13588093
    .word -767819540, -839473962, 908906823, -435244012
    .word -12029382, 10795771, 716831, 30813549
    .word -385316504, 345802364, 22961015, 986997418
    .word 2514973, -10064871, 21753713, -16834276
    .word 80557805, -322390702, 696799274, -539223409
    .word -22728714, -2617991, 17097047, -22498915
    .word -728029804, -83857603, 547640301, -720669048
    .word 22176189, 7706315, -33484920, -22189792
    .word 710331721, 246843134, -1072564851, -710767442
    .word -8741758, -16865183, -27595320, 9597637
    .word -280009699, -540213400, -883913424, 307424599
    .word -6095579, 10818377, -11062013, 23960057
    .word -195249198, 346526464, -354330437, 767471296
    .word 27081661, -29501146, -21166380, 16957583
    .word 867460268, -944959470, -677986246, 543173090
    .word -33094302, -25703735, -15210819, 21353202
    .word -1060052856, -823323535, -487222003, 683970394
    .word -18805827, 20418960, -29072904, -12042633
    .word -602374712, 654045426, -931242330, -385740950
    .word -23073564, 1545005, 14630519, -10074540
    .word -739075791, 49488488, 468634252, -322700412
    .word 15982324, -29267601, 14448373, 27731495
    .word 511934296, -937478725, 462799882, 888275283
    .word -18867776, 7349638, -12337503, -2980034
    .word -604359017, 235418313, -395186014, -95454304
    .word -12048006, 28522698, -9563824, -14331815
    .word -385913054, 913618528, -306341525, -459066380
    .word 16201466, 7157373, 32658724, -25508559
    .word 518953695, 229259819, 1046100735, -817071798
    .word 26258054, -12150139, -16653581, -25496474
    .word 841079082, -389184505, -533435517, -816684699
    .word -13498355, -16072825, 11982948, -6448559
    .word -432369589, -514833159, 383829163, -206555599
    .word 15891841, -27944694, -7929604, 16871342
    .word 509036010, -895104320, -253995367, 540410681
    .word -19430303, 30918388, -18382464, -20789573
    .word -622377477, 990355545, -588813853, -665916635
    .word 28706963, 28642991, -11247369, -3837781
    .word 919520772, 917471667, -360267626, -122929038
    .word 19463007, -16723515, 13287744, -27691027
    .word 623425028, -535675593, 425623450, -886979041
    .word 18069049, -25342427, -16870081, -7249109
    .word 578774769, -811750377, -540370289, -232198241
    .word -11171383, -3079867, 21507758, -17395895
    .word -357833698, -98652082, 688921020, -557212785
    .word 17263131, -13723991, 10671476, -12673083
    .word 552960184, -439596999, 341821037, -405935071
    .word -5776970, 26285822, 27339561, -23472162
    .word -185043744, 841968526, 875721135, -751843395
    .word 17882884, 24070443, 20803556, -11866351
    .word 572811666, 771007101, 666364529, -380094412
    .word -6685000, 15165917, 10961094, 13185477
    .word -214129107, 485783735, 351097872, 422347707
    .word -6963804, -21640455, 20675491, -23989917
    .word -223059556, -693171475, 662262443, -768427750
    .word -29558480, -3837914, -30437101, 15087080
    .word -946795951, -122933298, -974939307, 483258485
    .word -19658435, -30962355, -18136295, 17536455
    .word -629684837, -991763865, -580928745, 561715102
    .word -9365663, -17210489, 21447842, 23767889
    .word -299994175, -551273993, 687001834, 761315909
    .word -11400347, -3884889, -11704783, -13662313
    .word -365167708, -124437968, -374919182, -437621374
    .word 27477050, 21753207, 24360279, 127485
    .word 880125084, 696783066, 780290919, 4083508
    .word 6501214, -19311909, 15176795, -33021403
    .word 208242206, -618585166, 486132171, -1057717808
    .word -9686229, 15626397, 22532379, -20754701
    .word -310262314, 500533499, 721740942, -664799640
    .word -24610302, -16448761, -15291772, 16623999
    .word -788299476, -526874870, -489815032, 532487968
    .word 15164479, -24074423, -20702573, 22194141
    .word 485737674, -771134586, -663129914, 710906746
    .word 12914800, -1390764, -20159375, -20261824
    .word 413677576, -44547951, -645730587, -649012159
    .word -14177875, 28630678, 15000545, 11794025
    .word -454135485, 917077266, 480486658, 377777718
    .word -11474676, 2023297, -28254580, -26685474
    .word -367548561, 64808793, -905030365, -854769891
    .word 421175, -31368546, 1437865, -5021384
    .word 13490774, -1004774682, 46056657, -160841357
    .word -12351712, 26655998, 28209171, -30233510
    .word -395641146, 853825737, 903575857, -968418026
    .word 13584545, -2173108, 13929129, -24235895
    .word 435130366, -69607431, 446167832, -776306740
    .word 3571655, -30945330, -22114218, 27641357
    .word 114404682, -991218532, -708346710, 885388048
    .word -17531426, 9217558, -4037403, 16974796
    .word -561554016, 295250182, -129323186, 543724445
    .word -9050265, 14155034, 6557531, 17946546
    .word -289891573, 453403858, 210046112, 574850841
    .word -12125543, 9769568, 25445326, -26886418
    .word -388396664, 312931769, 815046364, -861206385
    .word 26223899, -13815830, 12152025, 21576290
    .word 839985053, -442538720, 389244916, 691116188
    .word 6797177, -11693450, 27061368, -16346201
    .word 217722280, -374556172, 866810257, -523589742
    .word -22693593, -16451054, 21704418, 21241597
    .word -726904833, -526948318, 695220292, 680395543
    .word 29007475, -6555159, 18958068, 19729358
    .word 929146556, -209970134, 607251186, 631956592
    .word -22666239, 30166974, 26650955, -24305244
    .word -726028650, 966286793, 853664204, -778528078
    .word 13046584, -9587618, 32802164, 23066416
    .word 417898786, -307103677, 1050695302, 738846831
    .word -6058044, -18365136, 2114717, 28358470
    .word -194046904, -588258815, 67737092, 908358095
    .word -32334303, 28632021, -4635727, 12765611
    .word -1035709115, 917120284, -148488270, 408898861
    .word -16700301, -21729750, 17341559, 26924199
    .word -534932019, -696031708, 555472333, 862416559
    .word -19803895, -8514377, -23028185, 19638795
    .word -634344107, -272726394, -737622243, 629055743
    .word 31921906, -18165764, -33324919, 20784591
    .word 1022499511, -581872674, -1067439814, 665757055
    .word -27800122, 16128756, -1671998, 8564010
    .word -890473494, 516624701, -53556236, 274316203
    .word 19797387, 19752666, -6790040, -21471320
    .word 634135648, 632703177, -217493673, -687753864
    .word -25598351, -30428772, -2148624, 1194341
    .word -819947950, -974672518, -68823177, 38256271
    .word -5197919, 11392730, 9007494, -12489770
    .word -166495999, 364923725, 288521563, -400063321
    .word -4425944, 32973923, -3513878, 26616580
    .word -141768652, 1056196963, -112554010, 852563128
    .word 1863577, 9299416, -25419894, 29019577
    .word 59692757, 297872198, -814231744, 929534198
    .word -24543113, -5422622, 32490361, -11409806
    .word -786147326, -173693524, 1040707853, -365470692
    .word -25549823, 11987205, 14038795, -18394948
    .word -818393536, 383965521, 449680574, -589213731
    .word 30009364, -12972073, -1195523, 32092153
    .word 961238343, -415512103, -38294132, 1027952741
    .word -32193797, -19701729, 8550603, 12109890
    .word -1031208528, -631071599, 273886759, 387895278
    .word -550290, -31547858, -1784863, 8248346
    .word -17626493, -1010518275, -57171447, 264205081
    .word -22235306, -19436792, -27360960, 12017267
    .word -712225314, -622585328, -876406573, 384928445
    .word -25436735, 17676073, 1052729, -15871964
    .word -814771183, 566187245, 33720257, -508399324
    .word -18724053, -28839044, 9618614, -19612668
    .word -599755386, -923751495, 308096519, -628218862
    .word -26438671, 11689977, 8841730, 25415251
    .word -846864475, 374444927, 283211930, 814083023
    .word -32952563, -21547284, 17255753, -6547194
    .word -1055512774, -690187089, 552723857, -209715005
    .word -10078754, -1649960, -4962725, -14680369
    .word -322835392, -52850331, -158962434, -470231011
    .word -3066625, 627593, -17684789, -15374423
    .word -98227924, 20102607, -566466429, -492462449
    .word 9566931, -7931444, 2956015, -1032947
    .word 306441046, -254054304, 94684944, -33086615
    .word -31019256, 3014683, -21881042, 7014822
    .word -993586476, 96564155, -700877785, 224693728
    .word -10453347, 1059332, 649912, -20180604
    .word -334834085, 33931760, 20817513, -646410579
    .word 9116662, 5534203, -9725482, 12688521
    .word 292018354, 177267606, -311519638, 406429570
    .word 4436577, 14935267, -22939408, 25238329
    .word 142109240, 478395720, -734778602, 808415985
    .word 26281548, -22989923, 12224121, -16470432
    .word 841831625, -736396662, 391554243, -527569020
    .word 24806790, 6330367, 19225372, 15145517
    .word 794593238, 202769758, 615813275, 485130297
    .word 19874686, -14844689, 9244961, 30056112
    .word 636611634, -475494391, 296127935, 962735741
    .word 29846583, 28003183, 9337325, -15093300
    .word 956024259, 896977798, 299086472, -483457719
    .word 19643452, -26499302, -17399473, -23543806
    .word 629204913, -848806564, -557327393, -754138244
    .word -28097398, -30126098, -11032904, -15912198
    .word -899995625, -964977482, -353398038, -509688071
    .word -10998058, 5153302, -22208902, -17562195
    .word -352281876, 165066860, -711379560, -562539587
    .word -19007570, -6041635, -20908762, -346021
    .word -608836798, -193521303, -669734412, -11083496
    .word 25465986, 9526471, 21456809, -710071
    .word 815708130, 305145061, 687289058, -22744483
    .word 21793054, -16562556, 1398423, 30546493
    .word 698059416, -530519870, 44793279, 978443272
    .word 31075269, -11379266, 20251907, -15932310
    .word 995380645, -364492456, 648694505, -510332284
    .word 28064354, -13892206, 21822201, 5659902
    .word 898937183, -444985141, 698993032, 181293906
    .word -31808263, 21270033, 6962080, 27378381
    .word -1018859381, 681306384, 223004334, 876964590
    .word -27487703, -33065545, 251774, 7222836
    .word -880466313, -1059131733, 8064644, 231356683
    .word 32019490, 12020858, -24779580, -4482269
    .word 1025625252, 385043469, -793721667, -143572814
    .word 5833129, -14323294, -31889758, -11676974
    .word 186842589, -458793442, -1021469770, -374028425
    .word -6055310, 7986419, 29676706, -24550880
    .word -193959331, 255815224, 950582881, -786396113
    .word 24986052, 4210985, -21333165, 17583151
    .word 800335229, 134883240, -683328583, 563210834
    .word 16246391, 24776806, 30514592, 32911800
    .word 520392700, 793632812, 977421443, 1054207083
    .word 4184159, 17694972, -2547411, 21872443
    .word 134023969, 566792604, -81596835, 700602348
    .word 1480534, 22088389, 9323561, -4593607
    .word 47423399, 707519374, 298645594, -147139112
    .word 16662041, -21171437, 7878761, 30471801
    .word 533706502, -678148228, 252366800, 976050792
    .word 4119013, 32566806, 18534260, -30957831
    .word 131937259, 1043156484, 593676073, -991618955
    .word -31289107, -7046127, 25011506, -4285676
    .word -1002230149, -225696467, 801150554, -137275688
    .word -15609751, -24428750, -17778325, 27142489
    .word -500000306, -782484133, -569462507, 869408667
    .word 19062098, -23051328, -22255020, 18481424
    .word 610583400, -738363543, -712856779, 591983668
    .word -33170475, -21298009, -22893215, 29459899
    .word -1062492775, -682202491, -733298981, 943638276
    .word -22909301, 21243815, -5020305, 10208253
    .word -733814237, 680466588, -160806795, 326983411
    .word -30992508, -11615892, 12506077, 9932340
    .word -992729704, -372071890, 400585655, 318145564
    .word 20944228, -27643354, -30107019, -25611432
    .word 670870433, -885452014, -964366358, -820366951
    .word -17063674, 2501045, -2908167, 21561851
    .word -546571321, 80111673, -93152312, 690653688
    .word -27726202, 32165346, -20998982, 23942321
    .word -888105742, 1030297206, -672624274, 766903189
    .word 28741314, 25079619, -17642782, 18801213
    .word 920621078, 803332300, -565120891, 602226919
    .word 28609520, -6667416, -27025204, -24840654
    .word 916399548, -213565869, -865651878, -795677945
    .word -23262966, -29695142, 24142885, -321679
    .word -745142579, -951173410, 773327511, -10303790
    .word 33514783, 3420435, 10846438, 29085812
    .word 1073521401, 109560911, 347425293, 931655790
    .word -941924, -29131793, -24874392, 13659761
    .word -30171031, -933128621, -796758617, 437539630
    .word -4729657, -29541564, 6253289, 29658394
    .word -151496968, -946254110, 200300851, 949996325
    .word -17541035, -30899960, -27862135, 20542813
    .word -561861805, -989765273, -892459850, 658012597
    .word 8661669, 1949371, 1105332, -26452298
    .word 277444346, 62440848, 35405199, -847300966
    .word 18711492, -6874625, 3371732, -26565621
    .word 599353041, -220203039, 108000892, -850930846
    .word 27626117, 9466481, 14389433, 369722
    .word 884899891, 303223504, 460911958, 11842669
    .word -9765778, -25377888, -189293, 31993569
    .word -312810370, -812886238, -6063297, 1024794969
    .word 27175151, -4049201, 15991401, 28253562
    .word 870454873, -129701091, 512225044, 904997757
    .word -14107973, -27157862, 20642249, -13994557
    .word -451896434, -869901084, 661197659, -448263575
    .word -13938694, 24260152, 22348350, 1746181
    .word -446474211, 777083723, 715846258, 55932413
    .word 20423707, 32875554, -21035345, 6122205
    .word 654197479, 1053046078, -673789027, 196102063
    .word 1979280, -15918847, 16251686, 26831102
    .word 63398872, -509901047, 520562306, 859434543
    .word -6124579, -12904430, 29010956, -4685512
    .word -196178105, -413345411, 929258057, -150082947
    .word -5418683, 11278293, 20668396, -11802791
    .word -173567353, 361258162, 662035181, -378058504
    .word 19718503, 20814853, 6679531, 16025028
    .word 631608892, 666726386, 213953928, 513302160
    .word 10543773, 5040685, -24839145, -24552853
    .word 337730546, 161459593, -795629610, -786459311
    .word 10133662, -26551040, 22148477, 19108181
    .word 324594166, -850463798, 709444070, 612059497
    .word 2354906, 23277455, 2999711, -16382879
    .word 75430654, 745606680, 96084583, -524764586
    .word -31334873, -31588551, -16534233, 21541228
    .word -1003696093, -1011821724, -529612648, 689993107
    .word -14223835, 7859494, 24914988, -4752207
    .word -455607643, 251749654, 798058959, -152219273
    .word 21942426, -5053704, -8751137, -26948714
    .word 702843993, -161876608, -280310120, -863201806
    .word -6272205, 23441344, -2308360, 30246176
    .word -200906755, 750856255, -73939726, 968823734
    .word 18841824, -33344518, 21275720, -18378042
    .word 603527742, -1068067595, 681488546, -588672210
    .word 17686651, -25977774, 12000083, 27176488
    .word 566526072, -832101355, 384378019, 870497698
    .word 1819647, -28509136, -17264354, -3438523
    .word 58285623, -913184120, -552999358, -110140293
    .word 28007398, 19805344, -17607222, -6005718
    .word 897112809, 634390521, -563981859, -192370835
    .word 13186146, 13192151, 32171948, -4318796
    .word 422369136, 422561483, 1030508677, -138336564
    .word -1821737, 32509700, 30578765, 21001579
    .word -58352568, 1041327306, 979476986, 672707459
    .word -22830405, 16013921, -5824325, -18550648
    .word -731287097, 512946389, -186560585, -594201002
    .word -248218, 16792780, -17879219, -27182552
    .word -7950740, 537894239, -572694271, -870691936
    .word -19181457, -4142050, 17373358, 17860452
    .word -614406621, -132675164, 556490896, 572093140
    .word -2962871, -23745456, 20015642, -19273569
    .word -94904551, -760597352, 641126635, -617357087
    .word -17425373, 26850191, -31448255, 16004312
    .word -558157003, 860045988, -1007327864, 512638600
    .word -27098432, -1692694, 6136129, -9203950
    .word -867997465, -54219156, 196548067, -294814300
    .word -12622864, 27285100, 19232316, -19917104
    .word -404326492, 873976680, 616035700, -637970336
    .word -27472925, -29649057, -13588461, -17148430
    .word -879992955, -949697249, -435255800, -549286164
    .word 27967466, 24070195, 3197218, 506151
    .word 895833736, 770999157, 102410985, 16212664
    .word -11427384, -12661815, 32303393, -27809899
    .word -366033737, -405574142, 1034719028, -890786664
    .word -32736721, -725463, 28271610, 182425
    .word -1048599079, -23237509, 905575858, 5843306
    .word 20956694, 17976177, 1275857, 25018630
    .word 671269735, 575799960, 40867333, 801378744
    .word -21445831, 15620750, 4519248, -3018063
    .word -686937419, 500352618, 144757298, -96672421
    .word 22597749, 21699823, -17293395, -11236245
    .word 723834827, 695073108, -553929579, -359911311
    .word 10114253, -19979444, 19112630, 15208947
    .word 323972471, -639967166, 612202004, 487162041
    .word 18046171, 4668352, -1580251, 306619
    .word 578041957, 149533290, -50617462, 9821399
    .word -7006468, 1514105, 15120184, -235831
    .word -224426139, 48498721, 484318848, -7553969
    .word -10456104, 31934993, -32245459, -9779599
    .word -334922396, 1022918705, -1032863328, -313253075
    .word 12454956, 7793692, -13903088, -30168142
    .word 398948184, 249641931, -445333706, -966324206
    .word 16242683, -18103297, 28730630, 29683744
    .word 520273928, -579871776, 920278856, 950808318
    .word -7455271, -4223, 31243859, 31489930
    .word -238801873, -135268, 1000780798, 1008662767
    .word -4245657, 27571826, 4216600, 32977262
    .word -135993828, 883160881, 135063096, 1056303915
    .word 13016857, -1637633, 12886571, 13706555
    .word 416946592, -52455481, 412773365, 439038502
    .word 26120638, 10747058, -100944, -5470549
    .word 836677471, 344242025, -3233366, -175228687
    .word 23341216, 14618734, -10862645, 6814581
    .word 747649027, 468256763, -347944424, 218279753
    .word 26360473, 27066134, -23031079, 15426575
    .word 844359693, 866962919, -737714942, 494132944
    .word -15369123, -26693166, -947119, 5191585
    .word -492292683, -855016276, -30337434, 166293113
    .word 10049297, 32774063, -5749596, -28486536
    .word 321891847, 1049795191, -184166920, -912460213
    .word 830585, -23484543, -28366645, 29357186
    .word 26604701, -752239974, -908619951, 940348247
    .word 27627799, 23312463, -32317483, 33005183
    .word 884953767, 746728031, -1035170349, 1057198260
    .word -30968860, -20416653, -8652797, -12458656
    .word -991972228, -653971530, -277160164, -399066700
    .word -15271347, -28567270, 23312340, 15457772
    .word -489160793, -915046226, 746724092, 495132224
    .word -2401584, 3903576, 14899138, 24275300
    .word -76925810, 125036536, 477238462, 777568933
    .word -8922899, 22271370, 29090024, 12133567
    .word -285811877, 713380490, 931790706, 388653683
    .word 31318741, -9451662, 3565691, -2678267
    .word 1003179364, -302748833, 114213647, -85788320
    .word -23712700, 1223187, -14344835, 6904910
    .word -759548135, 39180245, -459483427, 221173106
    .word -23483593, 23305181, 23643573, 30230441
    .word -752209544, 746494780, 757333909, 968319722
    .word -16240215, -28065781, 5652965, 3852950
    .word -520194875, -898982892, 181071705, 123414921
    .word 27102811, 3062408, 8663328, 32904953
    .word 868137730, 98092848, 277497486, 1053987765
    .word -605045, 17109843, 2013444, 30084760
    .word -19380366, 548050173, 64493189, 963653373
    .word 5754309, 20747537, -13182147, -29379606
    .word 184317883, 664570168, -422241042, -941066388
    .word -5581924, -3311160, 17684393, -10684907
    .word -178796171, -106060693, 566453745, -342251249
    .word -31964958, 29535659, 4900228, -30617725
    .word -1023878522, 946064965, 156960575, -980724925
    .word -14951689, -29735399, -11659243, -27445079
    .word -478921738, -952462893, -373460478, -879101012
    .word 11564639, 22028544, 8073482, -16787628
    .word 370430191, 705602462, 258603963, -537729214
    .word -18438930, 5873439, 32416374, -24549553
    .word -590622531, 188133770, 1038337954, -786353608
    .word -7374235, -30784013, -7226604, -18380573
    .word -236206187, -986051342, -231477377, -588753282
    .word 6798572, -20458531, -1232803, -160922
    .word 217766964, -655312936, -39488258, -5154538
    .word 3846235, 15889607, -6400783, -16652588
    .word 123199830, 508964452, -205025273, -533403710
    .word 32882350, 30369688, 32354060, 23753959
    .word 1053263762, 972779982, 1036341957, 760869713
    .word 10599528, 20214467, -28932805, 3807424
    .word 339516450, 647495254, -926754780, 121956664
    .word -30343416, -18925067, 129855, -6846747
    .word -971938456, -606194121, 4159422, -219310071
    .word 20975564, 30615037, -13078186, -428763
    .word 671874165, 980638824, -418911039, -13733828
    .word -25342358, -1155552, 6778569, 22705999
    .word -811748167, -37013810, 217126242, 727302213
    .word -11204800, -31198938, 4929517, -5135589
    .word -358904087, -999341921, 157898740, -164499490
    .word 21070678, -19798275, 11202366, 1155564
    .word 674920788, -634164091, 358826123, 37014194
    .word -20945524, 9401603, -8919962, 3654184
    .word -670911945, 301145379, -285717801, 117048191
    .word -32822877, -17084482, -29842697, 23775768
    .word -1051358766, -547237828, -955899786, 761568284
    .word 16358884, 11797798, -6165117, 8618596
    .word 523995995, 377898572, -197476589, 276064662
    .word -30666265, -5885054, -2086817, -2530103
    .word -982279723, -188505813, -66843420, -81042438
    .word -19752120, 15875852, 15946848, 27322137
    .word -632685688, 508523862, 510797955, 875163022
    .word -20434029, -12783076, -22870748, 21804912
    .word -654528106, -409458288, -732579335, 698439243
    .word -9732893, -2996688, 17910235, -17558948
    .word -311757022, -95987753, 573687753, -562435581
    .word -25110285, 2244853, -28793621, -31280798
    .word -804314571, 71905515, -922296538, -1001964002
    .word -25851827, -16980081, 2176904, -24852134
    .word -828067111, -543893730, 69729022, -796045664
    .word 8264006, 6154062, 12542282, 29109821
    .word 264706691, 197122483, 401745347, 932424829
    .word -24039785, 24538952, 25226071, -29203935
    .word -770025086, 786014044, 808023345, -935439421
    .word 33222162, -30098612, -12448382, 4471604
    .word 1064148376, -964097071, -398737610, 143231200
    .word 31581877, 31747179, 18858542, -11615872
    .word 1011607947, 1016902782, 604063241, -372071249
    .word 25816644, -23985651, 13481802, 27310714
    .word 826940154, -768291105, 431839376, 874797129
    .word -22856235, 19623281, -2922254, 7081451
    .word -732114465, 628558810, -93603536, 226827940
    .word -22697669, -19378700, 18689583, -27077324
    .word -727035393, -620724567, 598651267, -867321349
    .word 20490106, -5151520, 12561381, -22692717
    .word 656324324, -165009780, 402357113, -726876774
    .word -9736846, -21028433, -12306015, -31559436
    .word -311883641, -673567627, -394177413, -1010889133
    .word 1786430, 24102307, -29014550, 14002890
    .word 57221640, 772027746, -929373177, 448530491
    .word 21722954, -3687635, 25265771, -31583704
    .word 695814024, -118119669, 809294987, -1011666468
    .word -11316097, -17500054, 2801650, -17583837
    .word -362469072, -560549131, 89740436, -563232808
    .word 13763356, -31168179, 24777529, -124606
    .word 440857911, -998356671, 793655971, -3991290
    .word -25921141, 11138028, 30317644, 21496698
    .word -830287327, 356765294, 971112946, 688566754
    .word 27868871, 5570531, -12669039, 13610497
    .word 892675612, 178431239, -405805536, 435961641
    .word 16661538, 9046649, 8613121, 32709854
    .word 533690390, 289775748, 275889291, 1047738495
    .word -17509741, -31031598, -9593551, 8142374
    .word -560859418, -993981807, -307293719, 260810662
    .word -22593740, -7432179, -14950399, 10459290
    .word -723706414, -238062207, -478880418, 335024447
    .word 16802690, -6374160, 29657753, -24998401
    .word 538211669, -204172504, 949975793, -800730784
    .word -19940046, 4873009, 29513834, -13085454
    .word -638705198, 156088716, 945365883, -419143842
    .word -23405825, -25454175, 19062281, -1779918
    .word -749718536, -815329808, 610589261, -57013052
    .word -8609504, 7906497, -14086150, -25047352
    .word -275773434, 253255220, -451197416, -802298747
    .word -3905943, 25031132, -19171835, -16400846
    .word -125112354, 801779200, -614098416, -525340092
    .word 17067441, 25638488, 1140531, -23128066
    .word 546691983, 821233590, 36532668, -740821560
    .word 21703410, -999012, 5785796, -4173042
    .word 695188004, -31999633, 185326452, -133667877
    .word -25739600, -5990912, 32459986, 25072557
    .word -824472336, -191896580, 1039734903, 803106095
    .word 13352479, -17516575, -22866325, -3726928
    .word 427696994, -561078320, -732437660, -119378275
    .word -25696894, 28986084, 19762691, -13789652
    .word -823104409, 928461375, 633024290, -441700205
    .word -6076299, 24900970, -29070895, -13670333
    .word -194631635, 797609944, -931177980, -437878265
    .word 26070447, 19054120, 23593180, -22333294
    .word 835069789, 610327854, 755719756, -715363995
    .word -30642657, -31570686, -14161353, -16403499
    .word -981523528, -1011249485, -453606264, -525425071
    .word -29166491, -27117377, 22732260, 21710623
    .word -934240042, -868604297, 728143387, 695419046
    .word 20631169, 31593567, -33293118, -13269817
    .word 660842752, 1011982393, -1066421187, -425049225
    .word -23915768, 16920173, 25948879, -17639331
    .word -766052663, 541974800, 831175811, -565010352
    .word 1119728, -4792413, 30090836, 29539826
    .word 35866321, -153507123, 963847995, 946198440
    .word 4346868, 148990, 1269329, -24653279
    .word 139235746, 4772340, 40658233, -789676084
    .word -3651108, -27637340, 22986700, -19463496
    .word -116949663, -885259378, 736293426, -623440692
    .word -31172987, 8627613, 29633115, 2969487
    .word -998510677, 276353488, 949186606, 95116470
    .word 12180805, -21323120, 4450408, 27467749
    .word 390166776, -683006829, 142552265, 879827161
    .word -4281921, -28168395, 9473887, 2651211
    .word -137155411, -902269749, 303460728, 84921682
    .word 28881209, -7291952, 14460788, -15252634
    .word 925102094, -233570557, 463197550, -488561391
    .word -5545202, -7778050, 22984559, -29992946
    .word -177619918, -249140898, 736224847, -960712453
    .word -13641630, 26114228, -1362662, -5137588
    .word -436958871, 836472151, -43647808, -164563520
    .word -12271686, 24401715, -18994894, -7753937
    .word -393077811, 781618167, -608430770, -248368528
    .word 13238843, 20810724, 29210673, -28595832
    .word 424057088, 666594129, 935655248, -915961104
    .word -16402767, -20441044, -23734738, -18760326
    .word -525401624, -654752805, -760254040, -600917256
    .word -25877321, 10740439, -2471419, 6360591
    .word -828883716, 344030010, -79162714, 203737872
    .word 6064955, 7574416, -14736954, -26319753
    .word 194268272, 242618240, -472043501, -843055380
    .word 8899544, 15925324, 18890209, -24691301
    .word 285063786, 510108513, 605077575, -790893978
    .word 12286589, 13686332, 22869315, 753415
    .word 393555173, 438390733, 732533434, 24132847
    .word 22981673, 3567579, -5073204, 4195307
    .word 736132404, 114274122, -162501218, 134381053
    .word 13041236, -32455980, -11509697, 17861861
    .word 417727483, -1039606585, -368670328, 572138272
    .word 8058359, -15773573, -260894, -16166917
    .word 258119554, -505247734, -8356769, -517847046
    .word 19647534, 25011123, -10866376, -22614790
    .word 629335664, 801138286, -348063933, -724380672
    .word -20043706, 21441453, 1866215, 11563718
    .word -642025561, 686797186, 59777255, 370400690
    .word -12456814, 24508614, 6073763, -31328318
    .word -399007698, 785042279, 194550404, -1003486128
    .word -21993050, -11408771, 22147895, -22908614
    .word -704465544, -365437539, 709425428, -733792231
    .word -27405252, 24879390, 2371702, -18624289
    .word -877825302, 796918709, 75968651, -596559817
    .word -24771403, -1347032, -27759269, 15930974
    .word -793459747, -43147159, -889164920, 510289490
    .word -11764413, 9304700, 16881455, 25703616
    .word -376829208, 298041452, 540734613, 823319723
    .word 3269589, 28976368, -31120740, 29052013
    .word 104729121, 928150159, -996837139, 930573165
    .word -14813053, -28926736, 10448267, -14159363
    .word -474481049, -926560382, 334671367, -453542522
    .word -18692547, 10809398, -9721506, -32106880
    .word -598746208, 346238855, -311392281, -1028424465
    .word 19118866, -6479421, -2899549, 189867
    .word 612401751, -207544149, -92876266, 6081683
    .word -11892952, 30870406, 24470869, 25992211
    .word -380946476, 988818620, 783833258, 832563790
    .word 2885111, -4246645, 28643111, -19768752
    .word 92413798, -136025475, 917475511, -633218432
    .word 13228557, -22886796, 8640212, 1576223
    .word 423727614, -733093373, 276757050, 50488440
    .word 23054577, -5147170, 16606935, -27095157
    .word 738467613, -164870444, 531941386, -867892562
    .word -1426044, -4493213, -24765778, -19930578
    .word -45678015, -143923364, -793279571, -638401926
    .word 13238380, -28280781, 33218808, -27335477
    .word 424042257, -905869617, 1064040943, -875590320
    .word -2377275, 1534596, -7626384, -3239000
    .word -76147161, 49155074, -244282842, -103749316
    .word 31626355, 8777268, 22032055, -32778232
    .word 1013032635, 281147130, 705714924, -1049928729
    .word 31501397, -27522078, 2269484, 11255963
    .word 1009030070, -881567389, 72694478, 360542903
    .word -4607759, -25571129, -3371737, 17775983
    .word -147592419, -819075995, -108001052, 569387490
    .word 27535905, 24898290, -27710799, 19759496
    .word 882010285, 797524100, -887612364, 632921950
    .word 956558, -13507447, 32565886, 10796401
    .word 30639777, -432660818, 1043127015, 345822544
    .word -17922735, 7852906, -11450787, 24571234
    .word -574088144, 251538631, -366783365, 787048078
    .word 10610587, -15581703, -3759555, -1680481
    .word 339870684, -499101893, -120423359, -53827958
    .word 10280764, -31525374, -4596512, 4745726
    .word 329306031, -1009798084, -147232163, 152011679
    .word 2353857, 9329539, 5434096, -15253776
    .word 75397053, 298837077, 174061051, -488597971
    .word -28212056, -6908117, -25840025, -22505251
    .word -903668267, -221275830, -827689078, -720871998
    .word -18532801, 12212662, 7901700, -28064417
    .word -593629339, 391187197, 253101566, -898939201
    .word -21933801, 19084333, -21791949, -3144966
    .word -702567723, 611295615, -698024022, -100737287
    .word -20784885, 28599049, 23127358, 29447703
    .word -665766473, 916064148, 740798881, 943247622
    .word -23775261, 14923684, -14176527, -9299709
    .word -761552044, 478024702, -454092307, -297881584
    .word -1675803, 23982392, -3658888, 23149088
    .word -53678115, 768186715, -117198866, 741494921
    .word -6907578, 13354248, 13228451, 29731797
    .word -221258566, 427753658, 423724219, 952347517
    .word 24761769, 5662934, 617439, -8000313
    .word 793151158, 181391025, 19777362, -256260266
    .word -21838360, 28225915, 12004209, -1101440
    .word -699510625, 904112189, 384510180, -35280533
    .word -16796124, -15945876, 21668278, 18708931
    .word -538001352, -510766820, 694062681, 599271009
    .word 8380238, -10325027, 5324959, -22882541
    .word 268429750, -330723832, 170565253, -732957079
    .word 26609105, 11970879, 3041198, 23351481
    .word 852323695, 383442578, 97413465, 747977828
    .word -20229304, 9793166, -19732910, -4208486
    .word -647970502, 313687643, -632070367, -134803194
    .word -5599325, -27294687, 26561581, 9026025
    .word -179353547, -874283764, 850801440, 289115135
    .word 25090047, -32810586, -25165620, 7191486
    .word 803666322, -1050965069, -806087022, 230352502
    .word -4172768, -22564461, 1128946, -7047539
    .word -133659100, -722768570, 36161586, -225741696
    .word -22609781, 20834689, -28851519, -3071510
    .word -724220228, 667361759, -924151086, -98384397
    .word -7469132, 28155154, 11481932, 18727404
    .word -239245859, 901845623, 367780980, 599862723
    .word 28933249, -19284940, 28159596, 3711770
    .word 926769002, -617721314, 901987906, 118892744
    .word -26590895, -23615003, 20222784, -21692330
    .word -851740405, -756418775, 647761658, -694833098
    .word 21609819, 30730482, 3366136, 18258224
    .word 692190165, 984336676, 107821645, 584834287
    .word -10464496, 30932927, 18393165, 21028786
    .word -335191202, 990821248, 589156619, 673578934
    .word 22454217, 29486602, 1524012, -29441617
    .word 719237313, 944493607, 48816055, -943052680
    .word 4171809, 29327708, -10855080, 30957733
    .word 133628382, 939404029, -347702108, 991615816
    .word -5435253, -31734077, -20777253, -5513223
    .word -174098111, -1016483108, -665522010, -176595590
    .word -2303972, -1313517, -7785545, 25141383
    .word -73799172, -42073631, -249380972, 805310680
    .word 23199650, -23548637, 29764309, 30288613
    .word 743114487, -754292987, 953388918, 970183046
    .word -22669662, 17215580, -10470273, -17738566
    .word -726138293, 551437065, -335376247, -568188976
    .word 1875505, 12065851, 12213205, 32460681
    .word 60074826, 386484653, 391204590, 1039757164
    .word -33152086, 15570175, -3214868, -7317507
    .word -1061903752, 498732636, -102976337, -234389116
    .word -27020567, -28840668, -15309115, -18441275
    .word -865503349, -923803514, -490370550, -590697644
    .word -25525002, -26991012, -24464756, -18338872
    .word -817598488, -864556665, -783637451, -587417545
    .word 9651400, 8298597, -14100841, -32555294
    .word 309146696, 265814685, -451667987, -1042787740
    .word 16207119, -26823714, -32641240, 13983093
    .word 519134768, -859197896, -1045540700, 447896368
    .word -20122098, 32532607, 22081554, 10217049
    .word -644536557, 1042061046, 707300441, 327265158
    .word -14948421, 21156523, 5963609, -12725019
    .word -478817060, 677670514, 191022030, -407598647
    .word -26356362, 16261538, -17625421, -11992327
    .word -844228013, 520877878, -564564796, -384129585
    .word -19272862, 18449213, -30182636, 22831905
    .word -617334440, 590951909, -966788467, 731335144
    .word -11773816, -6844168, -9638560, -30110086
    .word -377130398, -219227462, -308735415, -964464598
    .word 21363820, -15312799, -15046472, 16387422
    .word 684310502, -490488553, -481957759, 524910104
    .word 33042726, 6187648, 17735061, -21123986
    .word 1058400811, 198198286, 568076706, -676628312
    .word -12764981, -14076441, 20190915, 20465245
    .word -408878681, -450886424, 646740853, 655527994
    .word -17229723, -246026, -25191085, 27436993
    .word -551890083, -7880528, -806902699, 878842007
    .word -31752631, 17175741, 1181978, -18354749
    .word -1017077417, 550160970, 37860268, -587926106
    .word 30078256, -27934141, -16129494, -8446654
    .word 963445042, -894766294, -516648340, -270557140
    .word 26508924, -10858810, -16374731, -22909302
    .word 849114769, -347821584, -524503595, -733814269
    .word 11487759, -1467700, 17950858, -14865284
    .word 367967626, -47012310, 574988960, -476154075
    .word -10591320, 30278145, 15185938, -15911100
    .word -339253537, 969847742, 486425033, -509652900
    .word 24902638, 20039099, 6880529, -1804525
    .word 797663372, 641877992, 220392151, -57801246
    .word 6002850, 28934850, 22752389, -35466
    .word 192278970, 926820284, 728788144, -1136021
    .word -17934231, 5576577, 22377453, -12626329
    .word -574456376, 178624900, 716778464, -404437480
    .word 10534155, -2147426, -24259228, 16108977
    .word 337422469, -68784804, -777054126, 515991154
    .word -32068426, 30453040, -24800344, 7226746
    .word -1027192735, 975449853, -794386764, 231481925
    .word -30034424, -5002980, 1360630, -15818345
    .word -962041047, -160251854, 43582721, -506681839
    .word -26686972, -3051579, -7450156, -9795077
    .word -854817874, -97745982, -238638033, -313748855
    .word -31868990, 29022048, -27136183, 13276639
    .word -1020804544, 929613348, -869206678, 425267742
    .word -10735821, -5070399, -10571894, 27907910
    .word -343882089, -162411370, -338631298, 893926081
    .word -27805882, 23792624, 14008459, 18950085
    .word -890657994, 762108203, 448708874, 606995480
    .word -24718986, 5085872, -27224732, -22014591
    .word -791780764, 162906990, -872043016, -705155530
    .word -10485027, 22509943, -13323551, -23099439
    .word -335848836, 721022289, -426770394, -739904600
    .word -2778077, -14129648, 32615785, -1827609
    .word -88985362, -452590712, 1044725344, -58540656
    .word 27385897, -6115649, 30950732, -27877891
    .word 877205337, -195892066, 991391565, -892964534
    .word -29454583, 26946413, 30403438, 20464294
    .word -943467997, 863128102, 973861038, 655497533
    .word -3790253, 19291898, -9785010, 12653927
    .word -121406655, 617944188, -313426396, 405321480
    .word 11695061, -21612269, 5730415, 20163283
    .word 374607774, -692268641, 183552528, 645855765
    .word -5853664, 2157494, -30141422, -29793814
    .word -187500351, 69107295, -965468330, -954334001
    .word -32223746, -7458533, 1363841, -17841673
    .word -1032167833, -238906359, 43685573, -571491625
    .word -7754270, -28628668, 5531415, -31655986
    .word -248379194, -917012883, 177178303, -1013981753
    .word -6405805, -8654233, -29422185, -19953518
    .word -205186134, -277206161, -942430248, -639136723
    .word -29569789, -11728771, 810239, 833025
    .word -947158193, -375687549, 25952992, 26682857
    .word -3255948, 8299194, -17317982, -23902662
    .word -104292182, 265833807, -554717132, -765632861
    .word -25041147, -21120881, -22012039, 1621209
    .word -802099993, -676528855, -705073786, 51929400
    .word 32793423, -29796357, -30282392, 28496017
    .word 1050415317, -954415456, -969983779, 912763901
    .word 366170, -24374503, 17347563, 192505
    .word 11728894, -780746532, 555664649, 6166182
    .word -17051990, -18766760, 8924415, 1239709
    .word -546197067, -601123346, 285860436, 39709466
    .word 14339727, -22725817, -9382240, 27928966
    .word 459319812, -727937009, -300525157, 894600532
    .word 15492859, -24872154, 4500025, -26061439
    .word 496256106, -796686931, 144141561, -834781252
    .word -32011403, -25680330, 1044674, -29836363
    .word -1025366215, -822573843, 33462245, -955696900
    .word 30721466, -30296421, 2933870, -2498833
    .word 984047882, -970433146, 93975612, -80040820
    .word 7586164, -23815669, 30103023, 30822418
    .word 242994544, -762846364, 964238361, 987281503
    .word -10929425, 5278532, 24462046, 16214661
    .word -350083473, 169078137, 783550647, 519376348
    .word 21834500, -8130416, 24593107, -23775685
    .word 699386985, -260427632, 787748698, -761565625
    .word 12946873, 18957748, -16227204, -32248244
    .word 414704915, 607240936, -519778116, -1032952535
    .word 31521572, 2537773, 10592251, -29504777
    .word 1009676301, 81288118, 339283358, -945075775
    .word 24268069, 18164787, -12344776, -8561968
    .word 777337315, 581841380, -395418977, -274250795
    .word -10543552, -9120620, -15736161, 22503238
    .word -337723467, -292145134, -504049380, 720807519
    .word -8267909, -21905481, -9599482, 407105
    .word -264831709, -701660597, -307483696, 13040094
    .word -7508205, -12045022, 6427601, 4572997
    .word -240497417, -385817473, 205884288, 146478948
    .word 11229394, -602205, -17502870, -18625448
    .word 359691864, -19289397, -560639331, -596596941
    .word -26421477, 24924837, -28328154, -24416388
    .word -846313730, 798374435, -907387035, -782088162
    .word 15886012, -20444049, -24077579, -4909773
    .word 508849300, -654849059, -771235676, -157266314
    .word 20115719, -23979182, 560226, 14966848
    .word 644332229, -768083894, 17944756, 479407300
    .word -17029779, -19471646, -8005929, -659734
    .word -545485621, -623701746, -256440154, -21132125
    .word -1455055, 12031033, 22787319, -18137782
    .word -46607274, 385369388, 729906997, -580976375
    .word 10470625, 3656121, -11213542, -6580406
    .word 335387522, 117110236, -359184104, -210778828
    .word -8876219, 21297042, 342000, -33335272
    .word -284316657, 682171517, 10954698, -1067771434
    .word 27696607, 14719874, -32409364, -12973689
    .word 887157776, 471496407, -1038113415, -415563866
    .word 7554987, 6606373, -15814635, -1598767
    .word 241995905, 211610584, -506563003, -51210554
    .word 23771360, 21737849, -33297672, 17126726
    .word 761427090, 696291129, -1066567057, 548590957
    .word 11649493, -33125028, 30672359, -32597080
    .word 373148173, -1061037049, 982474922, -1044126199
    .word 7972662, -6648926, -31943513, 30269434
    .word 255374569, -212973611, -1023191611, 969568718
    .word -32498298, -9657789, -3236093, 23803436
    .word -1040962085, -309351344, -103656201, 762454525
    .word 14782303, -32448528, 9576210, -9145482
    .word 473496087, -1039367888, 306738265, -292941495
    .word -17101186, 14574958, 10938772, 26657761
    .word -547772878, 466854562, 350382870, 853882209
    .word -1233474, -2415967, 19370166, 15811550
    .word -39509751, -77386516, 620451212, 506464186
    .word -27876188, 15749089, 8823292, -25838578
    .word -892909985, 504463481, 282621337, -827642729
    .word 13863806, -28408951, 16476363, -8287200
    .word 444075453, -909975066, 527758998, -265449624
    .word -669659, -25042109, 17470656, -25199752
    .word -21450035, -802130807, 559607475, -807180314
    .word -20399141, -11301484, 16695989, 393996
    .word -653410599, -362000999, 534793900, 12620196
    .word -20267914, 16654993, 21574731, -32613762
    .word -649207230, 533480745, 691066251, -1044660545
    .word -4022568, 25224864, -19044686, 6694012
    .word -128848002, 807984684, -610025671, 214417773
    .word 4033450, 32036788, 10603180, -184658
    .word 129196567, 1026179329, 339633428, -5914832
    .word -25205130, -6627315, 8360854, -19542077
    .word -807352578, -212281383, 267808856, -625957742
    .word 22665459, 10075426, 757961, -5376254
    .word 726003665, 322728792, 24278461, -172208298
    .word -31732128, 21812923, 28295222, 26904830
    .word -1016420679, 698695846, 906332181, 861796145
    .word 27893490, -31802059, -17422657, 11899615
    .word 893464190, -1018660659, -558070006, 381159901
    .word 5980588, 27663628, 25601898, 15896890
    .word 191565889, 886101416, 820061565, 509197736
    .word -22671074, 21137323, -25469537, -23451824
    .word -726183521, 677055513, -815821873, -751191943
    .word 23232745, 3253281, 28499042, 8549437
    .word 744174562, 104206755, 912860796, 273849411
    .word -22098577, 8804727, -6223812, -22311180
    .word -707845709, 282026676, -199356665, -714655655
    .word -2010788, -16411949, -13836087, -20992338
    .word -64408114, -525695735, -443187578, -672411458
    .word -1417818, 483510, -5186407, 248814
    .word -45414525, 15487444, -166127255, 7969831
    .word -18952304, -25015946, 4998095, -7290844
    .word -607066557, -801292773, 160095381, -233535066
    .word -2164070, -2151948, 28279444, 31507855
    .word -69317932, -68929649, 905826791, 1009236928
    .word 14978569, 33136802, -793814, -26178016
    .word 479782739, 1061414185, -25426879, -838515362
    .word 4579362, -27470818, 16390563, -2965744
    .word 146682827, -879925465, 525010714, -94996577
    .word 10094125, 11234658, -19211054, 11065946
    .word 323327745, 359860477, -615354651, 354456416
    .word 12535937, -19693407, 6723869, -31056295
    .word 401542109, -630805035, 215374131, -994772883
    .word -32613110, 13213553, 20948796, 8541441
    .word -1044639660, 423247017, 671016752, 273593289
    .word 204819, 13863525, -5929623, 18619342
    .word 6560615, 444066452, -189933415, 596401358
    .word 27591871, 5537038, -22915712, 12792918
    .word 883802948, 177358415, -734019589, 409773539
    .word -17032487, -6454562, 15078899, -18916305
    .word -545572361, -206747883, 482996437, -605913463
    .word -4771038, -23220101, -5514283, -32830364
    .word -152822454, -743769558, -176629543, -1051598584
    .word 15002455, -4051689, -6876446, 13492583
    .word 480547838, -129780785, -220261368, 432184705
    .word -3465518, -23112259, 27515458, 16802571
    .word -111004978, -740315241, 881355341, 538207858
    .word 31025536, 15438724, -482915, -26426750
    .word 993787633, 494522092, -15468386, -846482631
    .word -19960633, -20551269, 4406502, -31109226
    .word -639364626, -658283453, 141145900, -996468331
    .word -5222976, -2940656, 9398700, 9092031
    .word -167298607, -94192976, 301052392, 291229391
    .word -26975156, 20760670, 5562287, -18830277
    .word -864048777, 664990835, 178167173, -603157876
    .word 4574603, -27414103, 27193856, 23824174
    .word 146530390, -878108811, 871054018, 763118790
    .word -24215976, -6528837, -21632028, -13101075
    .word -775668709, -209127006, -692901547, -419644203
    .word -24202905, 31414494, 15706973, -28800611
    .word -775250029, 1006246456, 503114451, -922520437
    .word 26755347, -30310547, -2939091, -2135049
    .word 857008013, -970885620, -94142847, -68388352
    .word -16954090, -17880263, -2305907, 9834328
    .word -543061205, -572727712, -73861153, 315006114
    .word -20064832, 16777814, 32709335, -28524714
    .word -642702253, 537414859, 1047721870, -913683103
    .word 11778905, -1694377, -4051030, -4480959
    .word 377293405, -54273064, -129759677, -143530853
    .word 29264060, 9293802, -11433938, -29484049
    .word 937365302, 297692375, -366243670, -944411831
    .word -6949310, -21347778, -16612892, 3888188
    .word -222595295, -683796656, -532132196, 124543639
    .word -7995719, 27622955, -19831110, 7010003
    .word -256113115, 884798608, -635215839, 224539369
    .word 12119071, -3119731, -23056615, -10804176
    .word 388189357, -99928977, -738532893, -346071587
    .word 471102, 5155644, -9626256, 23269841
    .word 15090000, 165141877, -308341302, 745362794
    .word 3909087, 31167614, 31157596, 12545447
    .word 125213061, 998338573, 998017684, 401846726
    .word -26565929, -31554581, 2735661, -17873687
    .word -850940712, -1010733621, 87626724, -572517074
    .word -28746831, -19395157, 27030252, -7982375
    .word -920797795, -621251706, 865813572, -255685689
    .word -19612386, 30826424, -28852343, -5151163
    .word -628209829, 987409821, -924177479, -164998345
    .word -443929, 29534017, -12162410, 17743216
    .word -14219614, 946012370, -389577561, 568337921
    .word 11832355, -393034, 29475261, -3584996
    .word 379005477, -12589382, 944130340, -114832011
    .word -26987331, -16883090, -10384292, 27344068
    .word -864438758, -540786984, -332622165, 875865500
    .word 23917870, -4759493, -24368828, -13024386
    .word 766119993, -152452653, -780564755, -417187756
    .word -27412484, 3372371, 13863143, -16169146
    .word -878056952, 108021360, 444054216, -517918444
    .word -21128489, 18311733, 25749246, -32896827
    .word -676772549, 586548248, 824781310, -1053727479
    .word -561661, 14549771, -15076226, 11415084
    .word -17990721, 466047790, -482910817, 365639753
    .word 4115623, -2138355, -26994806, -20859397
    .word 131828673, -68494248, -864678191, -668153187
    .word -25819027, -18815571, 4939244, -22044546
    .word -827016485, -602686824, 158210308, -706115027
    .word -21895727, 951436, -1141861, -4879672
    .word -701348164, 30475713, -36575269, -156302140
    .word -10400618, 25682227, 307657, -5013801
    .word -333145108, 822634606, 9854648, -160598464
    .word 11585947, 31219687, -24634794, 25556611
    .word 371112713, 1000006538, -789083986, 818610965
    .word 3405808, -19934852, -22569778, 18708806
    .word 109092390, -638538828, -722938880, 599267005
    .word 13605256, -21094491, -8977326, -24286343
    .word 435793765, -675683549, -287555243, -777922655
    .word 24997330, -28347474, 13383587, 3390183
    .word 800696478, -908005879, 428693424, 108591901
    .word -8817797, 25971927, 5484835, -27618847
    .word -282445325, 831914068, 175686286, -884667023
    .word 967702, -25086927, 6032995, 19991720
    .word 30996734, -803566385, 193244553, 640360382
    .word 9023655, 211288, 11232675, -4444577
    .word 289039221, 6767825, 359796959, -142365491
    .word 27511709, -30239091, 13366988, 33257535
    .word 881235256, -968596793, 428161736, 1065281418
    .word -15793348, 17384330, 32208567, 32856438
    .word -505881153, 556842343, 1031681630, 1052433768
    .word 24757289, -28425631, -30828716, -32584795
    .word 793007658, -910509348, -987483236, -1043732695
    .word 8149964, -18892033, -28238718, 21215938
    .word 261053779, -605136000, -904522285, 679573652
    .word -28519271, -10054186, 13490765, -5509990
    .word -913508757, -322048448, 432126472, -176492033
    .word -14827822, -24259900, -5765140, -14643063
    .word -474954119, -777075651, -184664814, -469036052
    .word -274619, -8124787, -23996585, 6919515
    .word -8796398, -260247328, -768641335, 221640923
.Lwntt_bottom1:
    .word 2377275, 76147161
    .word 19007570, 608836798
    .word 22875685, 732737473
    .word 19007570, 608836798
    .word -22875685, -732737473
    .word -19007570, -608836798
    .word -2377275, -76147161
    .word -19007570, -608836798
.Lwntt_constants2:
    .word 66994177, 66994177, 66994177, 66994177
    .word 201441281, 201441281, 201441281, 201441281
    .word -30467759, -30467759, -30467759, -30467759
    .word -976637331, -976637331, -976637331, -976637331
    .word 32, 32, 32, 32
    .word 67108863, 67108863, 67108863, 67108863
    .word 114687, 114687, 114687, 114687
.Lwntt_f2_1024:
    .word 1, 32
    .word 23278935, 746201155
    .word 18363987, 588653575
    .word -4356306, -139640433
    .word -6582378, -210996683
    .word 6881395, 220581607
    .word 28441023, 911670753
    .word 5136128, 164637456
    .word 20090258, 643988813
    .word 25907576, 830461666
    .word -30971239, -992776272
    .word 5528896, 177227548
    .word 9543732, 305922236
    .word 18275241, 585808841
    .word -17285667, -554088264
    .word 30371199, 973542122
    .word -11781796, -377662886
    .word -1064429, -34120038
    .word 27772990, 890257102
    .word -1318425, -42261824
    .word -23521781, -753985530
    .word 22018971, 705813285
    .word -15050337, -482435251
    .word 13020247, 417361161
    .word 16223173, 520030252
    .word 22054072, 706938440
    .word -29129771, -933748420
    .word -10643160, -341164159
    .word -13761819, -441132089
    .word -30073810, -964009383
    .word 708039, 22696035
    .word 17473686, 560115172
    .word -11863198, -380272210
    .word -22634854, -725555280
    .word 3574617, 114583564
    .word 10523726, 337335728
    .word -24215471, -776221611
    .word 1017078, 32602212
    .word 13564183, 434796911
    .word 32587448, 1044583497
    .word 23896204, 765987577
    .word 3250303, 104187750
    .word -33201557, -1064268627
    .word -6954266, -222917471
    .word -28157591, -902585403
    .word 1452770, 46568224
    .word 9873642, 316497428
    .word 27246519, 873381190
    .word 28251039, 905580858
    .word 543743, 17429563
    .word 12139679, 389134747
    .word 8284022, 265542508
    .word 2222831, 71252360
    .word -25048806, -802933982
    .word 18581858, 595637382
    .word 6321294, 202627693
    .word 14384682, 461097826
    .word 642428, 20592889
    .word -3483353, -111658116
    .word -1140910, -36571620
    .word 1799030, 57667512
    .word -31481544, -1009133987
    .word -10924816, -350192580
    .word -12369366, -396497314
    .word -4766820, -152799369
    .word -17920980, -574453083
    .word -13122644, -420643475
    .word 10481469, 335981190
    .word 20323302, 651458988
    .word -12429390, -398421370
    .word -2011571, -64480467
    .word 24311690, 779305890
    .word -8484131, -271956958
    .word -20517405, -657680917
    .word -9428973, -302243661
    .word -10775628, -345410392
    .word 14243911, 456585443
    .word 21851498, 700444975
    .word -15989431, -512537703
    .word -24285242, -778458105
    .word 13270381, 425379152
    .word 3462331, 110984261
    .word 23832325, 763939950
    .word -29085870, -932341183
    .word 28706317, 920174694
    .word -24294550, -778756471
    .word -7888181, -252853912
    .word -26383138, -845705701
    .word -26142689, -837998161
    .word 7010776, 224728887
    .word 23114869, 740942055
    .word 7650870, 245246960
    .word 18874773, 605026708
    .word 21237582, 680766032
    .word 5177103, 165950901
    .word 11359757, 364134519
    .word 11678837, 374362558
    .word 8872116, 284393732
    .word 11146948, 357312973
    .word -3787136, -121395814
    .word 25483751, 816876048
    .word 6849176, 219548834
    .word 4245773, 136097322
    .word 28410239, 910683979
    .word 23112457, 740864739
    .word -20024, -641865
    .word 8089126, 259295160
    .word 10561865, 338558266
    .word 4252890, 136325456
    .word 27990913, 897242576
    .word 13968609, 447760697
    .word 14454125, 463323806
    .word -9765377, -313027018
    .word 12706693, 407310257
    .word 29604864, 948977421
    .word 2993247, 95947876
    .word 30761077, 986039576
    .word 30697413, 983998840
    .word -21231010, -680555368
    .word -30716551, -984612304
    .word 20250030, 649110270
    .word 32185887, 1031711548
    .word 9978010, 319842922
    .word -7688483, -246452636
    .word 4436462, 142209816
    .word 31078434, 996212385
    .word -19196467, -615338539
    .word 28139942, 902019668
    .word 23910956, 766460450
    .word 1948121, 62446591
    .word 14877056, 476880767
    .word -23764635, -761770162
    .word 10158803, 325638202
    .word 19613655, 628711409
    .word -12685613, -406634542
    .word 24992588, 801131926
    .word 17498007, 560894776
    .word -12674890, -406290819
    .word 24709091, 792044492
    .word -28349772, -908745723
    .word -30402759, -974553771
    .word -13261822, -425104795
    .word 259936, 8332191
    .word -14806834, -474629816
    .word -7774772, -249218611
    .word -25176762, -807035583
    .word -32721405, -1048877460
    .word -22235180, -712743817
    .word -28671599, -919061817
    .word 4608552, 147726123
    .word -14793662, -474207590
    .word -9991081, -320261910
    .word 16281032, 521884909
    .word 25652, 822269
    .word 32141019, 1030273314
    .word -30058140, -963507084
    .word -1674276, -53668550
    .word -25834416, -828116538
    .word -8111855, -260023733
    .word 2534466, 81241752
    .word -25590703, -820304371
    .word -30905445, -990667260
    .word -1096288, -35141271
    .word 9722215, 311643469
    .word 567483, 18190543
    .word 19090506, 611941982
    .word -28768514, -922168406
    .word 22527679, 722119809
    .word 6712415, 215164990
    .word -15898545, -509624372
    .word 28891508, 926110951
    .word 16661262, 534073099
    .word 11821285, 378928698
    .word -31168150, -999088211
    .word 2737805, 87759739
    .word 16197327, 519201764
    .word 29403699, 942529121
    .word -10993728, -352401539
    .word 32224356, 1032944663
    .word 16164566, 518151617
    .word -17069045, -547144493
    .word -25862375, -829012757
    .word -15425965, -494475924
    .word 7194461, 230616869
    .word -23045035, -738703542
    .word -27203162, -871991391
    .word 9257251, 296739150
    .word -18953029, -607535187
    .word -31913958, -1022994923
    .word -5252948, -168382096
    .word 29350003, 940807908
    .word -19333022, -619715779
    .word -20124510, -645086754
    .word -11294542, -362044066
    .word -30977809, -992986872
    .word 10632037, 340807614
    .word 14661919, 469984597
    .word 32692082, 1047937517
    .word 17693628, 567165364
    .word -26318653, -843638649
    .word -22543253, -722619030
    .word 19639819, 629550090
    .word 13306620, 426540785
    .word 18111012, 580544517
    .word -3797100, -121715208
    .word 8016185, 256957052
    .word -10819905, -346829681
    .word -1747939, -56029801
    .word 27925348, 895140904
    .word -8064252, -258497829
    .word -1004486, -32198578
    .word 15260962, 489186789
    .word 9832029, 315163533
    .word -10270393, -329215195
    .word -16757130, -537146126
    .word -6737641, -215973604
    .word -14554360, -466536817
    .word -14093615, -451767737
    .word 5063614, 162313036
    .word 23675537, 758914145
    .word 23010487, 737596113
    .word -15342510, -491800793
    .word -13423937, -430301356
    .word -15303002, -490534372
    .word -5321813, -170589548
    .word 29152661, 934482153
    .word -6218548, -199334192
    .word -23036426, -738427582
    .word 1564846, 50160795
    .word -1436386, -46043038
    .word -5652263, -181182051
    .word -22532418, -722271716
    .word 13824139, 443129743
    .word 14400075, 461591245
    .word -18563890, -595061422
    .word 24935775, 799310798
    .word 3412009, 109371200
    .word -25549900, -818996440
    .word -23962146, -768101334
    .word -25204472, -807923821
    .word -5079922, -162835785
    .word -546458, -17516591
    .word 28054884, 899293153
    .word -22841039, -732164495
    .word -32821370, -1052081816
    .word 8759817, 280794012
    .word -10193900, -326763228
    .word 20587342, 659922732
    .word -24183386, -775193133
    .word -12432820, -398531318
    .word 8300363, 266066315
    .word 10362660, 332172793
    .word -6056022, -194124457
    .word -19998514, -641047979
    .word -30663519, -982912375
    .word -19962806, -639903367
    .word 16793422, 538309458
    .word -17719486, -567994237
    .word 22297768, 714750062
    .word 21293983, 682573954
    .word 8509192, 272760283
    .word 28614124, 917219468
    .word -20688810, -663175266
    .word -29094705, -932624387
    .word 31438982, 1007769672
    .word -10223001, -327696055
    .word 25417731, 814759792
    .word -22019144, -705818831
    .word 7445202, 238654317
    .word 25730498, 824785469
    .word 481818, 15444570
    .word -22203687, -711734316
    .word -22450555, -719647616
    .word -19078898, -611569890
    .word -3864024, -123860442
    .word -28837797, -924389257
    .word 5891172, 188840226
    .word -18983499, -608511896
    .word -6717332, -215322604
    .word -20570534, -659383955
    .word -16464991, -527781675
    .word 32152877, 1030653419
    .word -4456150, -142840911
    .word 27408320, 878567685
    .word -30400497, -974481263
    .word -13733974, -440239524
    .word 3208790, 102857060
    .word -20626987, -661193544
    .word -24406514, -782345452
    .word -2110336, -67646358
    .word -13537299, -433935150
    .word 5693735, 182511426
    .word -6560009, -210279650
    .word -12359411, -396178208
    .word 4172862, 133760176
    .word -31539428, -1010989446
    .word 32077822, 1028247548
    .word 3213585, 103010762
    .word -10432544, -334412909
    .word 562573, 18033154
    .word 11585618, 371374444
    .word -21782442, -698231400
    .word -26146501, -838120354
    .word -31999096, -1025724003
    .word 28511390, 913926352
    .word -666554, -21366242
    .word -11916666, -381986115
    .word -15916951, -510214373
    .word -15424187, -494418931
    .word -5260495, -168624013
    .word 1959652, 62816215
    .word -1390698, -44578519
    .word 29770142, 954275371
    .word 23227067, 744538538
    .word 22615478, 724934186
    .word 15574564, 499239233
    .word -25061791, -803350213
    .word 19337507, 619859545
    .word -17773958, -569740325
    .word -29061473, -931559142
    .word -11749094, -376614631
    .word 11834690, 379358392
    .word 31073236, 996045764
    .word -31616935, -1013473916
    .word -28156436, -902548380
    .word 23957718, 767959395
    .word -16875482, -540939874
    .word 20276364, 649954400
    .word -4053550, -129935656
    .word -23752095, -761368195
    .word -32619663, -1045616142
    .word -21969891, -704240037
    .word 26485579, 848989425
    .word 18798532, 602582820
    .word 21691331, 695310857
    .word 27749359, 889499616
    .word -16644063, -533521788
    .word 5380028, 172455617
    .word -4163992, -133475850
    .word -27354813, -876852530
    .word -6357419, -203785671
    .word 11992324, 384411315
    .word -23332149, -747906918
    .word 5715830, 183219677
    .word 27211987, 872274274
    .word 23197442, 743588915
    .word 22224141, 712389965
    .word -24823071, -795698096
    .word -281443, -9021594
    .word 2236510, 71690837
    .word -15820222, -507113746
    .word -8603719, -275790325
    .word -25765127, -825895494
    .word 14209908, 455495484
    .word 4425948, 141872792
    .word 6084425, 195034909
    .word -20937671, -671152451
    .word 6324158, 202719497
    .word 26048407, 834975972
    .word 4672251, 149767981
    .word -19026815, -609900381
    .word -27707765, -888166329
    .word 13826272, 443198116
    .word 25683273, 823271682
    .word 27221013, 872563601
    .word -21868497, -700989874
    .word 31976905, 1025012675
    .word -19259128, -617347123
    .word 11009728, 352914416
    .word 10105701, 323936029
    .word -28832888, -924231900
    .word -9882875, -316793390
    .word 22660619, 726381171
    .word -20681023, -662925656
    .word 24723355, 792501721
    .word -762144, -24430359
    .word 33269916, 1066459859
    .word 18985650, 608580846
    .word -31937879, -1023761706
    .word -5057859, -162128561
    .word 25235565, 808920500
    .word 11917569, 382015060
    .word 623678, 19991861
    .word -16451448, -527347557
    .word 24172620, 774848032
    .word 16634767, 533223807
    .word -15168078, -486209413
    .word -6296164, -201822156
    .word -7901696, -253287132
    .word 30459706, 976379194
    .word -2001209, -64148316
    .word -5395217, -172942497
    .word 15686483, 502826772
    .word -6484879, -207871374
    .word -15957623, -511518105
    .word 12435034, 398602287
    .word 12739614, 408365532
    .word -17960881, -575732101
    .word 8356026, 267850580
    .word -15649969, -501656323
    .word -8600307, -275680954
    .word 13861348, 444322470
    .word 32578057, 1044282471
    .word 13417170, 430084441
    .word -9940016, -318625032
    .word 10420119, 334014629
    .word -27467839, -880475554
    .word -1957231, -62738610
    .word 17589476, 563826795
    .word 12303034, 394371056
    .word 15236073, 488388978
    .word -13938490, -446795239
    .word 29726835, 952887175
    .word 10764518, 345054263
    .word 21305636, 682947488
    .word 18516074, 593528690
    .word -22240880, -712926530
    .word -3136462, -100538601
    .word -25212874, -808193145
    .word 28305048, 907312105
    .word -7175601, -230012316
    .word -16076923, -515342240
    .word 12102892, 387955548
    .word 32666768, 1047126083
    .word 15513930, 497295623
    .word -19691368, -631202482
    .word -19428511, -622776658
    .word 31438312, 1007748195
    .word 2533790, 81220083
    .word -18519168, -593627868
    .word 15956265, 511474574
    .word -3977220, -127488915
    .word -29200116, -936003313
    .word -28657324, -918604235
    .word 20287757, 650319600
    .word -17093838, -547939227
    .word -25662975, -822621034
    .word -21328764, -683688851
    .word 18475795, 592237556
    .word -23962453, -768111175
    .word -3460578, -110928069
    .word -15313063, -490856875
    .word -3044056, -97576547
    .word -27974557, -896718288
    .word 8384360, 268758821
    .word 12021756, 385354752
    .word -27165408, -870781194
    .word -14438822, -462833272
    .word -27725604, -888738154
    .word -29186147, -935555540
    .word 32044710, 1027186150
    .word 26118427, 837220448
    .word 27374541, 877484907
    .word 8103764, 259764377
    .word -31766004, -1018252290
    .word -31337705, -1004523260
    .word -28153988, -902469910
    .word -1254029, -40197625
    .word -14928073, -478516105
    .word 8113419, 260073866
    .word 27881763, 893743797
    .word 6364438, 204010664
    .word -15945262, -511121876
    .word 23360354, 748811023
    .word -33282932, -1066877084
    .word -2941039, -94274360
    .word -25487554, -816997953
    .word 29663013, 950841375
    .word 32438277, 1039801854
    .word -8940240, -286577432
    .word 20843056, 668119588
    .word 24798046, 794895925
    .word 26296260, 842920846
    .word 19043035, 610420310
    .word 32851893, 1053060224
    .word -6068074, -194510781
    .word -6109858, -195850158
    .word -4674035, -149825167
    .word 25796515, 826901630
    .word 26507510, 849692418
    .word -13500900, -432768388
    .word -6701896, -214827806
    .word 23298875, 746840327
    .word -2324546, -74512812
    .word -16627008, -532975094
    .word 20123551, 645056013
    .word -4143182, -132808790
    .word -27611350, -885075767
    .word 13426443, 430381685
    .word 385945, 12371382
    .word 473636, 15182298
    .word -26004646, -833573223
    .word -8653178, -277375723
    .word -16685370, -534845875
    .word -10165536, -325854027
    .word 9691170, 310648329
    .word -27782293, -890555308
    .word 29560361, 947550888
    .word 18502070, 593079795
    .word -26781338, -858469915
    .word 18235093, 584521906
    .word 15795280, 506314236
    .word 23939008, 767359650
    .word 30389522, 974129462
    .word -23780750, -762286725
    .word -29481699, -945029394
    .word -2757041, -88376344
    .word -20711919, -663916020
    .word -18762310, -601421731
    .word -819483, -26268348
    .word -32595678, -1044847308
    .word -6185034, -198259908
.Lwntt_f2_512:
    .word 1, 32
    .word 18363987, 588653575
    .word -6582378, -210996683
    .word 28441023, 911670753
    .word 20090258, 643988813
    .word -30971239, -992776272
    .word 9543732, 305922236
    .word -17285667, -554088264
    .word -11781796, -377662886
    .word 27772990, 890257102
    .word -23521781, -753985530
    .word -15050337, -482435251
    .word 16223173, 520030252
    .word -29129771, -933748420
    .word -13761819, -441132089
    .word 708039, 22696035
    .word -11863198, -380272210
    .word 3574617, 114583564
    .word -24215471, -776221611
    .word 13564183, 434796911
    .word 23896204, 765987577
    .word -33201557, -1064268627
    .word -28157591, -902585403
    .word 9873642, 316497428
    .word 28251039, 905580858
    .word 12139679, 389134747
    .word 2222831, 71252360
    .word 18581858, 595637382
    .word 14384682, 461097826
    .word -3483353, -111658116
    .word 1799030, 57667512
    .word -10924816, -350192580
    .word -4766820, -152799369
    .word -13122644, -420643475
    .word 20323302, 651458988
    .word -2011571, -64480467
    .word -8484131, -271956958
    .word -9428973, -302243661
    .word 14243911, 456585443
    .word -15989431, -512537703
    .word 13270381, 425379152
    .word 23832325, 763939950
    .word 28706317, 920174694
    .word -7888181, -252853912
    .word -26142689, -837998161
    .word 23114869, 740942055
    .word 18874773, 605026708
    .word 5177103, 165950901
    .word 11678837, 374362558
    .word 11146948, 357312973
    .word 25483751, 816876048
    .word 4245773, 136097322
    .word 23112457, 740864739
    .word 8089126, 259295160
    .word 4252890, 136325456
    .word 13968609, 447760697
    .word -9765377, -313027018
    .word 29604864, 948977421
    .word 30761077, 986039576
    .word -21231010, -680555368
    .word 20250030, 649110270
    .word 9978010, 319842922
    .word 4436462, 142209816
    .word -19196467, -615338539
    .word 23910956, 766460450
    .word 14877056, 476880767
    .word 10158803, 325638202
    .word -12685613, -406634542
    .word 17498007, 560894776
    .word 24709091, 792044492
    .word -30402759, -974553771
    .word 259936, 8332191
    .word -7774772, -249218611
    .word -32721405, -1048877460
    .word -28671599, -919061817
    .word -14793662, -474207590
    .word 16281032, 521884909
    .word 32141019, 1030273314
    .word -1674276, -53668550
    .word -8111855, -260023733
    .word -25590703, -820304371
    .word -1096288, -35141271
    .word 567483, 18190543
    .word -28768514, -922168406
    .word 6712415, 215164990
    .word 28891508, 926110951
    .word 11821285, 378928698
    .word 2737805, 87759739
    .word 29403699, 942529121
    .word 32224356, 1032944663
    .word -17069045, -547144493
    .word -15425965, -494475924
    .word -23045035, -738703542
    .word 9257251, 296739150
    .word -31913958, -1022994923
    .word 29350003, 940807908
    .word -20124510, -645086754
    .word -30977809, -992986872
    .word 14661919, 469984597
    .word 17693628, 567165364
    .word -22543253, -722619030
    .word 13306620, 426540785
    .word -3797100, -121715208
    .word -10819905, -346829681
    .word 27925348, 895140904
    .word -1004486, -32198578
    .word 9832029, 315163533
    .word -16757130, -537146126
    .word -14554360, -466536817
    .word 5063614, 162313036
    .word 23010487, 737596113
    .word -13423937, -430301356
    .word -5321813, -170589548
    .word -6218548, -199334192
    .word 1564846, 50160795
    .word -5652263, -181182051
    .word 13824139, 443129743
    .word -18563890, -595061422
    .word 3412009, 109371200
    .word -23962146, -768101334
    .word -5079922, -162835785
    .word 28054884, 899293153
    .word -32821370, -1052081816
    .word -10193900, -326763228
    .word -24183386, -775193133
    .word 8300363, 266066315
    .word -6056022, -194124457
    .word -30663519, -982912375
    .word 16793422, 538309458
    .word 22297768, 714750062
    .word 8509192, 272760283
    .word -20688810, -663175266
    .word 31438982, 1007769672
    .word 25417731, 814759792
    .word 7445202, 238654317
    .word 481818, 15444570
    .word -22450555, -719647616
    .word -3864024, -123860442
    .word 5891172, 188840226
    .word -6717332, -215322604
    .word -16464991, -527781675
    .word -4456150, -142840911
    .word -30400497, -974481263
    .word 3208790, 102857060
    .word -24406514, -782345452
    .word -13537299, -433935150
    .word -6560009, -210279650
    .word 4172862, 133760176
    .word 32077822, 1028247548
    .word -10432544, -334412909
    .word 11585618, 371374444
    .word -26146501, -838120354
    .word 28511390, 913926352
    .word -11916666, -381986115
    .word -15424187, -494418931
    .word 1959652, 62816215
    .word 29770142, 954275371
    .word 22615478, 724934186
    .word -25061791, -803350213
    .word -17773958, -569740325
    .word -11749094, -376614631
    .word 31073236, 996045764
    .word -28156436, -902548380
    .word -16875482, -540939874
    .word -4053550, -129935656
    .word -32619663, -1045616142
    .word 26485579, 848989425
    .word 21691331, 695310857
    .word -16644063, -533521788
    .word -4163992, -133475850
    .word -6357419, -203785671
    .word -23332149, -747906918
    .word 27211987, 872274274
    .word 22224141, 712389965
    .word -281443, -9021594
    .word -15820222, -507113746
    .word -25765127, -825895494
    .word 4425948, 141872792
    .word -20937671, -671152451
    .word 26048407, 834975972
    .word -19026815, -609900381
    .word 13826272, 443198116
    .word 27221013, 872563601
    .word 31976905, 1025012675
    .word 11009728, 352914416
    .word -28832888, -924231900
    .word 22660619, 726381171
    .word 24723355, 792501721
    .word 33269916, 1066459859
    .word -31937879, -1023761706
    .word 25235565, 808920500
    .word 623678, 19991861
    .word 24172620, 774848032
    .word -15168078, -486209413
    .word -7901696, -253287132
    .word -2001209, -64148316
    .word 15686483, 502826772
    .word -15957623, -511518105
    .word 12739614, 408365532
    .word 8356026, 267850580
    .word -8600307, -275680954
    .word 32578057, 1044282471
    .word -9940016, -318625032
    .word -27467839, -880475554
    .word 17589476, 563826795
    .word 15236073, 488388978
    .word 29726835, 952887175
    .word 21305636, 682947488
    .word -22240880, -712926530
    .word -25212874, -808193145
    .word -7175601, -230012316
    .word 12102892, 387955548
    .word 15513930, 497295623
    .word -19428511, -622776658
    .word 2533790, 81220083
    .word 15956265, 511474574
    .word -29200116, -936003313
    .word 20287757, 650319600
    .word -25662975, -822621034
    .word 18475795, 592237556
    .word -3460578, -110928069
    .word -3044056, -97576547
    .word 8384360, 268758821
    .word -27165408, -870781194
    .word -27725604, -888738154
    .word 32044710, 1027186150
    .word 27374541, 877484907
    .word -31766004, -1018252290
    .word -28153988, -902469910
    .word -14928073, -478516105
    .word 27881763, 893743797
    .word -15945262, -511121876
    .word -33282932, -1066877084
    .word -25487554, -816997953
    .word 32438277, 1039801854
    .word 20843056, 668119588
    .word 26296260, 842920846
    .word 32851893, 1053060224
    .word -6109858, -195850158
    .word 25796515, 826901630
    .word -13500900, -432768388
    .word 23298875, 746840327
    .word -16627008, -532975094
    .word -4143182, -132808790
    .word 13426443, 430381685
    .word 473636, 15182298
    .word -8653178, -277375723
    .word -10165536, -325854027
    .word -27782293, -890555308
    .word 18502070, 593079795
    .word 18235093, 584521906
    .word 23939008, 767359650
    .word -23780750, -762286725
    .word -2757041, -88376344
    .word -18762310, -601421731
    .word -32595678, -1044847308
.Lwntt_f2_256:
    .word 1, 32
    .word -6582378, -210996683
    .word 20090258, 643988813
    .word 9543732, 305922236
    .word -11781796, -377662886
    .word -23521781, -753985530
    .word 16223173, 520030252
    .word -13761819, -441132089
    .word -11863198, -380272210
    .word -24215471, -776221611
    .word 23896204, 765987577
    .word -28157591, -902585403
    .word 28251039, 905580858
    .word 2222831, 71252360
    .word 14384682, 461097826
    .word 1799030, 57667512
    .word -4766820, -152799369
    .word 20323302, 651458988
    .word -8484131, -271956958
    .word 14243911, 456585443
    .word 13270381, 425379152
    .word 28706317, 920174694
    .word -26142689, -837998161
    .word 18874773, 605026708
    .word 11678837, 374362558
    .word 25483751, 816876048
    .word 23112457, 740864739
    .word 4252890, 136325456
    .word -9765377, -313027018
    .word 30761077, 986039576
    .word 20250030, 649110270
    .word 4436462, 142209816
    .word 23910956, 766460450
    .word 10158803, 325638202
    .word 17498007, 560894776
    .word -30402759, -974553771
    .word -7774772, -249218611
    .word -28671599, -919061817
    .word 16281032, 521884909
    .word -1674276, -53668550
    .word -25590703, -820304371
    .word 567483, 18190543
    .word 6712415, 215164990
    .word 11821285, 378928698
    .word 29403699, 942529121
    .word -17069045, -547144493
    .word -23045035, -738703542
    .word -31913958, -1022994923
    .word -20124510, -645086754
    .word 14661919, 469984597
    .word -22543253, -722619030
    .word -3797100, -121715208
    .word 27925348, 895140904
    .word 9832029, 315163533
    .word -14554360, -466536817
    .word 23010487, 737596113
    .word -5321813, -170589548
    .word 1564846, 50160795
    .word 13824139, 443129743
    .word 3412009, 109371200
    .word -5079922, -162835785
    .word -32821370, -1052081816
    .word -24183386, -775193133
    .word -6056022, -194124457
    .word 16793422, 538309458
    .word 8509192, 272760283
    .word 31438982, 1007769672
    .word 7445202, 238654317
    .word -22450555, -719647616
    .word 5891172, 188840226
    .word -16464991, -527781675
    .word -30400497, -974481263
    .word -24406514, -782345452
    .word -6560009, -210279650
    .word 32077822, 1028247548
    .word 11585618, 371374444
    .word 28511390, 913926352
    .word -15424187, -494418931
    .word 29770142, 954275371
    .word -25061791, -803350213
    .word -11749094, -376614631
    .word -28156436, -902548380
    .word -4053550, -129935656
    .word 26485579, 848989425
    .word -16644063, -533521788
    .word -6357419, -203785671
    .word 27211987, 872274274
    .word -281443, -9021594
    .word -25765127, -825895494
    .word -20937671, -671152451
    .word -19026815, -609900381
    .word 27221013, 872563601
    .word 11009728, 352914416
    .word 22660619, 726381171
    .word 33269916, 1066459859
    .word 25235565, 808920500
    .word 24172620, 774848032
    .word -7901696, -253287132
    .word 15686483, 502826772
    .word 12739614, 408365532
    .word -8600307, -275680954
    .word -9940016, -318625032
    .word 17589476, 563826795
    .word 29726835, 952887175
    .word -22240880, -712926530
    .word -7175601, -230012316
    .word 15513930, 497295623
    .word 2533790, 81220083
    .word -29200116, -936003313
    .word -25662975, -822621034
    .word -3460578, -110928069
    .word 8384360, 268758821
    .word -27725604, -888738154
    .word 27374541, 877484907
    .word -28153988, -902469910
    .word 27881763, 893743797
    .word -33282932, -1066877084
    .word 32438277, 1039801854
    .word 26296260, 842920846
    .word -6109858, -195850158
    .word -13500900, -432768388
    .word -16627008, -532975094
    .word 13426443, 430381685
    .word -8653178, -277375723
    .word -27782293, -890555308
    .word 18235093, 584521906
    .word -23780750, -762286725
    .word -18762310, -601421731
.Lwntt_f2_128:
    .word 1, 32
    .word 20090258, 643988813
    .word -11781796, -377662886
    .word 16223173, 520030252
    .word -11863198, -380272210
    .word 23896204, 765987577
    .word 28251039, 905580858
    .word 14384682, 461097826
    .word -4766820, -152799369
    .word -8484131, -271956958
    .word 13270381, 425379152
    .word -26142689, -837998161
    .word 11678837, 374362558
    .word 23112457, 740864739
    .word -9765377, -313027018
    .word 20250030, 649110270
    .word 23910956, 766460450
    .word 17498007, 560894776
    .word -7774772, -249218611
    .word 16281032, 521884909
    .word -25590703, -820304371
    .word 6712415, 215164990
    .word 29403699, 942529121
    .word -23045035, -738703542
    .word -20124510, -645086754
    .word -22543253, -722619030
    .word 27925348, 895140904
    .word -14554360, -466536817
    .word -5321813, -170589548
    .word 13824139, 443129743
    .word -5079922, -162835785
    .word -24183386, -775193133
    .word 16793422, 538309458
    .word 31438982, 1007769672
    .word -22450555, -719647616
    .word -16464991, -527781675
    .word -24406514, -782345452
    .word 32077822, 1028247548
    .word 28511390, 913926352
    .word 29770142, 954275371
    .word -11749094, -376614631
    .word -4053550, -129935656
    .word -16644063, -533521788
    .word 27211987, 872274274
    .word -25765127, -825895494
    .word -19026815, -609900381
    .word 11009728, 352914416
    .word 33269916, 1066459859
    .word 24172620, 774848032
    .word 15686483, 502826772
    .word -8600307, -275680954
    .word 17589476, 563826795
    .word -22240880, -712926530
    .word 15513930, 497295623
    .word -29200116, -936003313
    .word -3460578, -110928069
    .word -27725604, -888738154
    .word -28153988, -902469910
    .word -33282932, -1066877084
    .word 26296260, 842920846
    .word -13500900, -432768388
    .word 13426443, 430381685
    .word -27782293, -890555308
    .word -23780750, -762286725
.Lwntt_f2_64:
    .word 1, 32
    .word -11781796, -377662886
    .word -11863198, -380272210
    .word 28251039, 905580858
    .word -4766820, -152799369
    .word 13270381, 425379152
    .word 11678837, 374362558
    .word -9765377, -313027018
    .word 23910956, 766460450
    .word -7774772, -249218611
    .word -25590703, -820304371
    .word 29403699, 942529121
    .word -20124510, -645086754
    .word 27925348, 895140904
    .word -5321813, -170589548
    .word -5079922, -162835785
    .word 16793422, 538309458
    .word -22450555, -719647616
    .word -24406514, -782345452
    .word 28511390, 913926352
    .word -11749094, -376614631
    .word -16644063, -533521788
    .word -25765127, -825895494
    .word 11009728, 352914416
    .word 24172620, 774848032
    .word -8600307, -275680954
    .word -22240880, -712926530
    .word -29200116, -936003313
    .word -27725604, -888738154
    .word -33282932, -1066877084
    .word -13500900, -432768388
    .word -27782293, -890555308
.Lwntt_f2_32:
    .word 1, 32
    .word -11863198, -380272210
    .word -4766820, -152799369
    .word 11678837, 374362558
    .word 23910956, 766460450
    .word -25590703, -820304371
    .word -20124510, -645086754
    .word -5321813, -170589548
    .word 16793422, 538309458
    .word -24406514, -782345452
    .word -11749094, -376614631
    .word -25765127, -825895494
    .word 24172620, 774848032
    .word -22240880, -712926530
    .word -27725604, -888738154
    .word -13500900, -432768388
.Lwntt_f2_16:
    .word 1, 32
    .word -4766820, -152799369
    .word 23910956, 766460450
    .word -20124510, -645086754
    .word 16793422, 538309458
    .word -11749094, -376614631
    .word 24172620, 774848032
    .word -27725604, -888738154
.Lwntt_f2_pair4096:
    .word 1, -15745131, 11974095, -21351585
    .word 32, -504706720, 383826989, -684420374
    .word 16793422, -1719372, -6600375, -10128647
    .word 538309458, -55114092, -211573573, -324671558
    .word 1, 11974095, 23278935, 33073031
    .word 32, 383826989, 746201155, 1060148754
    .word 23278935, 17838082, 33073031, -33270407
    .word 746201155, 571795806, 1060148754, -1066475598
    .word -17719486, -13933586, -29523019, 14963599
    .word -567994237, -446638043, -946353898, 479654884
    .word 18363987, 18499276, -4356306, -16779861
    .word 588653575, 592990234, -139640433, -537874764
    .word 18363987, 3237499, 18499276, 7061532
    .word 588653575, 103777320, 592990234, 226355859
    .word 22297768, 31546467, 14042125, 23210503
    .word 714750062, 1011215080, 450117237, 744007582
    .word -6582378, 26794997, 6881395, -5625970
    .word -210996683, 858907751, 220581607, -180339234
    .word -4356306, 27402353, -16779861, -7560020
    .word -139640433, 878376414, -537874764, -242334783
    .word 21293983, 27582878, 22388120, -18175227
    .word 682573954, 884163104, 717646276, -582602915
    .word 28441023, -8295535, 5136128, 31100691
    .word 911670753, -265911555, 164637456, 996925828
    .word -6582378, 10117456, 26794997, 190441
    .word -210996683, 324312833, 858907751, 6104544
    .word 8509192, 29123475, -29551989, -11942524
    .word 272760283, 933546603, -947282525, -382814987
    .word 20090258, -32905090, 25907576, 23924724
    .word 643988813, -1054765442, 830461666, 766901780
    .word 6881395, 10829169, -5625970, -9008463
    .word 220581607, 347126637, -180339234, -288764305
    .word 28614124, 29727676, -13319143, -19937836
    .word 917219468, 952914133, -426942207, -639102959
    .word -30971239, 6182433, 5528896, 14226074
    .word -992776272, 198176534, 177227548, 456013681
    .word 28441023, 3546016, -8295535, 26020513
    .word 911670753, 113666765, -265911555, 834081836
    .word -20688810, 26049169, 18444287, -16673457
    .word -663175266, 835000398, 591227574, -534464007
    .word 9543732, 25396949, 18275241, 27099980
    .word 305922236, 814093629, 585808841, 868683914
    .word 5136128, -2165183, 31100691, -30377155
    .word 164637456, -69404466, 996925828, -973733040
    .word -29094705, -10236184, 22597540, 22888516
    .word -932624387, -328118633, 724359188, 733686360
    .word -17285667, 32893737, 30371199, -17645514
    .word -554088264, 1054401524, 973542122, -565623081
    .word 20090258, -18259978, -32905090, -26602851
    .word 643988813, -585319589, -1054765442, -852748553
    .word 31438982, -27451714, 12743775, -23113781
    .word 1007769672, -879958671, 408498912, -740907180
    .word -11781796, -6648020, -1064429, 1213318
    .word -377662886, -213100823, -34120038, 38892642
    .word 25907576, -13444236, 23924724, 26648898
    .word 830461666, -430952036, 766901780, 854224580
    .word -10223001, 2495913, -27892288, -3968496
    .word -327696055, 80005944, -894081173, -127209269
    .word 27772990, 5833130, -1318425, 30627144
    .word 890257102, 186979703, -42261824, 981746383
    .word -30971239, 22519991, 6182433, -8360953
    .word -992776272, 721873372, 198176534, -268008514
    .word 25417731, 22617511, -19450024, -3121663
    .word 814759792, 724999354, -623466253, -100064223
    .word -23521781, -11894716, 22018971, -7881680
    .word -753985530, -381282512, 705813285, -252645523
    .word 5528896, -20293098, 14226074, 14368248
    .word 177227548, -650490805, 456013681, 460571038
    .word -22019144, -23233720, 13182732, -4311943
    .word -705818831, -744751798, 422569583, -138218387
    .word -15050337, -29872546, 13020247, -25486616
    .word -482435251, -957557909, 417361161, -816967885
    .word 9543732, 25494515, 25396949, -28624692
    .word 305922236, 817221086, 814093629, -917558223
    .word 7445202, -6832809, 2743228, 1572572
    .word 238654317, -219024194, 87933572, 50408451
    .word 16223173, 25202341, 22054072, -26639583
    .word 520030252, 807855512, 706938440, -853925989
    .word 18275241, 23083536, 27099980, 11521674
    .word 585808841, 739937683, 868683914, 369324733
    .word 25730498, 6198773, -26161813, -27749821
    .word 824785469, 198700309, -838611177, -889514425
    .word -29129771, -8510471, -10643160, 10036776
    .word -933748420, -272801281, -341164159, 321726653
    .word -17285667, -25614486, 32893737, -26383319
    .word -554088264, -821066730, 1054401524, -845711503
    .word 481818, -913032, -3035999, -19155587
    .word 15444570, -29267040, -97318282, -614028139
    .word -13761819, -18888613, -30073810, -26700789
    .word -441132089, -605470346, -964009383, -855887934
    .word 30371199, 33056355, -17645514, -18996773
    .word 973542122, 1059614208, -565623081, -608937391
    .word -22203687, 26025746, 13703315, 18718457
    .word -711734316, 834249579, 439256756, 600016033
    .word 708039, 13150355, 17473686, -14844017
    .word 22696035, 421531745, 560115172, -475821709
    .word -11781796, -16759246, -6648020, 32837979
    .word -377662886, -537213954, -213100823, 1052614214
    .word -22450555, -7124086, -23109374, 6952054
    .word -719647616, -228361014, -740765914, 222846566
    .word -11863198, -23648037, -22634854, 18340778
    .word -380272210, -758032639, -725555280, 587909616
    .word -1064429, -24244006, 1213318, 7676131
    .word -34120038, -777136294, 38892642, 246056695
    .word -19078898, 2491302, 18213062, -13318693
    .word -611569890, 79858139, 583815707, -426927783
    .word 3574617, 22878784, 10523726, 597413
    .word 114583564, 733374402, 337335728, 19149943
    .word 27772990, -16128192, 5833130, -6833898
    .word 890257102, -516985657, 186979703, -219059101
    .word -3864024, 8119780, -1996770, -24120752
    .word -123860442, 260277767, -64006024, -773185414
    .word -24215471, 18174256, 1017078, -14865712
    .word -776221611, 582571789, 32602212, -476517137
    .word -1318425, 25647632, 30627144, -20762536
    .word -42261824, 822129218, 981746383, -665538537
    .word -28837797, -18938049, 24776314, -20886258
    .word -924389257, -607055006, 794199310, -669504419
    .word 13564183, 8957541, 32587448, 26013432
    .word 434796911, 287132012, 1044583497, 833854856
    .word -23521781, -1413354, -11894716, 31964048
    .word -753985530, -45304752, -381282512, 1024600547
    .word 5891172, -18158943, 1511367, -4762792
    .word 188840226, -582080935, 48446538, -152670253
    .word 23896204, 4153707, 3250303, -26297241
    .word 765987577, 133146167, 104187750, -842952292
    .word 22018971, 380126, -7881680, 13456413
    .word 705813285, 12184856, -252645523, 431342367
    .word -18983499, 9181550, 17189940, 24775577
    .word -608511896, 294312571, 551019756, 794175686
    .word -33201557, -10663913, -6954266, -26489527
    .word -1064268627, -341829392, -222917471, -849115977
    .word -15050337, 2576765, -29872546, -7291383
    .word -482435251, 82597637, -957557909, -233723683
    .word -6717332, 24214521, -25672393, -4554416
    .word -215322604, 776191159, -822922926, -145990806
    .word -28157591, -8023068, 1452770, 31981684
    .word -902585403, -257177685, 46568224, 1025165865
    .word 13020247, -30332684, -25486616, 11999971
    .word 417361161, -972307532, -816967885, 384656438
    .word -20570534, -7926918, 9602727, 15755275
    .word -659383955, -254095618, 307813308, 505031884
    .word 9873642, 20437417, 27246519, 10131731
    .word 316497428, 655116919, 873381190, 324770415
    .word 16223173, 16892530, 25202341, -12844493
    .word 520030252, 541486344, 807855512, -411727406
    .word -16464991, 26128364, -21582934, -30795367
    .word -527781675, 837538977, -691836215, -987138734
    .word 28251039, 26508374, 543743, 1245840
    .word 905580858, 849720114, 17429563, 39935128
    .word 22054072, 32497145, -26639583, 15329427
    .word 706938440, 1041688854, -853925989, 491381420
    .word 32152877, 19258455, 3291131, -29759608
    .word 1030653419, 617325551, 105496482, -953937706
    .word 12139679, -17837077, 8284022, 11124403
    .word 389134747, -571763591, 265542508, 356590298
    .word -29129771, 9514805, -8510471, 10645974
    .word -933748420, 304994987, -272801281, 341254361
    .word -4456150, -1095565, 19761701, -1613597
    .word -142840911, -35118096, 633456991, -51723498
    .word 2222831, 5005907, -25048806, 33410696
    .word 71252360, 160463251, -802933982, 1070972531
    .word -10643160, -13004477, 10036776, 379803
    .word -341164159, -416855658, 321726653, 12174502
    .word 27408320, 24853793, 26072163, 11434581
    .word 878567685, 796682883, 835737466, 366532986
    .word 18581858, 6304464, 6321294, 11855728
    .word 595637382, 202088211, 202627693, 380032760
    .word -13761819, 31485994, -18888613, -13171416
    .word -441132089, 1009276631, -605470346, -422206851
    .word -30400497, 12883038, -17879024, -13890723
    .word -974481263, 412962957, -573108192, -445264079
    .word 14384682, -21120281, 642428, 21516989
    .word 461097826, -677005975, 20592889, 689722362
    .word -30073810, 29187924, -26700789, 581268
    .word -964009383, 935612501, -855887934, 18632418
    .word -13733974, 18207587, -30232267, 25265134
    .word -440239524, 583640207, -969088687, 809868328
    .word -3483353, -28087928, -1140910, 20853213
    .word -111658116, -900352371, -36571620, 668445168
    .word 708039, -784424, 13150355, 17101651
    .word 22696035, -25144539, 421531745, 548189671
    .word 3208790, -31241241, -10109636, -18422091
    .word 102857060, -1001431127, -324062164, -590516086
    .word 1799030, -20503969, -31481544, -29470726
    .word 57667512, -657250229, -1009133987, -944677657
    .word 17473686, -19477727, -14844017, 14791575
    .word 560115172, -624354266, -475821709, 474140692
    .word -20626987, -26787011, 7263622, 17550696
    .word -661193544, -858651762, 232833810, 562583710
    .word -10924816, -11800187, -12369366, -31166984
    .word -350192580, -378252406, -396497314, -999050835
    .word -11863198, 2794229, -23648037, -2367939
    .word -380272210, 89568398, -758032639, -75903765
    .word -24406514, 2359705, -32683164, 1738809
    .word -782345452, 75639826, -1047651653, 55737141
    .word -4766820, 13334330, -17920980, -9530471
    .word -152799369, 427429023, -574453083, -305497157
    .word -22634854, 18991505, 18340778, -21252657
    .word -725555280, 608768527, 587909616, -681249258
    .word -2110336, 12842264, -31105821, 7921723
    .word -67646358, 411655955, -997090269, 253929093
    .word -13122644, -25485822, 10481469, 18283879
    .word -420643475, -816942434, 335981190, 586085731
    .word 3574617, 70528, 22878784, -19623102
    .word 114583564, 2260760, 733374402, -629014230
    .word -13537299, 16411633, -4408046, 31287973
    .word -433935150, 526071296, -141298948, 1002929111
    .word 20323302, 16629686, -12429390, 16279769
    .word 651458988, 533060937, -398421370, 521844424
    .word 10523726, -9568059, 597413, -28524418
    .word 337335728, -306702032, 19149943, -914343962
    .word 5693735, -10530850, 29629005, -20462872
    .word 182511426, -337564087, 949751256, -655932873
    .word -2011571, 9174450, 24311690, 18410680
    .word -64480467, 294084982, 779305890, 590150309
    .word -24215471, -23148805, 18174256, 5340653
    .word -776221611, -742029866, 582571789, 171193460
    .word -6560009, -4329394, 32606406, -11926591
    .word -210279650, -138777775, 1045191192, -382304258
    .word -8484131, -21566176, -20517405, 4591190
    .word -271956958, -691299041, -657680917, 147169588
    .word 1017078, -6253846, -14865712, 2100097
    .word 32602212, -200465662, -476517137, 67318149
    .word -12359411, 13567215, -11692142, 3569647
    .word -396178208, 434894101, -374789047, 114424252
    .word -9428973, -7793291, -10775628, -20245032
    .word -302243661, -249812233, -345410392, -648950060
    .word 13564183, 27691026, 8957541, 25803600
    .word 434796911, 887629764, 287132012, 827128738
    .word 4172862, 2455810, -21022020, 13160455
    .word 133760176, 78720451, -673856240, 421855498
    .word 14243911, 14039971, 21851498, -8793474
    .word 456585443, 450048191, 700444975, -281872880
    .word 32587448, 25208372, 26013432, 18098211
    .word 1044583497, 808048835, 833854856, 580134184
    .word -31539428, 31343701, -16230464, 19832390
    .word -1010989446, 1004715460, -520263963, 635722911
    .word -15989431, 7978620, -24285242, -9020799
    .word -512537703, 255752914, -778458105, -289159733
    .word 23896204, 15816587, 4153707, -7344739
    .word 765987577, 506997227, 133146167, -235433998
    .word 32077822, -7216620, 14475361, 12738727
    .word 1028247548, -231327171, 464004522, 408337100
    .word 13270381, -5879025, 3462331, 5785827
    .word 425379152, -188450857, 110984261, 185463415
    .word 3250303, 3320545, -26297241, 13185691
    .word 104187750, 106439342, -842952292, 422664433
    .word 3213585, -26706907, -8333800, -32169710
    .word 103010762, -856084046, -267138131, -1031192997
    .word 23832325, -16541989, -29085870, 29921382
    .word 763939950, -530249829, -932341183, 959123337
    .word -33201557, -1127326, -10663913, 15097937
    .word -1064268627, -36136188, -341829392, 483961059
    .word -10432544, 22246327, 17230308, -915432
    .word -334412909, 713101132, 552313743, -29343972
    .word 28706317, -15627414, -24294550, 14413469
    .word 920174694, -500933328, -778756471, 462020587
    .word -6954266, 10336630, -26489527, -19401827
    .word -222917471, 331338407, -849115977, -621921309
    .word 562573, -16481654, -28945092, 29725364
    .word 18033154, -528315804, -927828575, 952840023
    .word -7888181, -11408258, -26383138, -10440291
    .word -252853912, -365689208, -845705701, -334661238
    .word -28157591, 5596893, -8023068, -30463469
    .word -902585403, 179407177, -257177685, -976499816
    .word 11585618, 31543802, -30532739, 1475580
    .word 371374444, 1011129654, -978720251, 47299393
    .word -26142689, 6977612, 7010776, -25583900
    .word -837998161, 223665822, 224728887, -820086302
    .word 1452770, -31127229, 31981684, 31752320
    .word 46568224, -997776498, 1025165865, 1017813652
    .word -21782442, 25829005, -17228917, 6534090
    .word -698231400, 827943089, -552269155, 209448822
    .word 23114869, 28449109, 7650870, -15032832
    .word 740942055, 911929948, 245246960, -481874132
    .word 9873642, 9834177, 20437417, -27291377
    .word 316497428, 315232387, 655116919, -874819103
    .word -26146501, -5152670, -15237991, -4798792
    .word -838120354, -165167707, -488450459, -153824225
    .word 18874773, -14801269, 21237582, -27239815
    .word 605026708, -474451431, 680766032, -873166295
    .word 27246519, 15225945, 10131731, 30513807
    .word 873381190, 488064327, 324770415, 978113390
    .word -31999096, -17703632, -16936958, 13275670
    .word -1025724003, -567486040, -542910473, 425548690
    .word 5177103, 4290968, 11359757, -23672221
    .word 165950901, 137546038, 364134519, -758807851
    .word 28251039, -30483307, 26508374, -11872197
    .word 905580858, -977135719, 849720114, -380560671
    .word 28511390, 15612165, -12916799, -9547780
    .word 913926352, 500444524, -414045159, -306051994
    .word 11678837, -7353931, 8872116, 12616509
    .word 374362558, -235728645, 284393732, 404419428
    .word 543743, 15101851, 1245840, -18979440
    .word 17429563, 484086521, 39935128, -608381786
    .word -666554, 7250639, -29641735, 9402918
    .word -21366242, 232417643, -950159313, 301408474
    .word 11146948, -28338704, -3787136, 28239256
    .word 357312973, -908390940, -121395814, 905203157
    .word 12139679, -17730957, -17837077, 20690263
    .word 389134747, -568361937, -571763591, 663221842
    .word -11916666, 14630355, 8790092, -23591416
    .word -381986115, 468972820, 281764471, -756217665
    .word 25483751, -20986724, 6849176, 20472568
    .word 816876048, -672724834, 219548834, 656243676
    .word 8284022, 28423905, 11124403, 21327875
    .word 265542508, 911122040, 356590298, 683660355
    .word -15916951, -18473099, -19178815, -15513062
    .word -510214373, -592151136, -614772708, -497267799
    .word 4245773, 21098038, 28410239, -16874161
    .word 136097322, 676292980, 910683979, -540897529
    .word 2222831, -2308406, 5005907, -12248317
    .word 71252360, -73995448, 160463251, -392617115
    .word -15424187, 10427364, 5618844, -6434506
    .word -494418931, 334246866, 180110812, -206256678
    .word 23112457, 21422256, -20024, 2881203
    .word 740864739, 686685717, -641865, 92356330
    .word -25048806, 2039276, 33410696, -22036979
    .word -802933982, 65368545, 1070972531, -706390528
    .word -5260495, 4072727, 186977, 14755101
    .word -168624013, 130550371, 5993507, 472971526
    .word 8089126, -16933099, 10561865, -18697991
    .word 259295160, -542786774, 338558266, -599360000
    .word 18581858, 32634683, 6304464, -9445654
    .word 595637382, 1046097605, 202088211, -302778367
    .word 1959652, -5306938, 13749805, 5956169
    .word 62816215, -170112733, 440746983, 190923691
    .word 4252890, 24139009, 27990913, 13343665
    .word 136325456, 773770638, 897242576, 427728255
    .word 6321294, 28963828, 11855728, -28440471
    .word 202627693, 928429153, 380032760, -911653059
    .word -1390698, 10409873, -9356482, -21532849
    .word -44578519, 333686196, -299919978, -690230751
    .word 13968609, -29782434, 14454125, 31228057
    .word 447760697, -954669389, 463323806, 1001008517
    .word 14384682, -14427548, -21120281, -18045992
    .word 461097826, -462471886, -677005975, -578460315
    .word 29770142, 22828448, -13822996, 29088275
    .word 954275371, 731760893, -443093105, 932418274
    .word -9765377, 17632808, 12706693, 3791365
    .word -313027018, 565215793, 407310257, 121531373
    .word 642428, 2796277, 21516989, 709839
    .word 20592889, 89634046, 689722362, 22753733
    .word 23227067, 27275160, -3265639, 16994563
    .word 744538538, 874299271, -104679342, 544756989
    .word 29604864, 6686351, 2993247, 8200704
    .word 948977421, 214329515, 95947876, 262871768
    .word -3483353, -5603639, -28087928, -18798116
    .word -111658116, -179623419, -900352371, -602569485
    .word 22615478, -32815307, -27570547, -26473535
    .word 724934186, -1051887468, -883767836, -848603357
    .word 30761077, -3665172, 30697413, 4290831
    .word 986039576, -117486284, 983998840, 137541646
    .word -1140910, 25782607, 20853213, 15184141
    .word -36571620, 826455812, 668445168, 486724309
    .word 15574564, -7788217, 20369742, -17936137
    .word 499239233, -249649588, 652947612, -574938937
    .word -21231010, 2834180, -30716551, 22558576
    .word -680555368, 90849018, -984612304, 723110205
    .word 1799030, -21057206, -20503969, -25666945
    .word 57667512, -674984119, -657250229, -822748292
    .word -25061791, -13662893, -23722239, 6389820
    .word -803350213, -437961038, -760411167, 204824278
    .word 20250030, 6482838, 32185887, 2522781
    .word 649110270, 207805950, 1031711548, 80867192
    .word -31481544, 28964805, -29470726, 13263546
    .word -1009133987, 928460471, -944677657, 425160058
    .word 19337507, 4009802, -14328501, 28335945
    .word 619859545, 128533324, -459296956, 908302501
    .word 9978010, 23406619, -7688483, -31744609
    .word 319842922, 750294038, -246452636, -1017566478
    .word -10924816, 18065944, -11800187, 3111981
    .word -350192580, 579099872, -378252406, 99753868
    .word -17773958, -4611708, -27118587, -7405178
    .word -569740325, -147827288, -869280358, -237371356
    .word 4436462, -13235198, 31078434, 15493949
    .word 142209816, -424251369, 996212385, 496655136
    .word -12369366, -10027860, -31166984, -13925299
    .word -396497314, -321440853, -999050835, -446372405
    .word -29061473, -27907206, 311200, 2344403
    .word -931559142, -894559367, 9975448, 75149324
    .word -19196467, -15520692, 28139942, -23145329
    .word -615338539, -497512377, 902019668, -741918444
    .word -4766820, 25912727, 13334330, 851052
    .word -152799369, 830626780, 427429023, 27280285
    .word -11749094, 3211214, -10757895, 6618003
    .word -376614631, 102934760, -344841964, 212138634
    .word 23910956, -17641602, 1948121, 15459157
    .word 766460450, -565497682, 62446591, 495539887
    .word -17920980, 26240293, -9530471, -826997
    .word -574453083, 841126836, -305497157, -26509207
    .word 11834690, -1585581, 1479592, -15739103
    .word 379358392, -50825451, 47427997, -504513494
    .word 14877056, 23372718, -23764635, -19514984
    .word 476880767, 749207348, -761770162, -625548531
    .word -13122644, 2648009, -25485822, -28717121
    .word -420643475, 84881348, -816942434, -920521014
    .word 31073236, 5764446, 11738572, -9542553
    .word 996045764, 184778052, 376277351, -305884443
    .word 10158803, 6128376, 19613655, -23536630
    .word 325638202, 196443748, 628711409, -754461512
    .word 10481469, 13260821, 18283879, 14821268
    .word 335981190, 425072708, 586085731, 475092495
    .word -31616935, 23283886, -22077648, 26970731
    .word -1013473916, 746359858, -707694164, 864540866
    .word -12685613, -23927701, 24992588, 31401267
    .word -406634542, -766997207, 801131926, 1006560726
    .word 20323302, 11499725, 16629686, -26869270
    .word 651458988, 368621162, 533060937, -861288556
    .word -28156436, -24607445, 21256195, 29307169
    .word -902548380, -788786252, 681362668, 939434874
    .word 17498007, -16566941, -12674890, 13449852
    .word 560894776, -531049660, -406290819, 431132056
    .word -12429390, -11139655, 16279769, -4993269
    .word -398421370, -357079197, 521844424, -160058142
    .word 23957718, 4645142, -22342578, -7904344
    .word 767959395, 148899008, -716186437, -253372013
    .word 24709091, 6339642, -28349772, -18588490
    .word 792044492, 203215834, -908745723, -595849969
    .word -2011571, 13815573, 9174450, -5661373
    .word -64480467, 442855162, 294084982, -181474070
    .word -16875482, -2528390, 15958734, 22482666
    .word -540939874, -81046987, 511553718, 720676927
    .word -30402759, 29359771, -13261822, -8932680
    .word -974553771, 941121019, -425104795, -286335098
    .word 24311690, -18286383, 18410680, 9934114
    .word 779305890, -586165996, 590150309, 318435845
    .word 20276364, -23302061, -9290571, 7933717
    .word 649954400, -746942454, -297807215, 254313558
    .word 259936, 15888677, -14806834, -22389155
    .word 8332191, 509308056, -474629816, -717679452
    .word -8484131, -22148936, -21566176, 2362538
    .word -271956958, -709979285, -691299041, 75730637
    .word -4053550, -1808425, 23420135, 7104627
    .word -129935656, -57968667, 750727290, 227737260
    .word -7774772, -13236193, -25176762, 32938866
    .word -249218611, -424283263, -807035583, 1055848124
    .word -20517405, 25296382, 4591190, -27199226
    .word -657680917, 810869976, 147169588, -871865223
    .word -23752095, -5119053, 1685659, 27337407
    .word -761368195, -164090121, 54033429, 876294585
    .word -32721405, 1722564, -22235180, 23751813
    .word -1048877460, 55216411, -712743817, 761359156
    .word -9428973, -21035077, -7793291, -12888725
    .word -302243661, -674274779, -249812233, -413145253
    .word -32619663, -8727274, -19012691, -6002695
    .word -1045616142, -279750854, -609447639, -192415071
    .word -28671599, 33389339, 4608552, 1877186
    .word -919061817, 1070287937, 147726123, 60172785
    .word -10775628, -16703710, -20245032, -25017180
    .word -345410392, -535433760, -648950060, -801920217
    .word -21969891, 6422089, 23543636, -26331579
    .word -704240037, 205858654, 754686087, -844052989
    .word -14793662, -3902473, -9991081, 28589285
    .word -474207590, -125092916, -320261910, 916423259
    .word 14243911, 8056585, 14039971, -27825062
    .word 456585443, 258252065, 450048191, -891926259
    .word 26485579, 10582759, -14674684, 11786021
    .word 848989425, 339228018, -470393777, 377798318
    .word 16281032, -19413588, 25652, -8816605
    .word 521884909, -622298305, 822269, -282614339
    .word 21851498, -6102631, -8793474, 13253743
    .word 700444975, -195618498, -281872880, 424845825
    .word 18798532, 16595760, -2128185, 7112968
    .word 602582820, 531973446, -68218503, 228004629
    .word 32141019, -24866316, -30058140, 23672261
    .word 1030273314, -797084305, -963507084, 758809134
    .word -15989431, 9810763, 7978620, -18120962
    .word -512537703, 314481856, 255752914, -580863462
    .word 21691331, -17510565, -21362360, -19184881
    .word 695310857, -561297320, -684765764, -614967152
    .word -1674276, 592853, -25834416, -14992976
    .word -53668550, 19003773, -828116538, -480596557
    .word -24285242, 26865927, -9020799, -22736261
    .word -778458105, 861181397, -289159733, -728805859
    .word 27749359, -28596589, 29397833, 19324250
    .word 889499616, -916657387, 942341088, 619434595
    .word -8111855, -11925182, 2534466, -23557668
    .word -260023733, -382259093, 81241752, -755135880
    .word 13270381, 30747238, -5879025, 30428021
    .word 425379152, 985595969, -188450857, 975363539
    .word -16644063, 21293574, -31093712, 15558186
    .word -533521788, 682560844, -996702117, 498714239
    .word -25590703, 28265816, -30905445, -21732657
    .word -820304371, 906054532, -990667260, -696635553
    .word 3462331, -18481036, 5785827, 10832086
    .word 110984261, -592405555, 185463415, 347220141
    .word 5380028, 597911, -31280947, -23597914
    .word 172455617, 19165906, -1002703894, -756425957
    .word -1096288, -16635449, 9722215, 16554357
    .word -35141271, -533245669, 311643469, 530646282
    .word 23832325, 15460435, -16541989, -23896067
    .word 763939950, 495580853, -530249829, -765983186
    .word -4163992, 21091265, -21520052, -9181026
    .word -133475850, 676075873, -689820546, -294295774
    .word 567483, 9968129, 19090506, 31158600
    .word 18190543, 319526189, 611941982, 998782088
    .word -29085870, 28437060, 29921382, -29756704
    .word -932341183, 911543720, 959123337, -953844619
    .word -27354813, 19191742, 6514351, -18992795
    .word -876852530, 615187080, 208816092, -608809877
    .word -28768514, -29887769, 22527679, -1517791
    .word -922168406, -958045879, 722119809, -48652458
    .word 28706317, 1698452, -15627414, 3289050
    .word 920174694, 54443506, -500933328, 105429776
    .word -6357419, -16669183, 5363286, -16505382
    .word -203785671, -534327005, 171918956, -529076399
    .word 6712415, -30065316, -15898545, 32165602
    .word 215164990, -963737109, -509624372, 1031061316
    .word -24294550, -714001, 14413469, 13087937
    .word -778756471, -22887145, 462020587, 419530950
    .word 11992324, 30703861, 32028024, -31030690
    .word 384411315, 984205529, 1026651284, -994681961
    .word 28891508, -28258969, 16661262, 33453519
    .word 926110951, -905835052, 534073099, 1072345213
    .word -7888181, 5450588, -11408258, -2703894
    .word -252853912, 174717403, -365689208, -86672729
    .word -23332149, 14385390, 26047263, 15272677
    .word -747906918, 461120521, 834939302, 489562311
    .word 11821285, 6784209, -31168150, -31772774
    .word 378928698, 217466331, -999088211, -1018469301
    .word -26383138, -5742078, -10440291, 3379867
    .word -845705701, -184061051, -334661238, 108340895
    .word 5715830, 1560866, -29741120, -10739013
    .word 183219677, 50033217, -953345078, -344236706
    .word 2737805, 7570826, 16197327, -11153466
    .word 87759739, 242681167, 519201764, -357521906
    .word -26142689, 1190550, 6977612, 884243
    .word -837998161, 38162819, 223665822, 28344215
    .word 27211987, 1349105, 8743635, 5534965
    .word 872274274, 43245265, 280275302, 177422089
    .word 29403699, 13499711, -10993728, -3356718
    .word 942529121, 432730275, -352401539, -107598859
    .word 7010776, -18024703, -25583900, 6461247
    .word 224728887, -577777901, -820086302, 207113855
    .word 23197442, -3673416, -1662799, -1319046
    .word 743588915, -117750544, -53300657, -42281730
    .word 32224356, -17977716, 16164566, 23420751
    .word 1032944663, -576271743, 518151617, 750747036
    .word 23114869, 30029785, 28449109, -22646950
    .word 740942055, 962598171, 911929948, -725943014
    .word 22224141, 31067796, -26275297, -8998184
    .word 712389965, 995871386, -842248882, -288434814
    .word -17069045, 4755741, -25862375, -28812612
    .word -547144493, 152444235, -829012757, -923581957
    .word 7650870, 21098332, -15032832, -1897212
    .word 245246960, 676302404, -481874132, -60814714
    .word -24823071, 16965372, -8313898, 6993134
    .word -795698096, 543821278, -266500177, 224163376
    .word -15425965, 19826220, 7194461, 17225265
    .word -494475924, 635525133, 230616869, 552152091
    .word 18874773, -6273325, -14801269, 32427906
    .word 605026708, -201090057, -474451431, 1039469413
    .word -281443, 27066368, -17133454, 10448609
    .word -9021594, 867606489, -549209110, 334927870
    .word -23045035, 16177984, -27203162, 12827611
    .word -738703542, 518581728, -871991391, 411186257
    .word 21237582, -6093903, -27239815, 12238783
    .word 680766032, -195338724, -873166295, 392311504
    .word 2236510, 6323700, -2111353, 14032188
    .word 71690837, 202704816, -67678957, 449798708
    .word 9257251, -22467815, -18953029, 17576648
    .word 296739150, -720200881, -607535187, 563415596
    .word 5177103, -4983398, 4290968, 32379090
    .word 165950901, -159741730, 137546038, 1037904627
    .word -15820222, 16370320, 27724464, 30504206
    .word -507113746, 524747017, 888701612, 977805632
    .word -31913958, -16828257, -5252948, -6462831
    .word -1022994923, -539426087, -168382096, -207164630
    .word 11359757, -9321098, -23672221, -17021903
    .word 364134519, -298785752, -758807851, -545633367
    .word -8603719, -31761670, 20894339, -20352660
    .word -275790325, -1018113365, 669763453, -652400052
    .word 29350003, -4388740, -19333022, -11185378
    .word 940807908, -140680098, -619715779, -358544838
    .word 11678837, -5393171, -7353931, 25072135
    .word 374362558, -172876913, -235728645, 803681788
    .word -25765127, 33330200, 2187511, -2944763
    .word -825895494, 1068392250, 70120185, -94393732
    .word -20124510, -32439433, -11294542, 30150534
    .word -645086754, -1039838909, -362044066, 966468754
    .word 8872116, 11527646, 12616509, 893995
    .word 284393732, 369516164, 404419428, 28656814
    .word 14209908, -27716606, -17498685, -25776456
    .word 455495484, -888449725, -560916509, -826258643
    .word -30977809, -12457919, 10632037, -13471585
    .word -992986872, -399335861, 340807614, -431828702
    .word 11146948, -17500774, -28338704, -20630486
    .word 357312973, -560983472, -908390940, -661305703
    .word 4425948, 10873681, -26811445, -23764035
    .word 141872792, 348553459, -859434988, -761750929
    .word 14661919, 12590707, 32692082, -1628592
    .word 469984597, 403592351, 1047937517, -52204159
    .word -3787136, -18734158, 28239256, -12480847
    .word -121395814, -600519325, 905203157, -400070813
    .word 6084425, -3434923, -14575355, -24263190
    .word 195034909, -110105703, -467209807, -777751233
    .word 17693628, -16533574, -26318653, 31185859
    .word 567165364, -529980088, -843638649, 999655869
    .word 25483751, 10719223, -20986724, -10285106
    .word 816876048, 343602342, -672724834, -329686817
    .word -20937671, 19670584, -32812725, -16033350
    .word -671152451, 630536255, -1051804702, -513945517
    .word -22543253, 28751029, 19639819, 1913298
    .word -722619030, 921607928, 629550090, 61330348
    .word 6849176, 23296614, 20472568, 21499216
    .word 219548834, 746767851, 656243676, 689152653
    .word 6324158, 21989765, 4645184, -13696310
    .word 202719497, 704877093, 148900354, -439032213
    .word 13306620, 2065251, 18111012, 13529706
    .word 426540785, 66201168, 580544517, 433691758
    .word 4245773, 21426541, 21098038, -8562531
    .word 136097322, 686823072, 676292980, -274470053
    .word 26048407, 24276426, -29725775, 28222231
    .word 834975972, 778175510, -952853197, 904657424
    .word -3797100, -32008264, 8016185, -16310945
    .word -121715208, -1026017881, 256957052, -522843764
    .word 28410239, -1211875, -16874161, 33342606
    .word 910683979, -38846387, -540897529, 1068789921
    .word 4672251, 29796987, 11049446, -7303967
    .word 149767981, 955135882, 354187568, -234127060
    .word -10819905, -5332569, -1747939, -1832750
    .word -346829681, -170934330, -56029801, -58748399
    .word 23112457, 21587398, 21422256, 25848134
    .word 740864739, 691979308, 686685717, 828556265
    .word -19026815, 24554086, 16209254, -31576225
    .word -609900381, 787075841, 519584081, -1012168966
    .word 27925348, -30428924, -8064252, 4461187
    .word 895140904, -975392484, -258497829, 143002371
    .word -20024, 5906182, 2881203, -12699574
    .word -641865, 189321368, 92356330, -407082059
    .word -27707765, -6302050, -13602221, 24653749
    .word -888166329, -202010830, -436016210, 790270516
    .word -1004486, -11222475, 15260962, 10844579
    .word -32198578, -359733974, 489186789, 347620601
    .word 8089126, 23197796, -16933099, 16533680
    .word 259295160, 743600262, -542786774, 529983486
    .word 13826272, -24621141, 12314608, -33146832
    .word 443198116, -789225274, 394742058, -1062514429
    .word 9832029, -21883469, -10270393, 3470839
    .word 315163533, -701469798, -329215195, 111256983
    .word 10561865, 22683360, -18697991, 24590879
    .word 338558266, 727110129, -599360000, 788255232
    .word 25683273, 1639725, -4950131, -28506223
    .word 823271682, 52561025, -158675363, -913760725
    .word -16757130, -20770084, -6737641, -18705238
    .word -537146126, -665780487, -215973604, -599592301
    .word 4252890, -22406842, 24139009, -24999540
    .word 136325456, -718246405, 773770638, -801354771
    .word 27221013, -19553884, 25317604, 28375984
    .word 872563601, -626795462, 811550243, 909585943
    .word -14554360, 13034750, -14093615, -20034602
    .word -466536817, 417826052, -451767737, -642204772
    .word 27990913, -1547696, 13343665, 5277505
    .word 897242576, -49611056, 427728255, 169169265
    .word -21868497, 15847385, -10537705, -32111314
    .word -700989874, 507984450, -337783822, -1029321126
    .word 5063614, -13890219, 23675537, -33126778
    .word 162313036, -445247923, 758914145, -1061871602
    .word 13968609, 16870893, -29782434, -29855549
    .word 447760697, 540792774, -954669389, -957013074
    .word 31976905, -23721579, -1299205, 16927321
    .word 1025012675, -760390011, -41645731, 542601562
    .word 23010487, -8169069, -15342510, 32780313
    .word 737596113, -261857715, -491800793, 1050765743
    .word 14454125, 8403236, 31228057, -21037783
    .word 463323806, 269363887, 1001008517, -674361519
    .word -19259128, 8102066, 10494913, -29675200
    .word -617347123, 259709948, 336412134, -951232026
    .word -13423937, -33065030, -15303002, -7552401
    .word -430301356, -1059892284, -490534372, -242090557
    .word -9765377, 10391873, 17632808, 32018737
    .word -313027018, 333109209, 565215793, 1026353591
    .word 11009728, -32833204, -14469502, -12479527
    .word 352914416, -1052461152, -463816713, -400028500
    .word -5321813, 28809687, 29152661, 22366914
    .word -170589548, 923488197, 934482153, 716966522
    .word 12706693, -16418594, 3791365, 24787097
    .word 407310257, -526294429, 121531373, 794544957
    .word 10105701, 5898851, -530407, -32418149
    .word 323936029, 189086375, -17002080, -1039156655
    .word -6218548, -2557286, -23036426, -2876564
    .word -199334192, -81973242, -738427582, -92207628
    .word 29604864, 24778478, 6686351, -8913747
    .word 948977421, 794268677, 214329515, -285728205
    .word -28832888, -505870, -15278737, 10069982
    .word -924231900, -16215552, -489756563, 322791064
    .word 1564846, 13299240, -1436386, -7359460
    .word 50160795, 426304221, -46043038, -235905876
    .word 2993247, -2494397, 8200704, 1274549
    .word 95947876, -79957349, 262871768, 40855389
    .word -9882875, -12403744, 30129675, 2612771
    .word -316793390, -397599293, 965800123, 83751801
    .word -5652263, -801089, -22532418, 349505
    .word -181182051, -25678732, -722271716, 11203306
    .word 30761077, 29310847, -3665172, 30192263
    .word 986039576, 939552771, -117486284, 967806368
    .word 22660619, 24444192, -13968188, -13147521
    .word 726381171, 783553213, -447747202, -421440902
    .word 13824139, -3648590, 14400075, -4856873
    .word 443129743, -116954752, 461591245, -155685999
    .word 30697413, -6539620, 4290831, -21345804
    .word 983998840, -209626085, 137541646, -684235065
    .word -20681023, 18057982, 4827668, -1918538
    .word -662925656, 578844652, 154749839, -61498315
    .word -18563890, 25932149, 24935775, 6015290
    .word -595061422, 831249348, 799310798, 192818801
    .word -21231010, -31897741, 2834180, 17945412
    .word -680555368, -1022475091, 90849018, 575236245
    .word 24723355, 15979429, -30320628, 12711666
    .word 792501721, 512217091, -971921079, 407469665
    .word 3412009, -8994825, -25549900, 18731240
    .word 109371200, -288327142, -818996440, 600425789
    .word -30716551, -2951448, 22558576, -16500166
    .word -984612304, -94608018, 723110205, -528909202
    .word -762144, -6857553, 29125437, 29810763
    .word -24430359, -219817357, 933609494, 955577469
    .word -23962146, -6556075, -25204472, -14069080
    .word -768101334, -210153546, -807923821, -450981273
    .word 20250030, -17983760, 6482838, -1554454
    .word 649110270, -576465482, 207805950, -49827682
    .word 33269916, 8164979, 12969432, 14037347
    .word 1066459859, 261726611, 415732298, 449964079
    .word -5079922, 28374914, -546458, -18737920
    .word -162835785, 909551644, -17516591, -600639915
    .word 32185887, 13309311, 2522781, 155759
    .word 1031711548, 426627045, 80867192, 4992821
    .word 18985650, 22095231, 13324437, 5970510
    .word 608580846, 708257783, 427111905, 191383388
    .word 28054884, -3244908, -22841039, 8974007
    .word 899293153, -104014814, -732164495, 287659826
    .word 9978010, 22169602, 23406619, -22205106
    .word 319842922, 710641729, 750294038, -711779802
    .word -31937879, 24830617, 17946100, -10310005
    .word -1023761706, 795939981, 575258299, -330484949
    .word -32821370, -3723652, 8759817, -26151329
    .word -1052081816, -119360848, 280794012, -838275115
    .word -7688483, -28010709, -31744609, -27130059
    .word -246452636, -897877133, -1017566478, -869648090
    .word -5057859, 4392859, -12201189, 32916055
    .word -162128561, 140812132, -391106437, 1055116923
    .word -10193900, -6468270, 20587342, 478325
    .word -326763228, -207338976, 659922732, 15332603
    .word 4436462, 9177714, -13235198, -16841598
    .word 142209816, 294189609, -424251369, -539853730
    .word 25235565, 28451356, -29030851, -18216819
    .word 808920500, 912001976, -930577561, -583936137
    .word -24183386, -4592764, -12432820, 12564420
    .word -775193133, -147220043, -398531318, 402749727
    .word 31078434, 29457802, 15493949, 14269906
    .word 996212385, 944263381, 496655136, 457418707
    .word 11917569, -29718124, 17755196, -29561040
    .word 382015060, -952607946, 569138913, -947572653
    .word 8300363, -10180219, 10362660, 9379619
    .word 266066315, -326324687, 332172793, 300661630
    .word -19196467, 25693154, -15520692, -634018
    .word -615338539, 823588415, -497512377, -20323308
    .word 623678, -19335512, 4722866, -14273163
    .word 19991861, -619795596, 151390434, -457523109
    .word -6056022, -14640989, -19998514, 13762324
    .word -194124457, -469313691, -641047979, 441148277
    .word 28139942, -11626070, -23145329, 22341509
    .word 902019668, -372671124, -741918444, 716152170
    .word -16451448, 32284622, 17677311, 18551087
    .word -527347557, 1034876476, 566642326, 594651024
    .word -30663519, -5039167, -19962806, 27908970
    .word -982912375, -161529393, -639903367, 894615911
    .word 23910956, 12455734, -17641602, 20693595
    .word 766460450, 399265821, -565497682, 663328648
    .word 24172620, 19400719, -11717458, -8047107
    .word 774848032, 621885792, -375600546, -257948250
    .word 16793422, -6600375, -17719486, -29523019
    .word 538309458, -211573573, -567994237, -946353898
    .word 1948121, -2421047, 15459157, 7482329
    .word 62446591, -77606131, 495539887, 239844415
    .word 16634767, 30161634, -2765411, 32023700
    .word 533223807, 966824562, -88644643, 1026512679
    .word 22297768, 14042125, 21293983, 22388120
    .word 714750062, 450117237, 682573954, 717646276
    .word 14877056, -8390279, 23372718, 10872766
    .word 476880767, -268948553, 749207348, 348524129
    .word -15168078, -12820108, 20663024, -6813823
    .word -486209413, -410945750, 662348702, -218415602
    .word 8509192, -29551989, 28614124, -13319143
    .word 272760283, -947282525, 917219468, -426942207
    .word -23764635, 6984068, -19514984, 487838
    .word -761770162, 223872768, -625548531, 15637540
    .word -6296164, 30497681, 26302715, 19473014
    .word -201822156, 977596475, 843127760, 624203192
    .word -20688810, 18444287, -29094705, 22597540
    .word -663175266, 591227574, -932624387, 724359188
    .word 10158803, -4718551, 6128376, 32160906
    .word 325638202, -151252117, 196443748, 1030910787
    .word -7901696, 27389901, 16629449, 20047042
    .word -253287132, 877977268, 533053340, 642603534
    .word 31438982, 12743775, -10223001, -27892288
    .word 1007769672, 408498912, -327696055, -894081173
    .word 19613655, 6655891, -23536630, -11640865
    .word 628711409, 213353126, -754461512, -373145374
    .word 30459706, 24622715, -7305312, -11985552
    .word 976379194, 789275728, -234170174, -384194240
    .word 25417731, -19450024, -22019144, 13182732
    .word 814759792, -623466253, -705818831, 422569583
    .word -12685613, -1790028, -23927701, 17676366
    .word -406634542, -57378955, -766997207, 566612035
    .word -2001209, -6410854, 11531036, 30981488
    .word -64148316, -205498519, 369624830, 993104802
    .word 7445202, 2743228, 25730498, -26161813
    .word 238654317, 87933572, 824785469, -838611177
    .word 24992588, 30668758, 31401267, 30773200
    .word 801131926, 983080310, 1006560726, 986428176
    .word -5395217, -17015042, -21051630, 14011622
    .word -172942497, -545413439, -674805382, 449139470
    .word 481818, -3035999, -22203687, 13703315
    .word 15444570, -97318282, -711734316, 439256756
    .word 17498007, -18093046, -16566941, -5241283
    .word 560894776, -579968621, -531049660, -168008177
    .word 15686483, 27727202, -2408661, 16315838
    .word 502826772, 888789378, -77209100, 523000608
    .word -22450555, -23109374, -19078898, 18213062
    .word -719647616, -740765914, -611569890, 583815707
    .word -12674890, -11503701, 13449852, -16266780
    .word -406290819, -368748612, 431132056, -521428065
    .word -6484879, -19838135, -18439177, 19060624
    .word -207871374, -635907066, -591063774, 610984121
    .word -3864024, -1996770, -28837797, 24776314
    .word -123860442, -64006024, -924389257, 794199310
    .word 24709091, -26947468, 6339642, 16191464
    .word 792044492, -863795176, 203215834, 519013827
    .word -15957623, -29843010, 18096135, 17629784
    .word -511518105, -956611139, 580067638, 565118859
    .word 5891172, 1511367, -18983499, 17189940
    .word 188840226, 48446538, -608511896, 551019756
    .word -28349772, -5374955, -18588490, 12146343
    .word -908745723, -172293003, -595849969, 389348360
    .word 12435034, -20101007, -31612182, 19171952
    .word 398602287, -644333370, -1013321560, 614552716
    .word -6717332, -25672393, -20570534, 9602727
    .word -215322604, -822922926, -659383955, 307813308
    .word -30402759, -12532804, 29359771, -19407070
    .word -974553771, -401736283, 941121019, -622089372
    .word 12739614, -27928796, 9235392, 12162396
    .word 408365532, -895251429, 296038465, 389862936
    .word -16464991, -21582934, 32152877, 3291131
    .word -527781675, -691836215, 1030653419, 105496482
    .word -13261822, -1039343, -8932680, -18529180
    .word -425104795, -33315912, -286335098, -593948800
    .word -17960881, 1320418, 14575298, -16182821
    .word -575732101, 42325709, 467207980, -518736777
    .word -4456150, 19761701, 27408320, 26072163
    .word -142840911, 633456991, 878567685, 835737466
    .word 259936, 14895491, 15888677, 20000828
    .word 8332191, 477471697, 509308056, 641122154
    .word 8356026, -8525425, -21197207, 4175331
    .word 267850580, -273280628, -679471821, 133839319
    .word -30400497, -17879024, -13733974, -30232267
    .word -974481263, -573108192, -440239524, -969088687
    .word -14806834, 25698405, -22389155, -32193376
    .word -474629816, 823756735, -717679452, -1031951606
    .word -15649969, -1413522, 20514389, 30141398
    .word -501656323, -45310138, 657584239, 966175901
    .word 3208790, -10109636, -20626987, 7263622
    .word 102857060, -324062164, -661193544, 232833810
    .word -7774772, 28682767, -13236193, -27073671
    .word -249218611, 919419804, -424283263, -867840585
    .word -8600307, -24818688, 10058509, 17703896
    .word -275680954, -795557600, 322423300, 567494503
    .word -24406514, -32683164, -2110336, -31105821
    .word -782345452, -1047651653, -67646358, -997090269
    .word -25176762, -29863409, 32938866, 18835221
    .word -807035583, -957265025, 1055848124, 603758877
    .word 13861348, -840909, 29175215, -33437609
    .word 444322470, -26955154, 935205117, -1071835222
    .word -13537299, -4408046, 5693735, 29629005
    .word -433935150, -141298948, 182511426, 949751256
    .word -32721405, -32369496, 1722564, -6225027
    .word -1048877460, -1037597094, 55216411, -199541875
    .word 32578057, 31584954, -6483707, 17261185
    .word 1044282471, 1012448772, -207833806, 553303499
    .word -6560009, 32606406, -12359411, -11692142
    .word -210279650, 1045191192, -396178208, -374789047
    .word -22235180, -3461825, 23751813, 23630313
    .word -712743817, -110968041, 761359156, 757464500
    .word 13417170, -16168975, 324158, -25794130
    .word 430084441, -518292947, 10390814, -826825179
    .word 4172862, -21022020, -31539428, -16230464
    .word 133760176, -673856240, -1010989446, -520263963
    .word -28671599, 31327810, 33389339, 2951425
    .word -919061817, 1004206078, 1070287937, 94607281
    .word -9940016, 15323794, 29896981, 22573909
    .word -318625032, 491200855, 958341168, 723601701
    .word 32077822, 14475361, 3213585, -8333800
    .word 1028247548, 464004522, 103010762, -267138131
    .word 4608552, 9072689, 1877186, 18521671
    .word 147726123, 290823056, 60172785, 593708101
    .word 10420119, -11990492, -1293566, -2581863
    .word 334014629, -384352591, -41464974, -82761052
    .word -10432544, 17230308, 562573, -28945092
    .word -334412909, 552313743, 18033154, -927828575
    .word -14793662, -22189312, -3902473, 33278227
    .word -474207590, -711273529, -125092916, 1066726267
    .word -27467839, -4949680, -28177542, 1009521
    .word -880475554, -158660907, -903224928, 32359974
    .word 11585618, -30532739, -21782442, -17228917
    .word 371374444, -978720251, -698231400, -552269155
    .word -9991081, -23674045, 28589285, 11031259
    .word -320261910, -758866319, 916423259, 353604587
    .word -1957231, 6031500, -32944451, 21361190
    .word -62738610, 193338409, -1056027150, 684728260
    .word -26146501, -15237991, -31999096, -16936958
    .word -838120354, -488450459, -1025724003, -542910473
    .word 16281032, 6176847, -19413588, -21577128
    .word 521884909, 197997476, -622298305, -691650105
    .word 17589476, 31336661, 21123018, 878256
    .word 563826795, 1004489794, 677093708, 28152303
    .word 28511390, -12916799, -666554, -29641735
    .word 913926352, -414045159, -21366242, -950159313
    .word 25652, 13792721, -8816605, -33461445
    .word 822269, 442122646, -282614339, -1072599279
    .word 12303034, -23162078, -18534221, -16634438
    .word 394371056, -742455329, -594110389, -533213261
    .word -11916666, 8790092, -15916951, -19178815
    .word -381986115, 281764471, -510214373, -614772708
    .word 32141019, 12250554, -24866316, -13659561
    .word 1030273314, 392688821, -797084305, -437854232
    .word 15236073, -10413777, -22306580, -30392662
    .word 488388978, -333811337, -715032529, -974230114
    .word -15424187, 5618844, -5260495, 186977
    .word -494418931, 180110812, -168624013, 5993507
    .word -30058140, -24455132, 23672261, -9835744
    .word -963507084, -783903892, 758809134, -315282616
    .word -13938490, 7307501, -19099229, 18571957
    .word -446795239, 234240342, -612221596, 595320008
    .word 1959652, 13749805, -1390698, -9356482
    .word 62816215, 440746983, -44578519, -299919978
    .word -1674276, 22254072, 592853, 18509375
    .word -53668550, 713349396, 19003773, 593313955
    .word 29726835, 30483159, 25968996, -18445261
    .word 952887175, 977130975, 832430470, -591258795
    .word 29770142, -13822996, 23227067, -3265639
    .word 954275371, -443093105, 744538538, -104679342
    .word -25834416, -2460386, -14992976, -5382389
    .word -828116538, -78867134, -480596557, -172531299
    .word 10764518, 23312973, -28509073, 14745773
    .word 345054263, 747292236, -913852081, 472672519
    .word 22615478, -27570547, 15574564, 20369742
    .word 724934186, -883767836, 499239233, 652947612
    .word -8111855, 31985346, -11925182, -22176403
    .word -260023733, 1025283250, -382259093, -710859734
    .word 21305636, -20372039, 7646464, -11821854
    .word 682947488, -653021241, 245105726, -378946937
    .word -25061791, -23722239, 19337507, -14328501
    .word -803350213, -760411167, 619859545, -459296956
    .word 2534466, -15689934, -23557668, 15214025
    .word 81241752, -502937393, -755135880, 487682234
    .word 18516074, 13361790, 19972150, -16692996
    .word 593528690, 428309247, 640202887, -535090325
    .word -17773958, -27118587, -29061473, 311200
    .word -569740325, -869280358, -931559142, 9975448
    .word -25590703, -3101583, 28265816, -25507373
    .word -820304371, -99420563, 906054532, -817633246
    .word -22240880, -28412305, -28517501, -754796
    .word -712926530, -910750204, -914122239, -24194820
    .word -11749094, -10757895, 11834690, 1479592
    .word -376614631, -344841964, 379358392, 47427997
    .word -30905445, 18329928, -21732657, -13646930
    .word -990667260, 587561821, -696635553, -437449348
    .word -3136462, -15573081, -28267460, -16243762
    .word -100538601, -499191695, -906107230, -520690228
    .word 31073236, 11738572, -31616935, -22077648
    .word 996045764, 376277351, -1013473916, -707694164
    .word -1096288, 14481324, -16635449, -11050612
    .word -35141271, 464195664, -533245669, -354224944
    .word -25212874, -21272936, 4838584, 31289648
    .word -808193145, -681899297, 155099749, 1002982803
    .word -28156436, 21256195, 23957718, -22342578
    .word -902548380, 681362668, 767959395, -716186437
    .word 9722215, -7979139, 16554357, -26805779
    .word 311643469, -255769550, 530646282, -859253366
    .word 28305048, 14819352, -26379529, -18857761
    .word 907312105, 475031078, -845590016, -604481392
    .word -16875482, 15958734, 20276364, -9290571
    .word -540939874, 511553718, 649954400, -297807215
    .word 567483, -13794606, 9968129, -27664158
    .word 18190543, -442183069, 319526189, -886768516
    .word -7175601, -11186848, -23164232, -2575609
    .word -230012316, -358591959, -742524375, -82560582
    .word -4053550, 23420135, -23752095, 1685659
    .word -129935656, 750727290, -761368195, 54033429
    .word 19090506, -11857094, 31158600, -24419264
    .word 611941982, -380076547, 998782088, -782754151
    .word -16076923, -18449436, 25398806, 9122390
    .word -515342240, -591392624, 814153155, 292416210
    .word -32619663, -19012691, -21969891, 23543636
    .word -1045616142, -609447639, -704240037, 754686087
    .word -28768514, -22665031, -29887769, -24327476
    .word -922168406, -726522597, -958045879, -779811907
    .word 12102892, -33251202, -22156067, -25277667
    .word 387955548, -1065859986, -710207868, -810270071
    .word 26485579, -14674684, 18798532, -2128185
    .word 848989425, -470393777, 602582820, -68218503
    .word 22527679, 16093144, -1517791, -9722934
    .word 722119809, 515862201, -48652458, -311666517
    .word 32666768, 26865086, -32212674, 23170571
    .word 1047126083, 861154439, -1032570199, 742727571
    .word 21691331, -21362360, 27749359, 29397833
    .word 695310857, -684765764, 889499616, 942341088
    .word 6712415, 16320171, -30065316, 10422502
    .word 215164990, 523139501, -963737109, 334091015
    .word 15513930, 15462587, -1010339, 18592405
    .word 497295623, 495649834, -32386195, 595975464
    .word -16644063, -31093712, 5380028, -31280947
    .word -533521788, -996702117, 172455617, -1002703894
    .word -15898545, -6544583, 32165602, -24944290
    .word -509624372, -209785172, 1031061316, -799583744
    .word -19691368, 13060784, 29810425, -4409966
    .word -631202482, 418660566, 955566634, -141360493
    .word -4163992, -21520052, -27354813, 6514351
    .word -133475850, -689820546, -876852530, 208816092
    .word 28891508, -296821, -28258969, 12226209
    .word 926110951, -9514532, -905835052, 391908448
    .word -19428511, -5565954, -15923974, 19189864
    .word -622776658, -178415435, -510439494, 615126881
    .word -6357419, 5363286, 11992324, 32028024
    .word -203785671, 171918956, 384411315, 1026651284
    .word 16661262, -31338209, 33453519, 20609713
    .word 534073099, -1004539415, 1072345213, 660639829
    .word 31438312, 3700267, 29401365, 12688468
    .word 1007748195, 118611247, 942454306, 406726058
    .word -23332149, 26047263, 5715830, -29741120
    .word -747906918, 834939302, 183219677, -953345078
    .word 11821285, 30237924, 6784209, 3133678
    .word 378928698, 969270021, 217466331, 100449361
    .word 2533790, -24055521, -11750471, -21856747
    .word 81220083, -771094449, -376658770, -700613231
    .word 27211987, 8743635, 23197442, -1662799
    .word 872274274, 280275302, 743588915, -53300657
    .word -31168150, -11507051, -31772774, 26993
    .word -999088211, -368855996, -1018469301, 865255
    .word -18519168, -2693155, -20042199, 22238464
    .word -593627868, -86328493, -642448293, 712849085
    .word 22224141, -26275297, -24823071, -8313898
    .word 712389965, -842248882, -795698096, -266500177
    .word 2737805, -30157690, 7570826, 29906372
    .word 87759739, -966698138, 242681167, 958642194
    .word 15956265, -26405732, 667866, -30655995
    .word 511474574, -846429947, 21408298, -982671195
    .word -281443, -17133454, 2236510, -2111353
    .word -9021594, -549209110, 71690837, -67678957
    .word 16197327, -24076919, -11153466, 9185468
    .word 519201764, -771780357, -357521906, 294438162
    .word -3977220, -19116452, 4534674, 7965456
    .word -127488915, -612773676, 145357980, 255330945
    .word -15820222, 27724464, -8603719, 20894339
    .word -507113746, 888701612, -275790325, 669763453
    .word 29403699, -23638290, 13499711, -14987223
    .word 942529121, -757720201, 432730275, -480412146
    .word -29200116, -13973341, -8435825, -21555541
    .word -936003313, -447912381, -270408520, -690958138
    .word -25765127, 2187511, 14209908, -17498685
    .word -825895494, 70120185, 455495484, -560916509
    .word -10993728, 8842724, -3356718, -9571950
    .word -352401539, 283451578, -107598859, -306826758
    .word -28657324, -31947557, -5544240, 32580900
    .word -918604235, -1024071932, -177719397, 1044373603
    .word 4425948, -26811445, 6084425, -14575355
    .word 141872792, -859434988, 195034909, -467209807
    .word 32224356, 8219129, -17977716, -25357586
    .word 1032944663, 263462377, -576271743, -812831857
    .word 20287757, 2826462, 11429392, 5182499
    .word 650319600, 90601619, 366366653, 166123869
    .word -20937671, -32812725, 6324158, 4645184
    .word -671152451, -1051804702, 202719497, 148900354
    .word 16164566, 13991049, 23420751, 22259596
    .word 518151617, 448480007, 750747036, 713526467
    .word -17093838, -32873217, -17783307, 10411142
    .word -547939227, -1053743760, -570040005, 333726873
    .word 26048407, -29725775, 4672251, 11049446
    .word 834975972, -952853197, 149767981, 354187568
    .word -17069045, -26836721, 4755741, 28550891
    .word -547144493, -860245205, 152444235, 915192548
    .word -25662975, 32909704, 256285, 19364906
    .word -822621034, 1054913343, 8215159, 620737814
    .word -19026815, 16209254, -27707765, -13602221
    .word -609900381, 519584081, -888166329, -436016210
    .word -25862375, -3079824, -28812612, -21528621
    .word -829012757, -98723083, -923581957, -690095224
    .word -21328764, -6584365, 9412094, 17201067
    .word -683688851, -211060376, 301702609, 551376429
    .word 13826272, 12314608, 25683273, -4950131
    .word 443198116, 394742058, 823271682, -158675363
    .word -15425965, 1704296, 19826220, -29014735
    .word -494475924, 54630834, 635525133, -930060966
    .word 18475795, -22380320, 6479868, -450930
    .word 592237556, -717396248, 207710747, -14454462
    .word 27221013, 25317604, -21868497, -10537705
    .word 872563601, 811550243, -700989874, -337783822
    .word 7194461, -23791348, 17225265, 13680456
    .word 230616869, -762626441, 552152091, 438524016
    .word -23962453, -15968858, 2076495, 13446226
    .word -768111175, -511878240, 66561592, 431015825
    .word 31976905, -1299205, -19259128, 10494913
    .word 1025012675, -41645731, -617347123, 336412134
    .word -23045035, -80938, 16177984, -21536628
    .word -738703542, -2594450, 518581728, -690351886
    .word -3460578, 18867317, 15625307, 9584352
    .word -110928069, 604787708, 500865788, 307224301
    .word 11009728, -14469502, 10105701, -530407
    .word 352914416, -463816713, 323936029, -17002080
    .word -27203162, -6207082, 12827611, 21347311
    .word -871991391, -198966652, 411186257, 684283371
    .word -15313063, -31583348, -23391950, -14193414
    .word -490856875, -1012397292, -749823826, -454966772
    .word -28832888, -15278737, -9882875, 30129675
    .word -924231900, -489756563, -316793390, 965800123
    .word 9257251, -11568884, -22467815, 25455062
    .word 296739150, -370838039, -720200881, 815956429
    .word -3044056, 19387819, -25872222, 14699555
    .word -97576547, 621472285, -829328401, 471191011
    .word 22660619, -13968188, -20681023, 4827668
    .word 726381171, -447747202, -662925656, 154749839
    .word -18953029, 341477, 17576648, 22433474
    .word -607535187, 10945970, 563415596, 719100088
    .word -27974557, -198552, 10974784, 8842936
    .word -896718288, -6364541, 351794294, 283458374
    .word 24723355, -30320628, -762144, 29125437
    .word 792501721, -971921079, -24430359, 933609494
    .word -31913958, 26815060, -16828257, 2030658
    .word -1022994923, 859550866, -539426087, 65092297
    .word 8384360, -16842536, -5701805, -14215749
    .word 268758821, -539883797, -182770109, -455682716
    .word 33269916, 12969432, 18985650, 13324437
    .word 1066459859, 415732298, 608580846, 427111905
    .word -5252948, 23239068, -6462831, -4661209
    .word -168382096, 744923227, -207164630, -149414032
    .word 12021756, 18730578, -2773133, 21494027
    .word 385354752, 600404569, -88892170, 688986321
    .word -31937879, 17946100, -5057859, -12201189
    .word -1023761706, 575258299, -162128561, -391106437
    .word 29350003, 27396323, -4388740, 8369936
    .word 940807908, 878183124, -140680098, 268296462
    .word -27165408, -8550335, 6103845, -12455115
    .word -870781194, -274079113, 195657413, -399245979
    .word 25235565, -29030851, 11917569, 17755196
    .word 808920500, -930577561, 382015060, 569138913
    .word -19333022, -9059779, -11185378, 11478440
    .word -619715779, -290409229, -358544838, 367938876
    .word -14438822, 21911740, -20726367, 8333757
    .word -462833272, 702376019, -664379148, 267136753
    .word 623678, 4722866, -16451448, 17677311
    .word 19991861, 151390434, -527347557, 566642326
    .word -20124510, 17362140, -32439433, -14338038
    .word -645086754, 556539589, -1039838909, -459602663
    .word -27725604, 31499875, 24947527, -13311858
    .word -888738154, 1009721583, 799687506, -426708688
    .word 24172620, -11717458, 16634767, -2765411
    .word 774848032, -375600546, 533223807, -88644643
    .word -11294542, 10353812, 30150534, -19619104
    .word -362044066, 331889172, 966468754, -628886075
    .word -29186147, -15825189, -26762739, -23770402
    .word -935555540, -507272962, -857873728, -761955022
    .word -15168078, 20663024, -6296164, 26302715
    .word -486209413, 662348702, -201822156, 843127760
    .word -30977809, 29021373, -12457919, -14254141
    .word -992986872, 930273745, -399335861, -456913363
    .word 32044710, -3124362, -218793, 16871366
    .word 1027186150, -100150739, -7013362, 540807936
    .word -7901696, 16629449, 30459706, -7305312
    .word -253287132, 533053340, 976379194, -234170174
    .word 10632037, 23317912, -13471585, -1057313
    .word 340807614, 747450554, -431828702, -33891936
    .word 26118427, 6380518, 31275147, 32294463
    .word 837220448, 204526105, 1002517977, 1035191927
    .word -2001209, 11531036, -5395217, -21051630
    .word -64148316, 369624830, -172942497, -674805382
    .word 14661919, -7719806, 12590707, 4074729
    .word 469984597, -247456688, 403592351, 130614544
    .word 27374541, 12862639, -3036293, -12685286
    .word 877484907, 412309072, -97327706, -406624060
    .word 15686483, -2408661, -6484879, -18439177
    .word 502826772, -77209100, -207871374, -591063774
    .word 32692082, 2977925, -1628592, -28826260
    .word 1047937517, 95456733, -52204159, -924019441
    .word 8103764, 5939098, 3102479, -131845
    .word 259764377, 190376484, 99449284, -4226263
    .word -15957623, 18096135, 12435034, -31612182
    .word -511518105, 580067638, 398602287, -1013321560
    .word 17693628, 27917355, -16533574, -4691326
    .word 567165364, 894884691, -529980088, -150379426
    .word -31766004, -6774270, 4406785, -6954174
    .word -1018252290, -217147739, 141258527, -222914522
    .word 12739614, 9235392, -17960881, 14575298
    .word 408365532, 296038465, -575732101, 467207980
    .word -26318653, 33231999, 31185859, 10746846
    .word -843638649, 1065244438, 999655869, 344487791
    .word -31337705, 3220381, 26077663, -30309235
    .word -1004523260, 103228607, 835913767, -971555879
    .word 8356026, -21197207, -15649969, 20514389
    .word 267850580, -679471821, -501656323, 657584239
    .word -22543253, -110770, 28751029, -19786904
    .word -722619030, -3550708, 921607928, -634264867
    .word -28153988, 19957819, -9608771, 16085149
    .word -902469910, 639743510, -308007047, 515605923
    .word -8600307, 10058509, 13861348, 29175215
    .word -275680954, 322423300, 444322470, 935205117
    .word 19639819, -1757220, 1913298, 9931198
    .word 629550090, -56327302, 61330348, 318342373
    .word -1254029, -7933526, 11471494, 11058552
    .word -40197625, -254307436, 367716224, 354479459
    .word 32578057, -6483707, 13417170, 324158
    .word 1044282471, -207833806, 430084441, 10390814
    .word 13306620, 32350438, 2065251, -13910621
    .word 426540785, 1036986194, 66201168, -445901905
    .word -14928073, 17556276, 14122730, 24615336
    .word -478516105, 562762576, 452701012, 789039196
    .word -9940016, 29896981, 10420119, -1293566
    .word -318625032, 958341168, 334014629, -41464974
    .word 18111012, -11041311, 13529706, 18756282
    .word 580544517, -353926802, 433691758, 601228505
    .word 8113419, -3513094, -18959798, -8602391
    .word 260073866, -112611458, -607752166, -275747756
    .word -27467839, -28177542, -1957231, -32944451
    .word -880475554, -903224928, -62738610, -1056027150
    .word -3797100, 32382769, -32008264, 28200118
    .word -121715208, 1038022557, -1026017881, 903948597
    .word 27881763, -22121627, 30273508, 4344956
    .word 893743797, -709103901, 970410658, 139276611
    .word 17589476, 21123018, 12303034, -18534221
    .word 563826795, 677093708, 394371056, -594110389
    .word 8016185, 7621756, -16310945, 8862446
    .word 256957052, 244313717, -522843764, 284083762
    .word 6364438, -25007433, 30111561, 15704216
    .word 204010664, -801607779, 965219483, 503395199
    .word 15236073, -22306580, -13938490, -19099229
    .word 488388978, -715032529, -446795239, -612221596
    .word -10819905, -10944285, -5332569, 4280218
    .word -346829681, -350816655, -170934330, 137201449
    .word -15945262, 29671061, -27246740, -19249198
    .word -511121876, 951099352, -873388274, -617028819
    .word 29726835, 25968996, 10764518, -28509073
    .word 952887175, 832430470, 345054263, -913852081
    .word -1747939, -14347476, -1832750, 18021801
    .word -56029801, -459905196, -58748399, 577684878
    .word 23360354, -1405912, -14344045, -26070549
    .word 748811023, -45066201, -459795216, -835685729
    .word 21305636, 7646464, 18516074, 19972150
    .word 682947488, 245105726, 593528690, 640202887
    .word 27925348, 14692926, -30428924, 11625438
    .word 895140904, 470978520, -975392484, 372650865
    .word -33282932, -4727326, 27659927, 6346817
    .word -1066877084, -151533398, 886632893, 203445827
    .word -22240880, -28517501, -3136462, -28267460
    .word -712926530, -914122239, -100538601, -906107230
    .word -8064252, -19627548, 4461187, 13976286
    .word -258497829, -629156746, 143002371, 448006782
    .word -2941039, -753061, 12685469, -8713126
    .word -94274360, -24139205, 406629926, -279297343
    .word -25212874, 4838584, 28305048, -26379529
    .word -808193145, 155099749, 907312105, -845590016
    .word -1004486, -20665963, -11222475, -13626116
    .word -32198578, -662442911, -359733974, -436782159
    .word -25487554, -24780268, -27450378, 13420337
    .word -816997953, -794326055, -879915845, 430185959
    .word -7175601, -23164232, -16076923, 25398806
    .word -230012316, -742524375, -515342240, 814153155
    .word 15260962, 24956214, 10844579, 14814414
    .word 489186789, 799965965, 347620601, 474872791
    .word 29663013, 3578841, 17854945, 20852429
    .word 950841375, 114718963, 572336345, 668420037
    .word 12102892, -22156067, 32666768, -32212674
    .word 387955548, -710207868, 1047126083, -1032570199
    .word 9832029, 8919420, -21883469, -560146
    .word 315163533, 285910052, -701469798, -17955357
    .word 32438277, -6706670, -29958816, 18221312
    .word 1039801854, -214980836, -960323275, 584080159
    .word 15513930, -1010339, -19691368, 29810425
    .word 497295623, -32386195, -631202482, 955566634
    .word -10270393, 14600839, 3470839, 10298416
    .word -329215195, 468026691, 111256983, 330113466
    .word -8940240, 33002828, -14765137, -23088479
    .word -286577432, 1057898412, -473293228, -740096130
    .word -19428511, -15923974, 31438312, 29401365
    .word -622776658, -510439494, 1007748195, 942454306
    .word -16757130, -27239247, -20770084, -26942991
    .word -537146126, -873148087, -665780487, -863651666
    .word 20843056, 23379209, -24652630, -13159310
    .word 668119588, 749415416, -790234647, -421818795
    .word 2533790, -11750471, -18519168, -20042199
    .word 81220083, -376658770, -593627868, -642448293
    .word -6737641, 28873179, -18705238, -28522372
    .word -215973604, 925523419, -599592301, -914278378
    .word 24798046, 12182966, 21540244, -29134261
    .word 794895925, 390522303, 690467796, -933892346
    .word 15956265, 667866, -3977220, 4534674
    .word 511474574, 21408298, -127488915, 145357980
    .word -14554360, 22974960, 13034750, 1181816
    .word -466536817, 736457303, 417826052, 37882853
    .word 26296260, 24127110, 10595337, -22145190
    .word 842920846, 773389219, 339631203, -709859208
    .word -29200116, -8435825, -28657324, -5544240
    .word -936003313, -270408520, -918604235, -177719397
    .word -14093615, -2951190, -20034602, -8915798
    .word -451767737, -94599748, -642204772, -285793949
    .word 19043035, -28776182, -12507477, 1768438
    .word 610420310, -922414202, -400924432, 56686892
    .word 20287757, 11429392, -17093838, -17783307
    .word 650319600, 366366653, -547939227, -570040005
    .word 5063614, 25499717, -13890219, 23027065
    .word 162313036, 817387835, -445247923, 738127517
    .word 32851893, -7858373, -31204375, -32559554
    .word 1053060224, -251898423, -1000249396, -1043689361
    .word -25662975, 256285, -21328764, 9412094
    .word -822621034, 8215159, -683688851, 301702609
    .word 23675537, -5368610, -33126778, 16382400
    .word 758914145, -172089616, -1061871602, 525134238
    .word -6068074, 13420153, -20976671, 11153202
    .word -194510781, 430180061, -672402587, 357513444
    .word 18475795, 6479868, -23962453, 2076495
    .word 592237556, 207710747, -768111175, 66561592
    .word 23010487, -29850514, -8169069, 3212261
    .word 737596113, -956851678, -261857715, 102968322
    .word -6109858, 25155717, 32945862, 4325733
    .word -195850158, 806360990, 1056072379, 138660422
    .word -3460578, 15625307, -15313063, -23391950
    .word -110928069, 500865788, -490856875, -749823826
    .word -15342510, 15584369, 32780313, -14421064
    .word -491800793, 499553530, 1050765743, -462264043
    .word -4674035, -11043446, -1692463, -21155106
    .word -149825167, -353995239, -54251530, -678122282
    .word -3044056, -25872222, -27974557, 10974784
    .word -97576547, -829328401, -896718288, 351794294
    .word -13423937, -24265155, -33065030, 5530036
    .word -430301356, -777814221, -1059892284, 177264091
    .word 25796515, -25458299, 3373379, 29141491
    .word 826901630, -816060190, 108132924, 934124102
    .word 8384360, -5701805, 12021756, -2773133
    .word 268758821, -182770109, 385354752, -88892170
    .word -15303002, -2117734, -7552401, 17835540
    .word -490534372, -67883499, -242090557, 571714322
    .word 26507510, -7896944, -27971079, -27521561
    .word 849692418, -253134808, -896606802, -882197601
    .word -27165408, 6103845, -14438822, -20726367
    .word -870781194, 195657413, -462833272, -664379148
    .word -5321813, 10930638, 28809687, -15956980
    .word -170589548, 350379203, 923488197, -511497494
    .word -13500900, -22421578, -23439703, -12601242
    .word -432768388, -718718764, -751354538, -403930048
    .word -27725604, 24947527, -29186147, -26762739
    .word -888738154, 799687506, -935555540, -857873728
    .word 29152661, 13108865, 22366914, -25905409
    .word 934482153, 420201792, 716966522, -830392203
    .word -6701896, -29747616, -30476316, 23730364
    .word -214827806, -953553305, -976911624, 760671613
    .word 32044710, -218793, 26118427, 31275147
    .word 1027186150, -7013362, 837220448, 1002517977
    .word -6218548, -2807358, -2557286, 29808103
    .word -199334192, -89989245, -81973242, 955492203
    .word 23298875, -5360636, 29280503, 31113705
    .word 746840327, -171834011, 938580101, 997342989
    .word 27374541, -3036293, 8103764, 3102479
    .word 877484907, -97327706, 259764377, 99449284
    .word -23036426, -20693646, -2876564, -5310205
    .word -738427582, -663330283, -92207628, -170217456
    .word -2324546, 22506886, 4059028, -28513394
    .word -74512812, 721453294, 130111252, -913990590
    .word -31766004, 4406785, -31337705, 26077663
    .word -1018252290, 141258527, -1004523260, 835913767
    .word 1564846, 11187172, 13299240, -3479877
    .word 50160795, 358602344, 426304221, -111546694
    .word -16627008, 745785, -11154983, -22371994
    .word -532975094, 23905975, -357570533, -717129360
    .word -28153988, -9608771, -1254029, 11471494
    .word -902469910, -308007047, -40197625, 367716224
    .word -1436386, -9517625, -7359460, -12528666
    .word -46043038, -305085382, -235905876, -401603640
    .word 20123551, 8528664, 5286595, -9710109
    .word 645056013, 273384454, 169460643, -311255414
    .word -14928073, 14122730, 8113419, -18959798
    .word -478516105, 452701012, 260073866, -607752166
    .word -5652263, 20701237, -801089, -10432839
    .word -181182051, 663573611, -25678732, -334422366
    .word -4143182, 33434862, 8052635, -30283012
    .word -132808790, 1071747167, 258125449, -970715307
    .word 27881763, 30273508, 6364438, 30111561
    .word 893743797, 970410658, 204010664, 965219483
    .word -22532418, -31430513, 349505, -33317198
    .word -722271716, -1007498200, 11203306, -1067975473
    .word -27611350, 14943405, 25109140, 8656830
    .word -885075767, 479007569, 804867975, 277492787
    .word -15945262, -27246740, 23360354, -14344045
    .word -511121876, -873388274, 748811023, -459795216
    .word 13824139, -4339395, -3648590, 20737790
    .word 443129743, -139098355, -116954752, 664745309
    .word 13426443, 26537122, 26755804, 15745377
    .word 430381685, 850641625, 857651428, 504714606
    .word -33282932, 27659927, -2941039, 12685469
    .word -1066877084, 886632893, -94274360, 406629926
    .word 14400075, 5703355, -4856873, -9561535
    .word 461591245, 182819793, -155685999, -306492907
    .word 385945, 19235167, 16771138, 14274883
    .word 12371382, 616579059, 537595150, 457578243
    .word -25487554, -27450378, 29663013, 17854945
    .word -816997953, -879915845, 950841375, 572336345
    .word -18563890, -24739020, 25932149, -27176124
    .word -595061422, -793003859, 831249348, -871124694
    .word 473636, -4053561, -29594515, 25693444
    .word 15182298, -129936009, -948645687, 823597711
    .word 32438277, -29958816, -8940240, -14765137
    .word 1039801854, -960323275, -286577432, -473293228
    .word 24935775, -14449220, 6015290, 14808866
    .word 799310798, -463166578, 192818801, 474694951
    .word -26004646, -11843672, -355424, -27146797
    .word -833573223, -379646308, -11393038, -870184623
    .word 20843056, -24652630, 24798046, 21540244
    .word 668119588, -790234647, 794895925, 690467796
    .word 3412009, -32130233, -8994825, 12681730
    .word 109371200, -1029927571, -288327142, 406510073
    .word -8653178, 33353188, 22654414, -21522196
    .word -277375723, 1069129125, 726182271, -689889272
    .word 26296260, 10595337, 19043035, -12507477
    .word 842920846, 339631203, 610420310, -400924432
    .word -25549900, 22475654, 18731240, 25041757
    .word -818996440, 720452159, 600425789, 802708028
    .word -16685370, 25949475, -27027086, 7139576
    .word -534845875, 831804729, -866347313, 228857543
    .word 32851893, -31204375, -6068074, -20976671
    .word 1053060224, -1000249396, -194510781, -672402587
    .word -23962146, -26143331, -6556075, 23938977
    .word -768101334, -838018740, -210153546, 767358657
    .word -10165536, 31897560, 33279097, 25551234
    .word -325854027, 1022469289, 1066754154, 819039201
    .word -6109858, 32945862, -4674035, -1692463
    .word -195850158, 1056072379, -149825167, -54251530
    .word -25204472, 1635977, -14069080, -21315693
    .word -807923821, 52440884, -450981273, -683269863
    .word 9691170, 10097364, 31463255, -7236692
    .word 310648329, 323668788, 1008547737, -231970575
    .word 25796515, 3373379, 26507510, -27971079
    .word 826901630, 108132924, 849692418, -896606802
    .word -5079922, 24410367, 28374914, 9883246
    .word -162835785, 782468960, 909551644, 316805283
    .word -27782293, -23183214, 10477436, 2894348
    .word -890555308, -743132839, 335851913, 92777690
    .word -13500900, -23439703, -6701896, -30476316
    .word -432768388, -751354538, -214827806, -976911624
    .word -546458, -9356112, -18737920, -28424567
    .word -17516591, -299908118, -600639915, -911143260
    .word 29560361, -28748049, -4779576, 22261117
    .word 947550888, -921512405, -153208260, 713575222
    .word 23298875, 29280503, -2324546, 4059028
    .word 746840327, 938580101, -74512812, 130111252
    .word 28054884, 24128298, -3244908, 314146
    .word 899293153, 773427300, -104014814, 10069881
    .word 18502070, 30339807, 21170801, -4108607
    .word 593079795, 972535858, 678625382, -131700496
    .word -16627008, -11154983, 20123551, 5286595
    .word -532975094, -357570533, 645056013, 169460643
    .word -22841039, 24997674, 8974007, -33052633
    .word -732164495, 801294957, 287659826, -1059494900
    .word -26781338, -11626600, 14496153, -26476203
    .word -858469915, -372688113, 464671005, -848688879
    .word -4143182, 8052635, -27611350, 25109140
    .word -132808790, 258125449, -885075767, 804867975
    .word -32821370, -31543519, -3723652, -29509722
    .word -1052081816, -1011120582, -119360848, -945927666
    .word 18235093, 1548752, -25646105, -22532638
    .word 584521906, 49644906, -822080270, -722278768
    .word 13426443, 26755804, 385945, 16771138
    .word 430381685, 857651428, 12371382, 537595150
    .word 8759817, -3319746, -26151329, -26051097
    .word 280794012, -106413730, -838275115, -835062200
    .word 15795280, -21178492, -25560888, -15984109
    .word 506314236, -678871915, -819348658, -512367108
    .word 473636, -29594515, -26004646, -355424
    .word 15182298, -948645687, -833573223, -11393038
    .word -10193900, -23384815, -6468270, 14548094
    .word -326763228, -749595115, -207338976, 466335962
    .word 23939008, 22649883, -29132140, -6026445
    .word 767359650, 726037031, -933824357, -193176373
    .word -8653178, 22654414, -16685370, -27027086
    .word -277375723, 726182271, -534845875, -866347313
    .word 20587342, -9235780, 478325, -5389766
    .word 659922732, -296050902, 15332603, -172767767
    .word 30389522, 11947204, -22232504, 1904952
    .word 974129462, 382965004, -712658039, 61062818
    .word -10165536, 33279097, 9691170, 31463255
    .word -325854027, 1066754154, 310648329, 1008547737
    .word -24183386, -2588183, -4592764, 22189930
    .word -775193133, -82963638, -147220043, 711293339
    .word -23780750, 32821834, 28168028, -812959
    .word -762286725, 1052096689, 902919959, -26059222
    .word -27782293, 10477436, 29560361, -4779576
    .word -890555308, 335851913, 947550888, -153208260
    .word -12432820, -2646987, 12564420, 6307820
    .word -398531318, -84848588, 402749727, 202195786
    .word -29481699, 6603526, -27088154, 30371180
    .word -945029394, 211674577, -868304834, 973541513
    .word 18502070, 21170801, -26781338, 14496153
    .word 593079795, 678625382, -858469915, 464671005
    .word 8300363, -5122086, -10180219, 20751206
    .word 266066315, -164187343, -326324687, 665175356
    .word -2757041, 22823389, -15281720, 14877678
    .word -88376344, 731598728, -489852182, 476900705
    .word 18235093, -25646105, 15795280, -25560888
    .word 584521906, -822080270, 506314236, -819348658
    .word 10362660, -1874571, 9379619, -26222749
    .word 332172793, -60088962, 300661630, -840564467
    .word -20711919, -32088016, -4966058, -15009297
    .word -663916020, -1028574314, -159185900, -481119723
    .word 23939008, -29132140, 30389522, -22232504
    .word 767359650, -933824357, 974129462, -712658039
    .word -6056022, -19389395, -14640989, 6484639
    .word -194124457, -621522803, -469313691, 207863681
    .word -18762310, -15302041, 7495377, -23445550
    .word -601421731, -490503568, 240262666, -751541962
    .word -23780750, 28168028, -29481699, -27088154
    .word -762286725, 902919959, -945029394, -868304834
    .word -19998514, 25405988, 13762324, -10470086
    .word -641047979, 814383372, 441148277, -335616310
    .word -819483, -10320396, 2818128, -10241597
    .word -26268348, -330818030, 90334475, -328292145
    .word -2757041, -15281720, -20711919, -4966058
    .word -88376344, -489852182, -663916020, -159185900
    .word -30663519, 16683488, -5039167, 1823768
    .word -982912375, 534785548, -161529393, 58460483
    .word -32595678, -9518560, -24380915, -20279932
    .word -1044847308, -305115353, -781524882, -650068772
    .word -18762310, 7495377, -819483, 2818128
    .word -601421731, 240262666, -26268348, 90334475
    .word -19962806, 13401624, 27908970, 27861171
    .word -639903367, 429586118, 894615911, 893083725
    .word -6185034, 28004537, 2142314, 17592950
    .word -198259908, 897679291, 68671405, 563938153
    .word -32595678, -24380915, -6185034, 2142314
    .word -1044847308, -781524882, -198259908, 68671405
.Lwntt_i2_1024:
    .word 1, 32
    .word 6185034, 198259908
    .word 32595678, 1044847308
    .word 819483, 26268348
    .word 18762310, 601421731
    .word 20711919, 663916020
    .word 2757041, 88376344
    .word 29481699, 945029394
    .word 23780750, 762286725
    .word -30389522, -974129462
    .word -23939008, -767359650
    .word -15795280, -506314236
    .word -18235093, -584521906
    .word 26781338, 858469915
    .word -18502070, -593079795
    .word -29560361, -947550888
    .word 27782293, 890555308
    .word -9691170, -310648329
    .word 10165536, 325854027
    .word 16685370, 534845875
    .word 8653178, 277375723
    .word 26004646, 833573223
    .word -473636, -15182298
    .word -385945, -12371382
    .word -13426443, -430381685
    .word 27611350, 885075767
    .word 4143182, 132808790
    .word -20123551, -645056013
    .word 16627008, 532975094
    .word 2324546, 74512812
    .word -23298875, -746840327
    .word 6701896, 214827806
    .word 13500900, 432768388
    .word -26507510, -849692418
    .word -25796515, -826901630
    .word 4674035, 149825167
    .word 6109858, 195850158
    .word 6068074, 194510781
    .word -32851893, -1053060224
    .word -19043035, -610420310
    .word -26296260, -842920846
    .word -24798046, -794895925
    .word -20843056, -668119588
    .word 8940240, 286577432
    .word -32438277, -1039801854
    .word -29663013, -950841375
    .word 25487554, 816997953
    .word 2941039, 94274360
    .word 33282932, 1066877084
    .word -23360354, -748811023
    .word 15945262, 511121876
    .word -6364438, -204010664
    .word -27881763, -893743797
    .word -8113419, -260073866
    .word 14928073, 478516105
    .word 1254029, 40197625
    .word 28153988, 902469910
    .word 31337705, 1004523260
    .word 31766004, 1018252290
    .word -8103764, -259764377
    .word -27374541, -877484907
    .word -26118427, -837220448
    .word -32044710, -1027186150
    .word 29186147, 935555540
    .word 27725604, 888738154
    .word 14438822, 462833272
    .word 27165408, 870781194
    .word -12021756, -385354752
    .word -8384360, -268758821
    .word 27974557, 896718288
    .word 3044056, 97576547
    .word 15313063, 490856875
    .word 3460578, 110928069
    .word 23962453, 768111175
    .word -18475795, -592237556
    .word 21328764, 683688851
    .word 25662975, 822621034
    .word 17093838, 547939227
    .word -20287757, -650319600
    .word 28657324, 918604235
    .word 29200116, 936003313
    .word 3977220, 127488915
    .word -15956265, -511474574
    .word 18519168, 593627868
    .word -2533790, -81220083
    .word -31438312, -1007748195
    .word 19428511, 622776658
    .word 19691368, 631202482
    .word -15513930, -497295623
    .word -32666768, -1047126083
    .word -12102892, -387955548
    .word 16076923, 515342240
    .word 7175601, 230012316
    .word -28305048, -907312105
    .word 25212874, 808193145
    .word 3136462, 100538601
    .word 22240880, 712926530
    .word -18516074, -593528690
    .word -21305636, -682947488
    .word -10764518, -345054263
    .word -29726835, -952887175
    .word 13938490, 446795239
    .word -15236073, -488388978
    .word -12303034, -394371056
    .word -17589476, -563826795
    .word 1957231, 62738610
    .word 27467839, 880475554
    .word -10420119, -334014629
    .word 9940016, 318625032
    .word -13417170, -430084441
    .word -32578057, -1044282471
    .word -13861348, -444322470
    .word 8600307, 275680954
    .word 15649969, 501656323
    .word -8356026, -267850580
    .word 17960881, 575732101
    .word -12739614, -408365532
    .word -12435034, -398602287
    .word 15957623, 511518105
    .word 6484879, 207871374
    .word -15686483, -502826772
    .word 5395217, 172942497
    .word 2001209, 64148316
    .word -30459706, -976379194
    .word 7901696, 253287132
    .word 6296164, 201822156
    .word 15168078, 486209413
    .word -16634767, -533223807
    .word -24172620, -774848032
    .word 16451448, 527347557
    .word -623678, -19991861
    .word -11917569, -382015060
    .word -25235565, -808920500
    .word 5057859, 162128561
    .word 31937879, 1023761706
    .word -18985650, -608580846
    .word -33269916, -1066459859
    .word 762144, 24430359
    .word -24723355, -792501721
    .word 20681023, 662925656
    .word -22660619, -726381171
    .word 9882875, 316793390
    .word 28832888, 924231900
    .word -10105701, -323936029
    .word -11009728, -352914416
    .word 19259128, 617347123
    .word -31976905, -1025012675
    .word 21868497, 700989874
    .word -27221013, -872563601
    .word -25683273, -823271682
    .word -13826272, -443198116
    .word 27707765, 888166329
    .word 19026815, 609900381
    .word -4672251, -149767981
    .word -26048407, -834975972
    .word -6324158, -202719497
    .word 20937671, 671152451
    .word -6084425, -195034909
    .word -4425948, -141872792
    .word -14209908, -455495484
    .word 25765127, 825895494
    .word 8603719, 275790325
    .word 15820222, 507113746
    .word -2236510, -71690837
    .word 281443, 9021594
    .word 24823071, 795698096
    .word -22224141, -712389965
    .word -23197442, -743588915
    .word -27211987, -872274274
    .word -5715830, -183219677
    .word 23332149, 747906918
    .word -11992324, -384411315
    .word 6357419, 203785671
    .word 27354813, 876852530
    .word 4163992, 133475850
    .word -5380028, -172455617
    .word 16644063, 533521788
    .word -27749359, -889499616
    .word -21691331, -695310857
    .word -18798532, -602582820
    .word -26485579, -848989425
    .word 21969891, 704240037
    .word 32619663, 1045616142
    .word 23752095, 761368195
    .word 4053550, 129935656
    .word -20276364, -649954400
    .word 16875482, 540939874
    .word -23957718, -767959395
    .word 28156436, 902548380
    .word 31616935, 1013473916
    .word -31073236, -996045764
    .word -11834690, -379358392
    .word 11749094, 376614631
    .word 29061473, 931559142
    .word 17773958, 569740325
    .word -19337507, -619859545
    .word 25061791, 803350213
    .word -15574564, -499239233
    .word -22615478, -724934186
    .word -23227067, -744538538
    .word -29770142, -954275371
    .word 1390698, 44578519
    .word -1959652, -62816215
    .word 5260495, 168624013
    .word 15424187, 494418931
    .word 15916951, 510214373
    .word 11916666, 381986115
    .word 666554, 21366242
    .word -28511390, -913926352
    .word 31999096, 1025724003
    .word 26146501, 838120354
    .word 21782442, 698231400
    .word -11585618, -371374444
    .word -562573, -18033154
    .word 10432544, 334412909
    .word -3213585, -103010762
    .word -32077822, -1028247548
    .word 31539428, 1010989446
    .word -4172862, -133760176
    .word 12359411, 396178208
    .word 6560009, 210279650
    .word -5693735, -182511426
    .word 13537299, 433935150
    .word 2110336, 67646358
    .word 24406514, 782345452
    .word 20626987, 661193544
    .word -3208790, -102857060
    .word 13733974, 440239524
    .word 30400497, 974481263
    .word -27408320, -878567685
    .word 4456150, 142840911
    .word -32152877, -1030653419
    .word 16464991, 527781675
    .word 20570534, 659383955
    .word 6717332, 215322604
    .word 18983499, 608511896
    .word -5891172, -188840226
    .word 28837797, 924389257
    .word 3864024, 123860442
    .word 19078898, 611569890
    .word 22450555, 719647616
    .word 22203687, 711734316
    .word -481818, -15444570
    .word -25730498, -824785469
    .word -7445202, -238654317
    .word 22019144, 705818831
    .word -25417731, -814759792
    .word 10223001, 327696055
    .word -31438982, -1007769672
    .word 29094705, 932624387
    .word 20688810, 663175266
    .word -28614124, -917219468
    .word -8509192, -272760283
    .word -21293983, -682573954
    .word -22297768, -714750062
    .word 17719486, 567994237
    .word -16793422, -538309458
    .word 19962806, 639903367
    .word 30663519, 982912375
    .word 19998514, 641047979
    .word 6056022, 194124457
    .word -10362660, -332172793
    .word -8300363, -266066315
    .word 12432820, 398531318
    .word 24183386, 775193133
    .word -20587342, -659922732
    .word 10193900, 326763228
    .word -8759817, -280794012
    .word 32821370, 1052081816
    .word 22841039, 732164495
    .word -28054884, -899293153
    .word 546458, 17516591
    .word 5079922, 162835785
    .word 25204472, 807923821
    .word 23962146, 768101334
    .word 25549900, 818996440
    .word -3412009, -109371200
    .word -24935775, -799310798
    .word 18563890, 595061422
    .word -14400075, -461591245
    .word -13824139, -443129743
    .word 22532418, 722271716
    .word 5652263, 181182051
    .word 1436386, 46043038
    .word -1564846, -50160795
    .word 23036426, 738427582
    .word 6218548, 199334192
    .word -29152661, -934482153
    .word 5321813, 170589548
    .word 15303002, 490534372
    .word 13423937, 430301356
    .word 15342510, 491800793
    .word -23010487, -737596113
    .word -23675537, -758914145
    .word -5063614, -162313036
    .word 14093615, 451767737
    .word 14554360, 466536817
    .word 6737641, 215973604
    .word 16757130, 537146126
    .word 10270393, 329215195
    .word -9832029, -315163533
    .word -15260962, -489186789
    .word 1004486, 32198578
    .word 8064252, 258497829
    .word -27925348, -895140904
    .word 1747939, 56029801
    .word 10819905, 346829681
    .word -8016185, -256957052
    .word 3797100, 121715208
    .word -18111012, -580544517
    .word -13306620, -426540785
    .word -19639819, -629550090
    .word 22543253, 722619030
    .word 26318653, 843638649
    .word -17693628, -567165364
    .word -32692082, -1047937517
    .word -14661919, -469984597
    .word -10632037, -340807614
    .word 30977809, 992986872
    .word 11294542, 362044066
    .word 20124510, 645086754
    .word 19333022, 619715779
    .word -29350003, -940807908
    .word 5252948, 168382096
    .word 31913958, 1022994923
    .word 18953029, 607535187
    .word -9257251, -296739150
    .word 27203162, 871991391
    .word 23045035, 738703542
    .word -7194461, -230616869
    .word 15425965, 494475924
    .word 25862375, 829012757
    .word 17069045, 547144493
    .word -16164566, -518151617
    .word -32224356, -1032944663
    .word 10993728, 352401539
    .word -29403699, -942529121
    .word -16197327, -519201764
    .word -2737805, -87759739
    .word 31168150, 999088211
    .word -11821285, -378928698
    .word -16661262, -534073099
    .word -28891508, -926110951
    .word 15898545, 509624372
    .word -6712415, -215164990
    .word -22527679, -722119809
    .word 28768514, 922168406
    .word -19090506, -611941982
    .word -567483, -18190543
    .word -9722215, -311643469
    .word 1096288, 35141271
    .word 30905445, 990667260
    .word 25590703, 820304371
    .word -2534466, -81241752
    .word 8111855, 260023733
    .word 25834416, 828116538
    .word 1674276, 53668550
    .word 30058140, 963507084
    .word -32141019, -1030273314
    .word -25652, -822269
    .word -16281032, -521884909
    .word 9991081, 320261910
    .word 14793662, 474207590
    .word -4608552, -147726123
    .word 28671599, 919061817
    .word 22235180, 712743817
    .word 32721405, 1048877460
    .word 25176762, 807035583
    .word 7774772, 249218611
    .word 14806834, 474629816
    .word -259936, -8332191
    .word 13261822, 425104795
    .word 30402759, 974553771
    .word 28349772, 908745723
    .word -24709091, -792044492
    .word 12674890, 406290819
    .word -17498007, -560894776
    .word -24992588, -801131926
    .word 12685613, 406634542
    .word -19613655, -628711409
    .word -10158803, -325638202
    .word 23764635, 761770162
    .word -14877056, -476880767
    .word -1948121, -62446591
    .word -23910956, -766460450
    .word -28139942, -902019668
    .word 19196467, 615338539
    .word -31078434, -996212385
    .word -4436462, -142209816
    .word 7688483, 246452636
    .word -9978010, -319842922
    .word -32185887, -1031711548
    .word -20250030, -649110270
    .word 30716551, 984612304
    .word 21231010, 680555368
    .word -30697413, -983998840
    .word -30761077, -986039576
    .word -2993247, -95947876
    .word -29604864, -948977421
    .word -12706693, -407310257
    .word 9765377, 313027018
    .word -14454125, -463323806
    .word -13968609, -447760697
    .word -27990913, -897242576
    .word -4252890, -136325456
    .word -10561865, -338558266
    .word -8089126, -259295160
    .word 20024, 641865
    .word -23112457, -740864739
    .word -28410239, -910683979
    .word -4245773, -136097322
    .word -6849176, -219548834
    .word -25483751, -816876048
    .word 3787136, 121395814
    .word -11146948, -357312973
    .word -8872116, -284393732
    .word -11678837, -374362558
    .word -11359757, -364134519
    .word -5177103, -165950901
    .word -21237582, -680766032
    .word -18874773, -605026708
    .word -7650870, -245246960
    .word -23114869, -740942055
    .word -7010776, -224728887
    .word 26142689, 837998161
    .word 26383138, 845705701
    .word 7888181, 252853912
    .word 24294550, 778756471
    .word -28706317, -920174694
    .word 29085870, 932341183
    .word -23832325, -763939950
    .word -3462331, -110984261
    .word -13270381, -425379152
    .word 24285242, 778458105
    .word 15989431, 512537703
    .word -21851498, -700444975
    .word -14243911, -456585443
    .word 10775628, 345410392
    .word 9428973, 302243661
    .word 20517405, 657680917
    .word 8484131, 271956958
    .word -24311690, -779305890
    .word 2011571, 64480467
    .word 12429390, 398421370
    .word -20323302, -651458988
    .word -10481469, -335981190
    .word 13122644, 420643475
    .word 17920980, 574453083
    .word 4766820, 152799369
    .word 12369366, 396497314
    .word 10924816, 350192580
    .word 31481544, 1009133987
    .word -1799030, -57667512
    .word 1140910, 36571620
    .word 3483353, 111658116
    .word -642428, -20592889
    .word -14384682, -461097826
    .word -6321294, -202627693
    .word -18581858, -595637382
    .word 25048806, 802933982
    .word -2222831, -71252360
    .word -8284022, -265542508
    .word -12139679, -389134747
    .word -543743, -17429563
    .word -28251039, -905580858
    .word -27246519, -873381190
    .word -9873642, -316497428
    .word -1452770, -46568224
    .word 28157591, 902585403
    .word 6954266, 222917471
    .word 33201557, 1064268627
    .word -3250303, -104187750
    .word -23896204, -765987577
    .word -32587448, -1044583497
    .word -13564183, -434796911
    .word -1017078, -32602212
    .word 24215471, 776221611
    .word -10523726, -337335728
    .word -3574617, -114583564
    .word 22634854, 725555280
    .word 11863198, 380272210
    .word -17473686, -560115172
    .word -708039, -22696035
    .word 30073810, 964009383
    .word 13761819, 441132089
    .word 10643160, 341164159
    .word 29129771, 933748420
    .word -22054072, -706938440
    .word -16223173, -520030252
    .word -13020247, -417361161
    .word 15050337, 482435251
    .word -22018971, -705813285
    .word 23521781, 753985530
    .word 1318425, 42261824
    .word -27772990, -890257102
    .word 1064429, 34120038
    .word 11781796, 377662886
    .word -30371199, -973542122
    .word 17285667, 554088264
    .word -18275241, -585808841
    .word -9543732, -305922236
    .word -5528896, -177227548
    .word 30971239, 992776272
    .word -25907576, -830461666
    .word -20090258, -643988813
    .word -5136128, -164637456
    .word -28441023, -911670753
    .word -6881395, -220581607
    .word 6582378, 210996683
    .word 4356306, 139640433
    .word -18363987, -588653575
    .word -23278935, -746201155
.Lwntt_i2_512:
    .word 1, 32
    .word 32595678, 1044847308
    .word 18762310, 601421731
    .word 2757041, 88376344
    .word 23780750, 762286725
    .word -23939008, -767359650
    .word -18235093, -584521906
    .word -18502070, -593079795
    .word 27782293, 890555308
    .word 10165536, 325854027
    .word 8653178, 277375723
    .word -473636, -15182298
    .word -13426443, -430381685
    .word 4143182, 132808790
    .word 16627008, 532975094
    .word -23298875, -746840327
    .word 13500900, 432768388
    .word -25796515, -826901630
    .word 6109858, 195850158
    .word -32851893, -1053060224
    .word -26296260, -842920846
    .word -20843056, -668119588
    .word -32438277, -1039801854
    .word 25487554, 816997953
    .word 33282932, 1066877084
    .word 15945262, 511121876
    .word -27881763, -893743797
    .word 14928073, 478516105
    .word 28153988, 902469910
    .word 31766004, 1018252290
    .word -27374541, -877484907
    .word -32044710, -1027186150
    .word 27725604, 888738154
    .word 27165408, 870781194
    .word -8384360, -268758821
    .word 3044056, 97576547
    .word 3460578, 110928069
    .word -18475795, -592237556
    .word 25662975, 822621034
    .word -20287757, -650319600
    .word 29200116, 936003313
    .word -15956265, -511474574
    .word -2533790, -81220083
    .word 19428511, 622776658
    .word -15513930, -497295623
    .word -12102892, -387955548
    .word 7175601, 230012316
    .word 25212874, 808193145
    .word 22240880, 712926530
    .word -21305636, -682947488
    .word -29726835, -952887175
    .word -15236073, -488388978
    .word -17589476, -563826795
    .word 27467839, 880475554
    .word 9940016, 318625032
    .word -32578057, -1044282471
    .word 8600307, 275680954
    .word -8356026, -267850580
    .word -12739614, -408365532
    .word 15957623, 511518105
    .word -15686483, -502826772
    .word 2001209, 64148316
    .word 7901696, 253287132
    .word 15168078, 486209413
    .word -24172620, -774848032
    .word -623678, -19991861
    .word -25235565, -808920500
    .word 31937879, 1023761706
    .word -33269916, -1066459859
    .word -24723355, -792501721
    .word -22660619, -726381171
    .word 28832888, 924231900
    .word -11009728, -352914416
    .word -31976905, -1025012675
    .word -27221013, -872563601
    .word -13826272, -443198116
    .word 19026815, 609900381
    .word -26048407, -834975972
    .word 20937671, 671152451
    .word -4425948, -141872792
    .word 25765127, 825895494
    .word 15820222, 507113746
    .word 281443, 9021594
    .word -22224141, -712389965
    .word -27211987, -872274274
    .word 23332149, 747906918
    .word 6357419, 203785671
    .word 4163992, 133475850
    .word 16644063, 533521788
    .word -21691331, -695310857
    .word -26485579, -848989425
    .word 32619663, 1045616142
    .word 4053550, 129935656
    .word 16875482, 540939874
    .word 28156436, 902548380
    .word -31073236, -996045764
    .word 11749094, 376614631
    .word 17773958, 569740325
    .word 25061791, 803350213
    .word -22615478, -724934186
    .word -29770142, -954275371
    .word -1959652, -62816215
    .word 15424187, 494418931
    .word 11916666, 381986115
    .word -28511390, -913926352
    .word 26146501, 838120354
    .word -11585618, -371374444
    .word 10432544, 334412909
    .word -32077822, -1028247548
    .word -4172862, -133760176
    .word 6560009, 210279650
    .word 13537299, 433935150
    .word 24406514, 782345452
    .word -3208790, -102857060
    .word 30400497, 974481263
    .word 4456150, 142840911
    .word 16464991, 527781675
    .word 6717332, 215322604
    .word -5891172, -188840226
    .word 3864024, 123860442
    .word 22450555, 719647616
    .word -481818, -15444570
    .word -7445202, -238654317
    .word -25417731, -814759792
    .word -31438982, -1007769672
    .word 20688810, 663175266
    .word -8509192, -272760283
    .word -22297768, -714750062
    .word -16793422, -538309458
    .word 30663519, 982912375
    .word 6056022, 194124457
    .word -8300363, -266066315
    .word 24183386, 775193133
    .word 10193900, 326763228
    .word 32821370, 1052081816
    .word -28054884, -899293153
    .word 5079922, 162835785
    .word 23962146, 768101334
    .word -3412009, -109371200
    .word 18563890, 595061422
    .word -13824139, -443129743
    .word 5652263, 181182051
    .word -1564846, -50160795
    .word 6218548, 199334192
    .word 5321813, 170589548
    .word 13423937, 430301356
    .word -23010487, -737596113
    .word -5063614, -162313036
    .word 14554360, 466536817
    .word 16757130, 537146126
    .word -9832029, -315163533
    .word 1004486, 32198578
    .word -27925348, -895140904
    .word 10819905, 346829681
    .word 3797100, 121715208
    .word -13306620, -426540785
    .word 22543253, 722619030
    .word -17693628, -567165364
    .word -14661919, -469984597
    .word 30977809, 992986872
    .word 20124510, 645086754
    .word -29350003, -940807908
    .word 31913958, 1022994923
    .word -9257251, -296739150
    .word 23045035, 738703542
    .word 15425965, 494475924
    .word 17069045, 547144493
    .word -32224356, -1032944663
    .word -29403699, -942529121
    .word -2737805, -87759739
    .word -11821285, -378928698
    .word -28891508, -926110951
    .word -6712415, -215164990
    .word 28768514, 922168406
    .word -567483, -18190543
    .word 1096288, 35141271
    .word 25590703, 820304371
    .word 8111855, 260023733
    .word 1674276, 53668550
    .word -32141019, -1030273314
    .word -16281032, -521884909
    .word 14793662, 474207590
    .word 28671599, 919061817
    .word 32721405, 1048877460
    .word 7774772, 249218611
    .word -259936, -8332191
    .word 30402759, 974553771
    .word -24709091, -792044492
    .word -17498007, -560894776
    .word 12685613, 406634542
    .word -10158803, -325638202
    .word -14877056, -476880767
    .word -23910956, -766460450
    .word 19196467, 615338539
    .word -4436462, -142209816
    .word -9978010, -319842922
    .word -20250030, -649110270
    .word 21231010, 680555368
    .word -30761077, -986039576
    .word -29604864, -948977421
    .word 9765377, 313027018
    .word -13968609, -447760697
    .word -4252890, -136325456
    .word -8089126, -259295160
    .word -23112457, -740864739
    .word -4245773, -136097322
    .word -25483751, -816876048
    .word -11146948, -357312973
    .word -11678837, -374362558
    .word -5177103, -165950901
    .word -18874773, -605026708
    .word -23114869, -740942055
    .word 26142689, 837998161
    .word 7888181, 252853912
    .word -28706317, -920174694
    .word -23832325, -763939950
    .word -13270381, -425379152
    .word 15989431, 512537703
    .word -14243911, -456585443
    .word 9428973, 302243661
    .word 8484131, 271956958
    .word 2011571, 64480467
    .word -20323302, -651458988
    .word 13122644, 420643475
    .word 4766820, 152799369
    .word 10924816, 350192580
    .word -1799030, -57667512
    .word 3483353, 111658116
    .word -14384682, -461097826
    .word -18581858, -595637382
    .word -2222831, -71252360
    .word -12139679, -389134747
    .word -28251039, -905580858
    .word -9873642, -316497428
    .word 28157591, 902585403
    .word 33201557, 1064268627
    .word -23896204, -765987577
    .word -13564183, -434796911
    .word 24215471, 776221611
    .word -3574617, -114583564
    .word 11863198, 380272210
    .word -708039, -22696035
    .word 13761819, 441132089
    .word 29129771, 933748420
    .word -16223173, -520030252
    .word 15050337, 482435251
    .word 23521781, 753985530
    .word -27772990, -890257102
    .word 11781796, 377662886
    .word 17285667, 554088264
    .word -9543732, -305922236
    .word 30971239, 992776272
    .word -20090258, -643988813
    .word -28441023, -911670753
    .word 6582378, 210996683
    .word -18363987, -588653575
.Lwntt_i2_256:
    .word 1, 32
    .word 18762310, 601421731
    .word 23780750, 762286725
    .word -18235093, -584521906
    .word 27782293, 890555308
    .word 8653178, 277375723
    .word -13426443, -430381685
    .word 16627008, 532975094
    .word 13500900, 432768388
    .word 6109858, 195850158
    .word -26296260, -842920846
    .word -32438277, -1039801854
    .word 33282932, 1066877084
    .word -27881763, -893743797
    .word 28153988, 902469910
    .word -27374541, -877484907
    .word 27725604, 888738154
    .word -8384360, -268758821
    .word 3460578, 110928069
    .word 25662975, 822621034
    .word 29200116, 936003313
    .word -2533790, -81220083
    .word -15513930, -497295623
    .word 7175601, 230012316
    .word 22240880, 712926530
    .word -29726835, -952887175
    .word -17589476, -563826795
    .word 9940016, 318625032
    .word 8600307, 275680954
    .word -12739614, -408365532
    .word -15686483, -502826772
    .word 7901696, 253287132
    .word -24172620, -774848032
    .word -25235565, -808920500
    .word -33269916, -1066459859
    .word -22660619, -726381171
    .word -11009728, -352914416
    .word -27221013, -872563601
    .word 19026815, 609900381
    .word 20937671, 671152451
    .word 25765127, 825895494
    .word 281443, 9021594
    .word -27211987, -872274274
    .word 6357419, 203785671
    .word 16644063, 533521788
    .word -26485579, -848989425
    .word 4053550, 129935656
    .word 28156436, 902548380
    .word 11749094, 376614631
    .word 25061791, 803350213
    .word -29770142, -954275371
    .word 15424187, 494418931
    .word -28511390, -913926352
    .word -11585618, -371374444
    .word -32077822, -1028247548
    .word 6560009, 210279650
    .word 24406514, 782345452
    .word 30400497, 974481263
    .word 16464991, 527781675
    .word -5891172, -188840226
    .word 22450555, 719647616
    .word -7445202, -238654317
    .word -31438982, -1007769672
    .word -8509192, -272760283
    .word -16793422, -538309458
    .word 6056022, 194124457
    .word 24183386, 775193133
    .word 32821370, 1052081816
    .word 5079922, 162835785
    .word -3412009, -109371200
    .word -13824139, -443129743
    .word -1564846, -50160795
    .word 5321813, 170589548
    .word -23010487, -737596113
    .word 14554360, 466536817
    .word -9832029, -315163533
    .word -27925348, -895140904
    .word 3797100, 121715208
    .word 22543253, 722619030
    .word -14661919, -469984597
    .word 20124510, 645086754
    .word 31913958, 1022994923
    .word 23045035, 738703542
    .word 17069045, 547144493
    .word -29403699, -942529121
    .word -11821285, -378928698
    .word -6712415, -215164990
    .word -567483, -18190543
    .word 25590703, 820304371
    .word 1674276, 53668550
    .word -16281032, -521884909
    .word 28671599, 919061817
    .word 7774772, 249218611
    .word 30402759, 974553771
    .word -17498007, -560894776
    .word -10158803, -325638202
    .word -23910956, -766460450
    .word -4436462, -142209816
    .word -20250030, -649110270
    .word -30761077, -986039576
    .word 9765377, 313027018
    .word -4252890, -136325456
    .word -23112457, -740864739
    .word -25483751, -816876048
    .word -11678837, -374362558
    .word -18874773, -605026708
    .word 26142689, 837998161
    .word -28706317, -920174694
    .word -13270381, -425379152
    .word -14243911, -456585443
    .word 8484131, 271956958
    .word -20323302, -651458988
    .word 4766820, 152799369
    .word -1799030, -57667512
    .word -14384682, -461097826
    .word -2222831, -71252360
    .word -28251039, -905580858
    .word 28157591, 902585403
    .word -23896204, -765987577
    .word 24215471, 776221611
    .word 11863198, 380272210
    .word 13761819, 441132089
    .word -16223173, -520030252
    .word 23521781, 753985530
    .word 11781796, 377662886
    .word -9543732, -305922236
    .word -20090258, -643988813
    .word 6582378, 210996683
.Lwntt_i2_128:
    .word 1, 32
    .word 23780750, 762286725
    .word 27782293, 890555308
    .word -13426443, -430381685
    .word 13500900, 432768388
    .word -26296260, -842920846
    .word 33282932, 1066877084
    .word 28153988, 902469910
    .word 27725604, 888738154
    .word 3460578, 110928069
    .word 29200116, 936003313
    .word -15513930, -497295623
    .word 22240880, 712926530
    .word -17589476, -563826795
    .word 8600307, 275680954
    .word -15686483, -502826772
    .word -24172620, -774848032
    .word -33269916, -1066459859
    .word -11009728, -352914416
    .word 19026815, 609900381
    .word 25765127, 825895494
    .word -27211987, -872274274
    .word 16644063, 533521788
    .word 4053550, 129935656
    .word 11749094, 376614631
    .word -29770142, -954275371
    .word -28511390, -913926352
    .word -32077822, -1028247548
    .word 24406514, 782345452
    .word 16464991, 527781675
    .word 22450555, 719647616
    .word -31438982, -1007769672
    .word -16793422, -538309458
    .word 24183386, 775193133
    .word 5079922, 162835785
    .word -13824139, -443129743
    .word 5321813, 170589548
    .word 14554360, 466536817
    .word -27925348, -895140904
    .word 22543253, 722619030
    .word 20124510, 645086754
    .word 23045035, 738703542
    .word -29403699, -942529121
    .word -6712415, -215164990
    .word 25590703, 820304371
    .word -16281032, -521884909
    .word 7774772, 249218611
    .word -17498007, -560894776
    .word -23910956, -766460450
    .word -20250030, -649110270
    .word 9765377, 313027018
    .word -23112457, -740864739
    .word -11678837, -374362558
    .word 26142689, 837998161
    .word -13270381, -425379152
    .word 8484131, 271956958
    .word 4766820, 152799369
    .word -14384682, -461097826
    .word -28251039, -905580858
    .word -23896204, -765987577
    .word 11863198, 380272210
    .word -16223173, -520030252
    .word 11781796, 377662886
    .word -20090258, -643988813
.Lwntt_i2_64:
    .word 1, 32
    .word 27782293, 890555308
    .word 13500900, 432768388
    .word 33282932, 1066877084
    .word 27725604, 888738154
    .word 29200116, 936003313
    .word 22240880, 712926530
    .word 8600307, 275680954
    .word -24172620, -774848032
    .word -11009728, -352914416
    .word 25765127, 825895494
    .word 16644063, 533521788
    .word 11749094, 376614631
    .word -28511390, -913926352
    .word 24406514, 782345452
    .word 22450555, 719647616
    .word -16793422, -538309458
    .word 5079922, 162835785
    .word 5321813, 170589548
    .word -27925348, -895140904
    .word 20124510, 645086754
    .word -29403699, -942529121
    .word 25590703, 820304371
    .word 7774772, 249218611
    .word -23910956, -766460450
    .word 9765377, 313027018
    .word -11678837, -374362558
    .word -13270381, -425379152
    .word 4766820, 152799369
    .word -28251039, -905580858
    .word 11863198, 380272210
    .word 11781796, 377662886
.Lwntt_i2_32:
    .word 1, 32
    .word 13500900, 432768388
    .word 27725604, 888738154
    .word 22240880, 712926530
    .word -24172620, -774848032
    .word 25765127, 825895494
    .word 11749094, 376614631
    .word 24406514, 782345452
    .word -16793422, -538309458
    .word 5321813, 170589548
    .word 20124510, 645086754
    .word 25590703, 820304371
    .word -23910956, -766460450
    .word -11678837, -374362558
    .word 4766820, 152799369
    .word 11863198, 380272210
.Lwntt_i2_16:
    .word 1, 32
    .word 27725604, 888738154
    .word -24172620, -774848032
    .word 11749094, 376614631
    .word -16793422, -538309458
    .word 20124510, 645086754
    .word -23910956, -766460450
    .word 4766820, 152799369
.Lwntt_i2_pair4096:
    .word -30467759, 30289130, 17921704, -9253222
    .word -976637331, 970911418, 574476290, -296610001
    .word 23564525, -29649616, -20656801, 377476
    .word 755355680, -950411937, -662149225, 12099910
    .word 1, -2142314, 6185034, 24380915
    .word 32, -68671405, 198259908, 781524882
    .word -23503595, -1961884, -5878423, 24871304
    .word -753402582, -62887761, -188431560, 797244194
    .word 15389279, 14591103, -29419782, 21819911
    .word 493299963, 467714606, -943044659, 699432461
    .word 32595678, -2818128, 819483, -7495377
    .word 1044847308, -90334475, 26268348, -240262666
    .word -3513284, 1065069, 29689934, -24549400
    .word -112617548, 34140553, 951704322, -786925632
    .word 30982550, 19193519, -3746304, 2595085
    .word 993138844, 615244041, -120086953, 83184880
    .word 18762310, 4966058, 20711919, 15281720
    .word 601421731, 159185900, 663916020, 489852182
    .word -18699175, 17547113, 1282915, 11787873
    .word -599397953, 562468858, 41123559, 377857683
    .word -8908790, 24851655, -9592054, 23049699
    .word -285569309, 796614350, -307471187, 738853045
    .word 2757041, 27088154, 29481699, -28168028
    .word 88376344, 868304834, 945029394, -902919959
    .word 29346115, -4326326, 15576053, -27652878
    .word 940683279, -138679431, 499286962, -886406938
    .word 667569, -26845388, -17718247, 32308005
    .word 21398778, -860523024, -567954521, 1035626013
    .word 23780750, 22232504, -30389522, 29132140
    .word 762286725, 712658039, -974129462, 933824357
    .word -1755597, 5801371, -13065322, -560516
    .word -56275277, 185961675, -418806031, -17967217
    .word 18839659, 3642971, -24279807, 31880544
    .word 603901137, 116774636, -778283887, 1021923845
    .word -23939008, 25560888, -15795280, 25646105
    .word -767359650, 819348658, -506314236, 822080270
    .word -10927138, -2354524, -12586716, 4153852
    .word -350267012, -75473750, -403464420, 133150815
    .word 21488828, 15922312, -31406495, 29262998
    .word 688819668, 510386218, -1006728308, 938018982
    .word -18235093, -14496153, 26781338, -21170801
    .word -584521906, -464671005, 858469915, -678625382
    .word 10617563, -18762618, -22909034, -15075116
    .word 340343653, -601431604, -734344060, -483229537
    .word -13002555, 7766325, -20236737, 30087723
    .word -416794048, 248947844, -648684165, 964455361
    .word -18502070, 4779576, -29560361, -10477436
    .word -593079795, 153208260, -947550888, -335851913
    .word 18054724, 17128742, -882917, -21255716
    .word 578740217, 549058067, -28301711, -681347314
    .word -27813353, 25282696, -20475843, -21377584
    .word -891550929, 810431274, -656348656, -685253766
    .word 27782293, -31463255, -9691170, -33279097
    .word 890555308, -1008547737, -310648329, -1066754154
    .word -28143480, 6900685, 24685623, -30029031
    .word -902133078, 221199944, 791292230, -962574002
    .word -25159411, 10115468, -2758172, 30727061
    .word -806479401, 324249108, -88412598, 984949200
    .word 10165536, 27027086, 16685370, -22654414
    .word 325854027, 866347313, 534845875, -726182271
    .word -23352123, -13905755, 13328757, -8052051
    .word -748547180, -445745926, 427250382, -258106729
    .word -15921392, -8510848, 9633432, -25407517
    .word -510356728, -272813366, 308797550, -814432384
    .word 8653178, 355424, 26004646, 29594515
    .word 277375723, 11393038, 833573223, 948645687
    .word 9385596, 25921169, 1639689, -10912297
    .word 300853221, 830897386, 52559871, -349791287
    .word -12040090, -13601206, 24298959, 8651366
    .word -385942444, -435983675, 778897801, 277317639
    .word -473636, -16771138, -385945, -26755804
    .word -15182298, -537595150, -12371382, -857651428
    .word -23017705, 15565285, 20694343, 20684667
    .word -737827485, 498941796, 663352625, 663042463
    .word 16343945, -3433874, -25521450, 6750597
    .word 523901572, -110072078, -818084481, 216388906
    .word -13426443, -25109140, 27611350, -8052635
    .word -430381685, -804867975, 885075767, -258125449
    .word 17865110, -21299496, 26148728, 5559805
    .word 572662182, -682750672, 838191740, 178218330
    .word 6872945, 539178, -26073670, 25021942
    .word 220310744, 17283233, -835785772, 802072862
    .word 4143182, -5286595, -20123551, 11154983
    .word 132808790, -169460643, -645056013, 357570533
    .word 2882206, -20354117, -4947302, 7857686
    .word 92388481, -652446756, -158584680, 251876401
    .word -14661618, -1880654, -28417336, -11417247
    .word -469974949, -60283951, -910911472, -365977348
    .word 16627008, -4059028, 2324546, -29280503
    .word 532975094, -130111252, 74512812, -938580101
    .word -5447103, -3870614, 24295597, 290975
    .word -174605692, -124071683, 778790032, 9327140
    .word -24773759, 22043566, -18246136, 22309753
    .word -794117410, 706601673, -584875887, 715134239
    .word -23298875, 30476316, 6701896, 23439703
    .word -746840327, 976911624, 214827806, 751354538
    .word -16567503, 21000835, 15583289, 25691399
    .word -531067674, 673177159, 499518911, 823532159
    .word -5867132, 20607659, -7482761, 14353242
    .word -188069629, 660573989, -239858262, 460090024
    .word 13500900, 27971079, -26507510, -3373379
    .word 432768388, 896606802, -849692418, -108132924
    .word -27884814, 22357064, -10269534, 27779806
    .word -893841596, 716650782, -329187660, 890475588
    .word -10017783, -29934174, -12861203, 32948165
    .word -321117837, -959533381, -412263041, 1056146202
    .word -25796515, 1692463, 4674035, -32945862
    .word -826901630, 54251530, 149825167, -1056072379
    .word 13705761, 3931680, 30236252, 16789982
    .word 439335162, 126029140, 969216425, 538199190
    .word -26925225, 17710098, 32096942, 20391107
    .word -863082181, 567693307, 1028860435, 653632462
    .word 6109858, 20976671, 6068074, 31204375
    .word 195850158, 672402587, 194510781, 1000249396
    .word -15126837, 28109660, 11382378, 7668520
    .word -484887442, 901048985, 364859630, 245812726
    .word 23162180, 2058845, -18411753, 3163819
    .word 742458599, 65995825, -590184704, 101415524
    .word -32851893, 12507477, -19043035, -10595337
    .word -1053060224, 400924432, -610420310, -339631203
    .word -20204055, 1322837, 32989641, -11543541
    .word -647636551, 42403250, 1057475706, -370025675
    .word -3410786, -25855899, -13292409, -1075084
    .word -109331997, -828805171, -426085255, -34461582
    .word -26296260, -21540244, -24798046, 24652630
    .word -842920846, -690467796, -794895925, 790234647
    .word -2626664, -6033021, 30157558, -25264600
    .word -84197138, -193387165, 966693906, -809851211
    .word -30981194, -25306707, -20481869, 8951102
    .word -993095378, -811200942, -656541818, 286925611
    .word -20843056, 14765137, 8940240, 29958816
    .word -668119588, 473293228, 286577432, 960323275
    .word 14781747, -23302254, -987313, -33009971
    .word 473825658, -746948640, -31648102, -1058127379
    .word 21542769, 7123567, -25010644, 21235677
    .word 690548735, 228344378, -801710707, 680704968
    .word -32438277, -17854945, -29663013, 27450378
    .word -1039801854, -572336345, -950841375, 879915845
    .word -5693962, 9655234, 21754085, -23828549
    .word -182518703, 309496408, 697322423, -763818911
    .word -17085021, -20337896, 15004768, 27360155
    .word -547656600, -651926795, 480974547, 877023767
    .word 25487554, -12685469, 2941039, -27659927
    .word 816997953, -406629926, 94274360, -886632893
    .word 16412298, 11131926, -9839370, -29741720
    .word 526092612, 356831446, -315398847, -953364311
    .word 20472457, 33282931, -23330678, 16486359
    .word 656240118, 1066877052, -747859766, 528466621
    .word 33282932, 14344045, -23360354, 27246740
    .word 1066877084, 459795216, -748811023, 873388274
    .word -27749100, 18214867, 2456450, -293402
    .word -889491314, 583873566, 78740966, -9404937
    .word 29410449, -29545388, -1030734, 2865825
    .word 942745491, -947070931, -33039952, 91863392
    .word 15945262, -30111561, -6364438, -30273508
    .word 511121876, -965219483, -204010664, -970410658
    .word -27627773, 19843614, 19332532, -30073269
    .word -885602203, 636082694, 619700073, -963992041
    .word 27804556, -16650416, -25945813, -27293433
    .word 891268943, -533725432, -831687344, -874885008
    .word -27881763, 18959798, -8113419, -14122730
    .word -893743797, 607752166, -260073866, -452701012
    .word -17784232, 28014699, 21715479, -17367275
    .word -570069656, 898005031, 696084916, -556704190
    .word 14687037, -7183921, -27790506, -22778131
    .word 470789749, -230279012, -890818574, -730147993
    .word 14928073, -11471494, 1254029, 9608771
    .word 478516105, -367716224, 40197625, 308007047
    .word -15222013, 2258922, -22015146, 4150087
    .word -487938288, 72409249, -705690676, 133030128
    .word 6819586, 20350104, -6406906, 13993740
    .word 218600333, 652318120, -205371966, 448566266
    .word 28153988, -26077663, 31337705, -4406785
    .word 902469910, -835913767, 1004523260, -141258527
    .word -9166740, 7748352, 32332350, 12245470
    .word -293837840, 248371724, 1036406387, 392525855
    .word -28574922, -28825338, -9737658, -29404450
    .word -915962857, -923989887, -312138491, -942553195
    .word 31766004, -3102479, -8103764, 3036293
    .word 1018252290, -99449284, -259764377, 97327706
    .word -29521653, 5006257, 3623378, -10651122
    .word -946310111, 160474470, 116146587, -341419379
    .word 5267113, 12171032, 19312628, 28434529
    .word 168836152, 390139761, 619062054, 911462590
    .word -27374541, -31275147, -26118427, 218793
    .word -877484907, -1002517977, -837220448, 7013362
    .word 889767, 32072639, 25017343, 33343793
    .word 28521286, 1028081408, 801925442, 1068827970
    .word 14537052, -28227670, -16898108, -29217378
    .word 465982013, -904831770, -541665145, -936556643
    .word -32044710, 26762739, 29186147, -24947527
    .word -1027186150, 857873728, 935555540, -799687506
    .word 2477413, 1640133, 16136612, 30707534
    .word 79412930, 52574104, 517255558, 984323266
    .word 12864015, 4373238, 32214187, 18684010
    .word 412353179, 140183185, 1032618698, 598911842
    .word 27725604, 20726367, 14438822, -6103845
    .word 888738154, 664379148, 462833272, -195657413
    .word -24526398, 20088182, -19239420, -10065304
    .word -786188308, 643922267, -616715388, -322641112
    .word 8726823, -5266950, 927729, 33455252
    .word 279736397, -168830927, 29738150, 1072400764
    .word 27165408, 2773133, -12021756, 5701805
    .word 870781194, 88892170, -385354752, 182770109
    .word -15692007, 27887528, -2775163, 24522737
    .word -503003842, 893928593, -88957241, 786070955
    .word 29424153, -11289165, -15852264, -28663367
    .word 943184770, -361871708, -508140845, -918797942
    .word -8384360, -10974784, 27974557, 25872222
    .word -268758821, -351794294, 896718288, 829328401
    .word 6297671, 23932265, -33409726, 16314359
    .word 201870462, 767143505, -1070941438, 522953199
    .word -27117590, 7691516, -9847352, -22609812
    .word -869248399, 246549858, -315654708, -724752564
    .word 3044056, 23391950, 15313063, -15625307
    .word 97576547, 749823826, 490856875, -500865788
    .word 23823713, -19510888, 31995320, -22445592
    .word 763663894, -625417235, 1025602964, -719488528
    .word -11313887, -9139448, 8223511, -16778994
    .word -362664166, -292963001, 263602841, -537846972
    .word 3460578, -2076495, 23962453, -6479868
    .word 110928069, -66561592, 768111175, -207710747
    .word -1679762, 33473076, -14568287, -9213011
    .word -53844402, 1072972109, -466983244, -295321047
    .word -18007118, 14094412, -20979973, 21389594
    .word -577214217, 451793285, -672508432, 685638744
    .word -18475795, -9412094, 21328764, -256285
    .word -592237556, -301702609, 683688851, -8215159
    .word 4893075, 7961484, 8805463, -18105723
    .word 156846446, 255203623, 282257185, -580374979
    .word 33464169, -13542640, -20962658, 21983163
    .word 1072686597, -434106355, -671953404, 704665468
    .word 25662975, 17783307, 17093838, -11429392
    .word 822621034, 570040005, 547939227, -366366653
    .word 19709924, -10748084, -24221284, 6179830
    .word 631797290, -344527475, -776407945, 198093095
    .word -12922860, -8247669, 16206206, -14470091
    .word -414239443, -264377221, 519486378, -463835593
    .word -20287757, 5544240, 28657324, 8435825
    .word -650319600, 177719397, 918604235, 270408520
    .word -7048227, -15044588, 32794133, 2883702
    .word -225929370, -482250968, 1051208740, 92436435
    .word 12311088, -56689, -15570449, -14804555
    .word 394629225, -1817153, -499107327, -474556763
    .word 29200116, -4534674, 3977220, -667866
    .word 936003313, -145357980, 127488915, -21408298
    .word -10695756, 5871450, -15569041, 2167335
    .word -342850112, 188208042, -499062194, 69473448
    .word -11814376, 24129992, -28987828, 27175252
    .word -378707231, 773481600, -929198468, 871096742
    .word -15956265, 20042199, 18519168, 11750471
    .word -511474574, 642448293, 593627868, 376658770
    .word -13454523, -13682028, -29702966, -25194071
    .word -431281783, -438574406, -952122060, -807590419
    .word -26546282, 16999872, -14354451, -24253953
    .word -850935246, 544927168, -460128778, -777455143
    .word -2533790, -29401365, -31438312, 15923974
    .word -81220083, -942454306, -1007748195, 510439494
    .word 763414, 20296952, -10651072, -7833432
    .word 24471068, 650614344, -341417777, -251098944
    .word 7218897, -28707126, -7306447, 28356219
    .word 231400160, -920200627, -234206556, 908952380
    .word 19428511, -29810425, 19691368, 1010339
    .word 622776658, -955566634, 631202482, 32386195
    .word -8048884, 31668210, 7624608, 11561358
    .word -258005211, 1015117525, 244405137, 370596795
    .word -16798453, -17037538, 31004444, -11330208
    .word -538470726, -546134543, 993840651, -363187332
    .word -15513930, 32212674, -32666768, 22156067
    .word -497295623, 1032570199, -1047126083, 710207868
    .word 14790697, 23105373, -14362991, 18594213
    .word 474112548, 740637663, -460402526, 596033419
    .word -11645120, 1969911, 10993889, -3722293
    .word -373281767, 63145065, 352406700, -119317286
    .word -12102892, -25398806, 16076923, 23164232
    .word -387955548, -814153155, 515342240, 742524375
    .word 13170136, 27821141, 30908846, 17684484
    .word 422165821, 891800572, 990776278, 566872255
    .word -23441380, 3517692, 28468297, -26831089
    .word -751408294, 112758845, 912545016, -860064672
    .word 7175601, 26379529, -28305048, -4838584
    .word 230012316, 845590016, -907312105, -155099749
    .word -11910437, 25390940, 24719759, 19826574
    .word -381786445, 813901012, 792386452, 635536480
    .word -16175662, 15699008, 6161025, 11130497
    .word -518507297, 503228258, 197490305, 356785640
    .word 25212874, 28267460, 3136462, 28517501
    .word 808193145, 906107230, 100538601, 914122239
    .word 4258457, 30125003, -19996523, 16875760
    .word 136503905, 965650363, -640984158, 540948785
    .word 7669805, 16887021, -4789396, 23032645
    .word 245853917, 541309754, -153523038, 738306383
    .word 22240880, -19972150, -18516074, -7646464
    .word 712926530, -640202887, -593528690, -245105726
    .word 7639165, 29726879, -18581896, 20627309
    .word 244871758, 952888586, -595638600, 661203865
    .word 30912263, -3648897, -29832082, 1572767
    .word 990885810, -116964593, -956260845, 50414701
    .word -21305636, 28509073, -10764518, -25968996
    .word -682947488, 913852081, -345054263, -832430470
    .word -18996941, -9773702, -8999955, -21453152
    .word -608942777, -313293874, -288491583, -687676081
    .word -11178995, -22618977, -26911176, -4125499
    .word -358340233, -725046346, -862631843, -132241965
    .word -29726835, 19099229, 13938490, 22306580
    .word -952887175, 612221596, 446795239, 715032529
    .word 6437801, -24425989, 32030768, -8543499
    .word 206362299, -782969719, 1026739242, -273859986
    .word 15113029, -25541862, 25257277, -11411268
    .word 484444829, -818738784, 809616474, -365785693
    .word -15236073, 18534221, -12303034, -21123018
    .word -488388978, 594110389, -394371056, -677093708
    .word 28970284, -18633891, 27569801, 26297315
    .word 928636099, -597305289, 883743923, 842954664
    .word -32163919, 9035967, 28069641, 21842335
    .word -1031007368, 289645940, 899766185, 700151257
    .word -17589476, 32944451, 1957231, 28177542
    .word -563826795, 1056027150, 62738610, 903224928
    .word -32309482, -27793185, 11828488, -15420430
    .word -1035673358, -890904449, 379159588, -494298501
    .word -11614074, 14769292, 25931206, 17851111
    .word -372286594, 473426415, 831219120, 572213447
    .word 27467839, 1293566, -10420119, -29896981
    .word 880475554, 41464974, -334014629, -958341168
    .word 11026487, -28551273, 16333459, -25723632
    .word 353451622, -915204793, 523565445, -824565381
    .word -8187098, 3011118, -8850536, -24932076
    .word -262435630, 96520727, -283701990, -799192227
    .word 9940016, -324158, -13417170, 6483707
    .word 318625032, -10390814, -430084441, 207833806
    .word -4266141, 26847788, 969757, -15309976
    .word -136750214, 860599955, 31085348, -490757922
    .word 2199941, 21955428, 8954299, -15003878
    .word 70518626, 703776428, 287028090, -480946018
    .word -32578057, -29175215, -13861348, -10058509
    .word -1044282471, -935205117, -444322470, -322423300
    .word 32425249, -32268665, -8650072, -3601065
    .word 1039384244, -1034364978, -277276160, -115431349
    .word -8448237, 15699216, 31507160, -32505753
    .word -270806384, 503234925, 1009955102, -1041964782
    .word 8600307, -20514389, 15649969, 21197207
    .word 275680954, -657584239, 501656323, 679471821
    .word -21959185, 31500329, 24376336, -26358321
    .word -703896858, 1009736136, 781378103, -844910198
    .word 11219508, 30484730, -7196691, 2705513
    .word 359638868, 977181333, -230688351, 86724626
    .word -8356026, -14575298, 17960881, -9235392
    .word -267850580, -467207980, 575732101, -296038465
    .word -5892535, 16161742, 14448057, 2441090
    .word -188883917, 518061095, 463129298, 78248604
    .word 947433, 9840250, 23600607, 18349736
    .word 30369757, 315427055, 756512280, 588196762
    .word -12739614, 31612182, -12435034, -18096135
    .word -408365532, 1013321560, -398602287, -580067638
    .word -27091420, -15825640, -78583, 14953278
    .word -868409525, -507287419, -2518961, 479324046
    .word -8350291, 13845133, 26182480, -22297844
    .word -267666746, 443802701, 839273653, -714752498
    .word 15957623, 18439177, 6484879, 2408661
    .word 511518105, 591063774, 207871374, 77209100
    .word -6905739, -11189202, 4227313, -413880
    .word -221361949, -358667416, 135505591, -13266833
    .word -17782939, -8643648, -1535266, 16616141
    .word -570028209, -277070241, -49212615, 532626755
    .word -15686483, 21051630, 5395217, -11531036
    .word -502826772, 674805382, 172942497, -369624830
    .word -25969599, -7014275, -10800856, -14368750
    .word -832449799, -224841046, -346219070, -460587129
    .word 9719886, 29487791, 15244759, -15280401
    .word 311568814, 945224672, 488667406, -489809902
    .word 2001209, 7305312, -30459706, -16629449
    .word 64148316, 234170174, -976379194, -533053340
    .word -25796538, 23827894, -16028492, -14793973
    .word -826902367, 763797915, -513789795, -474217559
    .word -2292419, -14713773, 6178404, 24676275
    .word -73482988, -471646766, 198047385, 790992582
    .word 7901696, -26302715, 6296164, -20663024
    .word 253287132, -843127760, 201822156, -662348702
    .word -3593393, -1804930, 9240686, 23894111
    .word -115185424, -57856635, 296208163, 765920487
    .word 25157211, -28259774, 26256582, 11605676
    .word 806408880, -905860857, 841648976, 372017398
    .word 15168078, 2765411, -16634767, 11717458
    .word 486209413, 88644643, -533223807, 375600546
    .word -6654789, 21266775, 18799438, 17187447
    .word -213317802, 681701808, 602611861, 550939843
    .word 8664523, 10782330, 14689345, -13241259
    .word 277739384, 345625223, 470863732, -424445653
    .word -24172620, -17677311, 16451448, -4722866
    .word -774848032, -566642326, 527347557, -151390434
    .word -12780035, 29265320, 2615515, -9117685
    .word -409661219, 938093413, 83839760, -292265393
    .word -14682120, -7868722, 12118357, -2496563
    .word -470632136, -252230158, 388451275, -80026779
    .word -623678, -17755196, -11917569, 29030851
    .word -19991861, -569138913, -382015060, 930577561
    .word 4574216, -12011384, 32276497, 27687761
    .word 146625490, -385022279, 1034616031, 887525105
    .word -10363766, 8740164, -32210869, 26830234
    .word -332208246, 280164040, -1032512340, 860037265
    .word -25235565, 12201189, 5057859, -17946100
    .word -808920500, 391106437, 162128561, -575258299
    .word -26457933, 29360899, -27104012, 31851598
    .word -848103239, 941157177, -868813159, 1020995987
    .word -15541913, 7136683, 20796921, -6794584
    .word -498192612, 228764808, 666640741, -217798900
    .word 31937879, -13324437, -18985650, -12969432
    .word 1023761706, -427111905, -608580846, -415732298
    .word -22714026, -9264546, 25373984, 5709778
    .word -728093121, -296972990, 813357491, 183025681
    .word 4480178, -27380299, -27283987, -22759703
    .word 143611123, -877669478, -874582218, -729557287
    .word -33269916, -29125437, 762144, 30320628
    .word -1066459859, -933609494, 24430359, 971921079
    .word -32935353, -5538747, 2575504, -5412974
    .word -1055735516, -177543320, 82557216, -173511694
    .word -11240511, 1357965, -17869311, -32288962
    .word -360312114, 43529270, -572796844, -1035015594
    .word -24723355, -4827668, 20681023, 13968188
    .word -792501721, -154749839, 662925656, 447747202
    .word -31846890, -91802, -27623216, -26193844
    .word -1020845073, -2942693, -885456129, -839637924
    .word -3507332, -274680, 7530636, -26041248
    .word -112426758, -8804807, 241392885, -834746492
    .word -22660619, -30129675, 9882875, 15278737
    .word -726381171, -965800123, 316793390, 489756563
    .word -29036701, -22841193, 29861366, -8299437
    .word -930765081, -732169431, 957199537, -266036632
    .word 14820020, 195423, 7101613, -10816749
    .word 475052490, 6264241, 227640647, -346728516
    .word 28832888, 530407, -10105701, 14469502
    .word 924231900, 17002080, -323936029, 463816713
    .word -17794509, 13478126, -2807776, -21724918
    .word -570399083, 432038372, -90002644, -696387481
    .word 23684979, -11042052, -9377553, 32677982
    .word 759216806, -353950555, -300595404, 1047485545
    .word -11009728, -10494913, 19259128, 1299205
    .word -352914416, -336412134, 617347123, 41645731
    .word -1342458, 4282405, -26456621, -6592613
    .word -43032197, 137271553, -848061183, -211324764
    .word -14767702, 4844280, -7427344, 32100973
    .word -473375448, 155282333, -238081883, 1028989648
    .word -31976905, 10537705, 21868497, -25317604
    .word -1025012675, 337783822, 700989874, -811550243
    .word -24064546, 2708050, -14244835, 1317969
    .word -771383743, 86805949, -456615061, 42247207
    .word -16951077, 29743279, 958443, -8373543
    .word -543363055, 953414284, 30722680, -268412084
    .word -27221013, 4950131, -25683273, -12314608
    .word -872563601, 158675363, -823271682, -394742058
    .word -10082142, 33143576, -9690743, 32601117
    .word -323180850, 1062410058, -310634641, 1045021654
    .word 18673771, -4400080, 22790217, 4304512
    .word 598583633, -141043599, 730535407, 137980188
    .word -13826272, 13602221, 27707765, -16209254
    .word -443198116, 436016210, 888166329, -519584081
    .word -10128697, 2122824, -28592026, 10142555
    .word -324673161, 68046658, -916511122, 325117376
    .word 14389391, -1845072, -27174348, 139431
    .word 461248772, -59143378, -871067764, 4469430
    .word 19026815, -11049446, -4672251, 29725775
    .word 609900381, -354187568, -149767981, 952853197
    .word -13413821, 18825025, 251060, -26931567
    .word -429977090, 603432047, 8047673, -863285473
    .word -10820595, 22051909, -11986179, -30564867
    .word -346851799, 706869106, -384214339, -979750107
    .word -26048407, -4645184, -6324158, 32812725
    .word -834975972, -148900354, -202719497, 1051804702
    .word -20099884, 18834399, 23601534, -10729903
    .word -644297373, 603732528, 756541995, -343944687
    .word 27970053, -30164146, 27692990, 30005715
    .word 896573913, -966905083, 887692720, 961826612
    .word 20937671, 14575355, -6084425, 26811445
    .word 671152451, 467209807, -195034909, 859434988
    .word 15549941, -19614167, -1790224, 18829560
    .word 498449948, -628727821, -57385238, 603577415
    .word 15228552, -13557063, 15206893, -30731789
    .word 488147894, -434568681, 487453619, -985100755
    .word -4425948, 17498685, -14209908, -2187511
    .word -141872792, 560916509, -455495484, -70120185
    .word 6287617, -28169892, 284413, -2596574
    .word 201548184, -902979709, 9116796, -83232610
    .word -11378842, 21250713, 15323752, -7972063
    .word -364746284, 681186944, 491199509, -255542731
    .word 25765127, -20894339, 8603719, -27724464
    .word 825895494, -669763453, 275790325, -888701612
    .word 10088133, 16327572, -29024624, 12631101
    .word 323372890, 523376739, -930377956, 404887172
    .word -2811119, -29380474, -7963695, 32584327
    .word -90109803, -941784649, -255274496, 1044483454
    .word 15820222, 2111353, -2236510, 17133454
    .word 507113746, 67678957, -71690837, 549209110
    .word 16887510, -32487290, -19646246, 3505778
    .word 541325429, -1041372955, -629756106, 112376945
    .word -1824590, -4298165, 2450018, 4396045
    .word -58486832, -137776736, 78534790, 140914258
    .word 281443, 8313898, 24823071, 26275297
    .word 9021594, 266500177, 795698096, 842248882
    .word 6094764, -28083530, -1123304, 20798632
    .word 195366323, -900211394, -36007263, 666695586
    .word 17929590, -2316355, 31734982, -32933274
    .word 574729074, -74250251, 1017257887, -1055668874
    .word -22224141, 1662799, -23197442, -8743635
    .word -712389965, 53300657, -743588915, -280275302
    .word -27946561, 23660659, 24687626, -29770779
    .word -895820883, 758437234, 791356436, -954295790
    .word -2461155, -29679620, -8905584, 30950989
    .word -78891784, -951373709, -285466542, 992127163
    .word -27211987, 29741120, -5715830, -26047263
    .word -872274274, 953345078, -183219677, -834939302
    .word -26779737, -32867217, 8029114, 14180483
    .word -858418595, -1053551431, 257371488, 454552272
    .word 22549493, 12701257, -389819, 6264914
    .word 722819052, 407136007, -12495563, 200820444
    .word 23332149, -32028024, -11992324, -5363286
    .word 747906918, -1026651284, -384411315, -171918956
    .word 5603308, -1743596, -28539852, 2788332
    .word 179612809, -55890587, -914838695, 89379371
    .word 32284861, -533347, 9667207, 11056223
    .word 1034884137, -17096321, 309880200, 354404803
    .word 6357419, -6514351, 27354813, 21520052
    .word 203785671, -208816092, 876852530, 689820546
    .word 26776956, -13882220, -12735633, 19203240
    .word 858329451, -444991517, -408237922, 615555646
    .word -14984280, 23946682, -31015754, 14889018
    .word -480317808, 767605639, -994203191, 477264206
    .word 4163992, 31280947, -5380028, 31093712
    .word 133475850, 1002703894, -172455617, 996702117
    .word 11320627, 12349738, 23322361, -11203777
    .word 362880215, 395868143, 747593166, -359134614
    .word -10675614, -19125297, -21807641, 25753421
    .word -342204465, -613057200, -699039149, 825520261
    .word 16644063, -29397833, -27749359, 21362360
    .word 533521788, -942341088, -889499616, 684765764
    .word -32235993, 4526188, 11630892, 20277417
    .word -1033317684, 145085963, 372825692, 649988154
    .word 23325262, 1211147, -16630446, 27301052
    .word 747686157, 38823051, -533085299, 875129233
    .word -21691331, 2128185, -18798532, 14674684
    .word -695310857, 68218503, -602582820, 470393777
    .word -12500832, -29090067, -13867971, -2469849
    .word -400711428, -932475717, -444534768, -79170468
    .word -24910, 31472743, -29317329, -17348431
    .word -798485, 1008851873, -939760550, -556100150
    .word -26485579, -23543636, 21969891, 19012691
    .word -848989425, -754686087, 704240037, 609447639
    .word -24278411, -8008874, -21437728, -20806149
    .word -778239139, -256722699, -687181668, -666936542
    .word 17410160, 29982637, -26378145, -14937197
    .word 558078860, 961086852, -845545652, -478808573
    .word 32619663, -1685659, 23752095, -23420135
    .word 1045616142, -54033429, 761368195, -750727290
    .word 27646313, 1511199, -10287131, 30829039
    .word 886196499, 48441152, -329751728, 988218083
    .word 11086260, -4355254, -10329016, -24407211
    .word 355367632, -139606712, -331094342, -782367795
    .word 4053550, 9290571, -20276364, -15958734
    .word 129935656, 297807215, -649954400, -511553718
    .word -5716432, -9396743, -9263598, 28807457
    .word -183238974, -301210536, -296942602, 923416715
    .word 19902455, 26584586, -2930229, 23025820
    .word 637968829, 852163073, -93927848, 738087609
    .word 16875482, 22342578, -23957718, -21256195
    .word 540939874, 716186437, -767959395, -681362668
    .word -15378584, 15451840, 29380086, 622241
    .word -492957137, 495305342, 941772212, 19945799
    .word -17763348, 12913567, -33254038, -4952773
    .word -569400224, 413941557, -1065950894, -158760052
    .word 28156436, 22077648, 31616935, -11738572
    .word 902548380, 707694164, 1013473916, -376277351
    .word -5296619, 14528272, 16295345, -32744925
    .word -169781960, 465700572, 522343709, -1049631388
    .word -11745213, -8828184, -6731486, 18033968
    .word -376490226, -282985502, -215776307, 578074888
    .word -31073236, -1479592, -11834690, 10757895
    .word -996045764, -47427997, -379358392, 344841964
    .word -18012108, -26451135, 17092744, 14176002
    .word -577374171, -847885330, 547904159, 454408634
    .word -8859885, -19147061, -565396, 23128125
    .word -284001670, -613754840, -18123645, 741366974
    .word 11749094, -311200, 29061473, 27118587
    .word 376614631, -9975448, 931559142, 869280358
    .word -12534071, 17798127, -20303076, 23240256
    .word -401776896, 570515057, -650810648, 744961308
    .word 1046184, -18567236, -31432418, -5051168
    .word 33535199, -595168677, -1007559264, -161914082
    .word 17773958, 14328501, -19337507, 23722239
    .word 569740325, 459296956, -619859545, 760411167
    .word -3494324, 2740352, 9887756, 5275982
    .word -112009789, 87841382, 316949850, 169120446
    .word -15969466, 20477004, 29186619, 16717406
    .word -511897730, 656385871, 935570670, 535872782
    .word 25061791, -20369742, -15574564, 27570547
    .word 803350213, -652947612, -499239233, 883767836
    .word 9735715, -21518147, 3610015, 1372635
    .word 312076209, -689759482, 115718239, 43999514
    .word -31207080, 15205707, -682136, -16373164
    .word -1000336104, 487415602, -21865720, -524838180
    .word -22615478, 3265639, -23227067, 13822996
    .word -724934186, 104679342, -744538538, 443093105
    .word 22118170, 27227848, -21771758, 24058442
    .word 708993088, 872782695, -697888927, 771188081
    .word 5519803, -17761279, -9061872, 22908155
    .word 176936074, -569333902, -290476319, 734315883
    .word -29770142, 9356482, 1390698, -13749805
    .word -954275371, 299919978, 44578519, -440746983
    .word -7006981, 27064976, -30763825, -25643743
    .word -224607239, 867561869, -986127662, -822004557
    .word 3623279, -10797674, 11996322, -9233632
    .word 116143414, -346117072, 384539470, -295982048
    .word -1959652, -186977, 5260495, -5618844
    .word -62816215, -5993507, 168624013, -180110812
    .word -16609408, -17347300, 17054279, 18815875
    .word -532410930, -556063896, 546671172, 603138746
    .word 15646570, -31538342, 557200, -2778829
    .word 501547369, -1010954635, 17860924, -89074754
    .word 15424187, 19178815, 15916951, -8790092
    .word 494418931, 614772708, 510214373, -281764471
    .word -11263771, 12941849, -31313359, -31141313
    .word -361057709, 414848131, -1003742854, -998227957
    .word 4884986, 21702086, -13508434, 3281633
    .word 156587155, 695655606, -433009889, 105192026
    .word 11916666, 29641735, 666554, 12916799
    .word 381986115, 950159313, 21366242, 414045159
    .word -30900153, -5492743, 13156041, -11991863
    .word -990497626, -176068672, 421714008, -384396538
    .word -33374060, 13621441, -10585631, -13142637
    .word -1069798172, 436632303, -339320080, -421284346
    .word -28511390, 16936958, 31999096, 15237991
    .word -913926352, 542910473, 1025724003, 488450459
    .word 12450849, 11942615, -30540390, -23091518
    .word 399109233, 382817904, -978965502, -740193544
    .word 15593103, 12474228, -16382832, -4055000
    .word 499833496, 399858642, -525148086, -129982136
    .word 26146501, 17228917, 21782442, 30532739
    .word 838120354, 552269155, 698231400, 978720251
    .word -11143333, -21934272, 14242913, -19727454
    .word -357197095, -703098277, 456553452, -632359211
    .word -7070220, 15332587, -15194673, 29196782
    .word -226634351, 491482713, -487061910, 935896442
    .word -11585618, 28945092, -562573, -17230308
    .word -371374444, 927828575, -18033154, -552313743
    .word -26029324, -4747593, -19975276, -20019407
    .word -834364271, -152183052, -640303090, -641717700
    .word 27024969, -30436737, -3639928, 17280380
    .word 866279453, -975642928, -116677094, 553918790
    .word 10432544, 8333800, -3213585, -14475361
    .word 334412909, 267138131, -103010762, -464004522
    .word -21060210, -7384823, 19254405, 1796049
    .word -675080412, -236718881, 617195729, 57571957
    .word 14487300, -22701775, -20227587, -25391623
    .word 464387224, -727700418, -648390864, -813922905
    .word -32077822, 16230464, 31539428, 21022020
    .word -1028247548, 520263963, 1010989446, 673856240
    .word 3327500, -24349745, 32562862, -15328589
    .word 106662283, -780525735, 1043795398, -491354558
    .word -692592, -30498006, 29499869, 33124103
    .word -22200885, -977606892, 945611830, 1061785856
    .word -4172862, 11692142, 12359411, -32606406
    .word -133760176, 374789047, 396178208, -1045191192
    .word 22466423, -18913498, 25100049, -29642821
    .word 720156261, -606268030, 804576565, -950194125
    .word -30396571, 12509368, -10380476, 16485988
    .word -974355416, 400985047, -332743881, 528454729
    .word 6560009, -29629005, -5693735, 4408046
    .word 210279650, -949751256, -182511426, 141298948
    .word 19853894, -18909745, -11976956, -30446023
    .word 636412217, -606147728, -383918697, -975940589
    .word -9034447, 28317159, 4555058, -13979771
    .word -289597217, 907700320, 146011385, -448118493
    .word 13537299, 31105821, 2110336, 32683164
    .word 433935150, 997090269, 67646358, 1047651653
    .word 32690246, 13537615, -6777232, 24076367
    .word 1047878665, 433945279, -217242685, 771762663
    .word 7297608, -17755986, -6640192, 5656066
    .word 233923224, -569164236, -212849898, 181303955
    .word 24406514, -7263622, 20626987, 10109636
    .word 782345452, -232833810, 661193544, 324062164
    .word -19044592, 13749947, -24721289, 32721949
    .word -610470219, 440751535, -792435496, 1048894897
    .word -33271538, 33428912, 29004844, 8164561
    .word -1066511852, 1071556441, 929743912, 261713212
    .word -3208790, 30232267, 13733974, 17879024
    .word -102857060, 969088687, 440239524, 573108192
    .word -9232710, 7537504, 3073460, -26867769
    .word -295952494, 241613037, 98519086, -861240442
    .word 17763546, -12620463, 11040928, 20571138
    .word 569406570, -404546173, 353914525, 659403316
    .word 30400497, -26072163, -27408320, -19761701
    .word 974481263, -835737466, -878567685, -633456991
    .word 5317474, 11606907, -9137756, -13633301
    .word 170450463, 372056858, -292908764, -437012473
    .word 30486759, 4604100, 10571912, -9196044
    .word 977246372, 147583416, 338880320, -294777173
    .word 4456150, -3291131, -32152877, 21582934
    .word 142840911, -105496482, -1030653419, 691836215
    .word -23888724, 30193594, 28080328, -8353653
    .word -765747808, 967849032, 900108754, -267774514
    .word 31363137, -29836220, -21470532, 10484973
    .word 1005338477, -956393487, -688233194, 336093510
    .word 16464991, -9602727, 20570534, 25672393
    .word 527781675, -307813308, 659383955, 822922926
    .word 5484742, -6728968, 2136865, 23321800
    .word 175812202, -215695593, 68496739, 747575183
    .word 27223096, -28806254, 21219666, 20117321
    .word 872630371, -923378153, 680191739, 644856312
    .word 6717332, -17189940, 18983499, -1511367
    .word 215322604, -551019756, 608511896, -48446538
    .word 10297154, 30701152, -28560150, 25524022
    .word 330073013, 984118693, -915489343, 818166926
    .word -20767066, 3620014, 16174387, -27737053
    .word -665683745, 116038755, 518466427, -889105150
    .word -5891172, -24776314, 28837797, 1996770
    .word -188840226, -794199310, 924389257, 64006024
    .word 32245655, -23382039, -9468067, -10633008
    .word 1033627398, -749506131, -303496811, -340838739
    .word -21471932, -13242163, 11724731, -14047999
    .word -688278070, -424474630, 375833680, -450305526
    .word 3864024, -18213062, 19078898, 23109374
    .word 123860442, -583815707, 611569890, 740765914
    .word 13493456, 15825326, 30742369, -12208452
    .word 432529772, 507277354, 985439895, -391339251
    .word 4420899, -33250608, 12982204, 9477237
    .word 141710948, -1065840946, 416141701, 303790753
    .word 22450555, -13703315, 22203687, 3035999
    .word 719647616, -439256756, 711734316, 97318282
    .word 24093170, 11919659, -7679146, -17857252
    .word 772301279, 382082055, -246153341, -572410296
    .word 5259724, -29218975, -28749175, 8945669
    .word 168599299, -936607834, -921548498, 286751457
    .word -481818, 26161813, -25730498, -2743228
    .word -15444570, 838611177, -824785469, -87933572
    .word -15114453, 22080464, 10659894, 28336641
    .word -484490475, 707784430, 341700564, 908324811
    .word 3349540, -10671269, -20137090, -17971368
    .word 107368770, -342065187, -645490003, -576068259
    .word -7445202, -13182732, 22019144, 19450024
    .word -238654317, -422569583, 705818831, 623466253
    .word 912690, -13168848, 23485262, 23546156
    .word 29256078, -422124534, 752814922, 754766866
    .word 7465588, 32633015, 20172932, 651392
    .word 239307786, 1046044137, 646638910, 20880228
    .word -25417731, 27892288, 10223001, -12743775
    .word -814759792, 894081173, 327696055, -408498912
    .word 22333263, 5927166, -32567554, 24623925
    .word 715887846, 189994006, -1043945800, 789314514
    .word -16957134, 2505822, -19915997, -14149098
    .word -543557211, 80323575, -638402915, -453546233
    .word -31438982, -22597540, 29094705, -18444287
    .word -1007769672, -724359188, 932624387, -591227574
    .word -19855685, -26374172, 30193241, 7933217
    .word -636469627, -845418298, 967837717, 254297531
    .word 5667776, 27372414, 2754170, 32372989
    .word 181679316, 877416726, 88284315, 1037709061
    .word 20688810, 13319143, -28614124, 29551989
    .word 663175266, 426942207, -917219468, 947282525
    .word 10947242, -24051893, 20761871, 11697808
    .word 350911441, -770978154, 665517221, 374970669
    .word 14207364, 1409801, 25705990, -4932000
    .word 455413937, 45190862, 823999871, -158094178
    .word -8509192, -22388120, -21293983, -14042125
    .word -272760283, -717646276, -682573954, -450117237
    .word -7886539, -45676, -19568915, -26158333
    .word -252801278, -1464134, -627277278, -838499626
    .word -16860028, -26983378, 32454481, 4913764
    .word -540444499, -864946263, 1040321269, 157509627
    .word -22297768, 29523019, 17719486, 6600375
    .word -714750062, 946353898, 567994237, 211573573
    .word 15410551, 6831425, 22311347, 21530731
    .word 493981832, 218979830, 715185334, 690162859
    .word 6782575, -30377886, 28665157, 23000280
    .word 217413954, -973756472, 918855320, 737268930
    .word -16793422, -27908970, 19962806, 5039167
    .word -538309458, -894615911, 639903367, 161529393
    .word 22462170, -28592857, 25153419, 25000511
    .word 720019932, -916537759, 806287328, 801385896
    .word -23765487, -6629482, -27212710, 1548233
    .word -761797473, -212506591, -872297450, 49628269
    .word 30663519, -13762324, 19998514, 14640989
    .word 982912375, -441148277, 641047979, 469313691
    .word -23378324, 19039435, 2977545, 18595382
    .word -749387048, 610304912, 95444552, 596070891
    .word -29226106, 13477931, 11114447, -5938750
    .word -936836417, 432032122, 356271161, -190365329
    .word 6056022, -9379619, -10362660, 10180219
    .word 194124457, -300661630, -332172793, 326324687
    .word 14223925, 2240624, -13236531, 12618114
    .word 455944796, 71822711, -424294098, 404470876
    .word 33013920, 4095961, -28386918, -4284471
    .word 1058253964, 131295131, -909936430, -137337778
    .word -8300363, -12564420, 12432820, 4592764
    .word -266066315, -402749727, 398531318, 147220043
    .word -20608587, -12838827, 30883017, 4487443
    .word -660603736, -411545783, 989948335, 143844001
    .word -4346790, 10997655, -1530940, 14899513
    .word -139335400, 352527419, -49073946, 477600621
    .word 24183386, -478325, -20587342, 6468270
    .word 775193133, -15332603, -659922732, 207338976
    .word -15272333, 18448044, -14405459, -30061268
    .word -489551284, 591348004, -461763828, -963607352
    .word -12734052, 7332745, -25968957, 20327738
    .word -408187244, 235049532, -832429220, 651601183
    .word 10193900, 26151329, -8759817, 3723652
    .word 326763228, 838275115, -280794012, 119360848
    .word 14868722, -23125824, -17941226, -20322357
    .word 476613622, -741293215, -575102064, -651428696
    .word 20711273, 28152109, -7661153, -20320277
    .word 663895313, 902409679, -245576579, -651362022
    .word 32821370, -8974007, 22841039, 3244908
    .word 1052081816, -287659826, 732164495, 104014814
    .word -25603122, -32945299, -14848371, 5882262
    .word -820702459, -1056054333, -475961275, 188554618
    .word 26875697, -348560, 20648659, 7870998
    .word 861494572, -11173014, 661888235, 252303114
    .word -28054884, 18737920, 546458, -28374914
    .word -899293153, 600639915, 17516591, -909551644
    .word 32918239, 19453609, 15171473, -1283066
    .word 1055186930, 623581169, 486318239, -41128399
    .word 8845289, 17164820, -16500119, -379950
    .word 283533799, 550214540, -528907695, -12179214
    .word 5079922, 14069080, 25204472, 6556075
    .word 162835785, 450981273, 807923821, 210153546
    .word 31974674, 26166591, 12378262, -11597709
    .word 1024941161, 838764335, 396782473, -371762018
    .word 30348148, -7046250, -26328875, 18072506
    .word 972803227, -225865998, -843966313, 579310215
    .word 23962146, -18731240, 25549900, 8994825
    .word 768101334, -600425789, 818996440, 288327142
    .word -19878889, 4917167, 30767963, -18307135
    .word -637213426, 157618710, 986260305, -586831197
    .word -24895745, 24176248, -30215009, 16686651
    .word -798027645, 774964326, -968535486, 534886937
    .word -3412009, -6015290, -24935775, -25932149
    .word -109371200, -192818801, -799310798, -831249348
    .word -5054560, -32494773, -15159201, 22833137
    .word -162022812, -1041612821, -485924863, 731911198
    .word -5003282, -20197391, 1713787, 26368846
    .word -160379107, -647422938, 54935066, 845247574
    .word 18563890, 4856873, -14400075, 3648590
    .word 595061422, 155685999, -461591245, 116954752
    .word 6259479, -17716645, -14043555, 3555658
    .word 200646226, -567903169, -450163075, 113975837
    .word 11999013, 13021057, 12178818, -23298284
    .word 384625730, 417387126, 390389339, -746821383
    .word -13824139, -349505, 22532418, 801089
    .word -443129743, -11203306, 722271716, 25678732
    .word 26473287, -30993535, 28155763, 22109467
    .word 848595408, -993490966, 902526807, 708714115
    .word 29927798, -29736072, 26627968, -22622745
    .word 959329000, -953183265, 853553673, -725167128
    .word 5652263, 7359460, 1436386, -13299240
    .word 181182051, 235905876, 46043038, -426304221
    .word -10016924, -1594222, 22728027, 27960425
    .word -321090302, -51102437, 728541920, 896265290
    .word 6083371, 28812413, 20379670, -16776378
    .word 195001123, 923575578, 653265851, -537763117
    .word -1564846, 2876564, 23036426, 2557286
    .word -50160795, 92207628, 738427582, 81973242
    .word -6521002, 19685666, 6125526, 23544553
    .word -209029289, 631019705, 196352392, 754715482
    .word -16164719, -29682321, 10780873, -11152296
    .word -518156522, -951460289, 345578519, -357484402
    .word 6218548, -22366914, -29152661, -28809687
    .word 199334192, -716966522, -934482153, -923488197
    .word 19283596, 23353481, -27393333, 25152619
    .word 618131440, 748590711, -878087280, 806261685
    .word 26378097, -11525504, 24750635, 8689490
    .word 845544113, -369447503, 793376176, 278539696
    .word 5321813, 7552401, 15303002, 33065030
    .word 170589548, 242090557, 490534372, 1059892284
    .word 30583341, 15618451, -20380260, 12519443
    .word 980342287, 500646021, -653284764, 401307999
    .word -18575908, -11111047, 15708811, -14516227
    .word -595446656, -356162174, 503542491, -465314472
    .word 13423937, -32780313, 15342510, 8169069
    .word 430301356, -1050765743, 491800793, 261857715
    .word 7240616, 4797432, 24728802, -29044078
    .word 232096358, 153780630, 792676324, -931001549
    .word -20796244, 21330940, 19045138, 27660841
    .word -666619040, 683758603, 610487721, 886662191
    .word -23010487, 33126778, -23675537, 13890219
    .word -737596113, 1061871602, -758914145, 445247923
    .word -7369892, 23085972, -28871856, -21755790
    .word -236240271, 740015768, -925481011, -697377076
    .word -6081146, 18467382, -30441753, 11266163
    .word -194929801, 591967879, -975803715, 361134384
    .word -5063614, 20034602, 14093615, -13034750
    .word -162313036, 642204772, 451767737, -417826052
    .word 6417003, 18547514, -30244542, -17557811
    .word 205695624, 594536493, -969482159, -562811780
    .word -22935093, -1544277, -28528368, 19788364
    .word -735179375, -49501460, -914470578, 634311667
    .word 14554360, 18705238, 6737641, 20770084
    .word 466536817, 599592301, 215973604, 665780487
    .word 21452992, -5321235, 32225344, 27079470
    .word 687670953, -170571021, 1032976333, 868026471
    .word 11305939, 21058649, 2367203, -24811101
    .word 362409395, 675030374, 75880173, -795314400
    .word 16757130, -3470839, 10270393, 21883469
    .word 537146126, -111256983, 329215195, 701469798
    .word 23850714, 8955269, 3349757, -9673330
    .word 764529405, 287059183, 107375726, -310076471
    .word 33082804, -11004086, -11372563, 28515536
    .word 1060462025, -352733563, -364545012, 914059251
    .word -9832029, -10844579, -15260962, 11222475
    .word -315163533, -347620601, -489186789, 359733974
    .word -16059989, 1514210, 9734426, 11762577
    .word -514799425, 48537669, 312034890, 377046826
    .word 29563723, 11254739, -23605293, 19376254
    .word 947658656, 360768190, -756662489, 621101572
    .word 1004486, -4461187, 8064252, 30428924
    .word 32198578, -143002371, 258497829, 975392484
    .word 18291504, -10640575, 21916407, 14124530
    .word 586330148, -341081298, 702525619, 452758711
    .word -1892855, -26177494, -773163, -11720522
    .word -60675052, -839113828, -24783570, -375698762
    .word -27925348, 1832750, 1747939, 5332569
    .word -895140904, 58748399, 56029801, 170934330
    .word -28502180, 14568993, -17486944, 23499312
    .word -913631128, 467005875, -560540154, 753265291
    .word -6112966, 22793370, 4911718, 26085226
    .word -195949784, 730636475, 157444043, 836156197
    .word 10819905, 16310945, -8016185, 32008264
    .word 346829681, 522843764, -256957052, 1026017881
    .word -15882391, 3207036, -1016163, -24287423
    .word -509106560, 102800835, -32572882, -778528017
    .word -1824947, -21067653, 30320169, 19883381
    .word -58498276, -675318996, 971906366, 637357416
    .word 3797100, -13529706, -18111012, -2065251
    .word 121715208, -433691758, -580544517, -66201168
    .word 31433744, -9226936, -10983464, 27275169
    .word 1007601769, -295767409, -352072529, 874299559
    .word 20680293, -6880963, -30002840, -14356167
    .word 662902256, -220567760, -961734455, -460183784
    .word -13306620, -1913298, -19639819, -28751029
    .word -426540785, -61330348, -629550090, -921607928
    .word -1121129, 9807449, 2112879, 11499577
    .word -35937544, 314375626, 67727873, 368616418
    .word 17868597, -1250014, -7746543, 31249352
    .word 572773957, -40068925, -248313737, 1001691124
    .word 22543253, -31185859, 26318653, 16533574
    .word 722619030, -999655869, 843638649, 529980088
    .word 11306999, -3087145, 9316381, -31199910
    .word 362443373, -98957756, 298634549, -1000106271
    .word -2029230, 16912032, -4307310, -30035386
    .word -65046523, 542111476, -138069877, -962777710
    .word -17693628, 1628592, -32692082, -12590707
    .word -567165364, 52204159, -1047937517, -403592351
    .word 23789498, -19406983, -27354985, 2068409
    .word 762567140, -622086583, -876858044, 66302397
    .word -33436286, 681784, -21366897, 11638778
    .word -1071792813, 21854437, -684911196, 373078476
    .word -14661919, 13471585, -10632037, 12457919
    .word -469984597, 431828702, -340807614, 399335861
    .word 11987071, 14290885, 3916992, -28049014
    .word 384242931, 458091184, 125558319, -899104991
    .word 27214284, -24256432, 6932720, -10450703
    .word 872347904, -777534607, 222226819, -334994992
    .word 30977809, -30150534, 11294542, 32439433
    .word 992986872, -966468754, 362044066, 1039838909
    .word -4165176, -28734161, 26434280, -4147896
    .word -133513803, -921067228, 847345047, -132959896
    .word 9973404, -29670711, 21877046, -28578169
    .word 319695277, -951088133, 701263911, -916066938
    .word 20124510, 11185378, 19333022, 4388740
    .word 645086754, 358544838, 619715779, 140680098
    .word -15334935, -11965936, -23606785, 6340270
    .word -491557978, -383565454, -756710315, 203235964
    .word 16444508, -21038508, -9771000, 20714815
    .word 527125097, -674384759, -313207262, 664008851
    .word -29350003, 6462831, 5252948, 16828257
    .word -940807908, 207164630, 168382096, 539426087
    .word -21280863, 19219439, 16352535, 11988938
    .word -682153395, 616074901, 524176922, 384302778
    .word 18507819, -25395340, 5985806, 27170246
    .word 593264078, -814042053, 191873698, 870936276
    .word 31913958, -17576648, 18953029, 22467815
    .word 1022994923, -563415596, 607535187, 720200881
    .word -4600035, 23867374, 9932644, 20294858
    .word -147453113, 765063438, 318388725, 650547221
    .word 13412840, 22355436, 24539487, 31769794
    .word 429945644, 716598597, 786607873, 1018373778
    .word -9257251, -12827611, 27203162, -16177984
    .word -296739150, -411186257, 871991391, -518581728
    .word -17811122, -10437775, 13546719, 10083175
    .word -570931609, -334580588, 434237106, 323213963
    .word -17942540, -16177122, -24357960, -14786854
    .word -575144184, -518554097, -780789065, -473989361
    .word 23045035, -17225265, -7194461, -19826220
    .word 738703542, -552152091, -230616869, -635525133
    .word 15755218, 7488222, -19803374, -32172173
    .word 505030057, 240033314, -634792810, -1031271948
    .word 31306547, 21734060, 19612535, -27017309
    .word 1003524497, 696680526, 628675507, -866033914
    .word 15425965, 28812612, 25862375, -4755741
    .word 494475924, 923581957, 829012757, -152444235
    .word -22130469, 24266669, -25614094, -13321836
    .word -709387329, 777862752, -821054165, -427028531
    .word -6270316, 7088053, -16679046, -2009999
    .word -200993604, 227205984, -534643161, -64430077
    .word 17069045, -23420751, -16164566, 17977716
    .word 547144493, -750747036, -518151617, 576271743
    .word -24335290, -30627673, -31167685, -4298478
    .word -780062383, -981763340, -999073306, -137786769
    .word 7484432, -1728989, -19097530, -3711607
    .word 239911826, -55422363, -612167135, -118974748
    .word -32224356, 3356718, 10993728, -13499711
    .word -1032944663, 107598859, 352401539, -432730275
    .word 15520854, 4998557, 7112484, 4599136
    .word 497517570, 160227648, 227989114, 147424296
    .word 30949759, 22758822, -32019603, 10183713
    .word 992087736, 729529047, -1026381350, 326436686
    .word -29403699, 11153466, -16197327, -7570826
    .word -942529121, 357521906, -519201764, -242681167
    .word -18431096, -26823491, 32967530, 17982247
    .word -590804739, -859821120, 1056766942, 576416983
    .word -30984905, 9802345, 24332499, 25819382
    .word -993214333, 314212019, 779972918, 827634626
    .word -2737805, 31772774, 31168150, -6784209
    .word -87759739, 1018469301, 999088211, -217466331
    .word 1195051, -24893425, 7986041, 24179786
    .word 38307098, -797953278, 255990792, 775077736
    .word -19109871, -17243314, 6546918, 3790796
    .word -612562723, -552730648, 209860020, 121513134
    .word -11821285, -33453519, -16661262, 28258969
    .word -378928698, -1072345213, -534073099, 905835052
    .word 30512501, 7521720, -667405, 22351199
    .word 978071526, 241107085, -21393521, 716462781
    .word 11837583, 25788173, 21986164, -17954334
    .word 379451126, 826634229, 704761664, -575522238
    .word -28891508, -32165602, 15898545, 30065316
    .word -926110951, -1031061316, 509624372, 963737109
    .word 1349636, -2453860, -9406738, -27442973
    .word 43262286, -78657944, -301530923, -879678480
    .word -5890991, -14711373, -10570086, -25319873
    .word -188834424, -471569834, -338821788, -811622975
    .word -6712415, 1517791, -22527679, 29887769
    .word -215164990, 48652458, -722119809, 958045879
    .word 3099247, -11702775, 31662381, -11154829
    .word 99345683, -375129886, 1014930678, -357565597
    .word 9427942, 10108709, -6673297, -27109022
    .word 302210613, 324032450, -213911071, -868973754
    .word 28768514, -31158600, -19090506, -9968129
    .word 922168406, -998782088, -611941982, -319526189
    .word -28801435, -11572479, 13409413, 18635786
    .word -923223681, -370953276, 429835792, 597366032
    .word 8194166, -8789206, 7659186, -10336582
    .word 262662194, -281736070, 245513527, -331336869
    .word -567483, -16554357, -9722215, 16635449
    .word -18190543, -530646282, -311643469, 533245669
    .word -3109905, 662452, 23100051, 24451640
    .word -99687323, 21234754, 740467068, 783791957
    .word 33416967, 16059345, 6329677, 30032250
    .word 1071173547, 514778781, 202896408, 962677186
    .word 1096288, 21732657, 30905445, -28265816
    .word 35141271, 696635553, 990667260, -906054532
    .word 30979231, -8727775, 5211100, 28729889
    .word 993032454, -279766913, 167040667, 920930290
    .word 1725638, 18197220, 14228882, 20405928
    .word 55314948, 583307895, 456103691, 654107546
    .word 25590703, 23557668, -2534466, 11925182
    .word 820304371, 755135880, -81241752, 382259093
    .word 30175703, -22088945, -883123, -14793574
    .word 967275540, -708056287, -28308314, -474204769
    .word 19387114, 6062949, 22266062, 23518597
    .word 621449687, 194346500, 713733733, 753883468
    .word 8111855, 14992976, 25834416, -592853
    .word 260023733, 480596557, 828116538, -19003773
    .word 11208142, 14336085, 23457982, 12938128
    .word 359274533, 459540060, 751940467, 414728855
    .word 29583364, 24088755, -28451411, 4458207
    .word 948288244, 772159757, -912003739, 142906847
    .word 1674276, -23672261, 30058140, 24866316
    .word 53668550, -758809134, 963507084, 797084305
    .word -21257338, -31897982, -1963211, 25992631
    .word -681399307, -1022482816, -62930298, 833188085
    .word 17917038, 11584653, -9598844, 28562608
    .word 574326723, 371343511, -307688839, 915568134
    .word -32141019, 8816605, -25652, 19413588
    .word -1030273314, 282614339, -822269, 622298305
    .word -13027629, -23260920, -33185455, -17114853
    .word -417597790, -745623688, -1063752481, -548612859
    .word 9243220, -5513484, -8750128, 4603460
    .word 296289390, -176733520, -280483434, 147562900
    .word -16281032, -28589285, 9991081, 3902473
    .word -521884909, -916423259, 320261910, 125092916
    .word -19836114, 12071158, -25673428, 10501627
    .word -635842283, 386938322, -822956103, 336627350
    .word 15038176, 22001376, -172619, 31392640
    .word 482045433, 705249281, -5533264, 1006284189
    .word 14793662, -1877186, -4608552, -33389339
    .word 474207590, -60172785, -147726123, -1070287937
    .word -230183, 992731, -19873435, -11370669
    .word -7378466, 31821774, -637038600, -364484301
    .word -3756674, 16342614, 31814803, 12143050
    .word -120419361, 523858907, 1019816531, 389242804
    .word 28671599, -23751813, 22235180, -1722564
    .word 919061817, -761359156, 712743817, -55216411
    .word 3574205, -8328373, 30049845, -33131872
    .word 114570357, -266964170, 963241190, -1062034889
    .word 32026932, 14876462, 6603017, 15104310
    .word 1026616280, 476861726, 211658262, 484165344
    .word 32721405, -32938866, 25176762, 13236193
    .word 1048877460, -1055848124, 807035583, 424283263
    .word -25090136, 16572202, -19458467, -33190225
    .word -804258806, 531218300, -623736891, -1063905382
    .word 17718035, 12717660, 33365847, -29162880
    .word 567947725, 407661802, 1069534907, -934809721
    .word 7774772, 22389155, 14806834, -15888677
    .word 249218611, 717679452, 474629816, -509308056
    .word 24547043, 15886762, 7323710, 16146449
    .word 786850079, 509246671, 234759918, 517570881
    .word -14058038, 23395377, -31691179, -24031722
    .word -450627324, 749933678, -1015853791, -770331577
    .word -259936, 8932680, 13261822, -29359771
    .word -8332191, 286335098, 425104795, -941121019
    .word 14817575, 4696539, 19513537, -7772678
    .word 474974116, 150546527, 625502148, -249151488
    .word 21522990, 10326279, 7498098, 15117564
    .word 689914723, 331006608, 240349887, 484590198
    .word 30402759, 18588490, 28349772, -6339642
    .word 974553771, 595849969, 908745723, -203215834
    .word -25033326, -19784812, 4102802, 6778201
    .word -802437774, -634197809, 131514418, 217273746
    .word -19505305, 24018952, 8973029, 13399285
    .word -625238273, 769922238, 287628476, 429511141
    .word -24709091, -13449852, 12674890, 16566941
    .word -792044492, -431132056, 406290819, 531049660
    .word 11870218, 19961813, -17504615, -11456695
    .word 380497234, 639871537, -561106594, -367241845
    .word -4477434, -11867061, -22732230, 20631194
    .word -143523165, -380396037, -728676646, 661328398
    .word -17498007, -31401267, -24992588, 23927701
    .word -560894776, -1006560726, -801131926, 766997207
    .word -10761702, -14605136, -29249290, 27881155
    .word -344963997, -468164431, -937579575, 893724308
    .word 33447026, -25385644, -8082752, 23488572
    .word 1072137082, -813731250, -259090842, 752921023
    .word 12685613, 23536630, -19613655, -6128376
    .word 406634542, 754461512, -628711409, -196443748
    .word -31157111, 10677751, 6724444, -713341
    .word -998734359, 342272966, 215550577, -22865989
    .word 8821469, 32656685, 30850664, 6671001
    .word 282770254, 1046802874, 988911267, 213837474
    .word -10158803, 19514984, 23764635, -23372718
    .word -325638202, 625548531, 761770162, -749207348
    .word 21345248, -3760473, -8228982, -2823905
    .word 684217242, -120541137, -263778213, -90519655
    .word 23033491, 19983857, -7203762, -5731726
    .word 738333501, 640578153, -230915011, -183729220
    .word -14877056, -15459157, -1948121, 17641602
    .word -476880767, -495539887, -62446591, 565497682
    .word 14626037, -16955284, 14718344, -30540454
    .word 468834408, -543497909, 471793288, -978967554
    .word 8565725, -4865835, -30571403, -13510656
    .word 274572436, -155973274, -979959617, -433081114
    .word -23910956, 23145329, -28139942, 15520692
    .word -766460450, 741918444, -902019668, 497512377
    .word 30950450, -8023591, 28507494, 20365799
    .word 992109886, -257194449, 913801467, 652821220
    .word -29782835, -29738919, 2112222, -19924894
    .word -954682243, -953274525, 67706813, -638688106
    .word 19196467, -15493949, -31078434, 13235198
    .word 615338539, -496655136, -996212385, 424251369
    .word 22240438, 21452364, -10987840, -29279181
    .word 712912361, 687650822, -352212801, -938537724
    .word 11929580, -27505011, 32393840, -23274011
    .word 382400070, -881667094, 1038377435, -746043317
    .word -4436462, 31744609, 7688483, -23406619
    .word -142209816, 1017566478, 246452636, -750294038
    .word -5539845, 25311628, 2051603, -33192507
    .word -177578516, 811358683, 65763684, -1063978531
    .word 17136646, 24351735, -4578791, -27243120
    .word 549311428, 780589524, -146772141, -873272236
    .word -9978010, -2522781, -32185887, -6482838
    .word -319842922, -80867192, -1031711548, -207805950
    .word -24847257, 14072389, 1232286, -29323969
    .word -796473373, 451087342, 39500657, -939973394
    .word -12339789, 202590, 1470077, -23114654
    .word -395549230, 6493978, 47122996, -740935164
    .word -20250030, -22558576, 30716551, -2834180
    .word -649110270, -723110205, 984612304, -90849018
    .word 28989058, -27384581, 4272965, -27573404
    .word 929237895, -877806737, 136968956, -883859417
    .word 29722592, -33048548, 26525178, -17112006
    .word 952751167, -1059363957, 850258762, -548521599
    .word 21231010, -4290831, -30697413, 3665172
    .word 680555368, -137541646, -983998840, 117486284
    .word -15389907, -20257708, -32084743, 12554951
    .word -493320093, -649356386, -1028469399, 402446200
    .word 4679632, 9373307, -31519637, -175126
    .word 150004577, 300459300, -1010355050, -5613626
    .word -30761077, -8200704, -2993247, -6686351
    .word -986039576, -262871768, -95947876, -214329515
    .word -29521636, -26097185, -32795960, -17769012
    .word -946309566, -836539541, -1051267304, -569581782
    .word -12244353, 7490364, 13819377, 1589452
    .word -392490050, 240101975, 442977098, 50949535
    .word -29604864, -3791365, -12706693, -17632808
    .word -948977421, -121531373, -407310257, -565215793
    .word -27953009, -25133579, -29466341, -5823218
    .word -896027572, -805651362, -944537097, -186661976
    .word 18933869, 7762451, 1773554, 22134211
    .word 606921017, 248823664, 56850884, 709507278
    .word 9765377, -31228057, -14454125, 29782434
    .word 313027018, -1001008517, -463323806, 954669389
    .word 20650523, -25235249, -31771564, 5171735
    .word 661947985, -808910371, -1018430515, 165778831
    .word -1809578, -18617831, -762790, -11252724
    .word -58005626, -596790489, -24451066, -360703599
    .word -13968609, -13343665, -27990913, -24139009
    .word -447760697, -427728255, -897242576, -773770638
    .word -10595187, 16697470, -12672475, -17907315
    .word -339626395, 535233738, -406213406, -574015054
    .word 13730676, 18482541, -18152166, 28104082
    .word 440133807, 592453797, -581863699, 900870184
    .word -4252890, 18697991, -10561865, 16933099
    .word -136325456, 599360000, -338558266, 542786774
    .word -31703622, 15068869, 14653646, -32928584
    .word -1016252649, 483029290, 469719408, -1055518537
    .word -1611827, 32532506, 25676744, 3204340
    .word -51666761, 1042822344, 823062397, 102714416
    .word -8089126, -2881203, 20024, -21422256
    .word -259295160, -92356330, 641865, -686685717
    .word 23429409, -28005730, 25396983, 30281808
    .word 751024566, -897717532, 814094719, 970676713
    .word -2300279, -10108101, 29228017, -2528527
    .word -73734939, -324012960, 936897674, -81051378
    .word -23112457, 16874161, -28410239, -21098038
    .word -740864739, 540897529, -910683979, -676292980
    .word 3699233, 132468, 23534699, -717180
    .word 118578102, 4246233, 754399614, -22989048
    .word -18431704, 17615966, -4389098, 28219785
    .word -590824229, 564675926, -140691574, 904579018
    .word -4245773, -20472568, -6849176, 20986724
    .word -136097322, -656243676, -219548834, 672724834
    .word 30549882, -19700798, -24465524, -31230773
    .word 979269766, -631504758, -784237005, -1001095578
    .word -7631709, -28163513, -9897162, -1605472
    .word -244632758, -902775231, -317251357, -51463053
    .word -25483751, -28239256, 3787136, 28338704
    .word -816876048, -905203157, 121395814, 908390940
    .word 7200763, -24422700, -15207031, -20225660
    .word 230818878, -782864291, -487458043, -648329095
    .word -24377508, 11089205, -29094183, -21991108
    .word -781415672, 355462034, -932607654, -704920143
    .word -11146948, -12616509, -8872116, 7353931
    .word -357312973, -404419428, -284393732, 235728645
    .word -27952711, 24707304, 2065857, 23096881
    .word -896018019, 791987210, 66220593, 740365454
    .word -27936789, 12411441, -7821558, -18893298
    .word -895507643, 397846019, -250718326, -605620523
    .word -11678837, 23672221, -11359757, -4290968
    .word -374362558, 758807851, -364134519, -137546038
    .word -12046301, -11291443, -1630010, 27947181
    .word -386141536, -361944728, -52249613, 895840757
    .word -15375143, -26147279, 27037082, -25363050
    .word -492846836, -838145293, 866667733, -813007004
    .word -5177103, 27239815, -21237582, 14801269
    .word -165950901, 873166295, -680766032, 474451431
    .word -11238808, -13038766, 18449682, -24161449
    .word -360257525, -417954784, 591400509, -774489948
    .word -26742911, -10158150, -32679921, 27461659
    .word -857238146, -325617270, -1047547699, 880277455
    .word -18874773, 15032832, -7650870, -28449109
    .word -605026708, 481874132, -245246960, -911929948
    .word 11519781, -32545816, -8160859, -28524402
    .word 369264053, -1043248993, -261594545, -914343449
    .word -4536408, -24052960, -32924216, 19744828
    .word -145413563, -771012357, -1055378522, 632916130
    .word -23114869, 25583900, -7010776, -6977612
    .word -740942055, 820086302, -224728887, -223665822
    .word -12913079, 23149094, 31410373, 12343265
    .word -413925915, 742039130, 1006852616, 395660652
    .word -6448502, 32946569, -19137188, 20140215
    .word -206705317, 1056095042, -613438363, 645590174
    .word 26142689, 10440291, 26383138, 11408258
    .word 837998161, 334661238, 845705701, 365689208
    .word 12386811, -11799894, 21883223, 31318952
    .word 397056509, -378243014, 701461913, 1003922136
    .word -24772242, -2779138, 14578199, 13735342
    .word -794068783, -89084659, 467300971, 440283375
    .word 7888181, -14413469, 24294550, 15627414
    .word 252853912, -462020587, 778756471, 500933328
    .word -18776201, -26098543, 8503128, 10743789
    .word -601867004, -836583071, 272565903, 344389800
    .word -2355334, -32056917, -2420410, -16733470
    .word -75499715, -1027577442, -77585712, -536387710
    .word -28706317, -29921382, 29085870, 16541989
    .word -920174694, -959123337, 932341183, 530249829
    .word 16509878, 16856551, 31986927, -19982350
    .word 529220518, 540333045, 1025333928, -640529846
    .word -4076883, 30913588, -334051, 12351479
    .word -130683590, 990928282, -10707932, 395923950
    .word -23832325, -5785827, -3462331, 5879025
    .word -763939950, -185463415, -110984261, 188450857
    .word 24322204, -7014976, -5071474, 13521470
    .word 779642914, -224863517, -162564987, 433427755
    .word 10335300, 10701461, -16374054, -13392115
    .word 331295774, 343032985, -524866709, -429281309
    .word -13270381, 9020799, 24285242, -7978620
    .word -425379152, 289159733, 778458105, -255752914
    .word -23909962, -24253612, -29495300, -22300253
    .word -766428587, -777444212, -945465371, -714829718
    .word 13061225, -6857786, 11750409, -24082588
    .word 418674702, -219824826, 376656783, -771962076
    .word 15989431, 8793474, -21851498, -14039971
    .word 512537703, 281872880, -700444975, -450048191
    .word 23313747, -6360851, -1741872, -10423471
    .word 747317046, -203895683, -55835325, -334122076
    .word -3698676, -18255776, -10908411, 11833312
    .word -118560248, -585184895, -349666722, 379314220
    .word -14243911, 20245032, 10775628, 7793291
    .word -456585443, 648950060, 345410392, 249812233
    .word -5881269, -17237392, -2957747, -21093259
    .word -188522788, -552540819, -94809931, -676139790
    .word -2188971, -6392991, 4817248, -26465467
    .word -70166985, -204925924, 154415828, -848344739
    .word 9428973, -4591190, 20517405, 21566176
    .word 302243661, -147169588, 657680917, 691299041
    .word -20442456, 7744702, -815893, -6627139
    .word -655278443, 248254724, -26153271, -212431487
    .word -6830084, -32506993, -13624194, 7187010
    .word -218936844, -1042004530, -436720550, 230378029
    .word 8484131, -18410680, -24311690, -9174450
    .word 271956958, -590150309, -779305890, -294084982
    .word 20918472, 6669806, 10437163, -32723816
    .word 670537031, 213799168, 334560970, -1048954744
    .word 15445503, -29400469, -23351872, -8120523
    .word 495102211, -942425585, -748539135, -260301583
    .word 2011571, -16279769, 12429390, -16629686
    .word 64480467, -521844424, 398421370, -533060937
    .word 28123630, -27487886, 25939059, 2407735
    .word 901496790, -881118156, 831470846, 77179417
    .word 11561359, -2802253, 20963059, 24626649
    .word 370596827, -89825605, 671966258, 789401832
    .word -20323302, -18283879, -10481469, 25485822
    .word -651458988, -586085731, -335981190, 816942434
    .word -16240513, 25265148, -8556859, -11784809
    .word -520586082, 809868777, -274288238, -377759467
    .word 24779247, 33450068, -14792121, -26566771
    .word 794293327, 1072234592, -474158194, -851592017
    .word 13122644, 9530471, 17920980, -13334330
    .word 420643475, 305497157, 574453083, -427429023
    .word -3832430, 5705576, -1936684, 19244963
    .word -122847703, 182890987, -62079981, 616893067
    .word -16714015, -1668840, 22572812, -31954022
    .word -535764084, -53494300, 723566537, -1024279166
    .word 4766820, 31166984, 12369366, 11800187
    .word 152799369, 999050835, 396497314, 378252406
    .word -31129011, -1185166, -31528010, -14599999
    .word -997833619, -37990236, -1010623445, -467999765
    .word 20646057, 27704007, 22629626, -4694482
    .word 661804828, 888045867, 725387697, -150480591
    .word 10924816, 29470726, 31481544, 20503969
    .word 350192580, 944677657, 1009133987, 657250229
    .word -29088667, 9859165, 13028516, 27957511
    .word -932430840, 316033371, 417626222, 896171882
    .word -31356107, 22648462, -32301240, 13506120
    .word -1005113132, 725991481, -1035409163, 432935714
    .word -1799030, -20853213, 1140910, 28087928
    .word -57667512, -668445168, 36571620, 900352371
    .word 8789893, 31930201, 12438758, 21789090
    .word 281758092, 1023515589, 398721659, 698444500
    .word -25654949, 33119558, 5508018, -31823344
    .word -822363763, 1061640167, 176558309, -1020090311
    .word 3483353, -21516989, -642428, 21120281
    .word 111658116, -689722362, -20592889, 677005975
    .word 12425862, -8805209, -28887895, -27904264
    .word 398308281, -282249043, -925995137, -894465061
    .word -18696111, -23933379, 2662165, 25427242
    .word -599299737, -767179214, 85335115, 815064665
    .word -14384682, -11855728, -6321294, -6304464
    .word -461097826, -380032760, -202627693, -202088211
    .word -1021552, -12640328, -13628731, -30657824
    .word -32745625, -405182941, -436865983, -982729823
    .word 20938200, 29783243, 20192258, -5252033
    .word 671169408, 954695321, 647258401, -168352766
    .word -18581858, -33410696, 25048806, -5005907
    .word -595637382, -1070972531, 802933982, -160463251
    .word 20968456, 6224308, -14290967, 31827191
    .word 672139257, 199518828, -458093812, 1020213626
    .word -16916112, 32779743, -5560681, -118716
    .word -542242259, 1050747471, -178246410, -3805415
    .word -2222831, -11124403, -8284022, 17837077
    .word -71252360, -356590298, -265542508, 571763591
    .word 2736231, 22735192, -9479388, -14534279
    .word 87709284, 728771592, -303859703, -465893125
    .word 21184225, 17052932, 580867, -6316424
    .word 679055685, 546627995, 18619564, -202471586
    .word -12139679, -1245840, -543743, -26508374
    .word -389134747, -39935128, -17429563, -849720114
    .word 14738176, -28251038, 18887420, -12274045
    .word 472428999, -905580826, 605432105, -393441820
    .word 17331537, 11717968, -14585501, 22148249
    .word 555558617, 375616894, -467535035, 709957263
    .word -28251039, -10131731, -27246519, -20437417
    .word -905580858, -324770415, -873381190, -655116919
    .word 23763695, -21061485, -19422868, 3943498
    .word 761740030, -675121282, -622595773, 126407963
    .word -31105256, -12036290, -6622560, -10198824
    .word -997072158, -385820636, -212284708, -326921066
    .word -9873642, -31981684, -1452770, 8023068
    .word -316497428, -1025165865, -46568224, 257177685
    .word -315617, 22722036, -21510723, 32194365
    .word -10117034, 728349880, -689521507, 1031983308
    .word -21836158, 4517018, 17004176, -30991241
    .word -699953255, 144792021, 545065132, -993417432
    .word 28157591, 26489527, 6954266, 10663913
    .word 902585403, 849115977, 222917471, 341829392
    .word -25546552, -633287, -13085158, 527691
    .word -818889121, -20299876, -419441869, 16915019
    .word 423017, -1783928, -5009059, -15891750
    .word 13559717, -57183421, -160564287, -509406560
    .word 33201557, 26297241, -3250303, -4153707
    .word 1064268627, 842952292, -104187750, -133146167
    .word 9705148, -20074276, -32583053, 31455585
    .word 311096390, -643476514, -1044442617, 1008301877
    .word -16060980, 17641640, -11046064, 28669466
    .word -514831191, 565498900, -354079158, 918993444
    .word -23896204, -26013432, -32587448, -8957541
    .word -765987577, -833854856, -1044583497, -287132012
    .word 21751386, 27666185, -29975615, 25945633
    .word 697235907, 886833491, -960861763, 831681574
    .word -14607083, -9800087, -21666638, 27410527
    .word -468226841, -314139639, -694519328, 878638430
    .word -13564183, 14865712, -1017078, -18174256
    .word -434796911, 476517137, -32602212, -582571789
    .word -21696063, -31035579, 23437306, -13608782
    .word -695462540, -994838677, 751277703, -436226522
    .word 27368413, -18732907, 28516647, -20898220
    .word 877288475, -600479225, 914094864, -669887858
    .word 24215471, -597413, -10523726, -22878784
    .word 776221611, -19149943, -337335728, -733374402
    .word -9924071, 26231396, 8157698, -32321735
    .word -318113919, 840841645, 261493220, -1036066125
    .word -24059920, 15646405, -9451203, 19068125
    .word -771235458, 501542080, -302956239, 611224564
    .word -3574617, -18340778, 22634854, 23648037
    .word -114583564, -587909616, 725555280, 758032639
    .word 18355756, -115454, -20003163, -3780928
    .word 588389732, -3700853, -641197002, -121196818
    .word -4628437, -10732969, 25222156, -16708789
    .word -148363533, -344042967, 808490678, -535596566
    .word 11863198, 14844017, -17473686, -13150355
    .word 380272210, 475821709, -560115172, -421531745
    .word 29838601, 4017207, -19777155, 20174599
    .word 956469810, 128770689, -633952365, 646692345
    .word -26414696, 14867407, -1387639, -14553750
    .word -846717286, 476571470, -44480464, -466517264
    .word -708039, 26700789, 30073810, 18888613
    .word -22696035, 855887934, 964009383, 605470346
    .word 16653268, 29490986, 13884012, -26567577
    .word 533816853, 945327087, 445048959, -851617853
    .word 25840625, 14366762, 29620744, 14459187
    .word 828315566, 460523404, 949486451, 463486068
    .word 13761819, -10036776, 10643160, 8510471
    .word 441132089, -321726653, 341164159, 272801281
    .word 27432338, -16812358, 17191985, 7471849
    .word 879337577, -538916448, 551085308, 239508481
    .word 16886961, -21119228, 17583131, -30664119
    .word 541307831, -676972221, 563623407, -982931608
    .word 29129771, 26639583, -22054072, -25202341
    .word 933748420, 853925989, -706938440, -807855512
    .word 21600053, 5980378, -11993556, -15093566
    .word 692384961, 191699705, -384450807, -483820947
    .word 27214125, 26261361, 12589761, 20654998
    .word 872342807, 841802166, 403562027, 662091430
    .word -16223173, 25486616, -13020247, 29872546
    .word -520030252, 816967885, -417361161, 957557909
    .word 21194659, 16257612, 23731709, 22944592
    .word 679390145, 521134186, 760714726, 735483863
    .word 31465653, 28534774, 30973827, -1163138
    .word 1008624605, 914675921, 992859230, -37284133
    .word 15050337, 7881680, -22018971, 11894716
    .word 482435251, 252645523, -705813285, 381282512
    .word -30410335, -22076687, -1008460, -13561202
    .word -974796618, -707663359, -32325964, -434701355
    .word -7716665, 25401994, -30647887, -12367901
    .word -247356004, 814255346, -982411295, -396450354
    .word 23521781, -30627144, 1318425, -5833130
    .word 753985530, -981746383, 42261824, -186979703
    .word 9756544, -6925507, -526409, 13170601
    .word 312743878, -221995608, -16873925, 422180726
    .word 22198376, -1563878, -8144437, 5936099
    .word 711564073, -50129766, -261068141, 190280351
    .word -27772990, -1213318, 1064429, 6648020
    .word -890257102, -38892642, 34120038, 213100823
    .word 20388985, -27348686, -7554883, -16619238
    .word 653564442, -876656131, -242170117, -532726029
    .word -22050662, -19326592, -28127788, 21332702
    .word -706829133, -619509667, -901630074, 683815083
    .word 11781796, 17645514, -30371199, -32893737
    .word 377662886, 565623081, -973542122, -1054401524
    .word 9380363, -27164856, 24341292, 20564725
    .word 300685478, -870763500, 780254776, 659197749
    .word -28422988, 4577485, 24633109, -3553561
    .word -911092646, 146730278, 789608906, -113908618
    .word 17285667, -27099980, -18275241, -25396949
    .word 554088264, -868683914, -585808841, -814093629
    .word -31113136, 9457497, -7720844, -13266302
    .word -997324750, 303157992, -247489961, -425248401
    .word -5097910, 27170936, 223377, 18030670
    .word -163412387, 870958393, 7160301, 577969172
    .word -9543732, -14226074, -5528896, -6182433
    .word -305922236, -456013681, -177227548, -198176534
    .word 11856778, -20234997, -32300565, -3765801
    .word 380066418, -648628390, -1035387526, -120711925
    .word -4268067, 11815926, -26572453, -8884199
    .word -136811951, 378756916, -851774152, -284781050
    .word 30971239, -23924724, -25907576, 32905090
    .word 992776272, -766901780, -830461666, 1054765442
    .word 2154995, 22414997, 26766994, -9681352
    .word 69077892, 718507812, 858010121, -310333615
    .word -21980906, 33181671, -3374285, 20056873
    .word -704593120, 1063631185, -108161965, 642918664
    .word -20090258, -31100691, -5136128, 8295535
    .word -643988813, -996925828, -164637456, 265911555
    .word 24848149, -30346371, 30654759, -28889191
    .word 796501966, -972746266, 982631575, -926036680
    .word -27691164, 2472545, 25562527, -6170448
    .word -887634188, 79256888, 819401196, -197792357
    .word -28441023, 5625970, -6881395, -26794997
    .word -911670753, 180339234, -220581607, -858907751
    .word -5461244, 28656135, -29604310, 9868445
    .word -175058978, 918566121, -948959663, 316330840
    .word 23643455, 14107740, -20198073, 8148004
    .word 757885764, 452220511, -647444799, 261182481
    .word 6582378, 16779861, 4356306, -18499276
    .word 210996683, 537874764, 139640433, -592990234
    .word 15261865, -22440017, -2900884, 15036032
    .word 489215735, -719309823, -92987200, 481976707
    .word 13555100, 17752802, 15461020, -17934344
    .word 434505757, 569062174, 495599605, -574881463
    .word -18363987, -33073031, -23278935, -11974095
    .word -588653575, -1060148754, -746201155, -383826989
.Lwntt_bottom2:
    .word 23910956, 766460450
    .word 16793422, 538309458
    .word 24172620, 774848032
    .word 16793422, 538309458
    .word -24172620, -774848032
    .word -16793422, -538309458
    .word -23910956, -766460450
    .word -16793422, -538309458
.Lwntt_crt:
    .word -939704319, -1342316543, 1744740353, 738402303
    .word 1045762, 1046401, 1047168, -189742851
    .word -16334, 0, 0, 0
.section .note.GNU-stack,"",%progbits
