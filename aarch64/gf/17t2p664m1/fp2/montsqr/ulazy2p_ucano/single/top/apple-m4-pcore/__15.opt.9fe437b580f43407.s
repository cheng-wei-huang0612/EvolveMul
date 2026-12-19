// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/m4-669-donor-order.E3vNogrJ/archive/cano/sym/__15.sym.s; SHA-256: b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: 03f8da89b9795c0aacc29edf6b65072c4ac22ab1687007ca87ea1f115fa0d2a6
// Architecture extension: slothy-related/neon_radix29_fmov.py; SHA-256: 84b3befa7f0c5675c50e612b5fc7e84447d5e2a3a3c7e4a59048b2f4d7c0c9a1
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allow_spills": false, "graph_driver_sha256": "1b5e4bf9bac862322b853d45dd1926563dfe71524b5c2fa089753dfa8964aaf2", "lowering_driver_sha256": "794187d4c2452b1aadb431a32d2d841b723529bc14ba380e2eecbfd511a21bb8", "parent_archive": "3fe40de0204f059bed56f62561abfbbbe9dd311ef5f9bc2ec9c74375d2d652f6", "parent_source_binding": "matching SHA-256", "schedule_search": {"archived_fragments": [{"archive": "__15.opt.c703712e3665c550.s", "archive_sha256": "c703712e3665c5504f8a59e4c607d1be5dc70392b6a2eaebbbe571018b0aa27f", "matched": 139, "moved": 61, "phase": "real-rows-4", "window": [274, 413]}, {"archive": "__15.opt.d703348e656af9fa.s", "archive_sha256": "d703348e656af9fa8d12da186ab097465e1da7fd0ccabc31f4d4661b6aee4f00", "matched": 169, "moved": 95, "phase": "imaginary-rows-4", "window": [815, 984]}, {"archive": "__18.opt.65c54e05f2793cdb.s", "archive_sha256": "65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0", "matched": 167, "moved": 33, "phase": "real-rows-7", "window": [413, 580]}], "narrow": false, "planner_sha256": "248ba531274de06463a0b47745da3b9a4bf3747f66e734c03b64e2b5a7c96037", "register_preferences": [[274, 0, "x20"], [275, 0, "x28"], [276, 0, "x27"], [277, 0, "x27"], [278, 0, "x21"], [279, 0, "x22"], [280, 0, "x28"], [281, 0, "x23"], [282, 0, "x21"], [283, 0, "x24"], [284, 0, "x28"], [285, 0, "x25"], [286, 0, "x26"], [287, 0, "x21"], [288, 0, "x28"], [289, 0, "x15"], [290, 0, "x21"], [291, 0, "x28"], [292, 0, "x14"], [293, 0, "x16"], [294, 0, "x21"], [295, 0, "x17"], [296, 0, "x21"], [297, 0, "x27"], [298, 0, "x14"], [299, 0, "x19"], [300, 0, "x14"], [301, 0, "x21"], [302, 0, "x19"], [303, 0, "x27"], [304, 0, "x21"], [305, 0, "x22"], [306, 0, "x23"], [307, 0, "x14"], [308, 0, "x27"], [309, 0, "x24"], [310, 0, "x14"], [311, 0, "x25"], [312, 0, "x27"], [313, 0, "x26"], [314, 0, "x14"], [315, 0, "x15"], [316, 0, "x27"], [317, 0, "x14"], [318, 0, "x28"], [319, 0, "x16"], [320, 0, "x20"], [321, 0, "x27"], [322, 0, "x17"], [323, 0, "x19"], [324, 0, "x20"], [325, 0, "x21"], [326, 0, "x27"], [327, 0, "x28"], [328, 0, "x22"], [329, 0, "x28"], [330, 0, "x23"], [331, 0, "x27"], [332, 0, "x24"], [333, 0, "x28"], [334, 0, "x25"], [335, 0, "x27"], [336, 0, "x28"], [337, 0, "x26"], [338, 0, "x15"], [339, 0, "x26"], [340, 0, "x14"], [341, 0, "x26"], [342, 0, "x16"], [343, 0, "x26"], [344, 0, "x17"], [345, 0, "x26"], [346, 0, "x19"], [347, 0, "x22"], [348, 0, "x27"], [349, 0, "x20"], [350, 0, "x26"], [351, 0, "x22"], [352, 0, "x27"], [353, 0, "x20"], [354, 0, "x27"], [355, 0, "x22"], [356, 0, "x23"], [357, 0, "x26"], [358, 0, "x24"], [359, 0, "x27"], [360, 0, "x25"], [361, 0, "x26"], [362, 0, "x28"], [363, 0, "x26"], [364, 0, "x15"], [365, 0, "x27"], [366, 0, "x14"], [367, 0, "x26"], [368, 0, "x16"], [369, 0, "x27"], [370, 0, "x17"], [371, 0, "x27"], [372, 0, "x26"], [373, 0, "x19"], [374, 0, "x20"], [375, 0, "x21"], [376, 0, "x22"], [377, 0, "x26"], [378, 0, "x27"], [379, 0, "x27"], [380, 0, "x23"], [381, 0, "x24"], [382, 0, "x26"], [383, 0, "x25"], [384, 0, "x23"], [385, 0, "x26"], [386, 0, "x28"], [387, 0, "x15"], [388, 0, "x23"], [389, 0, "x14"], [390, 0, "x27"], [391, 0, "x28"], [392, 0, "x23"], [393, 0, "x16"], [394, 0, "x23"], [395, 0, "x17"], [396, 0, "x23"], [397, 0, "x19"], [398, 0, "x23"], [399, 0, "x20"], [400, 0, "x23"], [401, 0, "x21"], [402, 0, "x27"], [403, 0, "x21"], [404, 0, "x27"], [405, 0, "x23"], [406, 0, "x24"], [407, 0, "x28"], [408, 0, "x25"], [409, 0, "x23"], [410, 0, "x28"], [411, 0, "x26"], [412, 0, "x28"], [815, 0, "x8"], [816, 0, "x10"], [817, 0, "x27"], [818, 0, "x11"], [819, 0, "x1"], [820, 0, "x12"], [821, 0, "x8"], [822, 0, "x13"], [823, 0, "x27"], [824, 0, "x26"], [825, 0, "x1"], [826, 0, "x4"], [827, 0, "x8"], [828, 0, "x3"], [829, 0, "x27"], [830, 0, "x5"], [831, 0, "x1"], [832, 0, "x28"], [833, 0, "x1"], [834, 0, "x6"], [835, 0, "x8"], [836, 0, "x27"], [837, 0, "x8"], [838, 0, "x1"], [839, 0, "x27"], [840, 0, "x9"], [841, 0, "x28"], [842, 0, "x10"], [843, 0, "x6"], [844, 0, "x11"], [845, 0, "x1"], [846, 0, "x12"], [847, 0, "x28"], [848, 0, "x13"], [849, 0, "x6"], [850, 0, "x26"], [851, 0, "x1"], [852, 0, "x4"], [853, 0, "x28"], [854, 0, "x3"], [855, 0, "x1"], [856, 0, "x6"], [857, 0, "x5"], [858, 0, "x1"], [859, 0, "x6"], [860, 0, "x28"], [861, 0, "x7"], [862, 0, "x9"], [863, 0, "x27"], [864, 0, "x1"], [865, 0, "x10"], [866, 0, "x28"], [867, 0, "x11"], [868, 0, "x28"], [869, 0, "x12"], [870, 0, "x27"], [871, 0, "x13"], [872, 0, "x1"], [873, 0, "x26"], [874, 0, "x4"], [875, 0, "x28"], [876, 0, "x27"], [877, 0, "x3"], [878, 0, "x1"], [879, 0, "x5"], [880, 0, "x9"], [881, 0, "x4"], [882, 0, "x9"], [883, 0, "x6"], [884, 0, "x9"], [885, 0, "x7"], [886, 0, "x1"], [887, 0, "x4"], [888, 0, "x7"], [889, 0, "x27"], [890, 0, "x9"], [891, 0, "x10"], [892, 0, "x4"], [893, 0, "x11"], [894, 0, "x1"], [895, 0, "x12"], [896, 0, "x27"], [897, 0, "x13"], [898, 0, "x4"], [899, 0, "x26"], [900, 0, "x1"], [901, 0, "x4"], [902, 0, "x27"], [903, 0, "x3"], [904, 0, "x28"], [905, 0, "x5"], [906, 0, "x8"], [907, 0, "x1"], [908, 0, "x6"], [909, 0, "x7"], [910, 0, "x8"], [911, 0, "x1"], [912, 0, "x27"], [913, 0, "x28"], [914, 0, "x10"], [915, 0, "x1"], [916, 0, "x11"], [917, 0, "x27"], [918, 0, "x28"], [919, 0, "x27"], [920, 0, "x13"], [921, 0, "x12"], [922, 0, "x1"], [923, 0, "x10"], [924, 0, "x26"], [925, 0, "x10"], [926, 0, "x4"], [927, 0, "x12"], [928, 0, "x3"], [929, 0, "x1"], [930, 0, "x5"], [931, 0, "x12"], [932, 0, "x6"], [933, 0, "x1"], [934, 0, "x7"], [935, 0, "x12"], [936, 0, "x8"], [937, 0, "x12"], [938, 0, "x27"], [939, 0, "x8"], [940, 0, "x1"], [941, 0, "x10"], [942, 0, "x11"], [943, 0, "x28"], [944, 0, "x12"], [945, 0, "x27"], [946, 0, "x13"], [947, 0, "x1"], [948, 0, "x26"], [949, 0, "x27"], [950, 0, "x4"], [951, 0, "x1"], [952, 0, "x3"], [953, 0, "x28"], [954, 0, "x5"], [955, 0, "x27"], [956, 0, "x6"], [957, 0, "x9"], [958, 0, "x7"], [959, 0, "x1"], [960, 0, "x8"], [961, 0, "x27"], [962, 0, "x9"], [963, 0, "x1"], [964, 0, "x28"], [965, 0, "x27"], [966, 0, "x11"], [967, 0, "x12"], [968, 0, "x1"], [969, 0, "x13"], [970, 0, "x11"], [971, 0, "x26"], [972, 0, "x28"], [973, 0, "x4"], [974, 0, "x1"], [975, 0, "x3"], [976, 0, "x11"], [977, 0, "x5"], [978, 0, "x28"], [979, 0, "x6"], [980, 0, "x28"], [981, 0, "x7"], [982, 0, "x1"], [983, 0, "x27"], [413, 0, "x28"], [414, 0, "x15"], [415, 0, "x25"], [416, 0, "x14"], [417, 0, "x28"], [418, 0, "x16"], [419, 0, "x25"], [420, 0, "x17"], [421, 0, "x28"], [422, 0, "x19"], [423, 0, "x25"], [424, 0, "x22"], [425, 0, "x20"], [426, 0, "x21"], [427, 0, "x22"], [428, 0, "x23"], [429, 0, "x25"], [430, 0, "x24"], [431, 0, "x23"], [432, 0, "x25"], [433, 0, "x27"], [434, 0, "x26"], [435, 0, "x23"], [436, 0, "x15"], [437, 0, "x27"], [438, 0, "x14"], [439, 0, "x23"], [440, 0, "x16"], [441, 0, "x27"], [442, 0, "x17"], [443, 0, "x23"], [444, 0, "x19"], [445, 0, "x27"], [446, 0, "x20"], [447, 0, "x23"], [448, 0, "x27"], [449, 0, "x21"], [450, 0, "x24"], [451, 0, "x21"], [452, 0, "x22"], [453, 0, "x23"], [454, 0, "x24"], [455, 0, "x22"], [456, 0, "x21"], [457, 0, "x24"], [458, 0, "x25"], [459, 0, "x23"], [460, 0, "x26"], [461, 0, "x21"], [462, 0, "x15"], [463, 0, "x23"], [464, 0, "x14"], [465, 0, "x21"], [466, 0, "x16"], [467, 0, "x23"], [468, 0, "x17"], [469, 0, "x21"], [470, 0, "x19"], [471, 0, "x23"], [472, 0, "x20"], [473, 0, "x21"], [474, 0, "x28"], [475, 0, "x21"], [476, 0, "x22"], [477, 0, "x23"], [478, 0, "x24"], [479, 0, "x28"], [480, 0, "x27"], [481, 0, "x28"], [482, 0, "x25"], [483, 0, "x26"], [484, 0, "x27"], [485, 0, "x15"], [486, 0, "x25"], [487, 0, "x14"], [488, 0, "x27"], [489, 0, "x16"], [490, 0, "x25"], [491, 0, "x17"], [492, 0, "x27"], [493, 0, "x19"], [494, 0, "x25"], [495, 0, "x20"], [496, 0, "x27"], [497, 0, "x21"], [498, 0, "x25"], [499, 0, "x22"], [500, 0, "x27"], [501, 0, "x25"], [502, 0, "x28"], [503, 0, "x23"], [504, 0, "x28"], [505, 0, "x25"], [506, 0, "x23"], [507, 0, "x27"], [508, 0, "x25"], [509, 0, "x28"], [510, 0, "x26"], [511, 0, "x27"], [512, 0, "x15"], [513, 0, "x14"], [514, 0, "x26"], [515, 0, "x16"], [516, 0, "x15"], [517, 0, "x17"], [518, 0, "x26"], [519, 0, "x19"], [520, 0, "x26"], [521, 0, "x20"], [522, 0, "x15"], [523, 0, "x21"], [524, 0, "x15"], [525, 0, "x22"], [526, 0, "x24"], [527, 0, "x23"], [528, 0, "x24"], [529, 0, "x25"], [530, 0, "x26"], [531, 0, "x15"], [532, 0, "x26"], [533, 0, "x28"], [534, 0, "x15"], [535, 0, "x27"], [536, 0, "x14"], [537, 0, "x28"], [538, 0, "x16"], [539, 0, "x27"], [540, 0, "x17"], [541, 0, "x28"], [542, 0, "x19"], [543, 0, "x26"], [544, 0, "x20"], [545, 0, "x27"], [546, 0, "x21"], [547, 0, "x28"], [548, 0, "x22"], [549, 0, "x27"], [550, 0, "x27"], [551, 0, "x23"], [552, 0, "x23"], [553, 0, "x28"], [554, 0, "x24"], [555, 0, "x26"], [556, 0, "x24"], [557, 0, "x28"], [558, 0, "x26"], [559, 0, "x23"], [560, 0, "x15"], [561, 0, "x28"], [562, 0, "x14"], [563, 0, "x23"], [564, 0, "x16"], [565, 0, "x23"], [566, 0, "x17"], [567, 0, "x28"], [568, 0, "x19"], [569, 0, "x28"], [570, 0, "x20"], [571, 0, "x23"], [572, 0, "x21"], [573, 0, "x28"], [574, 0, "x22"], [575, 0, "x25"], [576, 0, "x28"], [577, 0, "x23"], [578, 0, "x24"], [579, 0, "x25"]], "replay_scopes": [[274, 413], [413, 580], [815, 984]], "screened_fragments": [{"cycles": 198.492651992176, "larger_percent_change": -0.22542, "mean_percent_change": -0.254505, "plan": "real-rows-4-0", "screened": "__15.opt.15d22d49902a9e82.s"}, {"cycles": 199.169475558484, "larger_percent_change": -0.00965, "mean_percent_change": -0.013670000000000002, "plan": "imaginary-rows-4-1", "screened": "__15.opt.6f8567990e2b8fbe.s"}, {"cycles": 199.232184117408, "larger_percent_change": -0.00726, "mean_percent_change": -0.06820999999999999, "plan": "real-rows-7-2", "screened": "__15.opt.b2e6ffb0b4bea291.s"}], "strategy": "combine disjoint phase schedules screened on the same core against the incumbent"}, "schedule_sha256": "54e878818d23ba38a510cf6ae0e559c05828a3f9f909c06c87023e04d386a20d", "scope": "whole computational body and fixed callee-save restores", "selfcheck": true, "time_limit": 62, "workers": 4}
// Selfcheck passed. Exact alias order also checked at byte granularity.
// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__15

.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-80]!                                                  // @slothy:writes=["frame_0"]
    stp x21, x22, [sp, #16]                                                    // @slothy:writes=["frame_16"]
    stp x23, x24, [sp, #32]                                                    // @slothy:writes=["frame_32"]
    stp x25, x26, [sp, #48]                                                    // @slothy:writes=["frame_48"]
    stp x27, x28, [sp, #64]                                                    // @slothy:writes=["frame_64"]
        dup v30.2D, x30
slothy_zone0_begin:
        mov x26, #0x22000000
        ldp x14, x5, [x1, #88]                                  // @slothy:reads=["field_buffers"]
        ldp x3, x10, [x1, #0]                                   // @slothy:reads=["field_buffers"]
        ldp x9, x6, [x1, #16]                                   // @slothy:reads=["field_buffers"]
        ldr x12, [x1, #80]                                      // @slothy:reads=["field_buffers"]
        ldp x7, x28, [x1, #64]                                  // @slothy:reads=["field_buffers"]
        ldp x22, x16, [x1, #104]                                // @slothy:reads=["field_buffers"]
        ldp x21, x17, [x1, #136]                                // @slothy:reads=["field_buffers"]
        ldp x8, x27, [x1, #120]                                 // @slothy:reads=["field_buffers"]
        ldp x24, x15, [x1, #48]                                 // @slothy:reads=["field_buffers"]
        adds x23, x3, x14
        ldp x20, x4, [x1, #32]                                  // @slothy:reads=["field_buffers"]
        adcs x19, x10, x5
        adcs x13, x9, x22
        ldp x11, x25, [x1, #152]                                // @slothy:reads=["field_buffers"]
        adcs x2, x6, x16
        fmov d3, x23
        fmov d31, x2
        adcs x2, x20, x8
        fmov d22, x2
        adcs x2, x4, x27
        fmov d6, x2
        adcs x2, x24, x21
        fmov d21, x2
        ldr x23, [x1, #168]                                     // @slothy:reads=["field_buffers"]
        adcs x2, x15, x17
        fmov d23, x19
        adcs x19, x7, x11
        fmov d28, x2
        adcs x2, x28, x25
        fmov d7, x19
        adc x19, x12, x23
        subs x14, x3, x14
        fmov d19, x19
        sbcs x19, x10, x5
        fmov d27, x13
        sbcs x5, x9, x22
        sbcs x16, x6, x16
        sbcs x8, x20, x8
        sbcs x27, x4, x27
        extr x13, x7, x15, #63
        sbcs x22, x24, x21
        extr x21, x10, x3, #63
        fmov d2, x21
        sbcs x21, x15, x17
        sbcs x11, x7, x11
        fmov d25, x13
        extr x13, x28, x7, #63
        fmov d0, x2
        fmov d17, x13
        sbcs x13, x28, x25
        lsl x2, x3, #1
        extr x3, x12, x28, #63
        sbc x23, x12, x23
        fmov d16, x3
        extr x12, x4, x20, #63
        subs x3, x14, #2
        umov x14, v3.d[0]
        fmov d20, x12
        extr x12, x24, x4, #63
        sbcs x4, x19, xzr
        sbcs x5, x5, xzr
        extr x28, x20, x6, #63
        extr x19, x6, x9, #63
        fmov d18, x28
        sbcs x6, x16, xzr
        extr x28, x9, x10, #63
        sbcs x7, x8, xzr
        sbcs x8, x27, xzr
        fmov d24, x19
        fmov d5, x12
        sbcs x9, x22, xzr
        umulh x25, x4, x14
        extr x12, x15, x24, #63
        fmov d29, x12
        fmov d4, x2
        mov x2, #0x11000000
        fmov d1, x28
        sbcs x10, x21, xzr
        mul x15, x3, x14
        mul x17, x4, x14
        mul x22, x8, x14
        umulh x19, x15, x2
        mul x27, x5, x14
        add x28, x15, x15, lsl                         #4
        sbcs x11, x11, xzr
        umulh x16, x7, x14
        sbcs x12, x13, xzr
        mul x24, x6, x14
        umulh x21, x3, x14
        lsl x28, x28, #24
        umulh x20, x5, x14
        sbc x23, x23, xzr
        add x13, x23, x26
        mul x15, x13, x14
        umulh x26, x6, x14
        mul x23, x9, x14
        adds x15, x15, x28
        umulh x28, x8, x14
        adc x19, x19, xzr
        adds x17, x17, x21
        mul x21, x7, x14
        adcs x27, x27, x25
        mul x25, x11, x14
        adcs x20, x24, x20
        umulh x24, x9, x14
        adcs x21, x21, x26
        mul x26, x10, x14
        adcs x22, x22, x16
        umulh x16, x10, x14
        adcs x23, x23, x28
        umulh x28, x11, x14
        adcs x24, x26, x24
        mul x26, x12, x14
        adcs x25, x25, x16
        umov x16, v23.d[0]
        adcs x26, x26, x28
        umulh x28, x12, x14
        umulh x14, x13, x14
        adcs x15, x15, x28
        mul x28, x3, x16
        adc x14, x19, x14
        mul x19, x4, x16
        adds x17, x17, x28
        mul x28, x5, x16
        adcs x19, x27, x19
        mul x27, x6, x16
        adcs x20, x20, x28
        adcs x21, x21, x27
        mul x27, x7, x16
        mul x28, x8, x16
        adcs x22, x22, x27
        mul x27, x9, x16
        adcs x28, x23, x28
        mul x23, x10, x16
        adcs x24, x24, x27
        umulh x27, x17, x2
        adcs x25, x25, x23
        add x17, x17, x17, lsl                 #4
        mul x23, x11, x16
        lsl x17, x17, #24
        adcs x26, x26, x23
        mul x23, x12, x16
        adcs x15, x15, x23
        mul x23, x13, x16
        adcs x14, x14, x23
        umulh x23, x3, x16
        adc x27, x27, xzr
        adds x14, x14, x17
        adc x17, x27, xzr
        umulh x27, x4, x16
        adds x19, x19, x23
        umulh x23, x5, x16
        adcs x20, x20, x27
        umulh x27, x6, x16
        adcs x21, x21, x23
        umulh x23, x7, x16
        adcs x22, x22, x27
        umulh x27, x8, x16
        adcs x23, x28, x23
        umulh x28, x10, x16
        adcs x24, x24, x27
        umulh x27, x9, x16
        adcs x25, x25, x27
        umulh x27, x11, x16
        adcs x26, x26, x28
        umulh x28, x12, x16
        umulh x16, x13, x16
        adcs x15, x15, x27
        adcs x14, x14, x28
        adc x16, x17, x16
        umov x17, v27.d[0]
        mul x27, x4, x17
        mul x28, x3, x17
        adds x19, x19, x28
        mul x28, x5, x17
        adcs x20, x20, x27
        mul x27, x6, x17
        adcs x21, x21, x28
        mul x28, x7, x17
        adcs x22, x22, x27
        mul x27, x8, x17
        adcs x23, x23, x28
        adcs x24, x24, x27
        mul x28, x10, x17
        mul x27, x9, x17
        adcs x25, x25, x27
        mul x27, x11, x17
        adcs x26, x26, x28
        mul x28, x12, x17
        adcs x15, x15, x27
        mul x27, x13, x17
        adcs x14, x14, x28
        add x28, x19, x19, lsl                   #4
        umulh x19, x19, x2
        lsl x28, x28, #24
        adcs x16, x16, x27
        umulh x27, x3, x17
        adc x19, x19, xzr
        adds x16, x16, x28
        umulh x28, x4, x17
        adc x19, x19, xzr
        adds x20, x20, x27
        adcs x28, x21, x28
        umulh x21, x5, x17
        umulh x27, x6, x17
        adcs x22, x22, x21
        umulh x21, x7, x17
        adcs x23, x23, x27
        umulh x27, x8, x17
        adcs x24, x24, x21
        umulh x21, x9, x17
        adcs x25, x25, x27
        umulh x27, x10, x17
        adcs x26, x26, x21
        umulh x21, x11, x17
        adcs x15, x15, x27
        umulh x27, x13, x17
        umulh x17, x12, x17
        adcs x14, x14, x21
        adcs x16, x16, x17
        adc x17, x19, x27
        umov x19, v31.d[0]
        mul x27, x3, x19
        adds x20, x20, x27
        mul x21, x4, x19
        mul x27, x5, x19
        adcs x21, x28, x21
        mul x28, x6, x19
        adcs x22, x22, x27
        mul x27, x7, x19
        adcs x23, x23, x28
        mul x28, x8, x19
        adcs x24, x24, x27
        mul x27, x9, x19
        adcs x25, x25, x28
        mul x28, x10, x19
        adcs x26, x26, x27
        mul x27, x11, x19
        adcs x15, x15, x28
        mul x28, x12, x19
        adcs x14, x14, x27
        mul x27, x13, x19
        adcs x16, x16, x28
        adcs x17, x17, x27
        umulh x27, x3, x19
        add x28, x20, x20, lsl                     #4
        umulh x20, x20, x2
        lsl x28, x28, #24
        adc x20, x20, xzr
        adds x17, x17, x28
        umulh x28, x4, x19
        adc x20, x20, xzr
        adds x21, x21, x27
        umulh x27, x5, x19
        adcs x22, x22, x28
        umulh x28, x6, x19
        adcs x23, x23, x27
        umulh x27, x7, x19
        adcs x24, x24, x28
        umulh x28, x8, x19
        adcs x25, x25, x27
        umulh x27, x9, x19
        adcs x26, x26, x28
        umulh x28, x10, x19
        adcs x15, x15, x27
        umulh x27, x11, x19
        adcs x14, x14, x28
        umulh x28, x12, x19
        adcs x16, x16, x27
        umulh x27, x13, x19
        adcs x17, x17, x28
        adc x19, x20, x27
        umov x20, v22.d[0]
        mul x27, x3, x20
        mul x28, x4, x20
        adds x27, x21, x27
        mul x21, x5, x20
        adcs x22, x22, x28
        mul x28, x6, x20
        adcs x23, x23, x21
        mul x21, x7, x20
        adcs x24, x24, x28
        mul x28, x8, x20
        adcs x25, x25, x21
        mul x21, x9, x20
        adcs x26, x26, x28
        mul x28, x10, x20
        adcs x15, x15, x21
        mul x21, x11, x20
        adcs x28, x14, x28
        mul x14, x12, x20
        adcs x16, x16, x21
        add x21, x27, x27, lsl                     #4
        umulh x27, x27, x2
        adcs x17, x17, x14
        lsl x14, x21, #24
        mul x21, x13, x20
        adcs x19, x19, x21
        adc x21, x27, xzr
        umulh x27, x4, x20
        adds x19, x19, x14
        umulh x14, x3, x20
        adc x21, x21, xzr
        adds x22, x22, x14
        umulh x14, x5, x20
        adcs x23, x23, x27
        umulh x27, x6, x20
        adcs x24, x24, x14
        umulh x14, x7, x20
        adcs x25, x25, x27
        umulh x27, x8, x20
        adcs x26, x26, x14
        umulh x14, x9, x20
        adcs x15, x15, x27
        umulh x27, x10, x20
        adcs x14, x28, x14
        umulh x28, x11, x20
        adcs x16, x16, x27
        umulh x27, x13, x20
        umulh x20, x12, x20
        adcs x17, x17, x28
        adcs x19, x19, x20
        adc x20, x21, x27
        umov x21, v6.d[0]
        mul x28, x3, x21
        mul x27, x4, x21
        adds x22, x22, x28
        mul x28, x5, x21
        adcs x23, x23, x27
        mul x27, x6, x21
        adcs x24, x24, x28
        mul x28, x7, x21
        adcs x25, x25, x27
        mul x27, x8, x21
        adcs x28, x26, x28
        mul x26, x9, x21
        adcs x15, x15, x27
        umulh x27, x22, x2
        add x22, x22, x22, lsl                     #4
        lsl x22, x22, #24
        adcs x14, x14, x26
        mul x26, x10, x21
        adcs x16, x16, x26
        mul x26, x11, x21
        adcs x17, x17, x26
        mul x26, x12, x21
        adcs x19, x19, x26
        mul x26, x13, x21
        adcs x20, x20, x26
        umulh x26, x3, x21
        adc x27, x27, xzr
        adds x20, x20, x22
        adc x22, x27, xzr
        umulh x27, x4, x21
        adds x23, x23, x26
        umulh x26, x5, x21
        adcs x24, x24, x27
        umulh x27, x6, x21
        adcs x25, x25, x26
        umulh x26, x7, x21
        adcs x28, x28, x27
        umulh x27, x9, x21
        adcs x15, x15, x26
        umulh x26, x8, x21
        adcs x14, x14, x26
        umulh x26, x10, x21
        adcs x16, x16, x27
        umulh x27, x11, x21
        adcs x17, x17, x26
        umulh x26, x12, x21
        adcs x19, x19, x27
        umulh x27, x13, x21
        adcs x20, x20, x26
        adc x21, x22, x27
        umov x22, v21.d[0]
        mul x27, x3, x22
        mul x26, x4, x22
        adds x27, x23, x27
        mul x23, x5, x22
        adcs x24, x24, x26
        mul x26, x6, x22
        adcs x25, x25, x23
        mul x23, x7, x22
        adcs x26, x28, x26
        mul x28, x8, x22
        adcs x15, x15, x23
        mul x23, x9, x22
        adcs x14, x14, x28
        adcs x16, x16, x23
        mul x23, x10, x22
        adcs x17, x17, x23
        mul x23, x11, x22
        adcs x19, x19, x23
        mul x23, x12, x22
        adcs x20, x20, x23
        mul x23, x13, x22
        adcs x21, x21, x23
        add x23, x27, x27, lsl                       #4
        lsl x28, x23, #24
        umulh x23, x3, x22
        umulh x27, x27, x2
        adc x27, x27, xzr
        adds x21, x21, x28
        umulh x28, x4, x22
        adc x27, x27, xzr
        adds x24, x24, x23
        umulh x23, x6, x22
        adcs x25, x25, x28
        umulh x28, x5, x22
        adcs x26, x26, x28
        umulh x28, x7, x22
        adcs x15, x15, x23
        umulh x23, x8, x22
        adcs x14, x14, x28
        umulh x28, x9, x22
        adcs x16, x16, x23
        umulh x23, x10, x22
        adcs x17, x17, x28
        umulh x28, x11, x22
        adcs x19, x19, x23
        umulh x23, x12, x22
        umulh x22, x13, x22
        adcs x20, x20, x28
        umov x30, v28.d[0]
        adcs x21, x21, x23
        adc x22, x27, x22
        mul x23, x3, x30
        mul x28, x4, x30
        adds x24, x24, x23
        mul x23, x5, x30
        adcs x25, x25, x28
        mul x27, x6, x30
        adcs x26, x26, x23
        mul x23, x7, x30
        adcs x15, x15, x27
        mul x27, x8, x30
        adcs x14, x14, x23
        mul x23, x9, x30
        adcs x16, x16, x27
        mul x27, x10, x30
        adcs x17, x17, x23
        mul x23, x11, x30
        adcs x19, x19, x27
        mul x27, x12, x30
        adcs x20, x20, x23
        mul x23, x13, x30
        adcs x27, x21, x27
        add x21, x24, x24, lsl                     #4
        umulh x24, x24, x2
        lsl x21, x21, #24
        adcs x22, x22, x23
        umulh x23, x3, x30
        adc x24, x24, xzr
        adds x22, x22, x21
        umulh x21, x4, x30
        adc x24, x24, xzr
        adds x25, x25, x23
        umulh x23, x5, x30
        adcs x26, x26, x21
        umulh x21, x6, x30
        adcs x15, x15, x23
        umulh x23, x7, x30
        adcs x14, x14, x21
        umulh x21, x8, x30
        adcs x16, x16, x23
        umulh x23, x9, x30
        adcs x17, x17, x21
        umulh x21, x10, x30
        adcs x19, x19, x23
        umulh x23, x12, x30
        adcs x20, x20, x21
        umulh x21, x11, x30
        umulh x28, x13, x30
        adcs x21, x27, x21
        adcs x22, x22, x23
        adc x23, x24, x28
        umov x24, v7.d[0]
        mul x28, x3, x24
        mul x27, x4, x24
        adds x28, x25, x28
        mul x25, x5, x24
        adcs x26, x26, x27
        mul x27, x6, x24
        adcs x15, x15, x25
        mul x25, x7, x24
        adcs x14, x14, x27
        mul x27, x8, x24
        adcs x16, x16, x25
        mul x25, x9, x24
        adcs x17, x17, x27
        mul x27, x10, x24
        adcs x19, x19, x25
        mul x25, x11, x24
        adcs x20, x20, x27
        mul x27, x12, x24
        adcs x21, x21, x25
        add x25, x28, x28, lsl                   #4
        adcs x22, x22, x27
        lsl x27, x25, #24
        umulh x25, x28, x2
        mul x28, x13, x24
        adcs x23, x23, x28
        umulh x28, x3, x24
        adc x25, x25, xzr
        adds x23, x23, x27
        umulh x27, x4, x24
        adc x25, x25, xzr
        adds x28, x26, x28
        umulh x26, x5, x24
        adcs x27, x15, x27
        umulh x15, x6, x24
        adcs x14, x14, x26
        umulh x26, x7, x24
        adcs x16, x16, x15
        umulh x15, x8, x24
        adcs x17, x17, x26
        umulh x26, x9, x24
        adcs x19, x19, x15
        umulh x15, x10, x24
        adcs x20, x20, x26
        umulh x26, x11, x24
        adcs x21, x21, x15
        umulh x15, x12, x24
        umulh x24, x13, x24
        adcs x22, x22, x26
        adcs x23, x23, x15
        adc x24, x25, x24
        umov x25, v0.d[0]
        mul x26, x3, x25
        mul x15, x4, x25
        adds x26, x28, x26
        mul x28, x5, x25
        adcs x15, x27, x15
        mul x27, x6, x25
        adcs x14, x14, x28
        mul x28, x7, x25
        adcs x16, x16, x27
        mul x27, x8, x25
        adcs x17, x17, x28
        mul x28, x9, x25
        adcs x19, x19, x27
        mul x27, x10, x25
        adcs x20, x20, x28
        mul x28, x11, x25
        adcs x21, x21, x27
        mul x27, x12, x25
        adcs x22, x22, x28
        mul x28, x13, x25
        adcs x27, x23, x27
        add x23, x26, x26, lsl                 #4
        umulh x26, x26, x2
        adcs x24, x24, x28
        umulh x28, x3, x25
        lsl x23, x23, #24
        adc x26, x26, xzr
        adds x24, x24, x23
        umulh x23, x4, x25
        adc x26, x26, xzr
        adds x15, x15, x28
        umulh x28, x5, x25
        adcs x14, x14, x23
        umulh x23, x6, x25
        adcs x16, x16, x28
        umulh x28, x7, x25
        adcs x17, x17, x23
        umulh x23, x8, x25
        adcs x19, x19, x28
        umulh x28, x9, x25
        adcs x20, x20, x23
        umulh x23, x10, x25
        adcs x21, x21, x28
        umulh x28, x11, x25
        adcs x22, x22, x23
        adcs x23, x27, x28
        umulh x28, x12, x25
        umulh x25, x13, x25
        adcs x24, x24, x28
        adc x25, x26, x25
        umov x26, v19.d[0]
        mul x27, x4, x26
        mul x28, x3, x26
        umulh x4, x4, x26
        mul x13, x13, x26
        umulh x3, x3, x26
        adds x15, x15, x28
        adcs x14, x14, x27
        mul x27, x5, x26
        umulh x5, x5, x26
        mul x28, x6, x26
        umulh x6, x6, x26
        adcs x16, x16, x27
        umulh x27, x15, x2
        mul x2, x7, x26
        umulh x7, x7, x26
        adcs x17, x17, x28
        add x28, x15, x15, lsl                     #4
        mul x15, x8, x26
        umulh x8, x8, x26
        adcs x19, x19, x2
        mul x2, x9, x26
        umulh x9, x9, x26
        adcs x20, x20, x15
        lsl x15, x28, #24
        mul x28, x10, x26
        umulh x10, x10, x26
        adcs x21, x21, x2
        mul x2, x11, x26
        umulh x11, x11, x26
        adcs x22, x22, x28
        mul x28, x12, x26
        umulh x12, x12, x26
        adcs x23, x23, x2
        adcs x24, x24, x28
        umov x30, v4.d[0]
        mov x2, #0x11000000
        adcs x28, x25, x13
        adc x26, x27, xzr
        adds x13, x28, x15
        adc x15, x26, xzr
        adds x27, x14, x3
        adcs x4, x16, x4
        adcs x5, x17, x5
        and x26, x27, x4
        and x14, x26, x5
        adcs x6, x19, x6
        and x17, x14, x6
        adcs x7, x20, x7
        and x26, x17, x7
        adcs x8, x21, x8
        adcs x9, x22, x9
        and x26, x26, x8
        and x26, x26, x9
        adcs x10, x23, x10
        ldp x19, x20, [x1, #120]                                // @slothy:reads=["field_buffers"]
        and x26, x26, x10
        adcs x11, x24, x11
        ldp x23, x24, [x1, #152]                                // @slothy:reads=["field_buffers"]
        ldp x16, x17, [x1, #104]                                // @slothy:reads=["field_buffers"]
        and x26, x26, x11
        adcs x12, x13, x12
        ldp x21, x22, [x1, #136]                                // @slothy:reads=["field_buffers"]
        and x26, x26, x12
        adc x13, x15, xzr
        ldp x14, x15, [x1, #88]                                 // @slothy:reads=["field_buffers"]
        adds x26, x26, #1
        adc x26, x13, xzr
        subs x26, x26, x2
        csel x13, x26, x13, cs
        mov x2, #0x11000000
        ldr x25, [x1, #168]                                     // @slothy:reads=["field_buffers"]
        adcs x28, x27, xzr
        str x13, [x0, #80]                                      // @slothy:writes=["field_buffers"]
        adcs x4, x4, xzr
        adcs x5, x5, xzr
        adcs x6, x6, xzr
        adcs x7, x7, xzr
        adcs x8, x8, xzr
        stp x5, x6, [x0, #16]                                   // @slothy:writes=["field_buffers"]
        mul x27, x25, x30
        umulh x1, x19, x30
        stp x7, x8, [x0, #32]                                   // @slothy:writes=["field_buffers"]
        stp x28, x4, [x0, #0]                                   // @slothy:writes=["field_buffers"]
        mul x6, x14, x30
        umulh x8, x15, x30
        mul x7, x16, x30
        mul x26, x20, x30
        umulh x13, x17, x30
        adcs x9, x9, xzr
        umulh x5, x6, x2
        mul x28, x17, x30
        adcs x10, x10, xzr
        stp x9, x10, [x0, #48]                                  // @slothy:writes=["field_buffers"]
        add x10, x6, x6, lsl                         #4
        mul x9, x15, x30
        umulh x6, x14, x30
        adcs x11, x11, xzr
        adc x4, x12, xzr
        lsl x12, x10, #24
        stp x11, x4, [x0, #64]                                  // @slothy:writes=["field_buffers"]
        adds x4, x27, x12
        umulh x12, x16, x30
        umulh x11, x20, x30
        mul x27, x19, x30
        adc x5, x5, xzr
        adds x6, x9, x6
        adcs x7, x7, x8
        adcs x8, x28, x12
        mul x28, x21, x30
        mul x12, x22, x30
        adcs x9, x27, x13
        mul x13, x23, x30
        umulh x27, x21, x30
        adcs x10, x26, x1
        umulh x1, x22, x30
        mul x26, x24, x30
        adcs x28, x28, x11
        umulh x11, x23, x30
        adcs x12, x12, x27
        umulh x27, x24, x30
        umulh x3, x25, x30
        adcs x13, x13, x1
        adcs x26, x26, x11
        adcs x4, x4, x27
        adc x3, x5, x3
        umov x5, v2.d[0]
        mul x27, x16, x5
        mul x1, x15, x5
        mul x11, x14, x5
        adds x6, x6, x11
        mul x11, x17, x5
        adcs x7, x7, x1
        mul x1, x19, x5
        adcs x8, x8, x27
        mul x27, x21, x5
        adcs x9, x9, x11
        mul x11, x20, x5
        adcs x1, x10, x1
        mul x10, x22, x5
        adcs x11, x28, x11
        mul x28, x23, x5
        adcs x12, x12, x27
        umov x27, v1.d[0]
        adcs x13, x13, x10
        umulh x10, x6, x2
        add x6, x6, x6, lsl                       #4
        adcs x26, x26, x28
        mul x28, x24, x5
        lsl x6, x6, #24
        adcs x4, x4, x28
        mul x28, x25, x5
        adcs x3, x3, x28
        adc x28, x10, xzr
        adds x3, x3, x6
        umulh x6, x15, x5
        umulh x10, x14, x5
        adc x28, x28, xzr
        adds x7, x7, x10
        umulh x10, x17, x5
        adcs x8, x8, x6
        umulh x6, x16, x5
        adcs x9, x9, x6
        umulh x6, x19, x5
        adcs x10, x1, x10
        umulh x1, x20, x5
        adcs x11, x11, x6
        umulh x6, x21, x5
        adcs x12, x12, x1
        umulh x1, x23, x5
        adcs x13, x13, x6
        umulh x6, x22, x5
        adcs x26, x26, x6
        umulh x6, x24, x5
        umulh x5, x25, x5
        adcs x4, x4, x1
        adcs x3, x3, x6
        adc x5, x28, x5
        mul x6, x14, x27
        mul x28, x15, x27
        mul x1, x16, x27
        adds x7, x7, x6
        mul x6, x17, x27
        adcs x8, x8, x28
        mul x28, x21, x27
        adcs x9, x9, x1
        mul x1, x19, x27
        adcs x10, x10, x6
        mul x6, x20, x27
        adcs x11, x11, x1
        mul x1, x22, x27
        adcs x12, x12, x6
        mul x6, x23, x27
        adcs x13, x13, x28
        mul x28, x24, x27
        adcs x26, x26, x1
        mul x1, x25, x27
        adcs x6, x4, x6
        add x4, x7, x7, lsl                         #4
        umulh x7, x7, x2
        adcs x3, x3, x28
        umov x28, v24.d[0]
        adcs x1, x5, x1
        umulh x5, x14, x27
        lsl x4, x4, #24
        adc x7, x7, xzr
        adds x4, x1, x4
        umulh x1, x15, x27
        adc x7, x7, xzr
        adds x8, x8, x5
        umulh x5, x16, x27
        adcs x9, x9, x1
        umulh x1, x17, x27
        adcs x10, x10, x5
        umulh x5, x19, x27
        adcs x11, x11, x1
        umulh x1, x20, x27
        adcs x12, x12, x5
        umulh x5, x21, x27
        adcs x1, x13, x1
        umulh x13, x22, x27
        adcs x26, x26, x5
        umulh x5, x23, x27
        adcs x6, x6, x13
        umulh x13, x24, x27
        umulh x27, x25, x27
        adcs x3, x3, x5
        adcs x5, x4, x13
        adc x7, x7, x27
        mul x4, x15, x28
        mul x27, x14, x28
        mul x13, x16, x28
        adds x8, x8, x27
        mul x27, x17, x28
        adcs x9, x9, x4
        mul x4, x19, x28
        adcs x13, x10, x13
        mul x10, x20, x28
        adcs x11, x11, x27
        mul x27, x21, x28
        adcs x12, x12, x4
        mul x4, x22, x28
        adcs x10, x1, x10
        mul x1, x23, x28
        adcs x26, x26, x27
        adcs x4, x6, x4
        adcs x3, x3, x1
        mul x6, x24, x28
        add x1, x8, x8, lsl                         #4
        umulh x8, x8, x2
        mul x27, x25, x28
        adcs x5, x5, x6
        lsl x6, x1, #24
        adcs x1, x7, x27
        umulh x7, x14, x28
        adc x27, x8, xzr
        adds x8, x1, x6
        umulh x1, x15, x28
        adc x27, x27, xzr
        adds x9, x9, x7
        umulh x6, x17, x28
        umulh x7, x16, x28
        adcs x13, x13, x1
        umulh x1, x19, x28
        adcs x11, x11, x7
        umulh x7, x20, x28
        adcs x12, x12, x6
        umulh x6, x21, x28
        adcs x10, x10, x1
        umulh x1, x22, x28
        adcs x26, x26, x7
        umulh x7, x23, x28
        adcs x4, x4, x6
        umulh x6, x24, x28
        adcs x3, x3, x1
        umulh x1, x25, x28
        adcs x5, x5, x7
        adcs x6, x8, x6
        umov x8, v18.d[0]
        mul x28, x15, x8
        adc x7, x27, x1
        mul x27, x16, x8
        mul x1, x14, x8
        adds x9, x9, x1
        mul x1, x17, x8
        adcs x28, x13, x28
        mul x13, x19, x8
        adcs x11, x11, x27
        adcs x12, x12, x1
        mul x27, x21, x8
        adcs x13, x10, x13
        mul x10, x20, x8
        mul x1, x22, x8
        adcs x26, x26, x10
        adcs x4, x4, x27
        mul x27, x23, x8
        adcs x3, x3, x1
        adcs x5, x5, x27
        umulh x27, x9, x2
        mul x10, x24, x8
        add x9, x9, x9, lsl                           #4
        mul x1, x25, x8
        lsl x9, x9, #24
        adcs x6, x6, x10
        adcs x7, x7, x1
        adc x27, x27, xzr
        umulh x10, x15, x8
        adds x7, x7, x9
        umulh x1, x14, x8
        adc x9, x27, xzr
        umulh x27, x16, x8
        adds x28, x28, x1
        umulh x1, x17, x8
        adcs x11, x11, x10
        umulh x10, x19, x8
        adcs x12, x12, x27
        umulh x27, x20, x8
        adcs x13, x13, x1
        umulh x1, x21, x8
        adcs x26, x26, x10
        umulh x10, x22, x8
        adcs x4, x4, x27
        umulh x27, x23, x8
        adcs x3, x3, x1
        umulh x1, x24, x8
        adcs x5, x5, x10
        umulh x8, x25, x8
        adcs x6, x6, x27
        adcs x7, x7, x1
        adc x8, x9, x8
        umov x9, v20.d[0]
        mul x1, x14, x9
        mul x27, x15, x9
        mul x10, x16, x9
        adds x28, x28, x1
        mul x1, x17, x9
        adcs x11, x11, x27
        mul x27, x19, x9
        adcs x12, x12, x10
        add x10, x28, x28, lsl                       #4
        adcs x13, x13, x1
        adcs x26, x26, x27
        umulh x27, x28, x2
        mul x1, x20, x9
        lsl x10, x10, #24
        mul x28, x21, x9
        adcs x4, x4, x1
        mul x1, x22, x9
        adcs x3, x3, x28
        mul x28, x23, x9
        adcs x5, x5, x1
        mul x1, x24, x9
        adcs x28, x6, x28
        mul x6, x25, x9
        adcs x7, x7, x1
        umulh x1, x14, x9
        adcs x8, x8, x6
        adc x27, x27, xzr
        umulh x6, x15, x9
        adds x10, x8, x10
        adc x27, x27, xzr
        umulh x8, x16, x9
        adds x11, x11, x1
        umulh x1, x17, x9
        adcs x12, x12, x6
        umulh x6, x19, x9
        adcs x13, x13, x8
        umulh x8, x20, x9
        adcs x26, x26, x1
        umulh x1, x21, x9
        adcs x6, x4, x6
        umulh x4, x22, x9
        adcs x3, x3, x8
        umulh x8, x23, x9
        adcs x5, x5, x1
        umulh x1, x25, x9
        umulh x9, x24, x9
        adcs x28, x28, x4
        adcs x8, x7, x8
        adcs x9, x10, x9
        adc x27, x27, x1
        umov x4, v5.d[0]
        mul x10, x14, x4
        mul x7, x15, x4
        mul x1, x16, x4
        adds x10, x11, x10
        mul x11, x17, x4
        adcs x12, x12, x7
        mul x7, x19, x4
        adcs x13, x13, x1
        adcs x26, x26, x11
        mul x1, x20, x4
        adcs x6, x6, x7
        mul x11, x21, x4
        mul x7, x22, x4
        adcs x3, x3, x1
        mul x1, x23, x4
        adcs x5, x5, x11
        mul x11, x24, x4
        adcs x7, x28, x7
        umulh x28, x10, x2
        adcs x8, x8, x1
        add x1, x10, x10, lsl                         #4
        lsl x10, x1, #24
        umov x1, v29.d[0]
        adcs x9, x9, x11
        mul x11, x25, x4
        adcs x27, x27, x11
        umulh x11, x14, x4
        adc x28, x28, xzr
        adds x27, x27, x10
        umulh x10, x15, x4
        adc x28, x28, xzr
        adds x12, x12, x11
        umulh x11, x16, x4
        adcs x13, x13, x10
        umulh x10, x17, x4
        adcs x26, x26, x11
        umulh x11, x19, x4
        adcs x6, x6, x10
        umulh x10, x20, x4
        adcs x3, x3, x11
        umulh x11, x21, x4
        adcs x5, x5, x10
        umulh x10, x22, x4
        adcs x7, x7, x11
        umulh x11, x23, x4
        adcs x8, x8, x10
        umulh x10, x24, x4
        umulh x4, x25, x4
        adcs x9, x9, x11
        adcs x27, x27, x10
        adc x10, x28, x4
        mul x28, x14, x1
        mul x4, x15, x1
        mul x11, x16, x1
        adds x12, x12, x28
        mul x28, x17, x1
        adcs x13, x13, x4
        mul x4, x19, x1
        adcs x26, x26, x11
        umov x11, v25.d[0]
        adcs x6, x6, x28
        mul x28, x22, x1
        adcs x3, x3, x4
        mul x4, x20, x1
        adcs x5, x5, x4
        mul x4, x21, x1
        adcs x7, x7, x4
        mul x4, x23, x1
        adcs x8, x8, x28
        mul x28, x24, x1
        adcs x9, x9, x4
        mul x4, x25, x1
        adcs x28, x27, x28
        umulh x27, x12, x2
        add x12, x12, x12, lsl                       #4
        adcs x10, x10, x4
        umulh x4, x14, x1
        lsl x12, x12, #24
        adc x27, x27, xzr
        adds x10, x10, x12
        umulh x12, x15, x1
        adc x27, x27, xzr
        adds x4, x13, x4
        umulh x13, x16, x1
        adcs x26, x26, x12
        umulh x12, x17, x1
        adcs x6, x6, x13
        umulh x13, x19, x1
        adcs x3, x3, x12
        umulh x12, x20, x1
        adcs x5, x5, x13
        umulh x13, x21, x1
        adcs x7, x7, x12
        umulh x12, x22, x1
        adcs x8, x8, x13
        umulh x13, x23, x1
        adcs x9, x9, x12
        umulh x12, x24, x1
        umulh x1, x25, x1
        adcs x28, x28, x13
        mul x13, x14, x11
        adcs x12, x10, x12
        mul x10, x16, x11
        adc x1, x27, x1
        mul x27, x15, x11
        adds x13, x4, x13
        mul x4, x17, x11
        adcs x26, x26, x27
        mul x27, x19, x11
        adcs x6, x6, x10
        mul x10, x20, x11
        adcs x3, x3, x4
        mul x4, x21, x11
        adcs x5, x5, x27
        mul x27, x22, x11
        adcs x7, x7, x10
        mul x10, x23, x11
        adcs x8, x8, x4
        mul x4, x24, x11
        adcs x9, x9, x27
        mul x27, x25, x11
        adcs x28, x28, x10
        adcs x10, x12, x4
        add x4, x13, x13, lsl                         #4
        umov x12, v17.d[0]
        umulh x13, x13, x2
        adcs x27, x1, x27
        umulh x1, x14, x11
        lsl x4, x4, #24
        adc x13, x13, xzr
        adds x4, x27, x4
        umulh x27, x15, x11
        adc x13, x13, xzr
        adds x26, x26, x1
        umulh x1, x16, x11
        adcs x6, x6, x27
        umulh x27, x17, x11
        adcs x3, x3, x1
        umulh x1, x19, x11
        adcs x5, x5, x27
        umulh x27, x20, x11
        adcs x7, x7, x1
        umulh x1, x21, x11
        adcs x8, x8, x27
        umulh x27, x22, x11
        adcs x9, x9, x1
        umulh x1, x23, x11
        adcs x28, x28, x27
        umulh x27, x24, x11
        umulh x11, x25, x11
        adcs x10, x10, x1
        adcs x27, x4, x27
        adc x13, x13, x11
        mul x11, x14, x12
        mul x4, x15, x12
        mul x1, x16, x12
        adds x26, x26, x11
        mul x11, x17, x12
        adcs x4, x6, x4
        mul x6, x19, x12
        adcs x3, x3, x1
        mul x1, x21, x12
        adcs x5, x5, x11
        umulh x11, x26, x2
        adcs x6, x7, x6
        mul x7, x20, x12
        adcs x7, x8, x7
        mul x8, x22, x12
        adcs x1, x9, x1
        mul x9, x23, x12
        adcs x28, x28, x8
        mul x8, x24, x12
        adcs x10, x10, x9
        add x9, x26, x26, lsl                         #4
        mul x26, x25, x12
        adcs x27, x27, x8
        umulh x8, x14, x12
        adcs x26, x13, x26
        lsl x9, x9, #24
        adc x13, x11, xzr
        umulh x11, x15, x12
        adds x26, x26, x9
        adc x13, x13, xzr
        adds x4, x4, x8
        umulh x9, x17, x12
        umulh x8, x16, x12
        adcs x3, x3, x11
        umulh x11, x19, x12
        adcs x5, x5, x8
        umulh x8, x20, x12
        adcs x6, x6, x9
        umulh x9, x21, x12
        adcs x7, x7, x11
        umulh x11, x22, x12
        adcs x8, x1, x8
        umulh x1, x23, x12
        adcs x9, x28, x9
        umulh x28, x25, x12
        umulh x12, x24, x12
        adcs x10, x10, x11
        adcs x11, x27, x1
        adcs x12, x26, x12
        adc x13, x13, x28
        umov x26, v16.d[0]
        mul x28, x14, x26
        mul x27, x15, x26
        mul x25, x25, x26
        mul x1, x16, x26
        umulh x16, x16, x26
        umulh x14, x14, x26
        adds x4, x4, x28
        mul x28, x17, x26
        umulh x17, x17, x26
        adcs x3, x3, x27
        umulh x27, x4, x2
        mul x2, x19, x26
        adcs x5, x5, x1
        umulh x1, x19, x26
        mul x19, x20, x26
        add x4, x4, x4, lsl                       #4
        adcs x6, x6, x28
        mul x28, x21, x26
        lsl x4, x4, #24
        adcs x7, x7, x2
        mul x2, x22, x26
        umulh x20, x20, x26
        umulh x15, x15, x26
        umulh x22, x22, x26
        umulh x21, x21, x26
        adcs x8, x8, x19
        mul x19, x23, x26
        umulh x23, x23, x26
        adcs x9, x9, x28
        mul x28, x24, x26
        umulh x26, x24, x26
        adcs x10, x10, x2
        mov x2, #0x11000000
        adcs x11, x11, x19
        adcs x12, x12, x28
        adcs x13, x13, x25
        adc x25, x27, xzr
slothy_zone0_end:
        ldp x27, x28, [sp, #64]                                 // @slothy:reads=["frame_64"]
        adds x4, x13, x4
        adc x13, x25, xzr
        adds x3, x3, x14
        adcs x5, x5, x15
        adcs x6, x6, x16
        and x24, x3, x5
        adcs x7, x7, x17
        and x24, x24, x6
        adcs x8, x8, x1
        and x24, x24, x7
        adcs x9, x9, x20
        and x14, x24, x8
        adcs x10, x10, x21
        and x14, x14, x9
        adcs x11, x11, x22
        ldp x21, x22, [sp, #16]                                 // @slothy:reads=["frame_16"]
        and x14, x14, x10
        adcs x12, x12, x23
        ldp x23, x24, [sp, #32]                                 // @slothy:reads=["frame_32"]
        and x14, x14, x11
        adcs x4, x4, x26
        ldp x25, x26, [sp, #48]                                 // @slothy:reads=["frame_48"]
        ldp x19, x20, [sp], #80                                 // @slothy:reads=["frame_0"]
        and x14, x14, x12
        adc x13, x13, xzr
        and x14, x14, x4
        adds x14, x14, #1
        adc x14, x13, xzr
        subs x14, x14, x2
        csel x13, x14, x13, cs
        adcs x3, x3, xzr
        adcs x5, x5, xzr
        adcs x6, x6, xzr
        stp x3, x5, [x0, #88]                                   // @slothy:writes=["field_buffers"]
        adcs x7, x7, xzr
        stp x6, x7, [x0, #104]                                  // @slothy:writes=["field_buffers"]
        adcs x8, x8, xzr
        adcs x9, x9, xzr
        stp x8, x9, [x0, #120]                                  // @slothy:writes=["field_buffers"]
        adcs x10, x10, xzr
        adcs x11, x11, xzr
        stp x10, x11, [x0, #136]                                // @slothy:writes=["field_buffers"]
        adcs x12, x12, xzr
        adc x4, x4, xzr
        stp x12, x4, [x0, #152]                                 // @slothy:writes=["field_buffers"]
        str x13, [x0, #168]                                     // @slothy:writes=["field_buffers"]
        umov x30, v30.d[0]
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
