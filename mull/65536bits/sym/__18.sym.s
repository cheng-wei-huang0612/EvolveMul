// @id: mull_65536bits__18
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_65536bits__15
// @note: Use paired NEON I/O, four vector quartic products, and a three-row vector CRT.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer select-inverse ld4 st4 join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis quartic-scalar-point compact-points quartic-radix8-overlap quartic-scalar-right scalar-reciprocal-table scalar-right-paired-stores widened-a-projection split-b-projection short-outer16 pair-outer-tiles crt-pipeline crt-scalar-row1-legacy-quotient inverse-prefold vec-save
// @m4-ntt: nova44 whole-right pair8 carry pinned short odd defer1 fused-first vector-middle delayed-top joint2-u00000 paired-io vector-quartic
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16
// @region-live-vectors: v22, v27, v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 1024 unsigned radix-2^64; transform length: 2048.
// @wide-ntt-neon-pool: d8-d15
// Modulus 268369921; root 135902522; fused span-8 magnitude 1845726046; inverse residue magnitude 1283710713.
// Modulus 268361729; root 174002270; fused span-8 magnitude 1611244532; inverse residue magnitude 1210649767.
// Modulus 268271617; root 230570464; fused span-8 magnitude 2029435540; inverse residue magnitude 1277448101.
// Modulus 268238849; root 253216014; fused span-8 magnitude 2139539245; inverse residue magnitude 1247749328.
// Modulus 268189697; root 1671982; fused span-8 magnitude 1879959517; inverse residue magnitude 1245799428.
// CRT5 layout derived from __15.sym.s, SHA-256 f7dc3102b9c1a923c502b04dd04c7ad4c74014ad1015620b6d8374f2399f31a6.
// The wide recipe gives the parent layout. The M4 pass replaces its mixed outer
// tiles, scalar quartic slot, scalar inverse rotation and scalar middle CRT row.
// All four quartic slots use 64-bit NEON dot products with one signed REDC each.
// Input B projection and the carry recurrence still use scalar registers.
// With S=sum(r_i)-q*p_4, the recovered coefficient is
// S+2^13*(L+2^32*H+2^64*N+2^96*8*S). Carry 8*S into the next upper word.
// SHADD and SSRA approximate one quarter of the sum before SRSHR #26.
// Arithmetic parent tier04r, raw SHA-256 009a236e41b2dcdaa9020d87e910c072a4ae2823aef3e602855e6dfb5312210c.
// Replace the split B projection by floor(X*ceil(2^64/p)/2^64).
// The reciprocal contributes less than one unit of quotient error.
// Allow residues in (-p,p) and replay every bound with magnitude p-1.
// Defer selected first inverse folds to the next mandatory rotation.
// Replay each remaining signed-32-bit merge and verify the final CRT range.
// For w of order eight, set s=w^-3*d1=-w*d1 and r=w^3*d3.
// The odd pairs use r-s and w^-2*(r+s), avoiding any parity repair.
// Fold both inputs together with the first two DIF layers.
// The first layer uses zero padding. Keep the two half-columns in NEON.
// Hold the six radix-eight constant vectors across the spectrum of a prime.
// Read adjacent spectral columns in pairs before reusing the A plane.
// Accumulate 8*S[i-1]+2^19*S[i+1] directly into H[i].
// With X[0]=S[0]*2^19, each limb uses two dependent additions.
// Y[i]=L[i]+N[i-1]+floor(X[i]/2^32). X[i+1]=H'[i]+floor(Y[i]/2^32).
// Use a 48-byte table block for two adjacent triplets of Shoup constants.
// Keep two adjacent transform stages in registers, without changing their
// twiddle exponents, signed folds, coefficient bounds or public order.
// Use constant offsets within each four-row span-16 and span-32 group.

.text
.p2align 6
.global mul65536
.type mul65536, %function
mul65536:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    sub sp, sp, #12, lsl #12
    add x3, sp, #0
    add x4, x3, #2, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    add x4, sp, #10, lsl #12
    add x3, sp, #2, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants0
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    ldr x13, .Lwntt_partition_reciprocals + 0
    mov x5, x1
    mov x11, x2
    mov x6, x3
    mov x10, x4
    adr x7, .Lwntt_f0_pair512
    mov x9, #128
    bl .Lwntt_quartic_partition_scalar_right_dif_00
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f0_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_100
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f0_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #3
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_0
    adr x12, .Lwntt_quartic_twists0
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #2
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i0_layers_16
    mov x9, #16
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i0_layers_64
    mov x9, #4
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i0_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_000
    add x3, sp, #4, lsl #12
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants1
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    ldr x13, .Lwntt_partition_reciprocals + 8
    mov x5, x1
    mov x11, x2
    mov x6, x3
    mov x10, x4
    adr x7, .Lwntt_f1_pair512
    mov x9, #128
    bl .Lwntt_quartic_partition_scalar_right_dif_00
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f1_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_100
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f1_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #3
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_1
    adr x12, .Lwntt_quartic_twists1
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #2
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i1_layers_16
    mov x9, #16
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i1_layers_64
    mov x9, #4
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i1_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_000
    add x3, sp, #6, lsl #12
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants2
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    ldr x13, .Lwntt_partition_reciprocals + 16
    mov x5, x1
    mov x11, x2
    mov x6, x3
    mov x10, x4
    adr x7, .Lwntt_f2_pair512
    mov x9, #128
    bl .Lwntt_quartic_partition_scalar_right_dif_00
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f2_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_100
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f2_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #3
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_2
    adr x12, .Lwntt_quartic_twists2
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #2
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i2_layers_16
    mov x9, #16
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i2_layers_64
    mov x9, #4
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i2_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_000
    add x3, sp, #8, lsl #12
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants3
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    ldr x13, .Lwntt_partition_reciprocals + 24
    mov x5, x1
    mov x11, x2
    mov x6, x3
    mov x10, x4
    adr x7, .Lwntt_f3_pair512
    mov x9, #128
    bl .Lwntt_quartic_partition_scalar_right_dif_00
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f3_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_100
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f3_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #3
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_3
    adr x12, .Lwntt_quartic_twists3
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #2
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_3
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_3
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i3_layers_16
    mov x9, #16
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i3_layers_64
    mov x9, #4
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i3_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_000
    add x3, sp, #0
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants4
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    ldr x13, .Lwntt_partition_reciprocals + 32
    mov x5, x1
    mov x11, x2
    mov x6, x3
    mov x10, x4
    adr x7, .Lwntt_f4_pair512
    mov x9, #128
    bl .Lwntt_quartic_partition_scalar_right_dif_00
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f4_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_100
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f4_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #3
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_010_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_4
    adr x12, .Lwntt_quartic_twists4
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #2
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_3
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_3
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #3
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_2
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i4_layers_16
    mov x9, #16
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i4_layers_64
    mov x9, #4
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i4_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_000
    mov x4, x3
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #2, lsl #12
    add x6, x4, #4, lsl #12
    add x10, x4, #6, lsl #12
    add x12, x4, #8, lsl #12
    mov x9, #8192
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_quartic_partition_scalar_right_dif_00:
    add x8, x5, #1, lsl #12
    add x12, x11, #1, lsl #12
.Lwntt_quartic_partition_scalar_right_dif_00_loop:

    // Project both operands and retain their first two DIF layers in registers.
slothy_zone0_begin:
// CFGpreprocessor v1 input=4abed2c3101b4468c2976b639b72eee836193b729b1433798dd6b990b8a5c5e6 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x<right_limb_28>, x<right_limb_29>, [x11, #0] // @slothy:reads=[partition_right_0,partition_right_8]
    ld2 {v<limbs_low_3>.4s, v<limbs_high_4>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ld2 {v<limbs_low_9>.4s, v<limbs_high_10>.4s}, [x8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    umull2 v<projection_sum_12>.2d, v<limbs_low_9>.4s, v31.4s
    umulh x<umulh_32>, x<right_limb_29>, x13
    umull2 v<projection_sum_6>.2d, v<limbs_low_3>.4s, v31.4s
    umull v<projection_sum_11>.2d, v<limbs_low_9>.2s, v31.2s
    umull v<projection_sum_5>.2d, v<limbs_low_3>.2s, v31.2s
    umlal2 v<projection_sum_6>.2d, v<limbs_high_4>.4s, v24.4s
    msub w<msub_33>, w<umulh_32>, w14, w<right_limb_29>
    umulh x<umulh_30>, x<right_limb_28>, x13
    mul v<mul_8>.4s, v<limbs_low_3>.4s, v30.4s
    msub w<msub_31>, w<umulh_30>, w14, w<right_limb_28>
    umlal v<projection_sum_5>.2d, v<limbs_high_4>.2s, v24.2s
    umlal2 v<projection_sum_12>.2d, v<limbs_high_10>.4s, v24.4s
    mul v<mul_14>.4s, v<limbs_low_9>.4s, v30.4s
    umlal v<projection_sum_11>.2d, v<limbs_high_10>.2s, v24.2s
    uzp2 v<uzp2_13>.4s, v<projection_sum_11>.4s, v<projection_sum_12>.4s
    mla v<mul_8>.4s, v<limbs_high_4>.4s, v25.4s
    mla v<mul_14>.4s, v<limbs_high_10>.4s, v25.4s
    orr x<orr_34>, x<msub_31>, x<msub_33>, lsl #32
    ldp x<right_limb_43>, x<right_limb_44>, [x12, #0] // @slothy:reads=[partition_right_upper_0,partition_right_upper_8]
    uzp2 v<uzp2_7>.4s, v<projection_sum_5>.4s, v<projection_sum_6>.4s
    mls v<mul_14>.4s, v<uzp2_13>.4s, v28.4s
    dup v<scalar_digits_27>.2d, x<orr_34>
    umulh x<umulh_47>, x<right_limb_44>, x13
    msub w<msub_48>, w<umulh_47>, w14, w<right_limb_44>
    umulh x<umulh_45>, x<right_limb_43>, x13
    msub w<msub_46>, w<umulh_45>, w14, w<right_limb_43>
    orr x<orr_49>, x<msub_46>, x<msub_48>, lsl #32
    ldp x<right_limb_35>, x<right_limb_36>, [x11, #16] // @slothy:reads=[partition_right_16,partition_right_24]
    dup v<scalar_digits_42>.2d, x<orr_49>
    umulh x<umulh_39>, x<right_limb_36>, x13
    msub w<msub_40>, w<umulh_39>, w14, w<right_limb_36>
    umulh x<umulh_37>, x<right_limb_35>, x13
    msub w<msub_38>, w<umulh_37>, w14, w<right_limb_35>
    mls v<mul_8>.4s, v<uzp2_7>.4s, v28.4s
    orr x<orr_41>, x<msub_38>, x<msub_40>, lsl #32
    ldp x<right_limb_50>, x<right_limb_51>, [x12, #16] // @slothy:reads=[partition_right_upper_16,partition_right_upper_24]
    add v<add_19>.4s, v<mul_8>.4s, v<mul_14>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_20>.4s, v<mul_8>.4s, v<mul_14>.4s
    ldr d<input_2>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ins v<scalar_digits_27>.d[1], x<orr_41>
    umulh x<umulh_54>, x<right_limb_51>, x13
    msub w<msub_55>, w<umulh_54>, w14, w<right_limb_51>
    umulh x<umulh_52>, x<right_limb_50>, x13
    msub w<msub_53>, w<umulh_52>, w14, w<right_limb_50>
    orr x<orr_56>, x<msub_53>, x<msub_55>, lsl #32
    ins v<scalar_digits_42>.d[1], x<orr_56>
    add v<add_61>.4s, v<scalar_digits_27>.4s, v<scalar_digits_42>.4s
    sqrdmulh v<column_quotient_22>.4s, v<sub_20>.4s, v<input_2>.s[1]
    sub v<sub_62>.4s, v<scalar_digits_27>.4s, v<scalar_digits_42>.4s
    str q<add_19>, [x6] // @slothy:writes=[ntt_x6_0]
    mul v<column_product_21>.4s, v<sub_20>.4s, v<input_2>.s[0]
    str q<add_61>, [x10] // @slothy:writes=[ntt_x10_0]
    sqrdmulh v<column_quotient_18>.4s, v<mul_14>.4s, v<input_1>.s[3]
    mul v<column_product_15>.4s, v<mul_8>.4s, v<input_1>.s[0]
    mul v<column_product_17>.4s, v<mul_14>.4s, v<input_1>.s[2]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_2>.s[1]
    sqrdmulh v<column_quotient_16>.4s, v<mul_8>.4s, v<input_1>.s[1]
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_2>.s[0]
    mls v<column_product_15>.4s, v<column_quotient_16>.4s, v28.4s
    mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s
    mul v<column_product_59>.4s, v<scalar_digits_42>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_58>.4s, v<scalar_digits_27>.4s, v<input_1>.s[1]
    str q<column_product_21>, [x6, #2048] // @slothy:writes=[ntt_x6_2048]
    sqrdmulh v<column_quotient_60>.4s, v<scalar_digits_42>.4s, v<input_1>.s[3]
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    mul v<column_product_57>.4s, v<scalar_digits_27>.4s, v<input_1>.s[0]
    str q<column_product_63>, [x10, #2048] // @slothy:writes=[ntt_x10_2048]
    mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s
    sub v<sub_24>.4s, v<column_product_15>.4s, v<column_product_17>.4s
    add v<add_23>.4s, v<column_product_15>.4s, v<column_product_17>.4s
    mls v<column_product_57>.4s, v<column_quotient_58>.4s, v28.4s
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_2>.s[0]
    str q<add_23>, [x6, #4096] // @slothy:writes=[ntt_x6_4096]
    add v<add_65>.4s, v<column_product_57>.4s, v<column_product_59>.4s
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_2>.s[1]
    sub v<sub_66>.4s, v<column_product_57>.4s, v<column_product_59>.4s
    str q<add_65>, [x10, #4096] // @slothy:writes=[ntt_x10_4096]
    sqrdmulh v<column_quotient_68>.4s, v<sub_66>.4s, v<input_2>.s[1]
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    mul v<column_product_67>.4s, v<sub_66>.4s, v<input_2>.s[0]
    str q<column_product_25>, [x6, #6144] // @slothy:writes=[ntt_x6_6144]
    mls v<column_product_67>.4s, v<column_quotient_68>.4s, v28.4s
    str q<column_product_67>, [x10, #6144] // @slothy:writes=[ntt_x10_6144]
slothy_zone0_end:
    add x5, x5, #32
    add x8, x8, #32
    add x11, x11, #32
    add x12, x12, #32
    add x6, x6, #16
    add x10, x10, #16
    add x7, x7, #24
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_scalar_right_dif_00_loop
    ret
.Lwntt_forward_twin:
    mov x12, x7
.Lwntt_forward_twin_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
slothy_zone2_begin:
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    sub v<sub_10>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    add v<add_9>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    sub v<sub_7>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    add v<add_6>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[3]
    stp q<add_6>, q<add_9>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    srshr v<reduce_quotient_8>.4s, v<sub_7>.4s, #28
    mls v<sub_7>.4s, v<reduce_quotient_8>.4s, v28.4s
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    stp q<sub_7>, q<column_product_11>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_15>, q<load_hi_16>, [x6, #0] // @slothy:reads=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_13>, q<load_hi_14>, [x11, #0] // @slothy:reads=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    sub v<sub_21>.4s, v<load_hi_14>.4s, v<load_hi_16>.4s
    add v<add_20>.4s, v<load_hi_14>.4s, v<load_hi_16>.4s
    sub v<sub_18>.4s, v<load_lo_13>.4s, v<load_lo_15>.4s
    add v<add_17>.4s, v<load_lo_13>.4s, v<load_lo_15>.4s
    mul v<column_product_22>.4s, v<sub_21>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<input_1>.s[3]
    srshr v<reduce_quotient_19>.4s, v<sub_18>.4s, #28
    mls v<sub_18>.4s, v<reduce_quotient_19>.4s, v28.4s
    stp q<add_17>, q<add_20>, [x11, #0] // @slothy:writes=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    stp q<sub_18>, q<column_product_22>, [x6, #0] // @slothy:writes=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_25>, q<load_hi_26>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_27>, q<load_hi_28>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    sub v<sub_34>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    ldr q<input_24>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    add v<add_33>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    sub v<sub_30>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    add v<add_29>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_24>.s[3]
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_24>.s[2]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    mul v<column_product_31>.4s, v<sub_30>.4s, v<input_24>.s[0]
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<input_24>.s[1]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    stp q<add_29>, q<add_33>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    stp q<column_product_31>, q<column_product_35>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_37>, q<load_hi_38>, [x11, #32] // @slothy:reads=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    ldp q<load_lo_39>, q<load_hi_40>, [x6, #32] // @slothy:reads=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    sub v<sub_42>.4s, v<load_lo_37>.4s, v<load_lo_39>.4s
    add v<add_41>.4s, v<load_lo_37>.4s, v<load_lo_39>.4s
    sub v<sub_46>.4s, v<load_hi_38>.4s, v<load_hi_40>.4s
    add v<add_45>.4s, v<load_hi_38>.4s, v<load_hi_40>.4s
    sqrdmulh v<column_quotient_44>.4s, v<sub_42>.4s, v<input_24>.s[1]
    mul v<column_product_43>.4s, v<sub_42>.4s, v<input_24>.s[0]
    mls v<column_product_43>.4s, v<column_quotient_44>.4s, v28.4s
    mul v<column_product_47>.4s, v<sub_46>.4s, v<input_24>.s[2]
    sqrdmulh v<column_quotient_48>.4s, v<sub_46>.4s, v<input_24>.s[3]
    mls v<column_product_47>.4s, v<column_quotient_48>.4s, v28.4s
    stp q<add_41>, q<add_45>, [x11, #32] // @slothy:writes=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    stp q<column_product_43>, q<column_product_47>, [x6, #32] // @slothy:writes=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_52>, q<load_hi_53>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_50>, q<load_hi_51>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sub v<sub_59>.4s, v<load_hi_51>.4s, v<load_hi_53>.4s
    sub v<sub_55>.4s, v<load_lo_50>.4s, v<load_lo_52>.4s
    add v<add_58>.4s, v<load_hi_51>.4s, v<load_hi_53>.4s
    ldr q<input_49>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    add v<add_54>.4s, v<load_lo_50>.4s, v<load_lo_52>.4s
    mul v<column_product_56>.4s, v<sub_55>.4s, v<input_49>.s[0]
    sqrdmulh v<column_quotient_57>.4s, v<sub_55>.4s, v<input_49>.s[1]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    mul v<column_product_60>.4s, v<sub_59>.4s, v<input_49>.s[2]
    sqrdmulh v<column_quotient_61>.4s, v<sub_59>.4s, v<input_49>.s[3]
    stp q<add_54>, q<add_58>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    mls v<column_product_60>.4s, v<column_quotient_61>.4s, v28.4s
    stp q<column_product_56>, q<column_product_60>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_62>, q<load_hi_63>, [x11, #64] // @slothy:reads=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    ldp q<load_lo_64>, q<load_hi_65>, [x6, #64] // @slothy:reads=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    sub v<sub_67>.4s, v<load_lo_62>.4s, v<load_lo_64>.4s
    add v<add_66>.4s, v<load_lo_62>.4s, v<load_lo_64>.4s
    sub v<sub_71>.4s, v<load_hi_63>.4s, v<load_hi_65>.4s
    add v<add_70>.4s, v<load_hi_63>.4s, v<load_hi_65>.4s
    sqrdmulh v<column_quotient_73>.4s, v<sub_71>.4s, v<input_49>.s[3]
    mul v<column_product_72>.4s, v<sub_71>.4s, v<input_49>.s[2]
    stp q<add_66>, q<add_70>, [x11, #64] // @slothy:writes=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    sqrdmulh v<column_quotient_69>.4s, v<sub_67>.4s, v<input_49>.s[1]
    mul v<column_product_68>.4s, v<sub_67>.4s, v<input_49>.s[0]
    mls v<column_product_68>.4s, v<column_quotient_69>.4s, v28.4s
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    stp q<column_product_68>, q<column_product_72>, [x6, #64] // @slothy:writes=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_75>, q<load_hi_76>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    ldp q<load_lo_77>, q<load_hi_78>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    sub v<sub_80>.4s, v<load_lo_75>.4s, v<load_lo_77>.4s
    ldr q<input_74>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    add v<add_79>.4s, v<load_lo_75>.4s, v<load_lo_77>.4s
    sub v<sub_84>.4s, v<load_hi_76>.4s, v<load_hi_78>.4s
    add v<add_83>.4s, v<load_hi_76>.4s, v<load_hi_78>.4s
    mul v<column_product_85>.4s, v<sub_84>.4s, v<input_74>.s[2]
    sqrdmulh v<column_quotient_86>.4s, v<sub_84>.4s, v<input_74>.s[3]
    stp q<add_79>, q<add_83>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    mul v<column_product_81>.4s, v<sub_80>.4s, v<input_74>.s[0]
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<input_74>.s[1]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mls v<column_product_85>.4s, v<column_quotient_86>.4s, v28.4s
    stp q<column_product_81>, q<column_product_85>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_87>, q<load_hi_88>, [x11, #96] // @slothy:reads=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    ldp q<load_lo_89>, q<load_hi_90>, [x6, #96] // @slothy:reads=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
    sub v<sub_96>.4s, v<load_hi_88>.4s, v<load_hi_90>.4s
    add v<add_95>.4s, v<load_hi_88>.4s, v<load_hi_90>.4s
    sub v<sub_92>.4s, v<load_lo_87>.4s, v<load_lo_89>.4s
    add v<add_91>.4s, v<load_lo_87>.4s, v<load_lo_89>.4s
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<input_74>.s[3]
    mul v<column_product_97>.4s, v<sub_96>.4s, v<input_74>.s[2]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    mul v<column_product_93>.4s, v<sub_92>.4s, v<input_74>.s[0]
    sqrdmulh v<column_quotient_94>.4s, v<sub_92>.4s, v<input_74>.s[1]
    mls v<column_product_93>.4s, v<column_quotient_94>.4s, v28.4s
    stp q<add_91>, q<add_95>, [x11, #96] // @slothy:writes=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    stp q<column_product_93>, q<column_product_97>, [x6, #96] // @slothy:writes=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
slothy_zone2_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x6, x6, #128
    add x7, x7, #64
    subs x10, x10, #128
    cbz x10, .Lwntt_forward_twin_next
.Lwntt_forward_twin_loop:

    // Advance the two paired NEON forward tiles through the same public group.
slothy_zone3_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    sub v<sub_11>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    add v<add_10>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    sub v<sub_7>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    add v<add_6>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    sqrdmulh v<column_quotient_9>.4s, v<sub_7>.4s, v<input_1>.s[1]
    mul v<column_product_8>.4s, v<sub_7>.4s, v<input_1>.s[0]
    mls v<column_product_8>.4s, v<column_quotient_9>.4s, v28.4s
    mul v<column_product_12>.4s, v<sub_11>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_13>.4s, v<sub_11>.4s, v<input_1>.s[3]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    stp q<add_6>, q<add_10>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    stp q<column_product_8>, q<column_product_12>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_14>, q<load_hi_15>, [x11, #0] // @slothy:reads=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    ldp q<load_lo_16>, q<load_hi_17>, [x6, #0] // @slothy:reads=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    sub v<sub_19>.4s, v<load_lo_14>.4s, v<load_lo_16>.4s
    add v<add_18>.4s, v<load_lo_14>.4s, v<load_lo_16>.4s
    sub v<sub_23>.4s, v<load_hi_15>.4s, v<load_hi_17>.4s
    add v<add_22>.4s, v<load_hi_15>.4s, v<load_hi_17>.4s
    mul v<column_product_20>.4s, v<sub_19>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_21>.4s, v<sub_19>.4s, v<input_1>.s[1]
    stp q<add_18>, q<add_22>, [x11, #0] // @slothy:writes=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[3]
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[2]
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    stp q<column_product_20>, q<column_product_24>, [x6, #0] // @slothy:writes=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_29>, q<load_hi_30>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    sub v<sub_36>.4s, v<load_hi_28>.4s, v<load_hi_30>.4s
    sub v<sub_32>.4s, v<load_lo_27>.4s, v<load_lo_29>.4s
    add v<add_31>.4s, v<load_lo_27>.4s, v<load_lo_29>.4s
    ldr q<input_26>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    add v<add_35>.4s, v<load_hi_28>.4s, v<load_hi_30>.4s
    mul v<column_product_33>.4s, v<sub_32>.4s, v<input_26>.s[0]
    sqrdmulh v<column_quotient_34>.4s, v<sub_32>.4s, v<input_26>.s[1]
    mls v<column_product_33>.4s, v<column_quotient_34>.4s, v28.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_26>.s[2]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_26>.s[3]
    stp q<add_31>, q<add_35>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    stp q<column_product_33>, q<column_product_37>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_41>, q<load_hi_42>, [x6, #32] // @slothy:reads=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_39>, q<load_hi_40>, [x11, #32] // @slothy:reads=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    sub v<sub_44>.4s, v<load_lo_39>.4s, v<load_lo_41>.4s
    add v<add_43>.4s, v<load_lo_39>.4s, v<load_lo_41>.4s
    sub v<sub_48>.4s, v<load_hi_40>.4s, v<load_hi_42>.4s
    add v<add_47>.4s, v<load_hi_40>.4s, v<load_hi_42>.4s
    mul v<column_product_45>.4s, v<sub_44>.4s, v<input_26>.s[0]
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v<input_26>.s[1]
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    mul v<column_product_49>.4s, v<sub_48>.4s, v<input_26>.s[2]
    sqrdmulh v<column_quotient_50>.4s, v<sub_48>.4s, v<input_26>.s[3]
    mls v<column_product_49>.4s, v<column_quotient_50>.4s, v28.4s
    stp q<add_43>, q<add_47>, [x11, #32] // @slothy:writes=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    stp q<column_product_45>, q<column_product_49>, [x6, #32] // @slothy:writes=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_52>, q<load_hi_53>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    ldp q<load_lo_54>, q<load_hi_55>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldr q<input_51>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    sub v<sub_57>.4s, v<load_lo_52>.4s, v<load_lo_54>.4s
    add v<add_56>.4s, v<load_lo_52>.4s, v<load_lo_54>.4s
    sub v<sub_61>.4s, v<load_hi_53>.4s, v<load_hi_55>.4s
    add v<add_60>.4s, v<load_hi_53>.4s, v<load_hi_55>.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<input_51>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<input_51>.s[1]
    stp q<add_56>, q<add_60>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sqrdmulh v<column_quotient_63>.4s, v<sub_61>.4s, v<input_51>.s[3]
    mul v<column_product_62>.4s, v<sub_61>.4s, v<input_51>.s[2]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    stp q<column_product_58>, q<column_product_62>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_64>, q<load_hi_65>, [x11, #64] // @slothy:reads=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    ldp q<load_lo_66>, q<load_hi_67>, [x6, #64] // @slothy:reads=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    sub v<sub_73>.4s, v<load_hi_65>.4s, v<load_hi_67>.4s
    add v<add_72>.4s, v<load_hi_65>.4s, v<load_hi_67>.4s
    sub v<sub_69>.4s, v<load_lo_64>.4s, v<load_lo_66>.4s
    add v<add_68>.4s, v<load_lo_64>.4s, v<load_lo_66>.4s
    sqrdmulh v<column_quotient_75>.4s, v<sub_73>.4s, v<input_51>.s[3]
    mul v<column_product_74>.4s, v<sub_73>.4s, v<input_51>.s[2]
    stp q<add_68>, q<add_72>, [x11, #64] // @slothy:writes=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    sqrdmulh v<column_quotient_71>.4s, v<sub_69>.4s, v<input_51>.s[1]
    mul v<column_product_70>.4s, v<sub_69>.4s, v<input_51>.s[0]
    mls v<column_product_74>.4s, v<column_quotient_75>.4s, v28.4s
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    stp q<column_product_70>, q<column_product_74>, [x6, #64] // @slothy:writes=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_79>, q<load_hi_80>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    sub v<sub_86>.4s, v<load_hi_78>.4s, v<load_hi_80>.4s
    sub v<sub_82>.4s, v<load_lo_77>.4s, v<load_lo_79>.4s
    add v<add_85>.4s, v<load_hi_78>.4s, v<load_hi_80>.4s
    ldr q<input_76>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    add v<add_81>.4s, v<load_lo_77>.4s, v<load_lo_79>.4s
    sqrdmulh v<column_quotient_88>.4s, v<sub_86>.4s, v<input_76>.s[3]
    mul v<column_product_87>.4s, v<sub_86>.4s, v<input_76>.s[2]
    stp q<add_81>, q<add_85>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    mul v<column_product_83>.4s, v<sub_82>.4s, v<input_76>.s[0]
    sqrdmulh v<column_quotient_84>.4s, v<sub_82>.4s, v<input_76>.s[1]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    stp q<column_product_83>, q<column_product_87>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_89>, q<load_hi_90>, [x11, #96] // @slothy:reads=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    ldp q<load_lo_91>, q<load_hi_92>, [x6, #96] // @slothy:reads=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
    sub v<sub_98>.4s, v<load_hi_90>.4s, v<load_hi_92>.4s
    add v<add_97>.4s, v<load_hi_90>.4s, v<load_hi_92>.4s
    sub v<sub_94>.4s, v<load_lo_89>.4s, v<load_lo_91>.4s
    add v<add_93>.4s, v<load_lo_89>.4s, v<load_lo_91>.4s
    mul v<column_product_99>.4s, v<sub_98>.4s, v<input_76>.s[2]
    sqrdmulh v<column_quotient_100>.4s, v<sub_98>.4s, v<input_76>.s[3]
    stp q<add_93>, q<add_97>, [x11, #96] // @slothy:writes=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    mul v<column_product_95>.4s, v<sub_94>.4s, v<input_76>.s[0]
    sqrdmulh v<column_quotient_96>.4s, v<sub_94>.4s, v<input_76>.s[1]
    mls v<column_product_95>.4s, v<column_quotient_96>.4s, v28.4s
    mls v<column_product_99>.4s, v<column_quotient_100>.4s, v28.4s
    stp q<column_product_95>, q<column_product_99>, [x6, #96] // @slothy:writes=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
slothy_zone3_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x6, x6, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_forward_twin_loop
.Lwntt_forward_twin_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_group
    ret
.Lwntt_forward_twin_reduced:
    mov x12, x7
.Lwntt_forward_twin_reduced_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
slothy_zone4_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    add v<add_10>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    add v<add_6>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    sub v<sub_11>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    srshr v<reduce_quotient_9>.4s, v<add_6>.4s, #28
    sub v<sub_7>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    mls v<add_6>.4s, v<reduce_quotient_9>.4s, v28.4s
    srshr v<reduce_quotient_14>.4s, v<add_10>.4s, #28
    mls v<add_10>.4s, v<reduce_quotient_14>.4s, v28.4s
    sqrdmulh v<column_quotient_13>.4s, v<sub_11>.4s, v<input_1>.s[3]
    mul v<column_product_12>.4s, v<sub_11>.4s, v<input_1>.s[2]
    stp q<add_6>, q<add_10>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    srshr v<reduce_quotient_8>.4s, v<sub_7>.4s, #28
    mls v<sub_7>.4s, v<reduce_quotient_8>.4s, v28.4s
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    stp q<sub_7>, q<column_product_12>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #0] // @slothy:reads=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_15>, q<load_hi_16>, [x11, #0] // @slothy:reads=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    add v<add_19>.4s, v<load_lo_15>.4s, v<load_lo_17>.4s
    sub v<sub_20>.4s, v<load_lo_15>.4s, v<load_lo_17>.4s
    add v<add_23>.4s, v<load_hi_16>.4s, v<load_hi_18>.4s
    sub v<sub_24>.4s, v<load_hi_16>.4s, v<load_hi_18>.4s
    srshr v<reduce_quotient_27>.4s, v<add_23>.4s, #28
    mls v<add_23>.4s, v<reduce_quotient_27>.4s, v28.4s
    srshr v<reduce_quotient_22>.4s, v<add_19>.4s, #28
    mls v<add_19>.4s, v<reduce_quotient_22>.4s, v28.4s
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[3]
    srshr v<reduce_quotient_21>.4s, v<sub_20>.4s, #28
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    stp q<add_19>, q<add_23>, [x11, #0] // @slothy:writes=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    mls v<sub_20>.4s, v<reduce_quotient_21>.4s, v28.4s
    stp q<sub_20>, q<column_product_25>, [x6, #0] // @slothy:writes=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_29>, q<load_hi_30>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    sub v<sub_39>.4s, v<load_hi_30>.4s, v<load_hi_32>.4s
    add v<add_38>.4s, v<load_hi_30>.4s, v<load_hi_32>.4s
    add v<add_33>.4s, v<load_lo_29>.4s, v<load_lo_31>.4s
    sub v<sub_34>.4s, v<load_lo_29>.4s, v<load_lo_31>.4s
    ldr q<input_28>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    srshr v<reduce_quotient_37>.4s, v<add_33>.4s, #28
    mls v<add_33>.4s, v<reduce_quotient_37>.4s, v28.4s
    srshr v<reduce_quotient_42>.4s, v<add_38>.4s, #28
    mls v<add_38>.4s, v<reduce_quotient_42>.4s, v28.4s
    sqrdmulh v<column_quotient_41>.4s, v<sub_39>.4s, v<input_28>.s[3]
    mul v<column_product_40>.4s, v<sub_39>.4s, v<input_28>.s[2]
    stp q<add_33>, q<add_38>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_28>.s[0]
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_28>.s[1]
    mls v<column_product_40>.4s, v<column_quotient_41>.4s, v28.4s
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    stp q<column_product_35>, q<column_product_40>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_45>, q<load_hi_46>, [x6, #32] // @slothy:reads=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_43>, q<load_hi_44>, [x11, #32] // @slothy:reads=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    add v<add_52>.4s, v<load_hi_44>.4s, v<load_hi_46>.4s
    sub v<sub_53>.4s, v<load_hi_44>.4s, v<load_hi_46>.4s
    add v<add_47>.4s, v<load_lo_43>.4s, v<load_lo_45>.4s
    sub v<sub_48>.4s, v<load_lo_43>.4s, v<load_lo_45>.4s
    srshr v<reduce_quotient_51>.4s, v<add_47>.4s, #28
    mls v<add_47>.4s, v<reduce_quotient_51>.4s, v28.4s
    srshr v<reduce_quotient_56>.4s, v<add_52>.4s, #28
    mls v<add_52>.4s, v<reduce_quotient_56>.4s, v28.4s
    mul v<column_product_49>.4s, v<sub_48>.4s, v<input_28>.s[0]
    sqrdmulh v<column_quotient_50>.4s, v<sub_48>.4s, v<input_28>.s[1]
    mls v<column_product_49>.4s, v<column_quotient_50>.4s, v28.4s
    mul v<column_product_54>.4s, v<sub_53>.4s, v<input_28>.s[2]
    sqrdmulh v<column_quotient_55>.4s, v<sub_53>.4s, v<input_28>.s[3]
    stp q<add_47>, q<add_52>, [x11, #32] // @slothy:writes=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    mls v<column_product_54>.4s, v<column_quotient_55>.4s, v28.4s
    stp q<column_product_49>, q<column_product_54>, [x6, #32] // @slothy:writes=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_58>, q<load_hi_59>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    ldp q<load_lo_60>, q<load_hi_61>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    add v<add_67>.4s, v<load_hi_59>.4s, v<load_hi_61>.4s
    add v<add_62>.4s, v<load_lo_58>.4s, v<load_lo_60>.4s
    sub v<sub_68>.4s, v<load_hi_59>.4s, v<load_hi_61>.4s
    sub v<sub_63>.4s, v<load_lo_58>.4s, v<load_lo_60>.4s
    srshr v<reduce_quotient_66>.4s, v<add_62>.4s, #28
    ldr q<input_57>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    mls v<add_62>.4s, v<reduce_quotient_66>.4s, v28.4s
    srshr v<reduce_quotient_71>.4s, v<add_67>.4s, #28
    mls v<add_67>.4s, v<reduce_quotient_71>.4s, v28.4s
    sqrdmulh v<column_quotient_70>.4s, v<sub_68>.4s, v<input_57>.s[3]
    mul v<column_product_69>.4s, v<sub_68>.4s, v<input_57>.s[2]
    stp q<add_62>, q<add_67>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sqrdmulh v<column_quotient_65>.4s, v<sub_63>.4s, v<input_57>.s[1]
    mul v<column_product_64>.4s, v<sub_63>.4s, v<input_57>.s[0]
    mls v<column_product_69>.4s, v<column_quotient_70>.4s, v28.4s
    mls v<column_product_64>.4s, v<column_quotient_65>.4s, v28.4s
    stp q<column_product_64>, q<column_product_69>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_74>, q<load_hi_75>, [x6, #64] // @slothy:reads=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_72>, q<load_hi_73>, [x11, #64] // @slothy:reads=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    add v<add_81>.4s, v<load_hi_73>.4s, v<load_hi_75>.4s
    sub v<sub_82>.4s, v<load_hi_73>.4s, v<load_hi_75>.4s
    add v<add_76>.4s, v<load_lo_72>.4s, v<load_lo_74>.4s
    sub v<sub_77>.4s, v<load_lo_72>.4s, v<load_lo_74>.4s
    srshr v<reduce_quotient_80>.4s, v<add_76>.4s, #28
    mls v<add_76>.4s, v<reduce_quotient_80>.4s, v28.4s
    srshr v<reduce_quotient_85>.4s, v<add_81>.4s, #28
    mls v<add_81>.4s, v<reduce_quotient_85>.4s, v28.4s
    mul v<column_product_78>.4s, v<sub_77>.4s, v<input_57>.s[0]
    sqrdmulh v<column_quotient_79>.4s, v<sub_77>.4s, v<input_57>.s[1]
    mls v<column_product_78>.4s, v<column_quotient_79>.4s, v28.4s
    mul v<column_product_83>.4s, v<sub_82>.4s, v<input_57>.s[2]
    sqrdmulh v<column_quotient_84>.4s, v<sub_82>.4s, v<input_57>.s[3]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    stp q<add_76>, q<add_81>, [x11, #64] // @slothy:writes=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    stp q<column_product_78>, q<column_product_83>, [x6, #64] // @slothy:writes=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    ldp q<load_lo_89>, q<load_hi_90>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    add v<add_96>.4s, v<load_hi_88>.4s, v<load_hi_90>.4s
    add v<add_91>.4s, v<load_lo_87>.4s, v<load_lo_89>.4s
    sub v<sub_97>.4s, v<load_hi_88>.4s, v<load_hi_90>.4s
    ldr q<input_86>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    sub v<sub_92>.4s, v<load_lo_87>.4s, v<load_lo_89>.4s
    srshr v<reduce_quotient_95>.4s, v<add_91>.4s, #28
    mls v<add_91>.4s, v<reduce_quotient_95>.4s, v28.4s
    srshr v<reduce_quotient_100>.4s, v<add_96>.4s, #28
    mls v<add_96>.4s, v<reduce_quotient_100>.4s, v28.4s
    mul v<column_product_98>.4s, v<sub_97>.4s, v<input_86>.s[2]
    sqrdmulh v<column_quotient_99>.4s, v<sub_97>.4s, v<input_86>.s[3]
    mls v<column_product_98>.4s, v<column_quotient_99>.4s, v28.4s
    mul v<column_product_93>.4s, v<sub_92>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_94>.4s, v<sub_92>.4s, v<input_86>.s[1]
    mls v<column_product_93>.4s, v<column_quotient_94>.4s, v28.4s
    stp q<add_91>, q<add_96>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    stp q<column_product_93>, q<column_product_98>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_101>, q<load_hi_102>, [x11, #96] // @slothy:reads=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    ldp q<load_lo_103>, q<load_hi_104>, [x6, #96] // @slothy:reads=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
    add v<add_110>.4s, v<load_hi_102>.4s, v<load_hi_104>.4s
    sub v<sub_111>.4s, v<load_hi_102>.4s, v<load_hi_104>.4s
    add v<add_105>.4s, v<load_lo_101>.4s, v<load_lo_103>.4s
    sub v<sub_106>.4s, v<load_lo_101>.4s, v<load_lo_103>.4s
    srshr v<reduce_quotient_109>.4s, v<add_105>.4s, #28
    mls v<add_105>.4s, v<reduce_quotient_109>.4s, v28.4s
    srshr v<reduce_quotient_114>.4s, v<add_110>.4s, #28
    mls v<add_110>.4s, v<reduce_quotient_114>.4s, v28.4s
    mul v<column_product_107>.4s, v<sub_106>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_108>.4s, v<sub_106>.4s, v<input_86>.s[1]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    mul v<column_product_112>.4s, v<sub_111>.4s, v<input_86>.s[2]
    sqrdmulh v<column_quotient_113>.4s, v<sub_111>.4s, v<input_86>.s[3]
    mls v<column_product_112>.4s, v<column_quotient_113>.4s, v28.4s
    stp q<add_105>, q<add_110>, [x11, #96] // @slothy:writes=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    stp q<column_product_107>, q<column_product_112>, [x6, #96] // @slothy:writes=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
slothy_zone4_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x6, x6, #128
    add x7, x7, #64
    subs x10, x10, #128
    cbz x10, .Lwntt_forward_twin_reduced_next
.Lwntt_forward_twin_reduced_loop:

    // Advance the two paired NEON forward tiles through the same public group.
slothy_zone5_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    add v<add_6>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    add v<add_11>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    sub v<sub_7>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    srshr v<reduce_quotient_10>.4s, v<add_6>.4s, #28
    sub v<sub_12>.4s, v<load_hi_3>.4s, v<load_hi_5>.4s
    srshr v<reduce_quotient_15>.4s, v<add_11>.4s, #28
    mls v<add_6>.4s, v<reduce_quotient_10>.4s, v28.4s
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    mls v<add_11>.4s, v<reduce_quotient_15>.4s, v28.4s
    mul v<column_product_13>.4s, v<sub_12>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_14>.4s, v<sub_12>.4s, v<input_1>.s[3]
    stp q<add_6>, q<add_11>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    sqrdmulh v<column_quotient_9>.4s, v<sub_7>.4s, v<input_1>.s[1]
    mul v<column_product_8>.4s, v<sub_7>.4s, v<input_1>.s[0]
    mls v<column_product_8>.4s, v<column_quotient_9>.4s, v28.4s
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    stp q<column_product_8>, q<column_product_13>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_16>, q<load_hi_17>, [x11, #0] // @slothy:reads=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    ldp q<load_lo_18>, q<load_hi_19>, [x6, #0] // @slothy:reads=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    add v<add_25>.4s, v<load_hi_17>.4s, v<load_hi_19>.4s
    sub v<sub_26>.4s, v<load_hi_17>.4s, v<load_hi_19>.4s
    add v<add_20>.4s, v<load_lo_16>.4s, v<load_lo_18>.4s
    sub v<sub_21>.4s, v<load_lo_16>.4s, v<load_lo_18>.4s
    srshr v<reduce_quotient_29>.4s, v<add_25>.4s, #28
    mls v<add_25>.4s, v<reduce_quotient_29>.4s, v28.4s
    srshr v<reduce_quotient_24>.4s, v<add_20>.4s, #28
    mls v<add_20>.4s, v<reduce_quotient_24>.4s, v28.4s
    mul v<column_product_27>.4s, v<sub_26>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_28>.4s, v<sub_26>.4s, v<input_1>.s[3]
    stp q<add_20>, q<add_25>, [x11, #0] // @slothy:writes=[outer_pair_ntt_x11_0,outer_pair_ntt_x11_16]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<input_1>.s[1]
    mls v<column_product_27>.4s, v<column_quotient_28>.4s, v28.4s
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    stp q<column_product_22>, q<column_product_27>, [x6, #0] // @slothy:writes=[outer_pair_ntt_x6_0,outer_pair_ntt_x6_16]
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    add v<add_40>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    sub v<sub_41>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    srshr v<reduce_quotient_39>.4s, v<add_35>.4s, #28
    sub v<sub_36>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    ldr q<input_30>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    mls v<add_35>.4s, v<reduce_quotient_39>.4s, v28.4s
    srshr v<reduce_quotient_44>.4s, v<add_40>.4s, #28
    mls v<add_40>.4s, v<reduce_quotient_44>.4s, v28.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_30>.s[0]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_30>.s[1]
    stp q<add_35>, q<add_40>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<input_30>.s[3]
    mul v<column_product_42>.4s, v<sub_41>.4s, v<input_30>.s[2]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    stp q<column_product_37>, q<column_product_42>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_47>, q<load_hi_48>, [x6, #32] // @slothy:reads=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_45>, q<load_hi_46>, [x11, #32] // @slothy:reads=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    add v<add_49>.4s, v<load_lo_45>.4s, v<load_lo_47>.4s
    sub v<sub_50>.4s, v<load_lo_45>.4s, v<load_lo_47>.4s
    add v<add_54>.4s, v<load_hi_46>.4s, v<load_hi_48>.4s
    sub v<sub_55>.4s, v<load_hi_46>.4s, v<load_hi_48>.4s
    srshr v<reduce_quotient_53>.4s, v<add_49>.4s, #28
    mls v<add_49>.4s, v<reduce_quotient_53>.4s, v28.4s
    srshr v<reduce_quotient_58>.4s, v<add_54>.4s, #28
    mls v<add_54>.4s, v<reduce_quotient_58>.4s, v28.4s
    sqrdmulh v<column_quotient_52>.4s, v<sub_50>.4s, v<input_30>.s[1]
    mul v<column_product_51>.4s, v<sub_50>.4s, v<input_30>.s[0]
    mls v<column_product_51>.4s, v<column_quotient_52>.4s, v28.4s
    sqrdmulh v<column_quotient_57>.4s, v<sub_55>.4s, v<input_30>.s[3]
    mul v<column_product_56>.4s, v<sub_55>.4s, v<input_30>.s[2]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    stp q<add_49>, q<add_54>, [x11, #32] // @slothy:writes=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    stp q<column_product_51>, q<column_product_56>, [x6, #32] // @slothy:writes=[outer_pair_ntt_x6_32,outer_pair_ntt_x6_48]
    ldp q<load_lo_62>, q<load_hi_63>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_60>, q<load_hi_61>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    add v<add_69>.4s, v<load_hi_61>.4s, v<load_hi_63>.4s
    add v<add_64>.4s, v<load_lo_60>.4s, v<load_lo_62>.4s
    sub v<sub_70>.4s, v<load_hi_61>.4s, v<load_hi_63>.4s
    srshr v<reduce_quotient_73>.4s, v<add_69>.4s, #28
    sub v<sub_65>.4s, v<load_lo_60>.4s, v<load_lo_62>.4s
    srshr v<reduce_quotient_68>.4s, v<add_64>.4s, #28
    mls v<add_64>.4s, v<reduce_quotient_68>.4s, v28.4s
    ldr q<input_59>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    mls v<add_69>.4s, v<reduce_quotient_73>.4s, v28.4s
    mul v<column_product_71>.4s, v<sub_70>.4s, v<input_59>.s[2]
    sqrdmulh v<column_quotient_72>.4s, v<sub_70>.4s, v<input_59>.s[3]
    stp q<add_64>, q<add_69>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sqrdmulh v<column_quotient_67>.4s, v<sub_65>.4s, v<input_59>.s[1]
    mul v<column_product_66>.4s, v<sub_65>.4s, v<input_59>.s[0]
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    stp q<column_product_66>, q<column_product_71>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_76>, q<load_hi_77>, [x6, #64] // @slothy:reads=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_74>, q<load_hi_75>, [x11, #64] // @slothy:reads=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    add v<add_78>.4s, v<load_lo_74>.4s, v<load_lo_76>.4s
    sub v<sub_79>.4s, v<load_lo_74>.4s, v<load_lo_76>.4s
    add v<add_83>.4s, v<load_hi_75>.4s, v<load_hi_77>.4s
    sub v<sub_84>.4s, v<load_hi_75>.4s, v<load_hi_77>.4s
    srshr v<reduce_quotient_82>.4s, v<add_78>.4s, #28
    mls v<add_78>.4s, v<reduce_quotient_82>.4s, v28.4s
    srshr v<reduce_quotient_87>.4s, v<add_83>.4s, #28
    mls v<add_83>.4s, v<reduce_quotient_87>.4s, v28.4s
    sqrdmulh v<column_quotient_81>.4s, v<sub_79>.4s, v<input_59>.s[1]
    mul v<column_product_80>.4s, v<sub_79>.4s, v<input_59>.s[0]
    stp q<add_78>, q<add_83>, [x11, #64] // @slothy:writes=[outer_pair_ntt_x11_64,outer_pair_ntt_x11_80]
    mul v<column_product_85>.4s, v<sub_84>.4s, v<input_59>.s[2]
    sqrdmulh v<column_quotient_86>.4s, v<sub_84>.4s, v<input_59>.s[3]
    mls v<column_product_80>.4s, v<column_quotient_81>.4s, v28.4s
    mls v<column_product_85>.4s, v<column_quotient_86>.4s, v28.4s
    stp q<column_product_80>, q<column_product_85>, [x6, #64] // @slothy:writes=[outer_pair_ntt_x6_64,outer_pair_ntt_x6_80]
    ldp q<load_lo_89>, q<load_hi_90>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    ldp q<load_lo_91>, q<load_hi_92>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    add v<add_98>.4s, v<load_hi_90>.4s, v<load_hi_92>.4s
    add v<add_93>.4s, v<load_lo_89>.4s, v<load_lo_91>.4s
    sub v<sub_99>.4s, v<load_hi_90>.4s, v<load_hi_92>.4s
    ldr q<input_88>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    sub v<sub_94>.4s, v<load_lo_89>.4s, v<load_lo_91>.4s
    srshr v<reduce_quotient_97>.4s, v<add_93>.4s, #28
    mls v<add_93>.4s, v<reduce_quotient_97>.4s, v28.4s
    srshr v<reduce_quotient_102>.4s, v<add_98>.4s, #28
    mls v<add_98>.4s, v<reduce_quotient_102>.4s, v28.4s
    mul v<column_product_95>.4s, v<sub_94>.4s, v<input_88>.s[0]
    sqrdmulh v<column_quotient_96>.4s, v<sub_94>.4s, v<input_88>.s[1]
    stp q<add_93>, q<add_98>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    mul v<column_product_100>.4s, v<sub_99>.4s, v<input_88>.s[2]
    sqrdmulh v<column_quotient_101>.4s, v<sub_99>.4s, v<input_88>.s[3]
    mls v<column_product_100>.4s, v<column_quotient_101>.4s, v28.4s
    mls v<column_product_95>.4s, v<column_quotient_96>.4s, v28.4s
    stp q<column_product_95>, q<column_product_100>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_105>, q<load_hi_106>, [x6, #96] // @slothy:reads=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
    ldp q<load_lo_103>, q<load_hi_104>, [x11, #96] // @slothy:reads=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    add v<add_107>.4s, v<load_lo_103>.4s, v<load_lo_105>.4s
    sub v<sub_108>.4s, v<load_lo_103>.4s, v<load_lo_105>.4s
    add v<add_112>.4s, v<load_hi_104>.4s, v<load_hi_106>.4s
    sub v<sub_113>.4s, v<load_hi_104>.4s, v<load_hi_106>.4s
    srshr v<reduce_quotient_111>.4s, v<add_107>.4s, #28
    mls v<add_107>.4s, v<reduce_quotient_111>.4s, v28.4s
    srshr v<reduce_quotient_116>.4s, v<add_112>.4s, #28
    mls v<add_112>.4s, v<reduce_quotient_116>.4s, v28.4s
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<input_88>.s[1]
    mul v<column_product_109>.4s, v<sub_108>.4s, v<input_88>.s[0]
    stp q<add_107>, q<add_112>, [x11, #96] // @slothy:writes=[outer_pair_ntt_x11_96,outer_pair_ntt_x11_112]
    sqrdmulh v<column_quotient_115>.4s, v<sub_113>.4s, v<input_88>.s[3]
    mul v<column_product_114>.4s, v<sub_113>.4s, v<input_88>.s[2]
    mls v<column_product_114>.4s, v<column_quotient_115>.4s, v28.4s
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    stp q<column_product_109>, q<column_product_114>, [x6, #96] // @slothy:writes=[outer_pair_ntt_x6_96,outer_pair_ntt_x6_112]
slothy_zone5_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x6, x6, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_forward_twin_reduced_loop
.Lwntt_forward_twin_reduced_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_reduced_group
    ret
.Lwntt_inverse:
    mov x12, x7
.Lwntt_inverse_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Advance two paired NEON DIT tiles at each iteration.
slothy_zone6_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    sqrdmulh v<column_quotient_10>.4s, v<load_hi_5>.4s, v<input_1>.s[3]
    mul v<column_product_9>.4s, v<load_hi_5>.4s, v<input_1>.s[2]
    srshr v<reduce_quotient_6>.4s, v<load_lo_4>.4s, #28
    mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s
    mls v<load_lo_4>.4s, v<reduce_quotient_6>.4s, v28.4s
    add v<add_11>.4s, v<load_hi_3>.4s, v<column_product_9>.4s
    add v<add_7>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    stp q<add_7>, q<add_11>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    sub v<sub_8>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    sub v<sub_12>.4s, v<load_hi_3>.4s, v<column_product_9>.4s
    stp q<sub_8>, q<sub_12>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_16>, q<load_hi_17>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldr q<input_13>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    mul v<column_product_18>.4s, v<load_lo_16>.4s, v<input_13>.s[0]
    mul v<column_product_22>.4s, v<load_hi_17>.4s, v<input_13>.s[2]
    sqrdmulh v<column_quotient_19>.4s, v<load_lo_16>.4s, v<input_13>.s[1]
    sqrdmulh v<column_quotient_23>.4s, v<load_hi_17>.4s, v<input_13>.s[3]
    ldp q<load_lo_14>, q<load_hi_15>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    add v<add_24>.4s, v<load_hi_15>.4s, v<column_product_22>.4s
    sub v<sub_21>.4s, v<load_lo_14>.4s, v<column_product_18>.4s
    sub v<sub_25>.4s, v<load_hi_15>.4s, v<column_product_22>.4s
    add v<add_20>.4s, v<load_lo_14>.4s, v<column_product_18>.4s
    stp q<add_20>, q<add_24>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    stp q<sub_21>, q<sub_25>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_29>, q<load_hi_30>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldr q<input_26>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    sqrdmulh v<column_quotient_36>.4s, v<load_hi_30>.4s, v<input_26>.s[3]
    mul v<column_product_31>.4s, v<load_lo_29>.4s, v<input_26>.s[0]
    mul v<column_product_35>.4s, v<load_hi_30>.4s, v<input_26>.s[2]
    sqrdmulh v<column_quotient_32>.4s, v<load_lo_29>.4s, v<input_26>.s[1]
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    add v<add_33>.4s, v<load_lo_27>.4s, v<column_product_31>.4s
    add v<add_37>.4s, v<load_hi_28>.4s, v<column_product_35>.4s
    sub v<sub_34>.4s, v<load_lo_27>.4s, v<column_product_31>.4s
    stp q<add_33>, q<add_37>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sub v<sub_38>.4s, v<load_hi_28>.4s, v<column_product_35>.4s
    stp q<sub_34>, q<sub_38>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldr q<input_39>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    ldp q<load_lo_42>, q<load_hi_43>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    sqrdmulh v<column_quotient_45>.4s, v<load_lo_42>.4s, v<input_39>.s[1]
    sqrdmulh v<column_quotient_49>.4s, v<load_hi_43>.4s, v<input_39>.s[3]
    mul v<column_product_44>.4s, v<load_lo_42>.4s, v<input_39>.s[0]
    mul v<column_product_48>.4s, v<load_hi_43>.4s, v<input_39>.s[2]
    ldp q<load_lo_40>, q<load_hi_41>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    mls v<column_product_48>.4s, v<column_quotient_49>.4s, v28.4s
    mls v<column_product_44>.4s, v<column_quotient_45>.4s, v28.4s
    add v<add_50>.4s, v<load_hi_41>.4s, v<column_product_48>.4s
    add v<add_46>.4s, v<load_lo_40>.4s, v<column_product_44>.4s
    stp q<add_46>, q<add_50>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    sub v<sub_47>.4s, v<load_lo_40>.4s, v<column_product_44>.4s
    sub v<sub_51>.4s, v<load_hi_41>.4s, v<column_product_48>.4s
    stp q<sub_47>, q<sub_51>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
slothy_zone6_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    cbz x10, .Lwntt_inverse_next
.Lwntt_inverse_loop:

    // Advance two paired NEON DIT tiles at each iteration.
slothy_zone7_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    mul v<column_product_10>.4s, v<load_hi_5>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_11>.4s, v<load_hi_5>.4s, v<input_1>.s[3]
    mul v<column_product_6>.4s, v<load_lo_4>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_7>.4s, v<load_lo_4>.4s, v<input_1>.s[1]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    mls v<column_product_6>.4s, v<column_quotient_7>.4s, v28.4s
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    add v<add_8>.4s, v<load_lo_2>.4s, v<column_product_6>.4s
    add v<add_12>.4s, v<load_hi_3>.4s, v<column_product_10>.4s
    sub v<sub_13>.4s, v<load_hi_3>.4s, v<column_product_10>.4s
    sub v<sub_9>.4s, v<load_lo_2>.4s, v<column_product_6>.4s
    stp q<add_8>, q<add_12>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    stp q<sub_9>, q<sub_13>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_14>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    ldp q<load_lo_17>, q<load_hi_18>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    sqrdmulh v<column_quotient_20>.4s, v<load_lo_17>.4s, v<input_14>.s[1]
    mul v<column_product_19>.4s, v<load_lo_17>.4s, v<input_14>.s[0]
    mul v<column_product_23>.4s, v<load_hi_18>.4s, v<input_14>.s[2]
    sqrdmulh v<column_quotient_24>.4s, v<load_hi_18>.4s, v<input_14>.s[3]
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    mls v<column_product_23>.4s, v<column_quotient_24>.4s, v28.4s
    mls v<column_product_19>.4s, v<column_quotient_20>.4s, v28.4s
    add v<add_25>.4s, v<load_hi_16>.4s, v<column_product_23>.4s
    sub v<sub_26>.4s, v<load_hi_16>.4s, v<column_product_23>.4s
    sub v<sub_22>.4s, v<load_lo_15>.4s, v<column_product_19>.4s
    add v<add_21>.4s, v<load_lo_15>.4s, v<column_product_19>.4s
    stp q<add_21>, q<add_25>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    stp q<sub_22>, q<sub_26>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldr q<input_27>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    ldp q<load_lo_30>, q<load_hi_31>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    mul v<column_product_36>.4s, v<load_hi_31>.4s, v<input_27>.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<load_lo_30>.4s, v<input_27>.s[1]
    sqrdmulh v<column_quotient_37>.4s, v<load_hi_31>.4s, v<input_27>.s[3]
    mul v<column_product_32>.4s, v<load_lo_30>.4s, v<input_27>.s[0]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    ldp q<load_lo_28>, q<load_hi_29>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    add v<add_34>.4s, v<load_lo_28>.4s, v<column_product_32>.4s
    add v<add_38>.4s, v<load_hi_29>.4s, v<column_product_36>.4s
    sub v<sub_39>.4s, v<load_hi_29>.4s, v<column_product_36>.4s
    sub v<sub_35>.4s, v<load_lo_28>.4s, v<column_product_32>.4s
    stp q<add_34>, q<add_38>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    stp q<sub_35>, q<sub_39>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldr q<input_40>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    ldp q<load_lo_43>, q<load_hi_44>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    mul v<column_product_45>.4s, v<load_lo_43>.4s, v<input_40>.s[0]
    mul v<column_product_49>.4s, v<load_hi_44>.4s, v<input_40>.s[2]
    sqrdmulh v<column_quotient_50>.4s, v<load_hi_44>.4s, v<input_40>.s[3]
    sqrdmulh v<column_quotient_46>.4s, v<load_lo_43>.4s, v<input_40>.s[1]
    mls v<column_product_49>.4s, v<column_quotient_50>.4s, v28.4s
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    ldp q<load_lo_41>, q<load_hi_42>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    add v<add_47>.4s, v<load_lo_41>.4s, v<column_product_45>.4s
    add v<add_51>.4s, v<load_hi_42>.4s, v<column_product_49>.4s
    stp q<add_47>, q<add_51>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    sub v<sub_52>.4s, v<load_hi_42>.4s, v<column_product_49>.4s
    sub v<sub_48>.4s, v<load_lo_41>.4s, v<column_product_45>.4s
    stp q<sub_48>, q<sub_52>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
slothy_zone7_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_inverse_loop
.Lwntt_inverse_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_pack:
    movi v23.2d, #0
    movi v22.2d, #0
    ldr q27, [x7, #80]
    ldr q24, [x7, #32]
    ldr q31, [x7, #48]

    // Prepare the first four-limb CRT tile.
slothy_zone17_begin:
    ldr q28, [x10, #0] // @slothy:reads=[ntt_x10_0]
    ldr q29, [x12, #0] // @slothy:reads=[ntt_x12_0]
    ldr q25, [x8, #0] // @slothy:reads=[ntt_x8_0]
    ldr q26, [x6, #0] // @slothy:reads=[ntt_x6_0]
    shadd v<shadd_3>.4s, v28.4s, v29.4s
    shadd v<shadd_2>.4s, v25.4s, v26.4s
    shadd v<shadd_4>.4s, v<shadd_2>.4s, v<shadd_3>.4s
    add v<add_6>.4s, v25.4s, v26.4s
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    add v<add_7>.4s, v28.4s, v29.4s
    ssra v<shadd_4>.4s, v<input_1>.4s, #2
    add v<add_8>.4s, v<add_6>.4s, v<add_7>.4s
    srshr v<estimated_quotient_5>.4s, v<shadd_4>.4s, #26
    add v30.4s, v<add_8>.4s, v<input_1>.4s
    mls v30.4s, v<estimated_quotient_5>.4s, v31.s[3]
    smov x11, v30.s[0]
    lsl x11, x11, #19
slothy_zone17_end:
    sub x9, x9, #16
    cbz x9, .Lwntt_pack_tail
.Lwntt_pack_loop:

    // Overlap the next tile's CRT quotient with the current high-half carry.
slothy_zone12_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    smull v<low_4>.2d, v30.2s, v<load_lo_1>.s[0]
    smull2 v<high_10>.2d, v30.4s, v<load_hi_2>.s[0]
    smull v<delayed_even_6>.2d, v30.2s, v24.s[0]
    smull2 v<low_9>.2d, v30.4s, v<load_lo_1>.s[0]
    smull v<high_5>.2d, v30.2s, v<load_hi_2>.s[0]
    smull2 v<delayed_even_11>.2d, v30.4s, v24.s[0]
    smlal v<delayed_even_6>.2d, v25.2s, v24.s[1]
    smlal v<low_4>.2d, v25.2s, v<load_lo_1>.s[1]
    smlal v<high_5>.2d, v25.2s, v<load_hi_2>.s[1]
    smlal2 v<high_10>.2d, v25.4s, v<load_hi_2>.s[1]
    smlal2 v<delayed_even_11>.2d, v25.4s, v24.s[1]
    smlal2 v<low_9>.2d, v25.4s, v<load_lo_1>.s[1]
    smlal v<low_4>.2d, v26.2s, v<load_lo_1>.s[2]
    smlal2 v<low_9>.2d, v26.4s, v<load_lo_1>.s[2]
    smlal v<high_5>.2d, v26.2s, v<load_hi_2>.s[2]
    smlal2 v<high_10>.2d, v26.4s, v<load_hi_2>.s[2]
    smlal2 v<delayed_even_11>.2d, v26.4s, v24.s[2]
    smlal v<delayed_even_6>.2d, v26.2s, v24.s[2]
    smlal2 v<low_9>.2d, v28.4s, v<load_lo_1>.s[3]
    smlal v<low_4>.2d, v28.2s, v<load_lo_1>.s[3]
    smlal2 v<delayed_even_11>.2d, v28.4s, v24.s[3]
    smlal2 v<high_10>.2d, v28.4s, v<load_hi_2>.s[3]
    smlal v<high_5>.2d, v28.2s, v<load_hi_2>.s[3]
    smlal v<delayed_even_6>.2d, v28.2s, v24.s[3]
    smlal2 v<high_10>.2d, v29.4s, v31.s[1]
    smlal v<low_4>.2d, v29.2s, v31.s[0]
    smlal v<high_5>.2d, v29.2s, v31.s[1]
    smlal2 v<delayed_even_11>.2d, v29.4s, v31.s[2]
    smlal2 v<low_9>.2d, v29.4s, v31.s[0]
    smlal v<delayed_even_6>.2d, v29.2s, v31.s[2]
    ldr q28, [x10, #16] // @slothy:reads=[ntt_x10_16]
    ldr q29, [x12, #16] // @slothy:reads=[ntt_x12_16]
    ldr q25, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q26, [x6, #16] // @slothy:reads=[ntt_x6_16]
    shadd v<shadd_15>.4s, v25.4s, v26.4s
    shadd v<shadd_16>.4s, v28.4s, v29.4s
    shadd v<shadd_17>.4s, v<shadd_15>.4s, v<shadd_16>.4s
    add v<add_20>.4s, v28.4s, v29.4s
    add v<add_19>.4s, v25.4s, v26.4s
    add v<add_21>.4s, v<add_19>.4s, v<add_20>.4s
    ext v<previous_correction_3>.16b, v22.16b, v30.16b, #12
    mov v22.16b, v30.16b
    smlal v<high_5>.2d, v<previous_correction_3>.2s, v27.s[0]
    smlal2 v<high_10>.2d, v<previous_correction_3>.4s, v27.s[0]
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ssra v<shadd_17>.4s, v<input_14>.4s, #2
    add v30.4s, v<add_21>.4s, v<input_14>.4s
    srshr v<estimated_quotient_18>.4s, v<shadd_17>.4s, #26
    ext v<previous_even_7>.16b, v23.16b, v<delayed_even_6>.16b, #8
    mls v30.4s, v<estimated_quotient_18>.4s, v31.s[3]
    mov v23.16b, v<delayed_even_11>.16b
    ext v<next_correction_22>.16b, v22.16b, v30.16b, #4
    add v<add_8>.2d, v<low_4>.2d, v<previous_even_7>.2d
    umov x<umov_23>, v<add_8>.d[0]
    smlal v<high_5>.2d, v<next_correction_22>.2s, v27.s[1]
    umov x<umov_24>, v<high_5>.d[0]
    add x<add_25>, x<umov_23>, x11, asr #32
    umov x<umov_28>, v<add_8>.d[1]
    bfi x11, x<add_25>, #32, #32
    ext v<previous_even_12>.16b, v<delayed_even_6>.16b, v<delayed_even_11>.16b, #8
    add x<add_26>, x<umov_24>, x<add_25>, asr #32
    add v<add_13>.2d, v<low_9>.2d, v<previous_even_12>.2d
    umov x<umov_29>, v<high_5>.d[1]
    add x<add_30>, x<umov_28>, x<add_26>, asr #32
    extr x<extr_27>, x<add_26>, x11, #19
    add x<add_31>, x<umov_29>, x<add_30>, asr #32
    smlal2 v<high_10>.2d, v<next_correction_22>.4s, v27.s[1]
    bfi x<add_26>, x<add_30>, #32, #32
    umov x<umov_33>, v<add_13>.d[0]
    add x<add_35>, x<umov_33>, x<add_31>, asr #32
    extr x<extr_32>, x<add_31>, x<add_26>, #19
    stp x<extr_27>, x<extr_32>, [x0, #0] // @slothy:writes=[ntt_x0_0,ntt_x0_8]
    umov x<umov_34>, v<high_10>.d[0]
    umov x<umov_38>, v<add_13>.d[1]
    bfi x<add_31>, x<add_35>, #32, #32
    add x<add_36>, x<umov_34>, x<add_35>, asr #32
    umov x<umov_39>, v<high_10>.d[1]
    extr x<extr_37>, x<add_36>, x<add_31>, #19
    add x<add_40>, x<umov_38>, x<add_36>, asr #32
    bfi x<add_36>, x<add_40>, #32, #32
    add x<add_41>, x<umov_39>, x<add_40>, asr #32
    mov x11, x<add_41>
    extr x<extr_42>, x<add_41>, x<add_36>, #19
    stp x<extr_37>, x<extr_42>, [x0, #16] // @slothy:writes=[ntt_x0_16,ntt_x0_24]
slothy_zone12_end:
    add x8, x8, #16
    add x6, x6, #16
    add x10, x10, #16
    add x12, x12, #16
    add x5, x5, #16
    add x0, x0, #32
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
.Lwntt_pack_tail:

    // Finish the last CRT tile without a preload.
slothy_zone18_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    smull v<delayed_even_6>.2d, v30.2s, v24.s[0]
    smlal v<delayed_even_6>.2d, v25.2s, v24.s[1]
    smull v<low_4>.2d, v30.2s, v<load_lo_1>.s[0]
    smull v<high_5>.2d, v30.2s, v<load_hi_2>.s[0]
    smlal v<low_4>.2d, v25.2s, v<load_lo_1>.s[1]
    smlal v<high_5>.2d, v25.2s, v<load_hi_2>.s[1]
    smlal v<delayed_even_6>.2d, v26.2s, v24.s[2]
    smlal v<low_4>.2d, v26.2s, v<load_lo_1>.s[2]
    smlal v<high_5>.2d, v26.2s, v<load_hi_2>.s[2]
    ext v<previous_correction_3>.16b, v22.16b, v30.16b, #12
    smlal v<delayed_even_6>.2d, v28.2s, v24.s[3]
    mov v22.16b, v30.16b
    smlal v<low_4>.2d, v28.2s, v<load_lo_1>.s[3]
    smull2 v<high_10>.2d, v30.4s, v<load_hi_2>.s[0]
    smlal v<high_5>.2d, v28.2s, v<load_hi_2>.s[3]
    smull2 v<low_9>.2d, v30.4s, v<load_lo_1>.s[0]
    smlal v<delayed_even_6>.2d, v29.2s, v31.s[2]
    smull2 v<delayed_even_11>.2d, v30.4s, v24.s[0]
    smlal v<low_4>.2d, v29.2s, v31.s[0]
    smlal v<high_5>.2d, v29.2s, v31.s[1]
    movi v30.2d, #0
    smlal2 v<delayed_even_11>.2d, v25.4s, v24.s[1]
    smlal2 v<high_10>.2d, v25.4s, v<load_hi_2>.s[1]
    smlal v<high_5>.2d, v<previous_correction_3>.2s, v27.s[0]
    smlal2 v<delayed_even_11>.2d, v26.4s, v24.s[2]
    smlal2 v<low_9>.2d, v25.4s, v<load_lo_1>.s[1]
    smlal2 v<low_9>.2d, v26.4s, v<load_lo_1>.s[2]
    smlal2 v<delayed_even_11>.2d, v28.4s, v24.s[3]
    smlal2 v<high_10>.2d, v26.4s, v<load_hi_2>.s[2]
    smlal2 v<low_9>.2d, v28.4s, v<load_lo_1>.s[3]
    ext v<previous_even_7>.16b, v23.16b, v<delayed_even_6>.16b, #8
    add v<add_8>.2d, v<low_4>.2d, v<previous_even_7>.2d
    ext v<next_correction_14>.16b, v22.16b, v30.16b, #4
    smlal v<high_5>.2d, v<next_correction_14>.2s, v27.s[1]
    umov x<umov_15>, v<add_8>.d[0]
    add x<add_17>, x<umov_15>, x11, asr #32
    smlal2 v<delayed_even_11>.2d, v29.4s, v31.s[2]
    smlal2 v<high_10>.2d, v28.4s, v<load_hi_2>.s[3]
    umov x<umov_16>, v<high_5>.d[0]
    smlal2 v<high_10>.2d, v29.4s, v31.s[1]
    mov v23.16b, v<delayed_even_11>.16b
    bfi x11, x<add_17>, #32, #32
    ext v<previous_even_12>.16b, v<delayed_even_6>.16b, v<delayed_even_11>.16b, #8
    smlal2 v<low_9>.2d, v29.4s, v31.s[0]
    add x<add_18>, x<umov_16>, x<add_17>, asr #32
    umov x<umov_20>, v<add_8>.d[1]
    smlal2 v<high_10>.2d, v<previous_correction_3>.4s, v27.s[0]
    extr x<extr_19>, x<add_18>, x11, #19
    add v<add_13>.2d, v<low_9>.2d, v<previous_even_12>.2d
    add x<add_22>, x<umov_20>, x<add_18>, asr #32
    umov x<umov_21>, v<high_5>.d[1]
    bfi x<add_18>, x<add_22>, #32, #32
    add x<add_23>, x<umov_21>, x<add_22>, asr #32
    umov x<umov_25>, v<add_13>.d[0]
    smlal2 v<high_10>.2d, v<next_correction_14>.4s, v27.s[1]
    extr x<extr_24>, x<add_23>, x<add_18>, #19
    add x<add_27>, x<umov_25>, x<add_23>, asr #32
    stp x<extr_19>, x<extr_24>, [x0, #0] // @slothy:writes=[ntt_x0_0,ntt_x0_8]
    umov x<umov_26>, v<high_10>.d[0]
    umov x<umov_30>, v<add_13>.d[1]
    bfi x<add_23>, x<add_27>, #32, #32
    add x<add_28>, x<umov_26>, x<add_27>, asr #32
    umov x<umov_31>, v<high_10>.d[1]
    add x<add_32>, x<umov_30>, x<add_28>, asr #32
    extr x<extr_29>, x<add_28>, x<add_23>, #19
    add x<add_33>, x<umov_31>, x<add_32>, asr #32
    bfi x<add_28>, x<add_32>, #32, #32
    extr x<extr_34>, x<add_33>, x<add_28>, #19
    mov x11, x<add_33>
    stp x<extr_29>, x<extr_34>, [x0, #16] // @slothy:writes=[ntt_x0_16,ntt_x0_24]
slothy_zone18_end:
    ret
.Lwntt_spectral_radix8_0:

    // Overlap the even transform with three rotations for the odd frequencies.
slothy_zone13_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_6>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_7>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    ldp q<load_lo_9>, q<load_hi_10>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    ldp q<load_lo_27>, q<load_hi_28>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    ldp q<load_lo_25>, q<load_hi_26>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    add v<add_29>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    sub v<sub_14>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    add v<add_13>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    add v<add_15>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    sub v<sub_16>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    ldp q<load_lo_17>, q<load_hi_18>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_19>, q<load_hi_20>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    sub v<sub_22>.4s, v<load_lo_17>.4s, v<load_lo_19>.4s
    add v<add_21>.4s, v<load_lo_17>.4s, v<load_lo_19>.4s
    add v<add_23>.4s, v<load_hi_18>.4s, v<load_hi_20>.4s
    sub v<sub_24>.4s, v<load_hi_18>.4s, v<load_hi_20>.4s
    sub v<sub_30>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    add v<add_31>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    sub v<sub_32>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    add v<add_53>.4s, v<sub_8>.4s, v<sub_24>.4s
    sub v<sub_54>.4s, v<sub_8>.4s, v<sub_24>.4s
    add v<add_55>.4s, v<sub_16>.4s, v<sub_32>.4s
    sub v<sub_56>.4s, v<sub_16>.4s, v<sub_32>.4s
    srshr v<reduce_quotient_57>.4s, v<sub_6>.4s, #28
    mls v<sub_6>.4s, v<reduce_quotient_57>.4s, v28.4s
    add v<add_33>.4s, v<add_5>.4s, v<add_21>.4s
    sub v<sub_34>.4s, v<add_5>.4s, v<add_21>.4s
    mul v<column_product_58>.4s, v<sub_22>.4s, v23.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_22>.4s, v23.s[1]
    add v<add_35>.4s, v<add_7>.4s, v<add_23>.4s
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sub v<sub_36>.4s, v<add_7>.4s, v<add_23>.4s
    add v<add_60>.4s, v<sub_6>.4s, v<column_product_58>.4s
    mul v<column_product_62>.4s, v<add_53>.4s, v26.s[0]
    sqrdmulh v<column_quotient_63>.4s, v<add_53>.4s, v26.s[1]
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    mul v<column_product_64>.4s, v<sub_54>.4s, v26.s[2]
    sqrdmulh v<column_quotient_65>.4s, v<sub_54>.4s, v26.s[3]
    mul v<column_product_37>.4s, v<sub_36>.4s, v23.s[0]
    mls v<column_product_64>.4s, v<column_quotient_65>.4s, v28.4s
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v23.s[1]
    mul v<column_product_67>.4s, v<sub_30>.4s, v23.s[0]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    sqrdmulh v<column_quotient_68>.4s, v<sub_30>.4s, v23.s[1]
    sub v<sub_40>.4s, v<add_33>.4s, v<add_35>.4s
    add v<add_39>.4s, v<add_33>.4s, v<add_35>.4s
    sub v<sub_61>.4s, v<sub_6>.4s, v<column_product_58>.4s
    mls v<column_product_67>.4s, v<column_quotient_68>.4s, v28.4s
    add v<add_43>.4s, v<add_13>.4s, v<add_29>.4s
    srshr v<reduce_quotient_66>.4s, v<sub_14>.4s, #28
    mls v<sub_14>.4s, v<reduce_quotient_66>.4s, v28.4s
    sub v<sub_44>.4s, v<add_13>.4s, v<add_29>.4s
    mul v<column_product_71>.4s, v<add_55>.4s, v26.s[0]
    add v<add_41>.4s, v<sub_34>.4s, v<column_product_37>.4s
    sub v<sub_42>.4s, v<sub_34>.4s, v<column_product_37>.4s
    sqrdmulh v<column_quotient_72>.4s, v<add_55>.4s, v26.s[1]
    add v<add_69>.4s, v<sub_14>.4s, v<column_product_67>.4s
    sub v<sub_46>.4s, v<add_15>.4s, v<add_31>.4s
    mul v<column_product_47>.4s, v<sub_46>.4s, v23.s[0]
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    mul v<column_product_73>.4s, v<sub_56>.4s, v26.s[2]
    sub v<sub_70>.4s, v<sub_14>.4s, v<column_product_67>.4s
    add v<add_45>.4s, v<add_15>.4s, v<add_31>.4s
    sqrdmulh v<column_quotient_74>.4s, v<sub_56>.4s, v26.s[3]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    sqrdmulh v<column_quotient_48>.4s, v<sub_46>.4s, v23.s[1]
    add v<add_75>.4s, v<column_product_62>.4s, v<column_product_64>.4s
    sub v<sub_76>.4s, v<column_product_62>.4s, v<column_product_64>.4s
    mls v<column_product_47>.4s, v<column_quotient_48>.4s, v28.4s
    add v<add_49>.4s, v<add_43>.4s, v<add_45>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    mul v<column_product_89>.4s, v<add_49>.4s, v<load_lo_87>.s[0]
    sqrdmulh v<column_quotient_90>.4s, v<add_49>.4s, v<load_lo_87>.s[1]
    mls v<column_product_89>.4s, v<column_quotient_90>.4s, v28.4s
    add v<add_79>.4s, v<sub_61>.4s, v<sub_76>.4s
    add v<add_77>.4s, v<add_60>.4s, v<add_75>.4s
    sub v<sub_80>.4s, v<sub_61>.4s, v<sub_76>.4s
    sub v<sub_78>.4s, v<add_60>.4s, v<add_75>.4s
    sub v<sub_50>.4s, v<add_43>.4s, v<add_45>.4s
    add v<add_81>.4s, v<column_product_71>.4s, v<column_product_73>.4s
    add v<add_83>.4s, v<add_69>.4s, v<add_81>.4s
    sub v<sub_84>.4s, v<add_69>.4s, v<add_81>.4s
    sub v<sub_82>.4s, v<column_product_71>.4s, v<column_product_73>.4s
    add v<add_85>.4s, v<sub_70>.4s, v<sub_82>.4s
    add v<add_51>.4s, v<sub_44>.4s, v<column_product_47>.4s
    sub v<sub_52>.4s, v<sub_44>.4s, v<column_product_47>.4s
    sub v<sub_86>.4s, v<sub_70>.4s, v<sub_82>.4s
    smull v<quartic_accumulator_91>.2d, v<add_49>.2s, v<add_39>.s[0]
    ext v<quartic_wrapped_93>.16b, v<column_product_89>.16b, v<add_49>.16b, #12
    smull2 v<quartic_accumulator_92>.2d, v<add_49>.4s, v<add_39>.s[0]
    smlal v<quartic_accumulator_91>.2d, v<quartic_wrapped_93>.2s, v<add_39>.s[1]
    smlal2 v<quartic_accumulator_92>.2d, v<quartic_wrapped_93>.4s, v<add_39>.s[1]
    ext v<quartic_wrapped_94>.16b, v<column_product_89>.16b, v<add_49>.16b, #8
    smlal v<quartic_accumulator_91>.2d, v<quartic_wrapped_94>.2s, v<add_39>.s[2]
    ext v<quartic_wrapped_95>.16b, v<column_product_89>.16b, v<add_49>.16b, #4
    smlal2 v<quartic_accumulator_92>.2d, v<quartic_wrapped_94>.4s, v<add_39>.s[2]
    smlal2 v<quartic_accumulator_92>.2d, v<quartic_wrapped_95>.4s, v<add_39>.s[3]
    smlal v<quartic_accumulator_91>.2d, v<quartic_wrapped_95>.2s, v<add_39>.s[3]
    uzp1 v<uzp1_96>.4s, v<quartic_accumulator_91>.4s, v<quartic_accumulator_92>.4s
    mul v<mul_97>.4s, v<uzp1_96>.4s, v29.4s
    smlsl2 v<quartic_accumulator_92>.2d, v<mul_97>.4s, v28.4s
    smlsl v<quartic_accumulator_91>.2d, v<mul_97>.2s, v28.2s
    uzp2 v<uzp2_98>.4s, v<quartic_accumulator_91>.4s, v<quartic_accumulator_92>.4s
    srshr v<reduce_quotient_99>.4s, v<uzp2_98>.4s, #28
    mls v<uzp2_98>.4s, v<reduce_quotient_99>.4s, v28.4s
    mul v<column_product_100>.4s, v<sub_50>.4s, v<load_lo_87>.s[2]
    sqrdmulh v<column_quotient_101>.4s, v<sub_50>.4s, v<load_lo_87>.s[3]
    smull v<quartic_accumulator_102>.2d, v<sub_50>.2s, v<sub_40>.s[0]
    mls v<column_product_100>.4s, v<column_quotient_101>.4s, v28.4s
    ext v<quartic_wrapped_104>.16b, v<column_product_100>.16b, v<sub_50>.16b, #12
    smlal v<quartic_accumulator_102>.2d, v<quartic_wrapped_104>.2s, v<sub_40>.s[1]
    smull2 v<quartic_accumulator_103>.2d, v<sub_50>.4s, v<sub_40>.s[0]
    smlal2 v<quartic_accumulator_103>.2d, v<quartic_wrapped_104>.4s, v<sub_40>.s[1]
    ext v<quartic_wrapped_105>.16b, v<column_product_100>.16b, v<sub_50>.16b, #8
    ext v<quartic_wrapped_106>.16b, v<column_product_100>.16b, v<sub_50>.16b, #4
    smlal2 v<quartic_accumulator_103>.2d, v<quartic_wrapped_105>.4s, v<sub_40>.s[2]
    smlal v<quartic_accumulator_102>.2d, v<quartic_wrapped_105>.2s, v<sub_40>.s[2]
    smlal2 v<quartic_accumulator_103>.2d, v<quartic_wrapped_106>.4s, v<sub_40>.s[3]
    smlal v<quartic_accumulator_102>.2d, v<quartic_wrapped_106>.2s, v<sub_40>.s[3]
    uzp1 v<uzp1_107>.4s, v<quartic_accumulator_102>.4s, v<quartic_accumulator_103>.4s
    mul v<mul_108>.4s, v<uzp1_107>.4s, v29.4s
    smlsl2 v<quartic_accumulator_103>.2d, v<mul_108>.4s, v28.4s
    smlsl v<quartic_accumulator_102>.2d, v<mul_108>.2s, v28.2s
    uzp2 v<uzp2_109>.4s, v<quartic_accumulator_102>.4s, v<quartic_accumulator_103>.4s
    sqrdmulh v<column_quotient_112>.4s, v<add_51>.4s, v<load_hi_88>.s[1]
    mul v<column_product_111>.4s, v<add_51>.4s, v<load_hi_88>.s[0]
    mls v<column_product_111>.4s, v<column_quotient_112>.4s, v28.4s
    smull2 v<quartic_accumulator_114>.2d, v<add_51>.4s, v<add_41>.s[0]
    smull v<quartic_accumulator_113>.2d, v<add_51>.2s, v<add_41>.s[0]
    ext v<quartic_wrapped_115>.16b, v<column_product_111>.16b, v<add_51>.16b, #12
    smlal v<quartic_accumulator_113>.2d, v<quartic_wrapped_115>.2s, v<add_41>.s[1]
    smlal2 v<quartic_accumulator_114>.2d, v<quartic_wrapped_115>.4s, v<add_41>.s[1]
    ext v<quartic_wrapped_116>.16b, v<column_product_111>.16b, v<add_51>.16b, #8
    srshr v<reduce_quotient_110>.4s, v<uzp2_109>.4s, #28
    mls v<uzp2_109>.4s, v<reduce_quotient_110>.4s, v28.4s
    ext v<quartic_wrapped_117>.16b, v<column_product_111>.16b, v<add_51>.16b, #4
    smlal2 v<quartic_accumulator_114>.2d, v<quartic_wrapped_116>.4s, v<add_41>.s[2]
    smlal v<quartic_accumulator_113>.2d, v<quartic_wrapped_116>.2s, v<add_41>.s[2]
    smlal v<quartic_accumulator_113>.2d, v<quartic_wrapped_117>.2s, v<add_41>.s[3]
    smlal2 v<quartic_accumulator_114>.2d, v<quartic_wrapped_117>.4s, v<add_41>.s[3]
    uzp1 v<uzp1_118>.4s, v<quartic_accumulator_113>.4s, v<quartic_accumulator_114>.4s
    mul v<mul_119>.4s, v<uzp1_118>.4s, v29.4s
    smlsl2 v<quartic_accumulator_114>.2d, v<mul_119>.4s, v28.4s
    smlsl v<quartic_accumulator_113>.2d, v<mul_119>.2s, v28.2s
    uzp2 v<uzp2_120>.4s, v<quartic_accumulator_113>.4s, v<quartic_accumulator_114>.4s
    mul v<column_product_121>.4s, v<sub_52>.4s, v<load_hi_88>.s[2]
    sqrdmulh v<column_quotient_122>.4s, v<sub_52>.4s, v<load_hi_88>.s[3]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    smull v<quartic_accumulator_123>.2d, v<sub_52>.2s, v<sub_42>.s[0]
    smull2 v<quartic_accumulator_124>.2d, v<sub_52>.4s, v<sub_42>.s[0]
    ext v<quartic_wrapped_125>.16b, v<column_product_121>.16b, v<sub_52>.16b, #12
    smlal2 v<quartic_accumulator_124>.2d, v<quartic_wrapped_125>.4s, v<sub_42>.s[1]
    smlal v<quartic_accumulator_123>.2d, v<quartic_wrapped_125>.2s, v<sub_42>.s[1]
    ext v<quartic_wrapped_126>.16b, v<column_product_121>.16b, v<sub_52>.16b, #8
    smlal v<quartic_accumulator_123>.2d, v<quartic_wrapped_126>.2s, v<sub_42>.s[2]
    ext v<quartic_wrapped_127>.16b, v<column_product_121>.16b, v<sub_52>.16b, #4
    smlal2 v<quartic_accumulator_124>.2d, v<quartic_wrapped_126>.4s, v<sub_42>.s[2]
    smlal v<quartic_accumulator_123>.2d, v<quartic_wrapped_127>.2s, v<sub_42>.s[3]
    smlal2 v<quartic_accumulator_124>.2d, v<quartic_wrapped_127>.4s, v<sub_42>.s[3]
    uzp1 v<uzp1_128>.4s, v<quartic_accumulator_123>.4s, v<quartic_accumulator_124>.4s
    mul v<mul_129>.4s, v<uzp1_128>.4s, v29.4s
    smlsl v<quartic_accumulator_123>.2d, v<mul_129>.2s, v28.2s
    smlsl2 v<quartic_accumulator_124>.2d, v<mul_129>.4s, v28.4s
    uzp2 v<uzp2_130>.4s, v<quartic_accumulator_123>.4s, v<quartic_accumulator_124>.4s
    add v<add_131>.4s, v<uzp2_98>.4s, v<uzp2_109>.4s
    sub v<sub_132>.4s, v<uzp2_98>.4s, v<uzp2_109>.4s
    add v<add_133>.4s, v<uzp2_120>.4s, v<uzp2_130>.4s
    sub v<sub_134>.4s, v<uzp2_120>.4s, v<uzp2_130>.4s
    sub v<sub_136>.4s, v<add_131>.4s, v<add_133>.4s
    mul v<column_product_137>.4s, v<sub_134>.4s, v25.s[0]
    sqrdmulh v<column_quotient_138>.4s, v<sub_134>.4s, v25.s[1]
    ldp q<load_lo_141>, q<load_hi_142>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sqrdmulh v<column_quotient_144>.4s, v<add_83>.4s, v<load_lo_141>.s[1]
    mul v<column_product_143>.4s, v<add_83>.4s, v<load_lo_141>.s[0]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    smull v<quartic_accumulator_145>.2d, v<add_83>.2s, v<add_77>.s[0]
    ext v<quartic_wrapped_147>.16b, v<column_product_143>.16b, v<add_83>.16b, #12
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_147>.2s, v<add_77>.s[1]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    add v<add_139>.4s, v<sub_132>.4s, v<column_product_137>.4s
    sub v<sub_140>.4s, v<sub_132>.4s, v<column_product_137>.4s
    smull2 v<quartic_accumulator_146>.2d, v<add_83>.4s, v<add_77>.s[0]
    ext v<quartic_wrapped_148>.16b, v<column_product_143>.16b, v<add_83>.16b, #8
    ext v<quartic_wrapped_149>.16b, v<column_product_143>.16b, v<add_83>.16b, #4
    mul v<column_product_153>.4s, v<sub_84>.4s, v<load_lo_141>.s[2]
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_147>.4s, v<add_77>.s[1]
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_148>.4s, v<add_77>.s[2]
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_148>.2s, v<add_77>.s[2]
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_149>.2s, v<add_77>.s[3]
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_149>.4s, v<add_77>.s[3]
    uzp1 v<uzp1_150>.4s, v<quartic_accumulator_145>.4s, v<quartic_accumulator_146>.4s
    mul v<mul_151>.4s, v<uzp1_150>.4s, v29.4s
    smlsl v<quartic_accumulator_145>.2d, v<mul_151>.2s, v28.2s
    smlsl2 v<quartic_accumulator_146>.2d, v<mul_151>.4s, v28.4s
    uzp2 v<uzp2_152>.4s, v<quartic_accumulator_145>.4s, v<quartic_accumulator_146>.4s
    sqrdmulh v<column_quotient_154>.4s, v<sub_84>.4s, v<load_lo_141>.s[3]
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    smull2 v<quartic_accumulator_156>.2d, v<sub_84>.4s, v<sub_78>.s[0]
    ext v<quartic_wrapped_157>.16b, v<column_product_153>.16b, v<sub_84>.16b, #12
    smull v<quartic_accumulator_155>.2d, v<sub_84>.2s, v<sub_78>.s[0]
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_157>.2s, v<sub_78>.s[1]
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_157>.4s, v<sub_78>.s[1]
    ext v<quartic_wrapped_158>.16b, v<column_product_153>.16b, v<sub_84>.16b, #8
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_158>.4s, v<sub_78>.s[2]
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_158>.2s, v<sub_78>.s[2]
    ext v<quartic_wrapped_159>.16b, v<column_product_153>.16b, v<sub_84>.16b, #4
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_159>.2s, v<sub_78>.s[3]
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_159>.4s, v<sub_78>.s[3]
    uzp1 v<uzp1_160>.4s, v<quartic_accumulator_155>.4s, v<quartic_accumulator_156>.4s
    mul v<mul_161>.4s, v<uzp1_160>.4s, v29.4s
    smlsl2 v<quartic_accumulator_156>.2d, v<mul_161>.4s, v28.4s
    smlsl v<quartic_accumulator_155>.2d, v<mul_161>.2s, v28.2s
    sqrdmulh v<column_quotient_164>.4s, v<add_85>.4s, v<load_hi_142>.s[1]
    uzp2 v<uzp2_162>.4s, v<quartic_accumulator_155>.4s, v<quartic_accumulator_156>.4s
    mul v<column_product_163>.4s, v<add_85>.4s, v<load_hi_142>.s[0]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    smull v<quartic_accumulator_165>.2d, v<add_85>.2s, v<add_79>.s[0]
    smull2 v<quartic_accumulator_166>.2d, v<add_85>.4s, v<add_79>.s[0]
    ext v<quartic_wrapped_167>.16b, v<column_product_163>.16b, v<add_85>.16b, #12
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_167>.2s, v<add_79>.s[1]
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_167>.4s, v<add_79>.s[1]
    ext v<quartic_wrapped_168>.16b, v<column_product_163>.16b, v<add_85>.16b, #8
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_168>.2s, v<add_79>.s[2]
    ext v<quartic_wrapped_169>.16b, v<column_product_163>.16b, v<add_85>.16b, #4
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_168>.4s, v<add_79>.s[2]
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_169>.4s, v<add_79>.s[3]
    mul v<column_product_173>.4s, v<sub_86>.4s, v<load_hi_142>.s[2]
    sqrdmulh v<column_quotient_174>.4s, v<sub_86>.4s, v<load_hi_142>.s[3]
    smull v<quartic_accumulator_175>.2d, v<sub_86>.2s, v<sub_80>.s[0]
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    ext v<quartic_wrapped_177>.16b, v<column_product_173>.16b, v<sub_86>.16b, #12
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_177>.2s, v<sub_80>.s[1]
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_169>.2s, v<add_79>.s[3]
    uzp1 v<uzp1_170>.4s, v<quartic_accumulator_165>.4s, v<quartic_accumulator_166>.4s
    mul v<mul_171>.4s, v<uzp1_170>.4s, v29.4s
    add v<add_135>.4s, v<add_131>.4s, v<add_133>.4s
    smlsl v<quartic_accumulator_165>.2d, v<mul_171>.2s, v28.2s
    smlsl2 v<quartic_accumulator_166>.2d, v<mul_171>.4s, v28.4s
    uzp2 v<uzp2_172>.4s, v<quartic_accumulator_165>.4s, v<quartic_accumulator_166>.4s
    add v<add_183>.4s, v<uzp2_152>.4s, v<uzp2_162>.4s
    sub v<sub_184>.4s, v<uzp2_152>.4s, v<uzp2_162>.4s
    smull2 v<quartic_accumulator_176>.2d, v<sub_86>.4s, v<sub_80>.s[0]
    ext v<quartic_wrapped_178>.16b, v<column_product_173>.16b, v<sub_86>.16b, #8
    ext v<quartic_wrapped_179>.16b, v<column_product_173>.16b, v<sub_86>.16b, #4
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_178>.2s, v<sub_80>.s[2]
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_179>.2s, v<sub_80>.s[3]
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_177>.4s, v<sub_80>.s[1]
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_178>.4s, v<sub_80>.s[2]
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_179>.4s, v<sub_80>.s[3]
    uzp1 v<uzp1_180>.4s, v<quartic_accumulator_175>.4s, v<quartic_accumulator_176>.4s
    mul v<mul_181>.4s, v<uzp1_180>.4s, v29.4s
    smlsl2 v<quartic_accumulator_176>.2d, v<mul_181>.4s, v28.4s
    smlsl v<quartic_accumulator_175>.2d, v<mul_181>.2s, v28.2s
    uzp2 v<uzp2_182>.4s, v<quartic_accumulator_175>.4s, v<quartic_accumulator_176>.4s
    add v<add_185>.4s, v<uzp2_172>.4s, v<uzp2_182>.4s
    sub v<sub_188>.4s, v<add_183>.4s, v<add_185>.4s
    mul v<column_product_200>.4s, v<sub_188>.4s, v25.s[0]
    sqrdmulh v<column_quotient_201>.4s, v<sub_188>.4s, v25.s[1]
    mls v<column_product_200>.4s, v<column_quotient_201>.4s, v28.4s
    sub v<sub_186>.4s, v<uzp2_172>.4s, v<uzp2_182>.4s
    mul v<column_product_189>.4s, v<sub_186>.4s, v25.s[0]
    sqrdmulh v<column_quotient_190>.4s, v<sub_186>.4s, v25.s[1]
    add v<add_187>.4s, v<add_183>.4s, v<add_185>.4s
    mls v<column_product_189>.4s, v<column_quotient_190>.4s, v28.4s
    add v<add_191>.4s, v<sub_184>.4s, v<column_product_189>.4s
    srshr v<reduce_quotient_193>.4s, v<add_187>.4s, #28
    mls v<add_187>.4s, v<reduce_quotient_193>.4s, v28.4s
    add v<add_194>.4s, v<add_135>.4s, v<add_187>.4s
    mul v<column_product_196>.4s, v<add_191>.4s, v24.s[2]
    sqrdmulh v<column_quotient_197>.4s, v<add_191>.4s, v24.s[3]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    add v<add_198>.4s, v<add_139>.4s, v<column_product_196>.4s
    stp q<add_194>, q<add_198>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_192>.4s, v<sub_184>.4s, v<column_product_189>.4s
    sub v<sub_195>.4s, v<add_135>.4s, v<add_187>.4s
    sub v<sub_199>.4s, v<add_139>.4s, v<column_product_196>.4s
    stp q<sub_195>, q<sub_199>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    add v<add_202>.4s, v<sub_136>.4s, v<column_product_200>.4s
    sub v<sub_203>.4s, v<sub_136>.4s, v<column_product_200>.4s
    mul v<column_product_204>.4s, v<sub_192>.4s, v25.s[2]
    sqrdmulh v<column_quotient_205>.4s, v<sub_192>.4s, v25.s[3]
    mls v<column_product_204>.4s, v<column_quotient_205>.4s, v28.4s
    add v<add_206>.4s, v<sub_140>.4s, v<column_product_204>.4s
    stp q<add_202>, q<add_206>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_207>.4s, v<sub_140>.4s, v<column_product_204>.4s
    stp q<sub_203>, q<sub_207>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone13_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_0
    ret
.Lwntt_spectral_radix8_1:

    // Overlap the even transform with three rotations for the odd frequencies.
slothy_zone14_begin:
    ldp q<load_lo_23>, q<load_hi_24>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_13>, q<load_hi_14>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_15>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    srshr v<reduce_quotient_6>.4s, v<add_5>.4s, #28
    sub v<sub_7>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mls v<add_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    srshr v<reduce_quotient_9>.4s, v<add_8>.4s, #28
    mls v<add_8>.4s, v<reduce_quotient_9>.4s, v28.4s
    sub v<sub_10>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    srshr v<reduce_quotient_16>.4s, v<add_15>.4s, #28
    add v<add_18>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_15>.4s, v<reduce_quotient_16>.4s, v28.4s
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    srshr v<reduce_quotient_19>.4s, v<add_18>.4s, #28
    sub v<sub_20>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_18>.4s, v<reduce_quotient_19>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    add v<add_25>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    sub v<sub_27>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    srshr v<reduce_quotient_26>.4s, v<add_25>.4s, #28
    add v<add_28>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    mls v<add_25>.4s, v<reduce_quotient_26>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<add_28>.4s, #28
    mls v<add_28>.4s, v<reduce_quotient_29>.4s, v28.4s
    sub v<sub_30>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    sub v<sub_37>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    srshr v<reduce_quotient_36>.4s, v<add_35>.4s, #28
    add v<add_38>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    mls v<add_35>.4s, v<reduce_quotient_36>.4s, v28.4s
    srshr v<reduce_quotient_39>.4s, v<add_38>.4s, #28
    mls v<add_38>.4s, v<reduce_quotient_39>.4s, v28.4s
    sub v<sub_40>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    srshr v<reduce_quotient_61>.4s, v<sub_7>.4s, #28
    add v<add_41>.4s, v<add_5>.4s, v<add_25>.4s
    sub v<sub_42>.4s, v<add_5>.4s, v<add_25>.4s
    mul v<column_product_64>.4s, v<sub_30>.4s, v23.s[2]
    mul v<column_product_62>.4s, v<sub_27>.4s, v23.s[0]
    sqrdmulh v<column_quotient_63>.4s, v<sub_27>.4s, v23.s[1]
    sqrdmulh v<column_quotient_65>.4s, v<sub_30>.4s, v23.s[3]
    mls v<column_product_64>.4s, v<column_quotient_65>.4s, v28.4s
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    sub v<sub_44>.4s, v<add_8>.4s, v<add_28>.4s
    add v<add_43>.4s, v<add_8>.4s, v<add_28>.4s
    mul v<column_product_66>.4s, v<sub_10>.4s, v25.s[2]
    sqrdmulh v<column_quotient_67>.4s, v<sub_10>.4s, v25.s[3]
    mul v<column_product_45>.4s, v<sub_44>.4s, v23.s[0]
    mls v<sub_7>.4s, v<reduce_quotient_61>.4s, v28.4s
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    sub v<sub_68>.4s, v<column_product_64>.4s, v<column_product_66>.4s
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v23.s[1]
    add v<add_69>.4s, v<column_product_66>.4s, v<column_product_64>.4s
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    mul v<column_product_70>.4s, v<add_69>.4s, v25.s[0]
    sqrdmulh v<column_quotient_71>.4s, v<add_69>.4s, v25.s[1]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_7>.4s, v<column_product_62>.4s
    sub v<sub_73>.4s, v<sub_7>.4s, v<column_product_62>.4s
    add v<add_47>.4s, v<add_41>.4s, v<add_43>.4s
    add v<add_74>.4s, v<add_72>.4s, v<sub_68>.4s
    sub v<sub_48>.4s, v<add_41>.4s, v<add_43>.4s
    sub v<sub_75>.4s, v<add_72>.4s, v<sub_68>.4s
    add v<add_49>.4s, v<sub_42>.4s, v<column_product_45>.4s
    add v<add_76>.4s, v<sub_73>.4s, v<column_product_70>.4s
    sub v<sub_50>.4s, v<sub_42>.4s, v<column_product_45>.4s
    sub v<sub_77>.4s, v<sub_73>.4s, v<column_product_70>.4s
    srshr v<reduce_quotient_78>.4s, v<sub_17>.4s, #28
    add v<add_51>.4s, v<add_15>.4s, v<add_35>.4s
    mul v<column_product_83>.4s, v<sub_20>.4s, v25.s[2]
    sub v<sub_52>.4s, v<add_15>.4s, v<add_35>.4s
    mls v<sub_17>.4s, v<reduce_quotient_78>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_40>.4s, v23.s[2]
    mul v<column_product_79>.4s, v<sub_37>.4s, v23.s[0]
    sqrdmulh v<column_quotient_80>.4s, v<sub_37>.4s, v23.s[1]
    sqrdmulh v<column_quotient_82>.4s, v<sub_40>.4s, v23.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    add v<add_53>.4s, v<add_18>.4s, v<add_38>.4s
    sub v<sub_54>.4s, v<add_18>.4s, v<add_38>.4s
    sqrdmulh v<column_quotient_84>.4s, v<sub_20>.4s, v25.s[3]
    mul v<column_product_55>.4s, v<sub_54>.4s, v23.s[0]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    sqrdmulh v<column_quotient_56>.4s, v<sub_54>.4s, v23.s[1]
    sub v<sub_85>.4s, v<column_product_81>.4s, v<column_product_83>.4s
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    add v<add_86>.4s, v<column_product_83>.4s, v<column_product_81>.4s
    mul v<column_product_87>.4s, v<add_86>.4s, v25.s[0]
    sqrdmulh v<column_quotient_88>.4s, v<add_86>.4s, v25.s[1]
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    add v<add_89>.4s, v<sub_17>.4s, v<column_product_79>.4s
    sub v<sub_90>.4s, v<sub_17>.4s, v<column_product_79>.4s
    add v<add_57>.4s, v<add_51>.4s, v<add_53>.4s
    add v<add_91>.4s, v<add_89>.4s, v<sub_85>.4s
    sub v<sub_58>.4s, v<add_51>.4s, v<add_53>.4s
    sub v<sub_92>.4s, v<add_89>.4s, v<sub_85>.4s
    add v<add_93>.4s, v<sub_90>.4s, v<column_product_87>.4s
    add v<add_59>.4s, v<sub_52>.4s, v<column_product_55>.4s
    sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_55>.4s
    sub v<sub_94>.4s, v<sub_90>.4s, v<column_product_87>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    sqrdmulh v<column_quotient_98>.4s, v<add_57>.4s, v<load_lo_95>.s[1]
    mul v<column_product_97>.4s, v<add_57>.4s, v<load_lo_95>.s[0]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    smull v<quartic_accumulator_99>.2d, v<add_57>.2s, v<add_47>.s[0]
    smull2 v<quartic_accumulator_100>.2d, v<add_57>.4s, v<add_47>.s[0]
    ext v<quartic_wrapped_101>.16b, v<column_product_97>.16b, v<add_57>.16b, #12
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_101>.4s, v<add_47>.s[1]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_101>.2s, v<add_47>.s[1]
    ext v<quartic_wrapped_102>.16b, v<column_product_97>.16b, v<add_57>.16b, #8
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_102>.2s, v<add_47>.s[2]
    ext v<quartic_wrapped_103>.16b, v<column_product_97>.16b, v<add_57>.16b, #4
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_102>.4s, v<add_47>.s[2]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_103>.4s, v<add_47>.s[3]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_103>.2s, v<add_47>.s[3]
    uzp1 v<uzp1_104>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<mul_105>.4s, v<uzp1_104>.4s, v29.4s
    smlsl v<quartic_accumulator_99>.2d, v<mul_105>.2s, v28.2s
    smlsl2 v<quartic_accumulator_100>.2d, v<mul_105>.4s, v28.4s
    uzp2 v<uzp2_106>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<column_product_107>.4s, v<sub_58>.4s, v<load_lo_95>.s[2]
    sqrdmulh v<column_quotient_108>.4s, v<sub_58>.4s, v<load_lo_95>.s[3]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    smull2 v<quartic_accumulator_110>.2d, v<sub_58>.4s, v<sub_48>.s[0]
    smull v<quartic_accumulator_109>.2d, v<sub_58>.2s, v<sub_48>.s[0]
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_112>.4s, v<sub_48>.s[2]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_113>.4s, v<sub_48>.s[3]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_113>.2s, v<sub_48>.s[3]
    uzp1 v<uzp1_114>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    mul v<mul_115>.4s, v<uzp1_114>.4s, v29.4s
    smlsl v<quartic_accumulator_109>.2d, v<mul_115>.2s, v28.2s
    smlsl2 v<quartic_accumulator_110>.2d, v<mul_115>.4s, v28.4s
    sqrdmulh v<column_quotient_118>.4s, v<add_59>.4s, v<load_hi_96>.s[1]
    mul v<column_product_117>.4s, v<add_59>.4s, v<load_hi_96>.s[0]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    smull v<quartic_accumulator_119>.2d, v<add_59>.2s, v<add_49>.s[0]
    smull2 v<quartic_accumulator_120>.2d, v<add_59>.4s, v<add_49>.s[0]
    ext v<quartic_wrapped_121>.16b, v<column_product_117>.16b, v<add_59>.16b, #12
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_121>.2s, v<add_49>.s[1]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_121>.4s, v<add_49>.s[1]
    ext v<quartic_wrapped_122>.16b, v<column_product_117>.16b, v<add_59>.16b, #8
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_122>.2s, v<add_49>.s[2]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_122>.4s, v<add_49>.s[2]
    ext v<quartic_wrapped_123>.16b, v<column_product_117>.16b, v<add_59>.16b, #4
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_123>.4s, v<add_49>.s[3]
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_123>.2s, v<add_49>.s[3]
    uzp1 v<uzp1_124>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<mul_125>.4s, v<uzp1_124>.4s, v29.4s
    smlsl2 v<quartic_accumulator_120>.2d, v<mul_125>.4s, v28.4s
    ldp q<load_lo_147>, q<load_hi_148>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    smlsl v<quartic_accumulator_119>.2d, v<mul_125>.2s, v28.2s
    uzp2 v<uzp2_126>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<column_product_127>.4s, v<sub_60>.4s, v<load_hi_96>.s[2]
    sqrdmulh v<column_quotient_128>.4s, v<sub_60>.4s, v<load_hi_96>.s[3]
    mls v<column_product_127>.4s, v<column_quotient_128>.4s, v28.4s
    smull2 v<quartic_accumulator_130>.2d, v<sub_60>.4s, v<sub_50>.s[0]
    ext v<quartic_wrapped_131>.16b, v<column_product_127>.16b, v<sub_60>.16b, #12
    ext v<quartic_wrapped_132>.16b, v<column_product_127>.16b, v<sub_60>.16b, #8
    smull v<quartic_accumulator_129>.2d, v<sub_60>.2s, v<sub_50>.s[0]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_131>.4s, v<sub_50>.s[1]
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_131>.2s, v<sub_50>.s[1]
    ext v<quartic_wrapped_133>.16b, v<column_product_127>.16b, v<sub_60>.16b, #4
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_132>.2s, v<sub_50>.s[2]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_132>.4s, v<sub_50>.s[2]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_133>.4s, v<sub_50>.s[3]
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_133>.2s, v<sub_50>.s[3]
    uzp1 v<uzp1_134>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    mul v<mul_135>.4s, v<uzp1_134>.4s, v29.4s
    smlsl v<quartic_accumulator_129>.2d, v<mul_135>.2s, v28.2s
    smlsl2 v<quartic_accumulator_130>.2d, v<mul_135>.4s, v28.4s
    uzp2 v<uzp2_136>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    sub v<sub_140>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    mul v<column_product_143>.4s, v<sub_140>.4s, v25.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_140>.4s, v25.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    mul v<column_product_169>.4s, v<add_93>.4s, v<load_hi_148>.s[0]
    sqrdmulh v<column_quotient_170>.4s, v<add_93>.4s, v<load_hi_148>.s[1]
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    sqrdmulh v<column_quotient_150>.4s, v<add_91>.4s, v<load_lo_147>.s[1]
    smull2 v<quartic_accumulator_152>.2d, v<add_91>.4s, v<add_74>.s[0]
    smull v<quartic_accumulator_151>.2d, v<add_91>.2s, v<add_74>.s[0]
    mul v<column_product_149>.4s, v<add_91>.4s, v<load_lo_147>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    ext v<quartic_wrapped_153>.16b, v<column_product_149>.16b, v<add_91>.16b, #12
    add v<add_139>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_153>.2s, v<add_74>.s[1]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_153>.4s, v<add_74>.s[1]
    ext v<quartic_wrapped_154>.16b, v<column_product_149>.16b, v<add_91>.16b, #8
    ext v<quartic_wrapped_155>.16b, v<column_product_149>.16b, v<add_91>.16b, #4
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_154>.2s, v<add_74>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_154>.4s, v<add_74>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_155>.4s, v<add_74>.s[3]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_155>.2s, v<add_74>.s[3]
    uzp1 v<uzp1_156>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<mul_157>.4s, v<uzp1_156>.4s, v29.4s
    smlsl2 v<quartic_accumulator_152>.2d, v<mul_157>.4s, v28.4s
    smlsl v<quartic_accumulator_151>.2d, v<mul_157>.2s, v28.2s
    uzp2 v<uzp2_158>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<column_product_159>.4s, v<sub_92>.4s, v<load_lo_147>.s[2]
    sqrdmulh v<column_quotient_160>.4s, v<sub_92>.4s, v<load_lo_147>.s[3]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    smull v<quartic_accumulator_161>.2d, v<sub_92>.2s, v<sub_75>.s[0]
    ext v<quartic_wrapped_163>.16b, v<column_product_159>.16b, v<sub_92>.16b, #12
    smull2 v<quartic_accumulator_162>.2d, v<sub_92>.4s, v<sub_75>.s[0]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_163>.2s, v<sub_75>.s[1]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_163>.4s, v<sub_75>.s[1]
    ext v<quartic_wrapped_164>.16b, v<column_product_159>.16b, v<sub_92>.16b, #8
    ext v<quartic_wrapped_165>.16b, v<column_product_159>.16b, v<sub_92>.16b, #4
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_164>.2s, v<sub_75>.s[2]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_164>.4s, v<sub_75>.s[2]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_165>.4s, v<sub_75>.s[3]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_165>.2s, v<sub_75>.s[3]
    uzp1 v<uzp1_166>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    mul v<mul_167>.4s, v<uzp1_166>.4s, v29.4s
    smlsl v<quartic_accumulator_161>.2d, v<mul_167>.2s, v28.2s
    smlsl2 v<quartic_accumulator_162>.2d, v<mul_167>.4s, v28.4s
    uzp2 v<uzp2_168>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    smull v<quartic_accumulator_171>.2d, v<add_93>.2s, v<add_76>.s[0]
    ext v<quartic_wrapped_173>.16b, v<column_product_169>.16b, v<add_93>.16b, #12
    smull2 v<quartic_accumulator_172>.2d, v<add_93>.4s, v<add_76>.s[0]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_173>.2s, v<add_76>.s[1]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_173>.4s, v<add_76>.s[1]
    ext v<quartic_wrapped_174>.16b, v<column_product_169>.16b, v<add_93>.16b, #8
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_174>.2s, v<add_76>.s[2]
    ext v<quartic_wrapped_175>.16b, v<column_product_169>.16b, v<add_93>.16b, #4
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_175>.2s, v<add_76>.s[3]
    mul v<column_product_179>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
    sqrdmulh v<column_quotient_180>.4s, v<sub_94>.4s, v<load_hi_148>.s[3]
    mls v<column_product_179>.4s, v<column_quotient_180>.4s, v28.4s
    smull v<quartic_accumulator_181>.2d, v<sub_94>.2s, v<sub_77>.s[0]
    ext v<quartic_wrapped_183>.16b, v<column_product_179>.16b, v<sub_94>.16b, #12
    smull2 v<quartic_accumulator_182>.2d, v<sub_94>.4s, v<sub_77>.s[0]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_183>.4s, v<sub_77>.s[1]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_183>.2s, v<sub_77>.s[1]
    ext v<quartic_wrapped_184>.16b, v<column_product_179>.16b, v<sub_94>.16b, #8
    ext v<quartic_wrapped_185>.16b, v<column_product_179>.16b, v<sub_94>.16b, #4
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.4s, v<add_76>.s[2]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.4s, v<add_76>.s[3]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_184>.2s, v<sub_77>.s[2]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.4s, v<sub_77>.s[2]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_185>.2s, v<sub_77>.s[3]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.4s, v<sub_77>.s[3]
    uzp1 v<uzp1_186>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    mul v<mul_187>.4s, v<uzp1_186>.4s, v29.4s
    smlsl v<quartic_accumulator_181>.2d, v<mul_187>.2s, v28.2s
    smlsl2 v<quartic_accumulator_182>.2d, v<mul_187>.4s, v28.4s
    uzp2 v<uzp2_188>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    add v<add_189>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    sub v<sub_190>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    uzp2 v<uzp2_116>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    sub v<sub_138>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    sub v<sub_146>.4s, v<sub_138>.4s, v<column_product_143>.4s
    add v<add_137>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    add v<add_145>.4s, v<sub_138>.4s, v<column_product_143>.4s
    add v<add_141>.4s, v<add_137>.4s, v<add_139>.4s
    sub v<sub_142>.4s, v<add_137>.4s, v<add_139>.4s
    uzp1 v<uzp1_176>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    mul v<mul_177>.4s, v<uzp1_176>.4s, v29.4s
    smlsl2 v<quartic_accumulator_172>.2d, v<mul_177>.4s, v28.4s
    smlsl v<quartic_accumulator_171>.2d, v<mul_177>.2s, v28.2s
    uzp2 v<uzp2_178>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    add v<add_191>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    sub v<sub_192>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    add v<add_193>.4s, v<add_189>.4s, v<add_191>.4s
    sub v<sub_194>.4s, v<add_189>.4s, v<add_191>.4s
    mul v<column_product_195>.4s, v<sub_192>.4s, v25.s[0]
    mul v<column_product_206>.4s, v<sub_194>.4s, v25.s[0]
    sqrdmulh v<column_quotient_207>.4s, v<sub_194>.4s, v25.s[1]
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    sqrdmulh v<column_quotient_196>.4s, v<sub_192>.4s, v25.s[1]
    mls v<column_product_195>.4s, v<column_quotient_196>.4s, v28.4s
    add v<add_197>.4s, v<sub_190>.4s, v<column_product_195>.4s
    sub v<sub_198>.4s, v<sub_190>.4s, v<column_product_195>.4s
    srshr v<reduce_quotient_199>.4s, v<add_193>.4s, #28
    mls v<add_193>.4s, v<reduce_quotient_199>.4s, v28.4s
    mul v<column_product_202>.4s, v<add_197>.4s, v24.s[2]
    sqrdmulh v<column_quotient_203>.4s, v<add_197>.4s, v24.s[3]
    mls v<column_product_202>.4s, v<column_quotient_203>.4s, v28.4s
    mul v<column_product_210>.4s, v<sub_198>.4s, v25.s[2]
    sqrdmulh v<column_quotient_211>.4s, v<sub_198>.4s, v25.s[3]
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    add v<add_200>.4s, v<add_141>.4s, v<add_193>.4s
    sub v<sub_201>.4s, v<add_141>.4s, v<add_193>.4s
    add v<add_204>.4s, v<add_145>.4s, v<column_product_202>.4s
    stp q<add_200>, q<add_204>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_205>.4s, v<add_145>.4s, v<column_product_202>.4s
    stp q<sub_201>, q<sub_205>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    add v<add_208>.4s, v<sub_142>.4s, v<column_product_206>.4s
    sub v<sub_209>.4s, v<sub_142>.4s, v<column_product_206>.4s
    add v<add_212>.4s, v<sub_146>.4s, v<column_product_210>.4s
    sub v<sub_213>.4s, v<sub_146>.4s, v<column_product_210>.4s
    stp q<add_208>, q<add_212>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<sub_209>, q<sub_213>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone14_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_1
    ret
.Lwntt_spectral_radix8_2:

    // Overlap the even transform with three rotations for the odd frequencies.
slothy_zone15_begin:
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_13>, q<load_hi_14>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_15>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    srshr v<reduce_quotient_6>.4s, v<add_5>.4s, #28
    sub v<sub_7>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mls v<add_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    srshr v<reduce_quotient_9>.4s, v<add_8>.4s, #28
    mls v<add_8>.4s, v<reduce_quotient_9>.4s, v28.4s
    sub v<sub_10>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    srshr v<reduce_quotient_16>.4s, v<add_15>.4s, #28
    add v<add_18>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_15>.4s, v<reduce_quotient_16>.4s, v28.4s
    srshr v<reduce_quotient_19>.4s, v<add_18>.4s, #28
    sub v<sub_20>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_18>.4s, v<reduce_quotient_19>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_23>, q<load_hi_24>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    add v<add_25>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    sub v<sub_27>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    srshr v<reduce_quotient_26>.4s, v<add_25>.4s, #28
    add v<add_28>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    mls v<add_25>.4s, v<reduce_quotient_26>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<add_28>.4s, #28
    mls v<add_28>.4s, v<reduce_quotient_29>.4s, v28.4s
    sub v<sub_30>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    sub v<sub_37>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    add v<add_38>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    sub v<sub_40>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    add v<add_61>.4s, v<sub_10>.4s, v<sub_30>.4s
    sub v<sub_62>.4s, v<sub_10>.4s, v<sub_30>.4s
    srshr v<reduce_quotient_36>.4s, v<add_35>.4s, #28
    srshr v<reduce_quotient_65>.4s, v<sub_7>.4s, #28
    mls v<add_35>.4s, v<reduce_quotient_36>.4s, v28.4s
    add v<add_63>.4s, v<sub_20>.4s, v<sub_40>.4s
    sub v<sub_64>.4s, v<sub_20>.4s, v<sub_40>.4s
    srshr v<reduce_quotient_39>.4s, v<add_38>.4s, #28
    mls v<add_38>.4s, v<reduce_quotient_39>.4s, v28.4s
    mls v<sub_7>.4s, v<reduce_quotient_65>.4s, v28.4s
    add v<add_41>.4s, v<add_5>.4s, v<add_25>.4s
    sub v<sub_42>.4s, v<add_5>.4s, v<add_25>.4s
    mul v<column_product_66>.4s, v<sub_27>.4s, v23.s[0]
    add v<add_43>.4s, v<add_8>.4s, v<add_28>.4s
    sqrdmulh v<column_quotient_67>.4s, v<sub_27>.4s, v23.s[1]
    sub v<sub_44>.4s, v<add_8>.4s, v<add_28>.4s
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    add v<add_68>.4s, v<sub_7>.4s, v<column_product_66>.4s
    sub v<sub_69>.4s, v<sub_7>.4s, v<column_product_66>.4s
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
    mul v<column_product_70>.4s, v<add_61>.4s, v26.s[0]
    sqrdmulh v<column_quotient_71>.4s, v<add_61>.4s, v26.s[1]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    mul v<column_product_72>.4s, v<sub_62>.4s, v26.s[2]
    mul v<column_product_45>.4s, v<sub_44>.4s, v23.s[0]
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v23.s[1]
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    mul v<column_product_75>.4s, v<sub_37>.4s, v23.s[0]
    sqrdmulh v<column_quotient_76>.4s, v<sub_37>.4s, v23.s[1]
    add v<add_47>.4s, v<add_41>.4s, v<add_43>.4s
    sub v<sub_48>.4s, v<add_41>.4s, v<add_43>.4s
    mls v<column_product_75>.4s, v<column_quotient_76>.4s, v28.4s
    add v<add_51>.4s, v<add_15>.4s, v<add_35>.4s
    srshr v<reduce_quotient_74>.4s, v<sub_17>.4s, #28
    sub v<sub_52>.4s, v<add_15>.4s, v<add_35>.4s
    mls v<sub_17>.4s, v<reduce_quotient_74>.4s, v28.4s
    mul v<column_product_79>.4s, v<add_63>.4s, v26.s[0]
    add v<add_49>.4s, v<sub_42>.4s, v<column_product_45>.4s
    mul v<column_product_81>.4s, v<sub_64>.4s, v26.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_64>.4s, v26.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    sqrdmulh v<column_quotient_80>.4s, v<add_63>.4s, v26.s[1]
    sub v<sub_50>.4s, v<sub_42>.4s, v<column_product_45>.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    add v<add_77>.4s, v<sub_17>.4s, v<column_product_75>.4s
    sub v<sub_78>.4s, v<sub_17>.4s, v<column_product_75>.4s
    add v<add_53>.4s, v<add_18>.4s, v<add_38>.4s
    sub v<sub_54>.4s, v<add_18>.4s, v<add_38>.4s
    mul v<column_product_55>.4s, v<sub_54>.4s, v23.s[0]
    add v<add_83>.4s, v<column_product_70>.4s, v<column_product_72>.4s
    sqrdmulh v<column_quotient_56>.4s, v<sub_54>.4s, v23.s[1]
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    sub v<sub_84>.4s, v<column_product_70>.4s, v<column_product_72>.4s
    add v<add_87>.4s, v<sub_69>.4s, v<sub_84>.4s
    add v<add_85>.4s, v<add_68>.4s, v<add_83>.4s
    sub v<sub_88>.4s, v<sub_69>.4s, v<sub_84>.4s
    add v<add_57>.4s, v<add_51>.4s, v<add_53>.4s
    sub v<sub_86>.4s, v<add_68>.4s, v<add_83>.4s
    add v<add_89>.4s, v<column_product_79>.4s, v<column_product_81>.4s
    sub v<sub_58>.4s, v<add_51>.4s, v<add_53>.4s
    add v<add_91>.4s, v<add_77>.4s, v<add_89>.4s
    sub v<sub_90>.4s, v<column_product_79>.4s, v<column_product_81>.4s
    sub v<sub_92>.4s, v<add_77>.4s, v<add_89>.4s
    add v<add_59>.4s, v<sub_52>.4s, v<column_product_55>.4s
    add v<add_93>.4s, v<sub_78>.4s, v<sub_90>.4s
    sub v<sub_94>.4s, v<sub_78>.4s, v<sub_90>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    sqrdmulh v<column_quotient_98>.4s, v<add_57>.4s, v<load_lo_95>.s[1]
    mul v<column_product_97>.4s, v<add_57>.4s, v<load_lo_95>.s[0]
    sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_55>.4s
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    ext v<quartic_wrapped_101>.16b, v<column_product_97>.16b, v<add_57>.16b, #12
    smull2 v<quartic_accumulator_100>.2d, v<add_57>.4s, v<add_47>.s[0]
    smull v<quartic_accumulator_99>.2d, v<add_57>.2s, v<add_47>.s[0]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_101>.2s, v<add_47>.s[1]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_101>.4s, v<add_47>.s[1]
    ext v<quartic_wrapped_102>.16b, v<column_product_97>.16b, v<add_57>.16b, #8
    ext v<quartic_wrapped_103>.16b, v<column_product_97>.16b, v<add_57>.16b, #4
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_102>.2s, v<add_47>.s[2]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_102>.4s, v<add_47>.s[2]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_103>.4s, v<add_47>.s[3]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_103>.2s, v<add_47>.s[3]
    uzp1 v<uzp1_104>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<mul_105>.4s, v<uzp1_104>.4s, v29.4s
    smlsl v<quartic_accumulator_99>.2d, v<mul_105>.2s, v28.2s
    smlsl2 v<quartic_accumulator_100>.2d, v<mul_105>.4s, v28.4s
    uzp2 v<uzp2_106>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<column_product_107>.4s, v<sub_58>.4s, v<load_lo_95>.s[2]
    sqrdmulh v<column_quotient_108>.4s, v<sub_58>.4s, v<load_lo_95>.s[3]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    smull2 v<quartic_accumulator_110>.2d, v<sub_58>.4s, v<sub_48>.s[0]
    smull v<quartic_accumulator_109>.2d, v<sub_58>.2s, v<sub_48>.s[0]
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    smull2 v<quartic_accumulator_130>.2d, v<sub_60>.4s, v<sub_50>.s[0]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_112>.4s, v<sub_48>.s[2]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_113>.4s, v<sub_48>.s[3]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_113>.2s, v<sub_48>.s[3]
    uzp1 v<uzp1_114>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    mul v<mul_115>.4s, v<uzp1_114>.4s, v29.4s
    smlsl2 v<quartic_accumulator_110>.2d, v<mul_115>.4s, v28.4s
    smlsl v<quartic_accumulator_109>.2d, v<mul_115>.2s, v28.2s
    uzp2 v<uzp2_116>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    mul v<column_product_117>.4s, v<add_59>.4s, v<load_hi_96>.s[0]
    sqrdmulh v<column_quotient_118>.4s, v<add_59>.4s, v<load_hi_96>.s[1]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    ext v<quartic_wrapped_121>.16b, v<column_product_117>.16b, v<add_59>.16b, #12
    smull v<quartic_accumulator_119>.2d, v<add_59>.2s, v<add_49>.s[0]
    smull2 v<quartic_accumulator_120>.2d, v<add_59>.4s, v<add_49>.s[0]
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_121>.2s, v<add_49>.s[1]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_121>.4s, v<add_49>.s[1]
    ext v<quartic_wrapped_122>.16b, v<column_product_117>.16b, v<add_59>.16b, #8
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_122>.4s, v<add_49>.s[2]
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_122>.2s, v<add_49>.s[2]
    ext v<quartic_wrapped_123>.16b, v<column_product_117>.16b, v<add_59>.16b, #4
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_123>.2s, v<add_49>.s[3]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_123>.4s, v<add_49>.s[3]
    uzp1 v<uzp1_124>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<mul_125>.4s, v<uzp1_124>.4s, v29.4s
    smlsl v<quartic_accumulator_119>.2d, v<mul_125>.2s, v28.2s
    smlsl2 v<quartic_accumulator_120>.2d, v<mul_125>.4s, v28.4s
    uzp2 v<uzp2_126>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<column_product_127>.4s, v<sub_60>.4s, v<load_hi_96>.s[2]
    sqrdmulh v<column_quotient_128>.4s, v<sub_60>.4s, v<load_hi_96>.s[3]
    mls v<column_product_127>.4s, v<column_quotient_128>.4s, v28.4s
    ext v<quartic_wrapped_131>.16b, v<column_product_127>.16b, v<sub_60>.16b, #12
    smull v<quartic_accumulator_129>.2d, v<sub_60>.2s, v<sub_50>.s[0]
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_131>.2s, v<sub_50>.s[1]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_131>.4s, v<sub_50>.s[1]
    ext v<quartic_wrapped_132>.16b, v<column_product_127>.16b, v<sub_60>.16b, #8
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_132>.2s, v<sub_50>.s[2]
    ext v<quartic_wrapped_133>.16b, v<column_product_127>.16b, v<sub_60>.16b, #4
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_133>.2s, v<sub_50>.s[3]
    add v<add_137>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    sub v<sub_138>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    ldp q<load_lo_147>, q<load_hi_148>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    mul v<column_product_149>.4s, v<add_91>.4s, v<load_lo_147>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<add_91>.4s, v<load_lo_147>.s[1]
    smull2 v<quartic_accumulator_152>.2d, v<add_91>.4s, v<add_85>.s[0]
    smull v<quartic_accumulator_151>.2d, v<add_91>.2s, v<add_85>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    ext v<quartic_wrapped_153>.16b, v<column_product_149>.16b, v<add_91>.16b, #12
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_153>.2s, v<add_85>.s[1]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_153>.4s, v<add_85>.s[1]
    ext v<quartic_wrapped_154>.16b, v<column_product_149>.16b, v<add_91>.16b, #8
    ext v<quartic_wrapped_155>.16b, v<column_product_149>.16b, v<add_91>.16b, #4
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_154>.4s, v<add_85>.s[2]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_154>.2s, v<add_85>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_155>.4s, v<add_85>.s[3]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_155>.2s, v<add_85>.s[3]
    uzp1 v<uzp1_156>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<mul_157>.4s, v<uzp1_156>.4s, v29.4s
    smlsl2 v<quartic_accumulator_152>.2d, v<mul_157>.4s, v28.4s
    smlsl v<quartic_accumulator_151>.2d, v<mul_157>.2s, v28.2s
    uzp2 v<uzp2_158>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<column_product_159>.4s, v<sub_92>.4s, v<load_lo_147>.s[2]
    sqrdmulh v<column_quotient_160>.4s, v<sub_92>.4s, v<load_lo_147>.s[3]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    ext v<quartic_wrapped_163>.16b, v<column_product_159>.16b, v<sub_92>.16b, #12
    smull v<quartic_accumulator_161>.2d, v<sub_92>.2s, v<sub_86>.s[0]
    smull2 v<quartic_accumulator_162>.2d, v<sub_92>.4s, v<sub_86>.s[0]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_163>.4s, v<sub_86>.s[1]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_163>.2s, v<sub_86>.s[1]
    ext v<quartic_wrapped_164>.16b, v<column_product_159>.16b, v<sub_92>.16b, #8
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_164>.4s, v<sub_86>.s[2]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_164>.2s, v<sub_86>.s[2]
    ext v<quartic_wrapped_165>.16b, v<column_product_159>.16b, v<sub_92>.16b, #4
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_165>.4s, v<sub_86>.s[3]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_165>.2s, v<sub_86>.s[3]
    uzp1 v<uzp1_166>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    mul v<mul_167>.4s, v<uzp1_166>.4s, v29.4s
    smlsl v<quartic_accumulator_161>.2d, v<mul_167>.2s, v28.2s
    smlsl2 v<quartic_accumulator_162>.2d, v<mul_167>.4s, v28.4s
    uzp2 v<uzp2_168>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    sqrdmulh v<column_quotient_170>.4s, v<add_93>.4s, v<load_hi_148>.s[1]
    mul v<column_product_169>.4s, v<add_93>.4s, v<load_hi_148>.s[0]
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    smull2 v<quartic_accumulator_172>.2d, v<add_93>.4s, v<add_87>.s[0]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_132>.4s, v<sub_50>.s[2]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_133>.4s, v<sub_50>.s[3]
    uzp1 v<uzp1_134>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    mul v<mul_135>.4s, v<uzp1_134>.4s, v29.4s
    smlsl2 v<quartic_accumulator_130>.2d, v<mul_135>.4s, v28.4s
    smlsl v<quartic_accumulator_129>.2d, v<mul_135>.2s, v28.2s
    uzp2 v<uzp2_136>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    add v<add_139>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    sub v<sub_140>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    add v<add_141>.4s, v<add_137>.4s, v<add_139>.4s
    sub v<sub_142>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_143>.4s, v<sub_140>.4s, v25.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_140>.4s, v25.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    add v<add_145>.4s, v<sub_138>.4s, v<column_product_143>.4s
    sub v<sub_146>.4s, v<sub_138>.4s, v<column_product_143>.4s
    smull v<quartic_accumulator_171>.2d, v<add_93>.2s, v<add_87>.s[0]
    ext v<quartic_wrapped_173>.16b, v<column_product_169>.16b, v<add_93>.16b, #12
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_173>.4s, v<add_87>.s[1]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_173>.2s, v<add_87>.s[1]
    ext v<quartic_wrapped_174>.16b, v<column_product_169>.16b, v<add_93>.16b, #8
    ext v<quartic_wrapped_175>.16b, v<column_product_169>.16b, v<add_93>.16b, #4
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.4s, v<add_87>.s[2]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.4s, v<add_87>.s[3]
    mul v<column_product_179>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
    sqrdmulh v<column_quotient_180>.4s, v<sub_94>.4s, v<load_hi_148>.s[3]
    mls v<column_product_179>.4s, v<column_quotient_180>.4s, v28.4s
    smull v<quartic_accumulator_181>.2d, v<sub_94>.2s, v<sub_88>.s[0]
    ext v<quartic_wrapped_183>.16b, v<column_product_179>.16b, v<sub_94>.16b, #12
    smull2 v<quartic_accumulator_182>.2d, v<sub_94>.4s, v<sub_88>.s[0]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_183>.4s, v<sub_88>.s[1]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_183>.2s, v<sub_88>.s[1]
    ext v<quartic_wrapped_184>.16b, v<column_product_179>.16b, v<sub_94>.16b, #8
    ext v<quartic_wrapped_185>.16b, v<column_product_179>.16b, v<sub_94>.16b, #4
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_184>.2s, v<sub_88>.s[2]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.4s, v<sub_88>.s[2]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_174>.2s, v<add_87>.s[2]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_175>.2s, v<add_87>.s[3]
    uzp1 v<uzp1_176>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    mul v<mul_177>.4s, v<uzp1_176>.4s, v29.4s
    smlsl2 v<quartic_accumulator_172>.2d, v<mul_177>.4s, v28.4s
    smlsl v<quartic_accumulator_171>.2d, v<mul_177>.2s, v28.2s
    uzp2 v<uzp2_178>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.4s, v<sub_88>.s[3]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_185>.2s, v<sub_88>.s[3]
    uzp1 v<uzp1_186>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    mul v<mul_187>.4s, v<uzp1_186>.4s, v29.4s
    smlsl v<quartic_accumulator_181>.2d, v<mul_187>.2s, v28.2s
    smlsl2 v<quartic_accumulator_182>.2d, v<mul_187>.4s, v28.4s
    uzp2 v<uzp2_188>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    add v<add_189>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    sub v<sub_190>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    add v<add_191>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    sub v<sub_192>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    add v<add_193>.4s, v<add_189>.4s, v<add_191>.4s
    sub v<sub_194>.4s, v<add_189>.4s, v<add_191>.4s
    mul v<column_product_195>.4s, v<sub_192>.4s, v25.s[0]
    sqrdmulh v<column_quotient_196>.4s, v<sub_192>.4s, v25.s[1]
    mls v<column_product_195>.4s, v<column_quotient_196>.4s, v28.4s
    add v<add_197>.4s, v<sub_190>.4s, v<column_product_195>.4s
    sub v<sub_198>.4s, v<sub_190>.4s, v<column_product_195>.4s
    srshr v<reduce_quotient_199>.4s, v<add_193>.4s, #28
    mls v<add_193>.4s, v<reduce_quotient_199>.4s, v28.4s
    add v<add_200>.4s, v<add_141>.4s, v<add_193>.4s
    sub v<sub_201>.4s, v<add_141>.4s, v<add_193>.4s
    mul v<column_product_202>.4s, v<add_197>.4s, v24.s[2]
    sqrdmulh v<column_quotient_203>.4s, v<add_197>.4s, v24.s[3]
    mls v<column_product_202>.4s, v<column_quotient_203>.4s, v28.4s
    add v<add_204>.4s, v<add_145>.4s, v<column_product_202>.4s
    stp q<add_200>, q<add_204>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_205>.4s, v<add_145>.4s, v<column_product_202>.4s
    mul v<column_product_206>.4s, v<sub_194>.4s, v25.s[0]
    stp q<sub_201>, q<sub_205>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sqrdmulh v<column_quotient_207>.4s, v<sub_194>.4s, v25.s[1]
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    add v<add_208>.4s, v<sub_142>.4s, v<column_product_206>.4s
    sub v<sub_209>.4s, v<sub_142>.4s, v<column_product_206>.4s
    mul v<column_product_210>.4s, v<sub_198>.4s, v25.s[2]
    sqrdmulh v<column_quotient_211>.4s, v<sub_198>.4s, v25.s[3]
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    add v<add_212>.4s, v<sub_146>.4s, v<column_product_210>.4s
    stp q<add_208>, q<add_212>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_213>.4s, v<sub_146>.4s, v<column_product_210>.4s
    stp q<sub_209>, q<sub_213>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone15_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_2
    ret
.Lwntt_spectral_radix8_3:

    // Overlap the even transform with three rotations for the odd frequencies.
slothy_zone16_begin:
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_13>, q<load_hi_14>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_15>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    srshr v<reduce_quotient_6>.4s, v<add_5>.4s, #28
    sub v<sub_7>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mls v<add_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    srshr v<reduce_quotient_9>.4s, v<add_8>.4s, #28
    mls v<add_8>.4s, v<reduce_quotient_9>.4s, v28.4s
    sub v<sub_10>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    srshr v<reduce_quotient_16>.4s, v<add_15>.4s, #28
    add v<add_18>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_15>.4s, v<reduce_quotient_16>.4s, v28.4s
    srshr v<reduce_quotient_19>.4s, v<add_18>.4s, #28
    sub v<sub_20>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_18>.4s, v<reduce_quotient_19>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_23>, q<load_hi_24>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    add v<add_25>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    sub v<sub_27>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    srshr v<reduce_quotient_26>.4s, v<add_25>.4s, #28
    add v<add_28>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    mls v<add_25>.4s, v<reduce_quotient_26>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<add_28>.4s, #28
    mls v<add_28>.4s, v<reduce_quotient_29>.4s, v28.4s
    sub v<sub_30>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    sub v<sub_37>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    add v<add_38>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    sub v<sub_40>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    add v<add_61>.4s, v<sub_10>.4s, v<sub_30>.4s
    sub v<sub_62>.4s, v<sub_10>.4s, v<sub_30>.4s
    srshr v<reduce_quotient_36>.4s, v<add_35>.4s, #28
    srshr v<reduce_quotient_65>.4s, v<sub_7>.4s, #28
    mls v<add_35>.4s, v<reduce_quotient_36>.4s, v28.4s
    add v<add_63>.4s, v<sub_20>.4s, v<sub_40>.4s
    sub v<sub_64>.4s, v<sub_20>.4s, v<sub_40>.4s
    srshr v<reduce_quotient_39>.4s, v<add_38>.4s, #28
    mls v<add_38>.4s, v<reduce_quotient_39>.4s, v28.4s
    mls v<sub_7>.4s, v<reduce_quotient_65>.4s, v28.4s
    add v<add_41>.4s, v<add_5>.4s, v<add_25>.4s
    sub v<sub_42>.4s, v<add_5>.4s, v<add_25>.4s
    mul v<column_product_66>.4s, v<sub_27>.4s, v23.s[0]
    add v<add_43>.4s, v<add_8>.4s, v<add_28>.4s
    sqrdmulh v<column_quotient_67>.4s, v<sub_27>.4s, v23.s[1]
    sub v<sub_44>.4s, v<add_8>.4s, v<add_28>.4s
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    add v<add_68>.4s, v<sub_7>.4s, v<column_product_66>.4s
    sub v<sub_69>.4s, v<sub_7>.4s, v<column_product_66>.4s
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
    mul v<column_product_70>.4s, v<add_61>.4s, v26.s[0]
    sqrdmulh v<column_quotient_71>.4s, v<add_61>.4s, v26.s[1]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    mul v<column_product_72>.4s, v<sub_62>.4s, v26.s[2]
    mul v<column_product_45>.4s, v<sub_44>.4s, v23.s[0]
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v23.s[1]
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    mul v<column_product_75>.4s, v<sub_37>.4s, v23.s[0]
    sqrdmulh v<column_quotient_76>.4s, v<sub_37>.4s, v23.s[1]
    add v<add_47>.4s, v<add_41>.4s, v<add_43>.4s
    sub v<sub_48>.4s, v<add_41>.4s, v<add_43>.4s
    mls v<column_product_75>.4s, v<column_quotient_76>.4s, v28.4s
    add v<add_51>.4s, v<add_15>.4s, v<add_35>.4s
    srshr v<reduce_quotient_74>.4s, v<sub_17>.4s, #28
    sub v<sub_52>.4s, v<add_15>.4s, v<add_35>.4s
    mls v<sub_17>.4s, v<reduce_quotient_74>.4s, v28.4s
    mul v<column_product_79>.4s, v<add_63>.4s, v26.s[0]
    add v<add_49>.4s, v<sub_42>.4s, v<column_product_45>.4s
    mul v<column_product_81>.4s, v<sub_64>.4s, v26.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_64>.4s, v26.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    sqrdmulh v<column_quotient_80>.4s, v<add_63>.4s, v26.s[1]
    sub v<sub_50>.4s, v<sub_42>.4s, v<column_product_45>.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    add v<add_77>.4s, v<sub_17>.4s, v<column_product_75>.4s
    sub v<sub_78>.4s, v<sub_17>.4s, v<column_product_75>.4s
    add v<add_53>.4s, v<add_18>.4s, v<add_38>.4s
    sub v<sub_54>.4s, v<add_18>.4s, v<add_38>.4s
    mul v<column_product_55>.4s, v<sub_54>.4s, v23.s[0]
    add v<add_83>.4s, v<column_product_70>.4s, v<column_product_72>.4s
    sqrdmulh v<column_quotient_56>.4s, v<sub_54>.4s, v23.s[1]
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    sub v<sub_84>.4s, v<column_product_70>.4s, v<column_product_72>.4s
    add v<add_87>.4s, v<sub_69>.4s, v<sub_84>.4s
    add v<add_85>.4s, v<add_68>.4s, v<add_83>.4s
    sub v<sub_88>.4s, v<sub_69>.4s, v<sub_84>.4s
    add v<add_57>.4s, v<add_51>.4s, v<add_53>.4s
    sub v<sub_86>.4s, v<add_68>.4s, v<add_83>.4s
    add v<add_89>.4s, v<column_product_79>.4s, v<column_product_81>.4s
    sub v<sub_58>.4s, v<add_51>.4s, v<add_53>.4s
    add v<add_91>.4s, v<add_77>.4s, v<add_89>.4s
    sub v<sub_90>.4s, v<column_product_79>.4s, v<column_product_81>.4s
    sub v<sub_92>.4s, v<add_77>.4s, v<add_89>.4s
    add v<add_59>.4s, v<sub_52>.4s, v<column_product_55>.4s
    add v<add_93>.4s, v<sub_78>.4s, v<sub_90>.4s
    sub v<sub_94>.4s, v<sub_78>.4s, v<sub_90>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    sqrdmulh v<column_quotient_98>.4s, v<add_57>.4s, v<load_lo_95>.s[1]
    mul v<column_product_97>.4s, v<add_57>.4s, v<load_lo_95>.s[0]
    sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_55>.4s
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    ext v<quartic_wrapped_101>.16b, v<column_product_97>.16b, v<add_57>.16b, #12
    smull2 v<quartic_accumulator_100>.2d, v<add_57>.4s, v<add_47>.s[0]
    smull v<quartic_accumulator_99>.2d, v<add_57>.2s, v<add_47>.s[0]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_101>.2s, v<add_47>.s[1]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_101>.4s, v<add_47>.s[1]
    ext v<quartic_wrapped_102>.16b, v<column_product_97>.16b, v<add_57>.16b, #8
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_102>.2s, v<add_47>.s[2]
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_102>.4s, v<add_47>.s[2]
    ext v<quartic_wrapped_103>.16b, v<column_product_97>.16b, v<add_57>.16b, #4
    smlal2 v<quartic_accumulator_100>.2d, v<quartic_wrapped_103>.4s, v<add_47>.s[3]
    smlal v<quartic_accumulator_99>.2d, v<quartic_wrapped_103>.2s, v<add_47>.s[3]
    uzp1 v<uzp1_104>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<mul_105>.4s, v<uzp1_104>.4s, v29.4s
    smlsl v<quartic_accumulator_99>.2d, v<mul_105>.2s, v28.2s
    smlsl2 v<quartic_accumulator_100>.2d, v<mul_105>.4s, v28.4s
    uzp2 v<uzp2_106>.4s, v<quartic_accumulator_99>.4s, v<quartic_accumulator_100>.4s
    mul v<column_product_107>.4s, v<sub_58>.4s, v<load_lo_95>.s[2]
    sqrdmulh v<column_quotient_108>.4s, v<sub_58>.4s, v<load_lo_95>.s[3]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    smull2 v<quartic_accumulator_110>.2d, v<sub_58>.4s, v<sub_48>.s[0]
    smull v<quartic_accumulator_109>.2d, v<sub_58>.2s, v<sub_48>.s[0]
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    smull2 v<quartic_accumulator_130>.2d, v<sub_60>.4s, v<sub_50>.s[0]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_112>.4s, v<sub_48>.s[2]
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_113>.4s, v<sub_48>.s[3]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_113>.2s, v<sub_48>.s[3]
    uzp1 v<uzp1_114>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    mul v<mul_115>.4s, v<uzp1_114>.4s, v29.4s
    smlsl2 v<quartic_accumulator_110>.2d, v<mul_115>.4s, v28.4s
    smlsl v<quartic_accumulator_109>.2d, v<mul_115>.2s, v28.2s
    uzp2 v<uzp2_116>.4s, v<quartic_accumulator_109>.4s, v<quartic_accumulator_110>.4s
    mul v<column_product_117>.4s, v<add_59>.4s, v<load_hi_96>.s[0]
    sqrdmulh v<column_quotient_118>.4s, v<add_59>.4s, v<load_hi_96>.s[1]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    ext v<quartic_wrapped_121>.16b, v<column_product_117>.16b, v<add_59>.16b, #12
    smull v<quartic_accumulator_119>.2d, v<add_59>.2s, v<add_49>.s[0]
    smull2 v<quartic_accumulator_120>.2d, v<add_59>.4s, v<add_49>.s[0]
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_121>.2s, v<add_49>.s[1]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_121>.4s, v<add_49>.s[1]
    ext v<quartic_wrapped_122>.16b, v<column_product_117>.16b, v<add_59>.16b, #8
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_122>.4s, v<add_49>.s[2]
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_122>.2s, v<add_49>.s[2]
    ext v<quartic_wrapped_123>.16b, v<column_product_117>.16b, v<add_59>.16b, #4
    smlal v<quartic_accumulator_119>.2d, v<quartic_wrapped_123>.2s, v<add_49>.s[3]
    smlal2 v<quartic_accumulator_120>.2d, v<quartic_wrapped_123>.4s, v<add_49>.s[3]
    uzp1 v<uzp1_124>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<mul_125>.4s, v<uzp1_124>.4s, v29.4s
    smlsl v<quartic_accumulator_119>.2d, v<mul_125>.2s, v28.2s
    smlsl2 v<quartic_accumulator_120>.2d, v<mul_125>.4s, v28.4s
    uzp2 v<uzp2_126>.4s, v<quartic_accumulator_119>.4s, v<quartic_accumulator_120>.4s
    mul v<column_product_127>.4s, v<sub_60>.4s, v<load_hi_96>.s[2]
    sqrdmulh v<column_quotient_128>.4s, v<sub_60>.4s, v<load_hi_96>.s[3]
    mls v<column_product_127>.4s, v<column_quotient_128>.4s, v28.4s
    ext v<quartic_wrapped_131>.16b, v<column_product_127>.16b, v<sub_60>.16b, #12
    smull v<quartic_accumulator_129>.2d, v<sub_60>.2s, v<sub_50>.s[0]
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_131>.2s, v<sub_50>.s[1]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_131>.4s, v<sub_50>.s[1]
    ext v<quartic_wrapped_132>.16b, v<column_product_127>.16b, v<sub_60>.16b, #8
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_132>.2s, v<sub_50>.s[2]
    ext v<quartic_wrapped_133>.16b, v<column_product_127>.16b, v<sub_60>.16b, #4
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_133>.2s, v<sub_50>.s[3]
    add v<add_137>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    sub v<sub_138>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    ldp q<load_lo_147>, q<load_hi_148>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    mul v<column_product_149>.4s, v<add_91>.4s, v<load_lo_147>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<add_91>.4s, v<load_lo_147>.s[1]
    smull2 v<quartic_accumulator_152>.2d, v<add_91>.4s, v<add_85>.s[0]
    smull v<quartic_accumulator_151>.2d, v<add_91>.2s, v<add_85>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    ext v<quartic_wrapped_153>.16b, v<column_product_149>.16b, v<add_91>.16b, #12
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_153>.2s, v<add_85>.s[1]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_153>.4s, v<add_85>.s[1]
    ext v<quartic_wrapped_154>.16b, v<column_product_149>.16b, v<add_91>.16b, #8
    ext v<quartic_wrapped_155>.16b, v<column_product_149>.16b, v<add_91>.16b, #4
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_154>.4s, v<add_85>.s[2]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_154>.2s, v<add_85>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_155>.4s, v<add_85>.s[3]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_155>.2s, v<add_85>.s[3]
    uzp1 v<uzp1_156>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<mul_157>.4s, v<uzp1_156>.4s, v29.4s
    smlsl2 v<quartic_accumulator_152>.2d, v<mul_157>.4s, v28.4s
    smlsl v<quartic_accumulator_151>.2d, v<mul_157>.2s, v28.2s
    uzp2 v<uzp2_158>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    srshr v<reduce_quotient_159>.4s, v<uzp2_158>.4s, #28
    mls v<uzp2_158>.4s, v<reduce_quotient_159>.4s, v28.4s
    mul v<column_product_160>.4s, v<sub_92>.4s, v<load_lo_147>.s[2]
    sqrdmulh v<column_quotient_161>.4s, v<sub_92>.4s, v<load_lo_147>.s[3]
    smull v<quartic_accumulator_162>.2d, v<sub_92>.2s, v<sub_86>.s[0]
    smull2 v<quartic_accumulator_163>.2d, v<sub_92>.4s, v<sub_86>.s[0]
    mul v<column_product_170>.4s, v<add_93>.4s, v<load_hi_148>.s[0]
    sqrdmulh v<column_quotient_171>.4s, v<add_93>.4s, v<load_hi_148>.s[1]
    mls v<column_product_170>.4s, v<column_quotient_171>.4s, v28.4s
    smull v<quartic_accumulator_172>.2d, v<add_93>.2s, v<add_87>.s[0]
    mls v<column_product_160>.4s, v<column_quotient_161>.4s, v28.4s
    ext v<quartic_wrapped_164>.16b, v<column_product_160>.16b, v<sub_92>.16b, #12
    smlal v<quartic_accumulator_162>.2d, v<quartic_wrapped_164>.2s, v<sub_86>.s[1]
    smlal2 v<quartic_accumulator_163>.2d, v<quartic_wrapped_164>.4s, v<sub_86>.s[1]
    ext v<quartic_wrapped_165>.16b, v<column_product_160>.16b, v<sub_92>.16b, #8
    ext v<quartic_wrapped_166>.16b, v<column_product_160>.16b, v<sub_92>.16b, #4
    smlal v<quartic_accumulator_162>.2d, v<quartic_wrapped_165>.2s, v<sub_86>.s[2]
    smlal2 v<quartic_accumulator_163>.2d, v<quartic_wrapped_165>.4s, v<sub_86>.s[2]
    smlal2 v<quartic_accumulator_163>.2d, v<quartic_wrapped_166>.4s, v<sub_86>.s[3]
    smlal v<quartic_accumulator_162>.2d, v<quartic_wrapped_166>.2s, v<sub_86>.s[3]
    uzp1 v<uzp1_167>.4s, v<quartic_accumulator_162>.4s, v<quartic_accumulator_163>.4s
    mul v<mul_168>.4s, v<uzp1_167>.4s, v29.4s
    smlsl v<quartic_accumulator_162>.2d, v<mul_168>.2s, v28.2s
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_132>.4s, v<sub_50>.s[2]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_133>.4s, v<sub_50>.s[3]
    uzp1 v<uzp1_134>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    mul v<mul_135>.4s, v<uzp1_134>.4s, v29.4s
    smlsl2 v<quartic_accumulator_130>.2d, v<mul_135>.4s, v28.4s
    smlsl v<quartic_accumulator_129>.2d, v<mul_135>.2s, v28.2s
    uzp2 v<uzp2_136>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    add v<add_139>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    sub v<sub_140>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    add v<add_141>.4s, v<add_137>.4s, v<add_139>.4s
    sub v<sub_142>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_143>.4s, v<sub_140>.4s, v25.s[0]
    sqrdmulh v<column_quotient_181>.4s, v<sub_94>.4s, v<load_hi_148>.s[3]
    sqrdmulh v<column_quotient_144>.4s, v<sub_140>.4s, v25.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    add v<add_145>.4s, v<sub_138>.4s, v<column_product_143>.4s
    sub v<sub_146>.4s, v<sub_138>.4s, v<column_product_143>.4s
    smlsl2 v<quartic_accumulator_163>.2d, v<mul_168>.4s, v28.4s
    uzp2 v<uzp2_169>.4s, v<quartic_accumulator_162>.4s, v<quartic_accumulator_163>.4s
    ext v<quartic_wrapped_174>.16b, v<column_product_170>.16b, v<add_93>.16b, #12
    smull2 v<quartic_accumulator_173>.2d, v<add_93>.4s, v<add_87>.s[0]
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.2s, v<add_87>.s[1]
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_174>.4s, v<add_87>.s[1]
    ext v<quartic_wrapped_175>.16b, v<column_product_170>.16b, v<add_93>.16b, #8
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.2s, v<add_87>.s[2]
    ext v<quartic_wrapped_176>.16b, v<column_product_170>.16b, v<add_93>.16b, #4
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_176>.2s, v<add_87>.s[3]
    mul v<column_product_180>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
    mls v<column_product_180>.4s, v<column_quotient_181>.4s, v28.4s
    smull v<quartic_accumulator_182>.2d, v<sub_94>.2s, v<sub_88>.s[0]
    ext v<quartic_wrapped_184>.16b, v<column_product_180>.16b, v<sub_94>.16b, #12
    smull2 v<quartic_accumulator_183>.2d, v<sub_94>.4s, v<sub_88>.s[0]
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_184>.4s, v<sub_88>.s[1]
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.2s, v<sub_88>.s[1]
    ext v<quartic_wrapped_185>.16b, v<column_product_180>.16b, v<sub_94>.16b, #8
    ext v<quartic_wrapped_186>.16b, v<column_product_180>.16b, v<sub_94>.16b, #4
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_175>.4s, v<add_87>.s[2]
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_176>.4s, v<add_87>.s[3]
    uzp1 v<uzp1_177>.4s, v<quartic_accumulator_172>.4s, v<quartic_accumulator_173>.4s
    mul v<mul_178>.4s, v<uzp1_177>.4s, v29.4s
    smlsl v<quartic_accumulator_172>.2d, v<mul_178>.2s, v28.2s
    smlsl2 v<quartic_accumulator_173>.2d, v<mul_178>.4s, v28.4s
    uzp2 v<uzp2_179>.4s, v<quartic_accumulator_172>.4s, v<quartic_accumulator_173>.4s
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.2s, v<sub_88>.s[2]
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_185>.4s, v<sub_88>.s[2]
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_186>.2s, v<sub_88>.s[3]
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_186>.4s, v<sub_88>.s[3]
    uzp1 v<uzp1_187>.4s, v<quartic_accumulator_182>.4s, v<quartic_accumulator_183>.4s
    mul v<mul_188>.4s, v<uzp1_187>.4s, v29.4s
    smlsl v<quartic_accumulator_182>.2d, v<mul_188>.2s, v28.2s
    smlsl2 v<quartic_accumulator_183>.2d, v<mul_188>.4s, v28.4s
    uzp2 v<uzp2_189>.4s, v<quartic_accumulator_182>.4s, v<quartic_accumulator_183>.4s
    add v<add_190>.4s, v<uzp2_158>.4s, v<uzp2_169>.4s
    sub v<sub_191>.4s, v<uzp2_158>.4s, v<uzp2_169>.4s
    add v<add_192>.4s, v<uzp2_179>.4s, v<uzp2_189>.4s
    sub v<sub_193>.4s, v<uzp2_179>.4s, v<uzp2_189>.4s
    add v<add_194>.4s, v<add_190>.4s, v<add_192>.4s
    sub v<sub_195>.4s, v<add_190>.4s, v<add_192>.4s
    mul v<column_product_196>.4s, v<sub_193>.4s, v25.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_193>.4s, v25.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    add v<add_198>.4s, v<sub_191>.4s, v<column_product_196>.4s
    sub v<sub_199>.4s, v<sub_191>.4s, v<column_product_196>.4s
    srshr v<reduce_quotient_200>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_200>.4s, v28.4s
    add v<add_201>.4s, v<add_141>.4s, v<add_194>.4s
    sub v<sub_202>.4s, v<add_141>.4s, v<add_194>.4s
    mul v<column_product_203>.4s, v<add_198>.4s, v24.s[2]
    sqrdmulh v<column_quotient_204>.4s, v<add_198>.4s, v24.s[3]
    mls v<column_product_203>.4s, v<column_quotient_204>.4s, v28.4s
    add v<add_205>.4s, v<add_145>.4s, v<column_product_203>.4s
    stp q<add_201>, q<add_205>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_206>.4s, v<add_145>.4s, v<column_product_203>.4s
    mul v<column_product_207>.4s, v<sub_195>.4s, v25.s[0]
    stp q<sub_202>, q<sub_206>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sqrdmulh v<column_quotient_208>.4s, v<sub_195>.4s, v25.s[1]
    mls v<column_product_207>.4s, v<column_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<sub_142>.4s, v<column_product_207>.4s
    sub v<sub_210>.4s, v<sub_142>.4s, v<column_product_207>.4s
    mul v<column_product_211>.4s, v<sub_199>.4s, v25.s[2]
    sqrdmulh v<column_quotient_212>.4s, v<sub_199>.4s, v25.s[3]
    mls v<column_product_211>.4s, v<column_quotient_212>.4s, v28.4s
    add v<add_213>.4s, v<sub_146>.4s, v<column_product_211>.4s
    sub v<sub_214>.4s, v<sub_146>.4s, v<column_product_211>.4s
    stp q<add_209>, q<add_213>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<sub_210>, q<sub_214>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone16_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_3
    ret
.Lwntt_inverse_prefold:
    mov x12, x7
.Lwntt_inverse_prefold_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Reduce each left operand before the DIT sum and difference.
slothy_zone19_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    sqrdmulh v<column_quotient_12>.4s, v<load_hi_5>.4s, v<input_1>.s[3]
    mul v<column_product_11>.4s, v<load_hi_5>.4s, v<input_1>.s[2]
    srshr v<reduce_quotient_10>.4s, v<load_hi_3>.4s, #28
    mls v<load_hi_3>.4s, v<reduce_quotient_10>.4s, v28.4s
    srshr v<reduce_quotient_6>.4s, v<load_lo_2>.4s, #28
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    srshr v<reduce_quotient_7>.4s, v<load_lo_4>.4s, #28
    mls v<load_lo_4>.4s, v<reduce_quotient_7>.4s, v28.4s
    mls v<load_lo_2>.4s, v<reduce_quotient_6>.4s, v28.4s
    add v<add_8>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    add v<add_13>.4s, v<load_hi_3>.4s, v<column_product_11>.4s
    sub v<sub_9>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    sub v<sub_14>.4s, v<load_hi_3>.4s, v<column_product_11>.4s
    stp q<add_8>, q<add_13>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    stp q<sub_9>, q<sub_14>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldp q<load_lo_16>, q<load_hi_17>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_18>, q<load_hi_19>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldr q<input_15>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    mul v<column_product_26>.4s, v<load_hi_19>.4s, v<input_15>.s[2]
    sqrdmulh v<column_quotient_27>.4s, v<load_hi_19>.4s, v<input_15>.s[3]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    srshr v<reduce_quotient_25>.4s, v<load_hi_17>.4s, #28
    mls v<load_hi_17>.4s, v<reduce_quotient_25>.4s, v28.4s
    srshr v<reduce_quotient_20>.4s, v<load_lo_16>.4s, #28
    mls v<load_lo_16>.4s, v<reduce_quotient_20>.4s, v28.4s
    mul v<column_product_21>.4s, v<load_lo_18>.4s, v<input_15>.s[0]
    sqrdmulh v<column_quotient_22>.4s, v<load_lo_18>.4s, v<input_15>.s[1]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_28>.4s, v<load_hi_17>.4s, v<column_product_26>.4s
    add v<add_23>.4s, v<load_lo_16>.4s, v<column_product_21>.4s
    sub v<sub_29>.4s, v<load_hi_17>.4s, v<column_product_26>.4s
    sub v<sub_24>.4s, v<load_lo_16>.4s, v<column_product_21>.4s
    stp q<add_23>, q<add_28>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    stp q<sub_24>, q<sub_29>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldr q<input_30>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    mul v<column_product_36>.4s, v<load_lo_33>.4s, v<input_30>.s[0]
    sqrdmulh v<column_quotient_37>.4s, v<load_lo_33>.4s, v<input_30>.s[1]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    srshr v<reduce_quotient_40>.4s, v<load_hi_32>.4s, #28
    mls v<load_hi_32>.4s, v<reduce_quotient_40>.4s, v28.4s
    srshr v<reduce_quotient_35>.4s, v<load_lo_31>.4s, #28
    mls v<load_lo_31>.4s, v<reduce_quotient_35>.4s, v28.4s
    sqrdmulh v<column_quotient_42>.4s, v<load_hi_34>.4s, v<input_30>.s[3]
    mul v<column_product_41>.4s, v<load_hi_34>.4s, v<input_30>.s[2]
    mls v<column_product_41>.4s, v<column_quotient_42>.4s, v28.4s
    add v<add_38>.4s, v<load_lo_31>.4s, v<column_product_36>.4s
    add v<add_43>.4s, v<load_hi_32>.4s, v<column_product_41>.4s
    sub v<sub_44>.4s, v<load_hi_32>.4s, v<column_product_41>.4s
    stp q<add_38>, q<add_43>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sub v<sub_39>.4s, v<load_lo_31>.4s, v<column_product_36>.4s
    stp q<sub_39>, q<sub_44>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_48>, q<load_hi_49>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    ldp q<load_lo_46>, q<load_hi_47>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    ldr q<input_45>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    mul v<column_product_51>.4s, v<load_lo_48>.4s, v<input_45>.s[0]
    sqrdmulh v<column_quotient_52>.4s, v<load_lo_48>.4s, v<input_45>.s[1]
    mls v<column_product_51>.4s, v<column_quotient_52>.4s, v28.4s
    srshr v<reduce_quotient_50>.4s, v<load_lo_46>.4s, #28
    mls v<load_lo_46>.4s, v<reduce_quotient_50>.4s, v28.4s
    srshr v<reduce_quotient_55>.4s, v<load_hi_47>.4s, #28
    mls v<load_hi_47>.4s, v<reduce_quotient_55>.4s, v28.4s
    sqrdmulh v<column_quotient_57>.4s, v<load_hi_49>.4s, v<input_45>.s[3]
    mul v<column_product_56>.4s, v<load_hi_49>.4s, v<input_45>.s[2]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    add v<add_58>.4s, v<load_hi_47>.4s, v<column_product_56>.4s
    add v<add_53>.4s, v<load_lo_46>.4s, v<column_product_51>.4s
    stp q<add_53>, q<add_58>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    sub v<sub_54>.4s, v<load_lo_46>.4s, v<column_product_51>.4s
    sub v<sub_59>.4s, v<load_hi_47>.4s, v<column_product_56>.4s
    stp q<sub_54>, q<sub_59>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
slothy_zone19_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    cbz x10, .Lwntt_inverse_prefold_next
.Lwntt_inverse_prefold_loop:

    // Reduce each left operand before the DIT sum and difference.
slothy_zone20_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_1>, [x7] // @slothy:reads=[outer_pair_ntt_x7_0]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    mul v<column_product_12>.4s, v<load_hi_5>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_13>.4s, v<load_hi_5>.4s, v<input_1>.s[3]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    sqrdmulh v<column_quotient_8>.4s, v<load_lo_4>.4s, v<input_1>.s[1]
    mul v<column_product_7>.4s, v<load_lo_4>.4s, v<input_1>.s[0]
    srshr v<reduce_quotient_6>.4s, v<load_lo_2>.4s, #28
    mls v<column_product_7>.4s, v<column_quotient_8>.4s, v28.4s
    srshr v<reduce_quotient_11>.4s, v<load_hi_3>.4s, #28
    mls v<load_lo_2>.4s, v<reduce_quotient_6>.4s, v28.4s
    mls v<load_hi_3>.4s, v<reduce_quotient_11>.4s, v28.4s
    add v<add_9>.4s, v<load_lo_2>.4s, v<column_product_7>.4s
    add v<add_14>.4s, v<load_hi_3>.4s, v<column_product_12>.4s
    sub v<sub_10>.4s, v<load_lo_2>.4s, v<column_product_7>.4s
    sub v<sub_15>.4s, v<load_hi_3>.4s, v<column_product_12>.4s
    stp q<add_9>, q<add_14>, [x5, #0] // @slothy:writes=[outer_pair_ntt_x5_0,outer_pair_ntt_x5_16]
    stp q<sub_10>, q<sub_15>, [x8, #0] // @slothy:writes=[outer_pair_ntt_x8_0,outer_pair_ntt_x8_16]
    ldr q<input_16>, [x7, #16] // @slothy:reads=[outer_pair_ntt_x7_16]
    ldp q<load_lo_17>, q<load_hi_18>, [x5, #32] // @slothy:reads=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    ldp q<load_lo_19>, q<load_hi_20>, [x8, #32] // @slothy:reads=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    sqrdmulh v<column_quotient_28>.4s, v<load_hi_20>.4s, v<input_16>.s[3]
    mul v<column_product_27>.4s, v<load_hi_20>.4s, v<input_16>.s[2]
    mls v<column_product_27>.4s, v<column_quotient_28>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<load_lo_19>.4s, v<input_16>.s[1]
    mul v<column_product_22>.4s, v<load_lo_19>.4s, v<input_16>.s[0]
    srshr v<reduce_quotient_21>.4s, v<load_lo_17>.4s, #28
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    srshr v<reduce_quotient_26>.4s, v<load_hi_18>.4s, #28
    mls v<load_hi_18>.4s, v<reduce_quotient_26>.4s, v28.4s
    mls v<load_lo_17>.4s, v<reduce_quotient_21>.4s, v28.4s
    add v<add_29>.4s, v<load_hi_18>.4s, v<column_product_27>.4s
    add v<add_24>.4s, v<load_lo_17>.4s, v<column_product_22>.4s
    stp q<add_24>, q<add_29>, [x5, #32] // @slothy:writes=[outer_pair_ntt_x5_32,outer_pair_ntt_x5_48]
    sub v<sub_30>.4s, v<load_hi_18>.4s, v<column_product_27>.4s
    sub v<sub_25>.4s, v<load_lo_17>.4s, v<column_product_22>.4s
    stp q<sub_25>, q<sub_30>, [x8, #32] // @slothy:writes=[outer_pair_ntt_x8_32,outer_pair_ntt_x8_48]
    ldr q<input_31>, [x7, #32] // @slothy:reads=[outer_pair_ntt_x7_32]
    ldp q<load_lo_32>, q<load_hi_33>, [x5, #64] // @slothy:reads=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    ldp q<load_lo_34>, q<load_hi_35>, [x8, #64] // @slothy:reads=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    srshr v<reduce_quotient_41>.4s, v<load_hi_33>.4s, #28
    mls v<load_hi_33>.4s, v<reduce_quotient_41>.4s, v28.4s
    sqrdmulh v<column_quotient_43>.4s, v<load_hi_35>.4s, v<input_31>.s[3]
    mul v<column_product_42>.4s, v<load_hi_35>.4s, v<input_31>.s[2]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_37>.4s, v<load_lo_34>.4s, v<input_31>.s[0]
    sqrdmulh v<column_quotient_38>.4s, v<load_lo_34>.4s, v<input_31>.s[1]
    srshr v<reduce_quotient_36>.4s, v<load_lo_32>.4s, #28
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    mls v<load_lo_32>.4s, v<reduce_quotient_36>.4s, v28.4s
    add v<add_44>.4s, v<load_hi_33>.4s, v<column_product_42>.4s
    add v<add_39>.4s, v<load_lo_32>.4s, v<column_product_37>.4s
    sub v<sub_40>.4s, v<load_lo_32>.4s, v<column_product_37>.4s
    stp q<add_39>, q<add_44>, [x5, #64] // @slothy:writes=[outer_pair_ntt_x5_64,outer_pair_ntt_x5_80]
    sub v<sub_45>.4s, v<load_hi_33>.4s, v<column_product_42>.4s
    stp q<sub_40>, q<sub_45>, [x8, #64] // @slothy:writes=[outer_pair_ntt_x8_64,outer_pair_ntt_x8_80]
    ldp q<load_lo_47>, q<load_hi_48>, [x5, #96] // @slothy:reads=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    ldr q<input_46>, [x7, #48] // @slothy:reads=[outer_pair_ntt_x7_48]
    ldp q<load_lo_49>, q<load_hi_50>, [x8, #96] // @slothy:reads=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
    sqrdmulh v<column_quotient_53>.4s, v<load_lo_49>.4s, v<input_46>.s[1]
    mul v<column_product_52>.4s, v<load_lo_49>.4s, v<input_46>.s[0]
    mls v<column_product_52>.4s, v<column_quotient_53>.4s, v28.4s
    mul v<column_product_57>.4s, v<load_hi_50>.4s, v<input_46>.s[2]
    sqrdmulh v<column_quotient_58>.4s, v<load_hi_50>.4s, v<input_46>.s[3]
    srshr v<reduce_quotient_51>.4s, v<load_lo_47>.4s, #28
    mls v<load_lo_47>.4s, v<reduce_quotient_51>.4s, v28.4s
    srshr v<reduce_quotient_56>.4s, v<load_hi_48>.4s, #28
    mls v<column_product_57>.4s, v<column_quotient_58>.4s, v28.4s
    mls v<load_hi_48>.4s, v<reduce_quotient_56>.4s, v28.4s
    add v<add_54>.4s, v<load_lo_47>.4s, v<column_product_52>.4s
    add v<add_59>.4s, v<load_hi_48>.4s, v<column_product_57>.4s
    sub v<sub_60>.4s, v<load_hi_48>.4s, v<column_product_57>.4s
    sub v<sub_55>.4s, v<load_lo_47>.4s, v<column_product_52>.4s
    stp q<add_54>, q<add_59>, [x5, #96] // @slothy:writes=[outer_pair_ntt_x5_96,outer_pair_ntt_x5_112]
    stp q<sub_55>, q<sub_60>, [x8, #96] // @slothy:writes=[outer_pair_ntt_x8_96,outer_pair_ntt_x8_112]
slothy_zone20_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_inverse_prefold_loop
.Lwntt_inverse_prefold_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_prefold_group
    ret
    .Lwntt_inverse_prefold_span16:
    mov x12, x7
    .Lwntt_inverse_prefold_span16_group:
    add x8, x5, #128

    // Use fixed offsets for both inverse pre-fold tiles in one span-16 group.
slothy_zone21_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x8, #0] // @slothy:reads=[span16_ntt_x8_0,span16_ntt_x8_16]
    ldr q<input_1>, [x7] // @slothy:reads=[span16_ntt_x7_0]
    ldp q<load_lo_2>, q<load_hi_3>, [x5, #0] // @slothy:reads=[span16_ntt_x5_0,span16_ntt_x5_16]
    sqrdmulh v<column_quotient_12>.4s, v<load_hi_5>.4s, v<input_1>.s[3]
    mul v<column_product_11>.4s, v<load_hi_5>.4s, v<input_1>.s[2]
    srshr v<reduce_quotient_10>.4s, v<load_hi_3>.4s, #28
    mls v<load_hi_3>.4s, v<reduce_quotient_10>.4s, v28.4s
    srshr v<reduce_quotient_6>.4s, v<load_lo_2>.4s, #28
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    srshr v<reduce_quotient_7>.4s, v<load_lo_4>.4s, #28
    mls v<load_lo_4>.4s, v<reduce_quotient_7>.4s, v28.4s
    mls v<load_lo_2>.4s, v<reduce_quotient_6>.4s, v28.4s
    add v<add_8>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    add v<add_13>.4s, v<load_hi_3>.4s, v<column_product_11>.4s
    sub v<sub_9>.4s, v<load_lo_2>.4s, v<load_lo_4>.4s
    sub v<sub_14>.4s, v<load_hi_3>.4s, v<column_product_11>.4s
    stp q<add_8>, q<add_13>, [x5, #0] // @slothy:writes=[span16_ntt_x5_0,span16_ntt_x5_16]
    stp q<sub_9>, q<sub_14>, [x8, #0] // @slothy:writes=[span16_ntt_x8_0,span16_ntt_x8_16]
    ldp q<load_lo_16>, q<load_hi_17>, [x5, #32] // @slothy:reads=[span16_ntt_x5_32,span16_ntt_x5_48]
    ldp q<load_lo_18>, q<load_hi_19>, [x8, #32] // @slothy:reads=[span16_ntt_x8_32,span16_ntt_x8_48]
    ldr q<input_15>, [x7, #16] // @slothy:reads=[span16_ntt_x7_16]
    mul v<column_product_26>.4s, v<load_hi_19>.4s, v<input_15>.s[2]
    sqrdmulh v<column_quotient_27>.4s, v<load_hi_19>.4s, v<input_15>.s[3]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    srshr v<reduce_quotient_25>.4s, v<load_hi_17>.4s, #28
    mls v<load_hi_17>.4s, v<reduce_quotient_25>.4s, v28.4s
    srshr v<reduce_quotient_20>.4s, v<load_lo_16>.4s, #28
    mls v<load_lo_16>.4s, v<reduce_quotient_20>.4s, v28.4s
    mul v<column_product_21>.4s, v<load_lo_18>.4s, v<input_15>.s[0]
    sqrdmulh v<column_quotient_22>.4s, v<load_lo_18>.4s, v<input_15>.s[1]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_28>.4s, v<load_hi_17>.4s, v<column_product_26>.4s
    add v<add_23>.4s, v<load_lo_16>.4s, v<column_product_21>.4s
    sub v<sub_29>.4s, v<load_hi_17>.4s, v<column_product_26>.4s
    sub v<sub_24>.4s, v<load_lo_16>.4s, v<column_product_21>.4s
    stp q<add_23>, q<add_28>, [x5, #32] // @slothy:writes=[span16_ntt_x5_32,span16_ntt_x5_48]
    stp q<sub_24>, q<sub_29>, [x8, #32] // @slothy:writes=[span16_ntt_x8_32,span16_ntt_x8_48]
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #64] // @slothy:reads=[span16_ntt_x5_64,span16_ntt_x5_80]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #64] // @slothy:reads=[span16_ntt_x8_64,span16_ntt_x8_80]
    ldr q<input_30>, [x7, #32] // @slothy:reads=[span16_ntt_x7_32]
    mul v<column_product_36>.4s, v<load_lo_33>.4s, v<input_30>.s[0]
    sqrdmulh v<column_quotient_37>.4s, v<load_lo_33>.4s, v<input_30>.s[1]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    srshr v<reduce_quotient_40>.4s, v<load_hi_32>.4s, #28
    mls v<load_hi_32>.4s, v<reduce_quotient_40>.4s, v28.4s
    srshr v<reduce_quotient_35>.4s, v<load_lo_31>.4s, #28
    mls v<load_lo_31>.4s, v<reduce_quotient_35>.4s, v28.4s
    sqrdmulh v<column_quotient_42>.4s, v<load_hi_34>.4s, v<input_30>.s[3]
    mul v<column_product_41>.4s, v<load_hi_34>.4s, v<input_30>.s[2]
    mls v<column_product_41>.4s, v<column_quotient_42>.4s, v28.4s
    add v<add_38>.4s, v<load_lo_31>.4s, v<column_product_36>.4s
    add v<add_43>.4s, v<load_hi_32>.4s, v<column_product_41>.4s
    sub v<sub_44>.4s, v<load_hi_32>.4s, v<column_product_41>.4s
    stp q<add_38>, q<add_43>, [x5, #64] // @slothy:writes=[span16_ntt_x5_64,span16_ntt_x5_80]
    sub v<sub_39>.4s, v<load_lo_31>.4s, v<column_product_36>.4s
    stp q<sub_39>, q<sub_44>, [x8, #64] // @slothy:writes=[span16_ntt_x8_64,span16_ntt_x8_80]
    ldp q<load_lo_48>, q<load_hi_49>, [x8, #96] // @slothy:reads=[span16_ntt_x8_96,span16_ntt_x8_112]
    ldp q<load_lo_46>, q<load_hi_47>, [x5, #96] // @slothy:reads=[span16_ntt_x5_96,span16_ntt_x5_112]
    ldr q<input_45>, [x7, #48] // @slothy:reads=[span16_ntt_x7_48]
    mul v<column_product_51>.4s, v<load_lo_48>.4s, v<input_45>.s[0]
    sqrdmulh v<column_quotient_52>.4s, v<load_lo_48>.4s, v<input_45>.s[1]
    mls v<column_product_51>.4s, v<column_quotient_52>.4s, v28.4s
    srshr v<reduce_quotient_50>.4s, v<load_lo_46>.4s, #28
    mls v<load_lo_46>.4s, v<reduce_quotient_50>.4s, v28.4s
    srshr v<reduce_quotient_55>.4s, v<load_hi_47>.4s, #28
    mls v<load_hi_47>.4s, v<reduce_quotient_55>.4s, v28.4s
    sqrdmulh v<column_quotient_57>.4s, v<load_hi_49>.4s, v<input_45>.s[3]
    mul v<column_product_56>.4s, v<load_hi_49>.4s, v<input_45>.s[2]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    add v<add_58>.4s, v<load_hi_47>.4s, v<column_product_56>.4s
    add v<add_53>.4s, v<load_lo_46>.4s, v<column_product_51>.4s
    stp q<add_53>, q<add_58>, [x5, #96] // @slothy:writes=[span16_ntt_x5_96,span16_ntt_x5_112]
    sub v<sub_54>.4s, v<load_lo_46>.4s, v<column_product_51>.4s
    sub v<sub_59>.4s, v<load_hi_47>.4s, v<column_product_56>.4s
    stp q<sub_54>, q<sub_59>, [x8, #96] // @slothy:writes=[span16_ntt_x8_96,span16_ntt_x8_112]
slothy_zone21_end:
    add x5, x5, #256
    subs x9, x9, #1
    b.ne .Lwntt_inverse_prefold_span16_group
    ret
.Lwntt_pair_dif_000:
.Lwntt_pair_dif_000_group:
    add x8, x5, x6
    add x11, x8, x6
    add x10, x11, x6
    add x13, x12, x6
    add x14, x13, x6
    add x15, x14, x6
    mov x16, x6
.Lwntt_pair_dif_000_loop:

    // Share three Shoup pairs between two transforms and retain the first DIF layer.
slothy_zone22_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    sub v<sub_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_29>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_33>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_32>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_28>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_16>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    sqrdmulh v<column_quotient_35>.4s, v<sub_33>.4s, v<input_3>.s[3]
    mul v<column_product_34>.4s, v<sub_33>.4s, v<input_3>.s[2]
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    sub v<sub_37>.4s, v<add_28>.4s, v<add_32>.4s
    add v<add_36>.4s, v<add_28>.4s, v<add_32>.4s
    mul v<column_product_30>.4s, v<sub_29>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_31>.4s, v<sub_29>.4s, v<load_hi_2>.s[3]
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_3>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    sub v<sub_21>.4s, v<add_12>.4s, v<add_16>.4s
    add v<add_20>.4s, v<add_12>.4s, v<add_16>.4s
    mul v<column_product_38>.4s, v<sub_37>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<sub_37>.4s, v<load_lo_1>.s[3]
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<load_lo_1>.s[1]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<load_lo_1>.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    sub v<sub_41>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    stp q<add_20>, q<add_36>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_25>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    stp q<column_product_22>, q<column_product_38>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    add v<add_40>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    add v<add_24>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    mul v<column_product_26>.4s, v<sub_25>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    sqrdmulh v<column_quotient_27>.4s, v<sub_25>.4s, v<load_lo_1>.s[1]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    stp q<add_24>, q<add_40>, [x11, #0] // @slothy:writes=[ntt_x11_0,ntt_x11_16]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    stp q<column_product_26>, q<column_product_42>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_50>, q<load_hi_51>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_46>, q<load_hi_47>, [x13, #0] // @slothy:reads=[ntt_x13_0,ntt_x13_16]
    ldp q<load_lo_44>, q<load_hi_45>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x14, #0] // @slothy:reads=[ntt_x14_0,ntt_x14_16]
    sub v<sub_53>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    add v<add_52>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    add v<add_56>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sub v<sub_57>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sub v<sub_73>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    add v<add_72>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    sub v<sub_69>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    add v<add_68>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    mul v<column_product_74>.4s, v<sub_73>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_75>.4s, v<sub_73>.4s, v<input_3>.s[3]
    mls v<column_product_74>.4s, v<column_quotient_75>.4s, v28.4s
    sub v<sub_77>.4s, v<add_68>.4s, v<add_72>.4s
    add v<add_76>.4s, v<add_68>.4s, v<add_72>.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<input_3>.s[1]
    sqrdmulh v<column_quotient_55>.4s, v<sub_53>.4s, v<load_hi_2>.s[1]
    mul v<column_product_54>.4s, v<sub_53>.4s, v<load_hi_2>.s[0]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_71>.4s, v<sub_69>.4s, v<load_hi_2>.s[3]
    mul v<column_product_70>.4s, v<sub_69>.4s, v<load_hi_2>.s[2]
    sub v<sub_61>.4s, v<add_52>.4s, v<add_56>.4s
    mls v<column_product_54>.4s, v<column_quotient_55>.4s, v28.4s
    mul v<column_product_78>.4s, v<sub_77>.4s, v<load_lo_1>.s[2]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    add v<add_60>.4s, v<add_52>.4s, v<add_56>.4s
    mul v<column_product_62>.4s, v<sub_61>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_79>.4s, v<sub_77>.4s, v<load_lo_1>.s[3]
    sqrdmulh v<column_quotient_63>.4s, v<sub_61>.4s, v<load_lo_1>.s[1]
    stp q<add_60>, q<add_76>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    sub v<sub_81>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    sub v<sub_65>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    mls v<column_product_78>.4s, v<column_quotient_79>.4s, v28.4s
    add v<add_80>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    stp q<column_product_62>, q<column_product_78>, [x13, #0] // @slothy:writes=[ntt_x13_0,ntt_x13_16]
    sqrdmulh v<column_quotient_83>.4s, v<sub_81>.4s, v<load_lo_1>.s[3]
    mul v<column_product_66>.4s, v<sub_65>.4s, v<load_lo_1>.s[0]
    add v<add_64>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    mul v<column_product_82>.4s, v<sub_81>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_67>.4s, v<sub_65>.4s, v<load_lo_1>.s[1]
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    stp q<add_64>, q<add_80>, [x14, #0] // @slothy:writes=[ntt_x14_0,ntt_x14_16]
    mls v<column_product_82>.4s, v<column_quotient_83>.4s, v28.4s
    stp q<column_product_66>, q<column_product_82>, [x15, #0] // @slothy:writes=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_91>, q<load_hi_92>, [x11, #32] // @slothy:reads=[ntt_x11_32,ntt_x11_48]
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_93>, q<load_hi_94>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_89>, q<load_hi_90>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_112>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    ldp q<load_lo_84>, q<load_hi_85>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    sub v<sub_116>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    add v<add_115>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    sub v<sub_100>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    add v<add_99>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    ldr q<input_86>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_111>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    add v<add_95>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    sub v<sub_96>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    sqrdmulh v<column_quotient_118>.4s, v<sub_116>.4s, v<input_86>.s[3]
    mul v<column_product_117>.4s, v<sub_116>.4s, v<input_86>.s[2]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    sub v<sub_120>.4s, v<add_111>.4s, v<add_115>.4s
    add v<add_119>.4s, v<add_111>.4s, v<add_115>.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<input_86>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_114>.4s, v<sub_112>.4s, v<load_hi_85>.s[3]
    mul v<column_product_113>.4s, v<sub_112>.4s, v<load_hi_85>.s[2]
    mls v<column_product_113>.4s, v<column_quotient_114>.4s, v28.4s
    mul v<column_product_97>.4s, v<sub_96>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<load_hi_85>.s[1]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    sub v<sub_104>.4s, v<add_95>.4s, v<add_99>.4s
    add v<add_103>.4s, v<add_95>.4s, v<add_99>.4s
    sqrdmulh v<column_quotient_122>.4s, v<sub_120>.4s, v<load_lo_84>.s[3]
    mul v<column_product_121>.4s, v<sub_120>.4s, v<load_lo_84>.s[2]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_lo_84>.s[1]
    stp q<add_103>, q<add_119>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_108>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    sub v<sub_124>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    mul v<column_product_109>.4s, v<sub_108>.4s, v<load_lo_84>.s[0]
    add v<add_123>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    add v<add_107>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    sqrdmulh v<column_quotient_126>.4s, v<sub_124>.4s, v<load_lo_84>.s[3]
    mul v<column_product_125>.4s, v<sub_124>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<load_lo_84>.s[1]
    stp q<column_product_105>, q<column_product_121>, [x8, #32] // @slothy:writes=[ntt_x8_32,ntt_x8_48]
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    stp q<add_107>, q<add_123>, [x11, #32] // @slothy:writes=[ntt_x11_32,ntt_x11_48]
    stp q<column_product_109>, q<column_product_125>, [x10, #32] // @slothy:writes=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_133>, q<load_hi_134>, [x15, #32] // @slothy:reads=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_127>, q<load_hi_128>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    ldp q<load_lo_129>, q<load_hi_130>, [x13, #32] // @slothy:reads=[ntt_x13_32,ntt_x13_48]
    ldp q<load_lo_131>, q<load_hi_132>, [x14, #32] // @slothy:reads=[ntt_x14_32,ntt_x14_48]
    sub v<sub_136>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    add v<add_135>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    add v<add_155>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    sub v<sub_156>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    sub v<sub_140>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    add v<add_139>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    sub v<sub_152>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    add v<add_151>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    sqrdmulh v<column_quotient_158>.4s, v<sub_156>.4s, v<input_86>.s[3]
    mul v<column_product_157>.4s, v<sub_156>.4s, v<input_86>.s[2]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_hi_85>.s[1]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    sqrdmulh v<column_quotient_154>.4s, v<sub_152>.4s, v<load_hi_85>.s[3]
    mul v<column_product_153>.4s, v<sub_152>.4s, v<load_hi_85>.s[2]
    mul v<column_product_141>.4s, v<sub_140>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_142>.4s, v<sub_140>.4s, v<input_86>.s[1]
    sub v<sub_160>.4s, v<add_151>.4s, v<add_155>.4s
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    sub v<sub_144>.4s, v<add_135>.4s, v<add_139>.4s
    add v<add_143>.4s, v<add_135>.4s, v<add_139>.4s
    mul v<column_product_161>.4s, v<sub_160>.4s, v<load_lo_84>.s[2]
    mls v<column_product_141>.4s, v<column_quotient_142>.4s, v28.4s
    add v<add_159>.4s, v<add_151>.4s, v<add_155>.4s
    sqrdmulh v<column_quotient_146>.4s, v<sub_144>.4s, v<load_lo_84>.s[1]
    mul v<column_product_145>.4s, v<sub_144>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_162>.4s, v<sub_160>.4s, v<load_lo_84>.s[3]
    sub v<sub_148>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    sub v<sub_164>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    stp q<add_143>, q<add_159>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    add v<add_163>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    mul v<column_product_165>.4s, v<sub_164>.4s, v<load_lo_84>.s[2]
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_lo_84>.s[0]
    add v<add_147>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    stp q<column_product_145>, q<column_product_161>, [x13, #32] // @slothy:writes=[ntt_x13_32,ntt_x13_48]
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_lo_84>.s[1]
    sqrdmulh v<column_quotient_166>.4s, v<sub_164>.4s, v<load_lo_84>.s[3]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    stp q<add_147>, q<add_163>, [x14, #32] // @slothy:writes=[ntt_x14_32,ntt_x14_48]
    stp q<column_product_149>, q<column_product_165>, [x15, #32] // @slothy:writes=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_172>, q<load_hi_173>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_176>, q<load_hi_177>, [x10, #64] // @slothy:reads=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_174>, q<load_hi_175>, [x11, #64] // @slothy:reads=[ntt_x11_64,ntt_x11_80]
    add v<add_194>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    ldr q<input_169>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_199>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    add v<add_198>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    sub v<sub_183>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    add v<add_182>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    sub v<sub_195>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    sub v<sub_179>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    add v<add_178>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    ldp q<load_lo_167>, q<load_hi_168>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    sub v<sub_203>.4s, v<add_194>.4s, v<add_198>.4s
    add v<add_202>.4s, v<add_194>.4s, v<add_198>.4s
    sqrdmulh v<column_quotient_185>.4s, v<sub_183>.4s, v<input_169>.s[1]
    mul v<column_product_184>.4s, v<sub_183>.4s, v<input_169>.s[0]
    mls v<column_product_184>.4s, v<column_quotient_185>.4s, v28.4s
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_168>.s[3]
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_168>.s[2]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    mul v<column_product_180>.4s, v<sub_179>.4s, v<load_hi_168>.s[0]
    sqrdmulh v<column_quotient_181>.4s, v<sub_179>.4s, v<load_hi_168>.s[1]
    mls v<column_product_180>.4s, v<column_quotient_181>.4s, v28.4s
    sqrdmulh v<column_quotient_201>.4s, v<sub_199>.4s, v<input_169>.s[3]
    mul v<column_product_200>.4s, v<sub_199>.4s, v<input_169>.s[2]
    mls v<column_product_200>.4s, v<column_quotient_201>.4s, v28.4s
    sub v<sub_187>.4s, v<add_178>.4s, v<add_182>.4s
    add v<add_186>.4s, v<add_178>.4s, v<add_182>.4s
    sqrdmulh v<column_quotient_205>.4s, v<sub_203>.4s, v<load_lo_167>.s[3]
    mul v<column_product_204>.4s, v<sub_203>.4s, v<load_lo_167>.s[2]
    mls v<column_product_204>.4s, v<column_quotient_205>.4s, v28.4s
    sqrdmulh v<column_quotient_189>.4s, v<sub_187>.4s, v<load_lo_167>.s[1]
    mul v<column_product_188>.4s, v<sub_187>.4s, v<load_lo_167>.s[0]
    mls v<column_product_188>.4s, v<column_quotient_189>.4s, v28.4s
    sub v<sub_191>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    stp q<add_186>, q<add_202>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sub v<sub_207>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    add v<add_190>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    mul v<column_product_192>.4s, v<sub_191>.4s, v<load_lo_167>.s[0]
    stp q<column_product_188>, q<column_product_204>, [x8, #64] // @slothy:writes=[ntt_x8_64,ntt_x8_80]
    sqrdmulh v<column_quotient_193>.4s, v<sub_191>.4s, v<load_lo_167>.s[1]
    add v<add_206>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    mul v<column_product_208>.4s, v<sub_207>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_209>.4s, v<sub_207>.4s, v<load_lo_167>.s[3]
    mls v<column_product_192>.4s, v<column_quotient_193>.4s, v28.4s
    mls v<column_product_208>.4s, v<column_quotient_209>.4s, v28.4s
    stp q<add_190>, q<add_206>, [x11, #64] // @slothy:writes=[ntt_x11_64,ntt_x11_80]
    stp q<column_product_192>, q<column_product_208>, [x10, #64] // @slothy:writes=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_216>, q<load_hi_217>, [x15, #64] // @slothy:reads=[ntt_x15_64,ntt_x15_80]
    ldp q<load_lo_214>, q<load_hi_215>, [x14, #64] // @slothy:reads=[ntt_x14_64,ntt_x14_80]
    ldp q<load_lo_212>, q<load_hi_213>, [x13, #64] // @slothy:reads=[ntt_x13_64,ntt_x13_80]
    ldp q<load_lo_210>, q<load_hi_211>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    add v<add_222>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    sub v<sub_223>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    add v<add_234>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    sub v<sub_235>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    sub v<sub_219>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    add v<add_218>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    add v<add_238>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    sub v<sub_239>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    sub v<sub_227>.4s, v<add_218>.4s, v<add_222>.4s
    add v<add_226>.4s, v<add_218>.4s, v<add_222>.4s
    sqrdmulh v<column_quotient_221>.4s, v<sub_219>.4s, v<load_hi_168>.s[1]
    mul v<column_product_220>.4s, v<sub_219>.4s, v<load_hi_168>.s[0]
    mls v<column_product_220>.4s, v<column_quotient_221>.4s, v28.4s
    sub v<sub_243>.4s, v<add_234>.4s, v<add_238>.4s
    add v<add_242>.4s, v<add_234>.4s, v<add_238>.4s
    mul v<column_product_236>.4s, v<sub_235>.4s, v<load_hi_168>.s[2]
    sqrdmulh v<column_quotient_237>.4s, v<sub_235>.4s, v<load_hi_168>.s[3]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<input_169>.s[3]
    mul v<column_product_240>.4s, v<sub_239>.4s, v<input_169>.s[2]
    mls v<column_product_236>.4s, v<column_quotient_237>.4s, v28.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<input_169>.s[0]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<input_169>.s[1]
    mul v<column_product_244>.4s, v<sub_243>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_245>.4s, v<sub_243>.4s, v<load_lo_167>.s[3]
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_167>.s[1]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_167>.s[0]
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    stp q<add_226>, q<add_242>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    sub v<sub_231>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    sub v<sub_247>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    mls v<column_product_244>.4s, v<column_quotient_245>.4s, v28.4s
    stp q<column_product_228>, q<column_product_244>, [x13, #64] // @slothy:writes=[ntt_x13_64,ntt_x13_80]
    add v<add_230>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    add v<add_246>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    sqrdmulh v<column_quotient_249>.4s, v<sub_247>.4s, v<load_lo_167>.s[3]
    sqrdmulh v<column_quotient_233>.4s, v<sub_231>.4s, v<load_lo_167>.s[1]
    mul v<column_product_232>.4s, v<sub_231>.4s, v<load_lo_167>.s[0]
    mul v<column_product_248>.4s, v<sub_247>.4s, v<load_lo_167>.s[2]
    mls v<column_product_248>.4s, v<column_quotient_249>.4s, v28.4s
    stp q<add_230>, q<add_246>, [x14, #64] // @slothy:writes=[ntt_x14_64,ntt_x14_80]
    mls v<column_product_232>.4s, v<column_quotient_233>.4s, v28.4s
    stp q<column_product_232>, q<column_product_248>, [x15, #64] // @slothy:writes=[ntt_x15_64,ntt_x15_80]
    ldp q<load_lo_253>, q<load_hi_254>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_259>, q<load_hi_260>, [x10, #96] // @slothy:reads=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_257>, q<load_hi_258>, [x11, #96] // @slothy:reads=[ntt_x11_96,ntt_x11_112]
    ldp q<load_lo_255>, q<load_hi_256>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    sub v<sub_262>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    add v<add_281>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    sub v<sub_278>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    add v<add_261>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    ldr q<input_252>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    sub v<sub_266>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    add v<add_265>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    add v<add_277>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    ldp q<load_lo_250>, q<load_hi_251>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    sub v<sub_282>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    sub v<sub_286>.4s, v<add_277>.4s, v<add_281>.4s
    add v<add_285>.4s, v<add_277>.4s, v<add_281>.4s
    sqrdmulh v<column_quotient_284>.4s, v<sub_282>.4s, v<input_252>.s[3]
    mul v<column_product_283>.4s, v<sub_282>.4s, v<input_252>.s[2]
    mls v<column_product_283>.4s, v<column_quotient_284>.4s, v28.4s
    sub v<sub_270>.4s, v<add_261>.4s, v<add_265>.4s
    add v<add_269>.4s, v<add_261>.4s, v<add_265>.4s
    mul v<column_product_279>.4s, v<sub_278>.4s, v<load_hi_251>.s[2]
    sqrdmulh v<column_quotient_280>.4s, v<sub_278>.4s, v<load_hi_251>.s[3]
    mls v<column_product_279>.4s, v<column_quotient_280>.4s, v28.4s
    mul v<column_product_263>.4s, v<sub_262>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<load_hi_251>.s[1]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    sqrdmulh v<column_quotient_268>.4s, v<sub_266>.4s, v<input_252>.s[1]
    mul v<column_product_267>.4s, v<sub_266>.4s, v<input_252>.s[0]
    mls v<column_product_267>.4s, v<column_quotient_268>.4s, v28.4s
    mul v<column_product_271>.4s, v<sub_270>.4s, v<load_lo_250>.s[0]
    sqrdmulh v<column_quotient_272>.4s, v<sub_270>.4s, v<load_lo_250>.s[1]
    stp q<add_269>, q<add_285>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_lo_250>.s[3]
    sub v<sub_274>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    mls v<column_product_271>.4s, v<column_quotient_272>.4s, v28.4s
    sub v<sub_290>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    add v<add_273>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    stp q<column_product_271>, q<column_product_287>, [x8, #96] // @slothy:writes=[ntt_x8_96,ntt_x8_112]
    mul v<column_product_291>.4s, v<sub_290>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_276>.4s, v<sub_274>.4s, v<load_lo_250>.s[1]
    add v<add_289>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    mul v<column_product_275>.4s, v<sub_274>.4s, v<load_lo_250>.s[0]
    sqrdmulh v<column_quotient_292>.4s, v<sub_290>.4s, v<load_lo_250>.s[3]
    stp q<add_273>, q<add_289>, [x11, #96] // @slothy:writes=[ntt_x11_96,ntt_x11_112]
    mls v<column_product_291>.4s, v<column_quotient_292>.4s, v28.4s
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    stp q<column_product_275>, q<column_product_291>, [x10, #96] // @slothy:writes=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_297>, q<load_hi_298>, [x14, #96] // @slothy:reads=[ntt_x14_96,ntt_x14_112]
    ldp q<load_lo_295>, q<load_hi_296>, [x13, #96] // @slothy:reads=[ntt_x13_96,ntt_x13_112]
    ldp q<load_lo_299>, q<load_hi_300>, [x15, #96] // @slothy:reads=[ntt_x15_96,ntt_x15_112]
    ldp q<load_lo_293>, q<load_hi_294>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    sub v<sub_318>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    add v<add_317>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    sub v<sub_322>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_321>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_305>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    sub v<sub_306>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    add v<add_301>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sub v<sub_302>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_hi_251>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_hi_251>.s[2]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    sqrdmulh v<column_quotient_308>.4s, v<sub_306>.4s, v<input_252>.s[1]
    mul v<column_product_307>.4s, v<sub_306>.4s, v<input_252>.s[0]
    mls v<column_product_307>.4s, v<column_quotient_308>.4s, v28.4s
    sqrdmulh v<column_quotient_324>.4s, v<sub_322>.4s, v<input_252>.s[3]
    mul v<column_product_323>.4s, v<sub_322>.4s, v<input_252>.s[2]
    sub v<sub_310>.4s, v<add_301>.4s, v<add_305>.4s
    mls v<column_product_323>.4s, v<column_quotient_324>.4s, v28.4s
    mul v<column_product_303>.4s, v<sub_302>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_304>.4s, v<sub_302>.4s, v<load_hi_251>.s[1]
    sub v<sub_326>.4s, v<add_317>.4s, v<add_321>.4s
    add v<add_309>.4s, v<add_301>.4s, v<add_305>.4s
    mul v<column_product_311>.4s, v<sub_310>.4s, v<load_lo_250>.s[0]
    sqrdmulh v<column_quotient_312>.4s, v<sub_310>.4s, v<load_lo_250>.s[1]
    add v<add_325>.4s, v<add_317>.4s, v<add_321>.4s
    sqrdmulh v<column_quotient_328>.4s, v<sub_326>.4s, v<load_lo_250>.s[3]
    mul v<column_product_327>.4s, v<sub_326>.4s, v<load_lo_250>.s[2]
    mls v<column_product_303>.4s, v<column_quotient_304>.4s, v28.4s
    mls v<column_product_311>.4s, v<column_quotient_312>.4s, v28.4s
    mls v<column_product_327>.4s, v<column_quotient_328>.4s, v28.4s
    stp q<add_309>, q<add_325>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    sub v<sub_314>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    sub v<sub_330>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_250>.s[0]
    add v<add_313>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    stp q<column_product_311>, q<column_product_327>, [x13, #96] // @slothy:writes=[ntt_x13_96,ntt_x13_112]
    add v<add_329>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_lo_250>.s[3]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_250>.s[1]
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_lo_250>.s[2]
    stp q<add_313>, q<add_329>, [x14, #96] // @slothy:writes=[ntt_x14_96,ntt_x14_112]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    stp q<column_product_315>, q<column_product_331>, [x15, #96] // @slothy:writes=[ntt_x15_96,ntt_x15_112]
slothy_zone22_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x10, x10, #128
    add x12, x12, #128
    add x13, x13, #128
    add x14, x14, #128
    add x15, x15, #128
    add x7, x7, #192
    subs x16, x16, #128
    b.ne .Lwntt_pair_dif_000_loop
.Lwntt_pair_dif_000_next:
    mov x5, x10
    mov x12, x15
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_000_group
    ret
.Lwntt_pair_dit_000:
.Lwntt_pair_dit_000_group:
    add x8, x5, x6
    add x11, x8, x6
    add x10, x11, x6
    mov x16, x6
.Lwntt_pair_dit_000_loop:

    // Read and write one transform plane, retaining the first inverse layer.
slothy_zone23_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    sqrdmulh v<column_quotient_17>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_33>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    mul v<column_product_32>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    mul v<column_product_16>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    add v<add_34>.4s, v<load_hi_9>.4s, v<column_product_32>.4s
    sqrdmulh v<column_quotient_29>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[3]
    mul v<column_product_12>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_13>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[1]
    mul v<column_product_28>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[2]
    add v<add_18>.4s, v<load_lo_8>.4s, v<column_product_16>.4s
    mul v<column_product_36>.4s, v<add_34>.4s, v<load_hi_2>.s[2]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    sub v<sub_19>.4s, v<load_lo_8>.4s, v<column_product_16>.4s
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    sub v<sub_35>.4s, v<load_hi_9>.4s, v<column_product_32>.4s
    mul v<column_product_20>.4s, v<add_18>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_37>.4s, v<add_34>.4s, v<load_hi_2>.s[3]
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_21>.4s, v<add_18>.4s, v<load_hi_2>.s[1]
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    add v<add_14>.4s, v<load_lo_4>.4s, v<column_product_12>.4s
    sqrdmulh v<column_quotient_41>.4s, v<sub_35>.4s, v<input_3>.s[3]
    mul v<column_product_40>.4s, v<sub_35>.4s, v<input_3>.s[2]
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    sqrdmulh v<column_quotient_25>.4s, v<sub_19>.4s, v<input_3>.s[1]
    mul v<column_product_24>.4s, v<sub_19>.4s, v<input_3>.s[0]
    add v<add_30>.4s, v<load_hi_5>.4s, v<column_product_28>.4s
    sub v<sub_31>.4s, v<load_hi_5>.4s, v<column_product_28>.4s
    add v<add_22>.4s, v<add_14>.4s, v<column_product_20>.4s
    sub v<sub_15>.4s, v<load_lo_4>.4s, v<column_product_12>.4s
    add v<add_38>.4s, v<add_30>.4s, v<column_product_36>.4s
    mls v<column_product_40>.4s, v<column_quotient_41>.4s, v28.4s
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    add v<add_42>.4s, v<sub_31>.4s, v<column_product_40>.4s
    stp q<add_22>, q<add_38>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    add v<add_26>.4s, v<sub_15>.4s, v<column_product_24>.4s
    stp q<add_26>, q<add_42>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    sub v<sub_23>.4s, v<add_14>.4s, v<column_product_20>.4s
    sub v<sub_39>.4s, v<add_30>.4s, v<column_product_36>.4s
    sub v<sub_43>.4s, v<sub_31>.4s, v<column_product_40>.4s
    stp q<sub_23>, q<sub_39>, [x11, #0] // @slothy:writes=[ntt_x11_0,ntt_x11_16]
    sub v<sub_27>.4s, v<sub_15>.4s, v<column_product_24>.4s
    stp q<sub_27>, q<sub_43>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_53>, q<load_hi_54>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_44>, q<load_hi_45>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    mul v<column_product_75>.4s, v<load_hi_54>.4s, v<load_lo_44>.s[2]
    mul v<column_product_59>.4s, v<load_lo_53>.4s, v<load_lo_44>.s[0]
    sqrdmulh v<column_quotient_60>.4s, v<load_lo_53>.4s, v<load_lo_44>.s[1]
    sqrdmulh v<column_quotient_76>.4s, v<load_hi_54>.4s, v<load_lo_44>.s[3]
    mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    mls v<column_product_75>.4s, v<column_quotient_76>.4s, v28.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x11, #32] // @slothy:reads=[ntt_x11_32,ntt_x11_48]
    sqrdmulh v<column_quotient_56>.4s, v<load_lo_49>.4s, v<load_lo_44>.s[1]
    add v<add_77>.4s, v<load_hi_52>.4s, v<column_product_75>.4s
    sqrdmulh v<column_quotient_72>.4s, v<load_hi_50>.4s, v<load_lo_44>.s[3]
    add v<add_61>.4s, v<load_lo_51>.4s, v<column_product_59>.4s
    mul v<column_product_71>.4s, v<load_hi_50>.4s, v<load_lo_44>.s[2]
    mul v<column_product_55>.4s, v<load_lo_49>.4s, v<load_lo_44>.s[0]
    sub v<sub_78>.4s, v<load_hi_52>.4s, v<column_product_75>.4s
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    mul v<column_product_79>.4s, v<add_77>.4s, v<load_hi_45>.s[2]
    ldr q<input_46>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    sub v<sub_62>.4s, v<load_lo_51>.4s, v<column_product_59>.4s
    mul v<column_product_63>.4s, v<add_61>.4s, v<load_hi_45>.s[0]
    sqrdmulh v<column_quotient_80>.4s, v<add_77>.4s, v<load_hi_45>.s[3]
    ldp q<load_lo_47>, q<load_hi_48>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    sqrdmulh v<column_quotient_64>.4s, v<add_61>.4s, v<load_hi_45>.s[1]
    sqrdmulh v<column_quotient_84>.4s, v<sub_78>.4s, v<input_46>.s[3]
    mul v<column_product_83>.4s, v<sub_78>.4s, v<input_46>.s[2]
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    mul v<column_product_67>.4s, v<sub_62>.4s, v<input_46>.s[0]
    sqrdmulh v<column_quotient_68>.4s, v<sub_62>.4s, v<input_46>.s[1]
    add v<add_57>.4s, v<load_lo_47>.4s, v<column_product_55>.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    add v<add_73>.4s, v<load_hi_48>.4s, v<column_product_71>.4s
    mls v<column_product_67>.4s, v<column_quotient_68>.4s, v28.4s
    add v<add_81>.4s, v<add_73>.4s, v<column_product_79>.4s
    sub v<sub_74>.4s, v<load_hi_48>.4s, v<column_product_71>.4s
    add v<add_65>.4s, v<add_57>.4s, v<column_product_63>.4s
    sub v<sub_58>.4s, v<load_lo_47>.4s, v<column_product_55>.4s
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    stp q<add_65>, q<add_81>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    add v<add_85>.4s, v<sub_74>.4s, v<column_product_83>.4s
    add v<add_69>.4s, v<sub_58>.4s, v<column_product_67>.4s
    sub v<sub_82>.4s, v<add_73>.4s, v<column_product_79>.4s
    stp q<add_69>, q<add_85>, [x8, #32] // @slothy:writes=[ntt_x8_32,ntt_x8_48]
    sub v<sub_66>.4s, v<add_57>.4s, v<column_product_63>.4s
    stp q<sub_66>, q<sub_82>, [x11, #32] // @slothy:writes=[ntt_x11_32,ntt_x11_48]
    sub v<sub_86>.4s, v<sub_74>.4s, v<column_product_83>.4s
    sub v<sub_70>.4s, v<sub_58>.4s, v<column_product_67>.4s
    stp q<sub_70>, q<sub_86>, [x10, #32] // @slothy:writes=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_87>, q<load_hi_88>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    ldp q<load_lo_96>, q<load_hi_97>, [x10, #64] // @slothy:reads=[ntt_x10_64,ntt_x10_80]
    sqrdmulh v<column_quotient_119>.4s, v<load_hi_97>.4s, v<load_lo_87>.s[3]
    mul v<column_product_118>.4s, v<load_hi_97>.4s, v<load_lo_87>.s[2]
    mul v<column_product_102>.4s, v<load_lo_96>.4s, v<load_lo_87>.s[0]
    sqrdmulh v<column_quotient_103>.4s, v<load_lo_96>.4s, v<load_lo_87>.s[1]
    mls v<column_product_118>.4s, v<column_quotient_119>.4s, v28.4s
    ldp q<load_lo_94>, q<load_hi_95>, [x11, #64] // @slothy:reads=[ntt_x11_64,ntt_x11_80]
    ldp q<load_lo_92>, q<load_hi_93>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    mls v<column_product_102>.4s, v<column_quotient_103>.4s, v28.4s
    add v<add_120>.4s, v<load_hi_95>.4s, v<column_product_118>.4s
    sqrdmulh v<column_quotient_115>.4s, v<load_hi_93>.4s, v<load_lo_87>.s[3]
    add v<add_104>.4s, v<load_lo_94>.4s, v<column_product_102>.4s
    mul v<column_product_98>.4s, v<load_lo_92>.4s, v<load_lo_87>.s[0]
    sqrdmulh v<column_quotient_99>.4s, v<load_lo_92>.4s, v<load_lo_87>.s[1]
    mul v<column_product_114>.4s, v<load_hi_93>.4s, v<load_lo_87>.s[2]
    sqrdmulh v<column_quotient_123>.4s, v<add_120>.4s, v<load_hi_88>.s[3]
    sub v<sub_121>.4s, v<load_hi_95>.4s, v<column_product_118>.4s
    mul v<column_product_106>.4s, v<add_104>.4s, v<load_hi_88>.s[0]
    mls v<column_product_114>.4s, v<column_quotient_115>.4s, v28.4s
    mls v<column_product_98>.4s, v<column_quotient_99>.4s, v28.4s
    ldp q<load_lo_90>, q<load_hi_91>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    sqrdmulh v<column_quotient_107>.4s, v<add_104>.4s, v<load_hi_88>.s[1]
    mul v<column_product_122>.4s, v<add_120>.4s, v<load_hi_88>.s[2]
    ldr q<input_89>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_105>.4s, v<load_lo_94>.4s, v<column_product_102>.4s
    add v<add_100>.4s, v<load_lo_90>.4s, v<column_product_98>.4s
    mls v<column_product_122>.4s, v<column_quotient_123>.4s, v28.4s
    mul v<column_product_110>.4s, v<sub_105>.4s, v<input_89>.s[0]
    mls v<column_product_106>.4s, v<column_quotient_107>.4s, v28.4s
    sqrdmulh v<column_quotient_127>.4s, v<sub_121>.4s, v<input_89>.s[3]
    mul v<column_product_126>.4s, v<sub_121>.4s, v<input_89>.s[2]
    sqrdmulh v<column_quotient_111>.4s, v<sub_105>.4s, v<input_89>.s[1]
    add v<add_116>.4s, v<load_hi_91>.4s, v<column_product_114>.4s
    mls v<column_product_110>.4s, v<column_quotient_111>.4s, v28.4s
    sub v<sub_117>.4s, v<load_hi_91>.4s, v<column_product_114>.4s
    sub v<sub_101>.4s, v<load_lo_90>.4s, v<column_product_98>.4s
    mls v<column_product_126>.4s, v<column_quotient_127>.4s, v28.4s
    add v<add_124>.4s, v<add_116>.4s, v<column_product_122>.4s
    add v<add_108>.4s, v<add_100>.4s, v<column_product_106>.4s
    add v<add_128>.4s, v<sub_117>.4s, v<column_product_126>.4s
    stp q<add_108>, q<add_124>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    add v<add_112>.4s, v<sub_101>.4s, v<column_product_110>.4s
    sub v<sub_109>.4s, v<add_100>.4s, v<column_product_106>.4s
    sub v<sub_125>.4s, v<add_116>.4s, v<column_product_122>.4s
    stp q<add_112>, q<add_128>, [x8, #64] // @slothy:writes=[ntt_x8_64,ntt_x8_80]
    sub v<sub_113>.4s, v<sub_101>.4s, v<column_product_110>.4s
    stp q<sub_109>, q<sub_125>, [x11, #64] // @slothy:writes=[ntt_x11_64,ntt_x11_80]
    sub v<sub_129>.4s, v<sub_117>.4s, v<column_product_126>.4s
    stp q<sub_113>, q<sub_129>, [x10, #64] // @slothy:writes=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_139>, q<load_hi_140>, [x10, #96] // @slothy:reads=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_130>, q<load_hi_131>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    sqrdmulh v<column_quotient_146>.4s, v<load_lo_139>.4s, v<load_lo_130>.s[1]
    mul v<column_product_145>.4s, v<load_lo_139>.4s, v<load_lo_130>.s[0]
    sqrdmulh v<column_quotient_162>.4s, v<load_hi_140>.4s, v<load_lo_130>.s[3]
    mul v<column_product_161>.4s, v<load_hi_140>.4s, v<load_lo_130>.s[2]
    ldp q<load_lo_135>, q<load_hi_136>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    ldp q<load_lo_137>, q<load_hi_138>, [x11, #96] // @slothy:reads=[ntt_x11_96,ntt_x11_112]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    sqrdmulh v<column_quotient_158>.4s, v<load_hi_136>.4s, v<load_lo_130>.s[3]
    add v<add_163>.4s, v<load_hi_138>.4s, v<column_product_161>.4s
    mul v<column_product_157>.4s, v<load_hi_136>.4s, v<load_lo_130>.s[2]
    sqrdmulh v<column_quotient_142>.4s, v<load_lo_135>.4s, v<load_lo_130>.s[1]
    mul v<column_product_141>.4s, v<load_lo_135>.4s, v<load_lo_130>.s[0]
    add v<add_147>.4s, v<load_lo_137>.4s, v<column_product_145>.4s
    ldr q<input_132>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    mls v<column_product_141>.4s, v<column_quotient_142>.4s, v28.4s
    sqrdmulh v<column_quotient_166>.4s, v<add_163>.4s, v<load_hi_131>.s[3]
    mul v<column_product_165>.4s, v<add_163>.4s, v<load_hi_131>.s[2]
    sub v<sub_148>.4s, v<load_lo_137>.4s, v<column_product_145>.4s
    mul v<column_product_149>.4s, v<add_147>.4s, v<load_hi_131>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<add_147>.4s, v<load_hi_131>.s[1]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    sub v<sub_164>.4s, v<load_hi_138>.4s, v<column_product_161>.4s
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    add v<add_159>.4s, v<load_hi_134>.4s, v<column_product_157>.4s
    mul v<column_product_169>.4s, v<sub_164>.4s, v<input_132>.s[2]
    mul v<column_product_153>.4s, v<sub_148>.4s, v<input_132>.s[0]
    sqrdmulh v<column_quotient_170>.4s, v<sub_164>.4s, v<input_132>.s[3]
    sqrdmulh v<column_quotient_154>.4s, v<sub_148>.4s, v<input_132>.s[1]
    add v<add_143>.4s, v<load_lo_133>.4s, v<column_product_141>.4s
    sub v<sub_160>.4s, v<load_hi_134>.4s, v<column_product_157>.4s
    add v<add_167>.4s, v<add_159>.4s, v<column_product_165>.4s
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    add v<add_151>.4s, v<add_143>.4s, v<column_product_149>.4s
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    sub v<sub_144>.4s, v<load_lo_133>.4s, v<column_product_141>.4s
    add v<add_155>.4s, v<sub_144>.4s, v<column_product_153>.4s
    add v<add_171>.4s, v<sub_160>.4s, v<column_product_169>.4s
    stp q<add_151>, q<add_167>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<add_155>, q<add_171>, [x8, #96] // @slothy:writes=[ntt_x8_96,ntt_x8_112]
    sub v<sub_152>.4s, v<add_143>.4s, v<column_product_149>.4s
    sub v<sub_168>.4s, v<add_159>.4s, v<column_product_165>.4s
    sub v<sub_172>.4s, v<sub_160>.4s, v<column_product_169>.4s
    stp q<sub_152>, q<sub_168>, [x11, #96] // @slothy:writes=[ntt_x11_96,ntt_x11_112]
    sub v<sub_156>.4s, v<sub_144>.4s, v<column_product_153>.4s
    stp q<sub_156>, q<sub_172>, [x10, #96] // @slothy:writes=[ntt_x10_96,ntt_x10_112]
slothy_zone23_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x10, x10, #128
    add x7, x7, #192
    subs x16, x16, #128
    b.ne .Lwntt_pair_dit_000_loop
.Lwntt_pair_dit_000_next:
    mov x5, x10
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_000_group
    ret
.Lwntt_pair_dif_010:
.Lwntt_pair_dif_010_group:
    add x8, x5, x6
    add x11, x8, x6
    add x10, x11, x6
    add x13, x12, x6
    add x14, x13, x6
    add x15, x14, x6
    mov x16, x6
.Lwntt_pair_dif_010_loop:

    // Share three Shoup pairs between two transforms and retain the first DIF layer.
slothy_zone24_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    add v<add_29>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    add v<add_33>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_16>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    add v<add_37>.4s, v<add_29>.4s, v<add_33>.4s
    sub v<sub_34>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_20>.4s, v<add_12>.4s, v<add_16>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    sub v<sub_30>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_3>.s[3]
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_3>.s[2]
    sub v<sub_38>.4s, v<add_29>.4s, v<add_33>.4s
    srshr v<reduce_quotient_41>.4s, v<add_37>.4s, #28
    sub v<sub_21>.4s, v<add_12>.4s, v<add_16>.4s
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_3>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    srshr v<reduce_quotient_24>.4s, v<add_20>.4s, #28
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    mls v<add_20>.4s, v<reduce_quotient_24>.4s, v28.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    mls v<add_37>.4s, v<reduce_quotient_41>.4s, v28.4s
    mul v<column_product_31>.4s, v<sub_30>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<load_hi_2>.s[3]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<load_lo_1>.s[1]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<load_lo_1>.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    mul v<column_product_39>.4s, v<sub_38>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_40>.4s, v<sub_38>.4s, v<load_lo_1>.s[3]
    mls v<column_product_39>.4s, v<column_quotient_40>.4s, v28.4s
    stp q<add_20>, q<add_37>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_43>.4s, v<column_product_31>.4s, v<column_product_35>.4s
    sub v<sub_26>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    add v<add_42>.4s, v<column_product_31>.4s, v<column_product_35>.4s
    sqrdmulh v<column_quotient_45>.4s, v<sub_43>.4s, v<load_lo_1>.s[3]
    mul v<column_product_44>.4s, v<sub_43>.4s, v<load_lo_1>.s[2]
    stp q<column_product_22>, q<column_product_39>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    mul v<column_product_27>.4s, v<sub_26>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_28>.4s, v<sub_26>.4s, v<load_lo_1>.s[1]
    add v<add_25>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    mls v<column_product_27>.4s, v<column_quotient_28>.4s, v28.4s
    stp q<add_25>, q<add_42>, [x11, #0] // @slothy:writes=[ntt_x11_0,ntt_x11_16]
    mls v<column_product_44>.4s, v<column_quotient_45>.4s, v28.4s
    stp q<column_product_27>, q<column_product_44>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x13, #0] // @slothy:reads=[ntt_x13_0,ntt_x13_16]
    ldp q<load_lo_52>, q<load_hi_53>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_46>, q<load_hi_47>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_50>, q<load_hi_51>, [x14, #0] // @slothy:reads=[ntt_x14_0,ntt_x14_16]
    add v<add_58>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    sub v<sub_59>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_75>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_76>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    add v<add_54>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sub v<sub_55>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    add v<add_71>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    sub v<sub_72>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    add v<add_79>.4s, v<add_71>.4s, v<add_75>.4s
    sub v<sub_80>.4s, v<add_71>.4s, v<add_75>.4s
    add v<add_62>.4s, v<add_54>.4s, v<add_58>.4s
    sub v<sub_63>.4s, v<add_54>.4s, v<add_58>.4s
    srshr v<reduce_quotient_66>.4s, v<add_62>.4s, #28
    mls v<add_62>.4s, v<reduce_quotient_66>.4s, v28.4s
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    sqrdmulh v<column_quotient_74>.4s, v<sub_72>.4s, v<load_hi_2>.s[3]
    mul v<column_product_73>.4s, v<sub_72>.4s, v<load_hi_2>.s[2]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    sqrdmulh v<column_quotient_57>.4s, v<sub_55>.4s, v<load_hi_2>.s[1]
    mul v<column_product_56>.4s, v<sub_55>.4s, v<load_hi_2>.s[0]
    mul v<column_product_60>.4s, v<sub_59>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_61>.4s, v<sub_59>.4s, v<input_3>.s[1]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    mul v<column_product_77>.4s, v<sub_76>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_78>.4s, v<sub_76>.4s, v<input_3>.s[3]
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_80>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_65>.4s, v<sub_63>.4s, v<load_lo_1>.s[1]
    mul v<column_product_64>.4s, v<sub_63>.4s, v<load_lo_1>.s[0]
    mls v<column_product_60>.4s, v<column_quotient_61>.4s, v28.4s
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<load_lo_1>.s[3]
    sub v<sub_85>.4s, v<column_product_73>.4s, v<column_product_77>.4s
    stp q<add_62>, q<add_79>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    sub v<sub_68>.4s, v<column_product_56>.4s, v<column_product_60>.4s
    mls v<column_product_64>.4s, v<column_quotient_65>.4s, v28.4s
    sqrdmulh v<column_quotient_87>.4s, v<sub_85>.4s, v<load_lo_1>.s[3]
    sqrdmulh v<column_quotient_70>.4s, v<sub_68>.4s, v<load_lo_1>.s[1]
    mul v<column_product_69>.4s, v<sub_68>.4s, v<load_lo_1>.s[0]
    add v<add_84>.4s, v<column_product_73>.4s, v<column_product_77>.4s
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    stp q<column_product_64>, q<column_product_81>, [x13, #0] // @slothy:writes=[ntt_x13_0,ntt_x13_16]
    add v<add_67>.4s, v<column_product_56>.4s, v<column_product_60>.4s
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    mls v<column_product_69>.4s, v<column_quotient_70>.4s, v28.4s
    stp q<add_67>, q<add_84>, [x14, #0] // @slothy:writes=[ntt_x14_0,ntt_x14_16]
    stp q<column_product_69>, q<column_product_86>, [x15, #0] // @slothy:writes=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_95>, q<load_hi_96>, [x11, #32] // @slothy:reads=[ntt_x11_32,ntt_x11_48]
    ldp q<load_lo_97>, q<load_hi_98>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_93>, q<load_hi_94>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    ldp q<load_lo_91>, q<load_hi_92>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    add v<add_116>.4s, v<load_hi_92>.4s, v<load_hi_96>.4s
    add v<add_120>.4s, v<load_hi_94>.4s, v<load_hi_98>.4s
    add v<add_99>.4s, v<load_lo_91>.4s, v<load_lo_95>.4s
    add v<add_103>.4s, v<load_lo_93>.4s, v<load_lo_97>.4s
    sub v<sub_117>.4s, v<load_hi_92>.4s, v<load_hi_96>.4s
    add v<add_124>.4s, v<add_116>.4s, v<add_120>.4s
    sub v<sub_104>.4s, v<load_lo_93>.4s, v<load_lo_97>.4s
    ldr q<input_90>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    sub v<sub_121>.4s, v<load_hi_94>.4s, v<load_hi_98>.4s
    add v<add_107>.4s, v<add_99>.4s, v<add_103>.4s
    sub v<sub_100>.4s, v<load_lo_91>.4s, v<load_lo_95>.4s
    sub v<sub_108>.4s, v<add_99>.4s, v<add_103>.4s
    ldp q<load_lo_88>, q<load_hi_89>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    sub v<sub_125>.4s, v<add_116>.4s, v<add_120>.4s
    sqrdmulh v<column_quotient_119>.4s, v<sub_117>.4s, v<load_hi_89>.s[3]
    mul v<column_product_118>.4s, v<sub_117>.4s, v<load_hi_89>.s[2]
    mls v<column_product_118>.4s, v<column_quotient_119>.4s, v28.4s
    srshr v<reduce_quotient_111>.4s, v<add_107>.4s, #28
    mls v<add_107>.4s, v<reduce_quotient_111>.4s, v28.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<load_hi_89>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<load_hi_89>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<input_90>.s[1]
    mul v<column_product_105>.4s, v<sub_104>.4s, v<input_90>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    srshr v<reduce_quotient_128>.4s, v<add_124>.4s, #28
    mls v<add_124>.4s, v<reduce_quotient_128>.4s, v28.4s
    sqrdmulh v<column_quotient_123>.4s, v<sub_121>.4s, v<input_90>.s[3]
    mul v<column_product_122>.4s, v<sub_121>.4s, v<input_90>.s[2]
    mls v<column_product_122>.4s, v<column_quotient_123>.4s, v28.4s
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<load_lo_88>.s[1]
    mul v<column_product_109>.4s, v<sub_108>.4s, v<load_lo_88>.s[0]
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    mul v<column_product_126>.4s, v<sub_125>.4s, v<load_lo_88>.s[2]
    sqrdmulh v<column_quotient_127>.4s, v<sub_125>.4s, v<load_lo_88>.s[3]
    mls v<column_product_126>.4s, v<column_quotient_127>.4s, v28.4s
    sub v<sub_130>.4s, v<column_product_118>.4s, v<column_product_122>.4s
    stp q<add_107>, q<add_124>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_113>.4s, v<column_product_101>.4s, v<column_product_105>.4s
    mul v<column_product_131>.4s, v<sub_130>.4s, v<load_lo_88>.s[2]
    add v<add_129>.4s, v<column_product_118>.4s, v<column_product_122>.4s
    sqrdmulh v<column_quotient_115>.4s, v<sub_113>.4s, v<load_lo_88>.s[1]
    mul v<column_product_114>.4s, v<sub_113>.4s, v<load_lo_88>.s[0]
    sqrdmulh v<column_quotient_132>.4s, v<sub_130>.4s, v<load_lo_88>.s[3]
    add v<add_112>.4s, v<column_product_101>.4s, v<column_product_105>.4s
    stp q<column_product_109>, q<column_product_126>, [x8, #32] // @slothy:writes=[ntt_x8_32,ntt_x8_48]
    mls v<column_product_114>.4s, v<column_quotient_115>.4s, v28.4s
    stp q<add_112>, q<add_129>, [x11, #32] // @slothy:writes=[ntt_x11_32,ntt_x11_48]
    mls v<column_product_131>.4s, v<column_quotient_132>.4s, v28.4s
    stp q<column_product_114>, q<column_product_131>, [x10, #32] // @slothy:writes=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_137>, q<load_hi_138>, [x14, #32] // @slothy:reads=[ntt_x14_32,ntt_x14_48]
    ldp q<load_lo_135>, q<load_hi_136>, [x13, #32] // @slothy:reads=[ntt_x13_32,ntt_x13_48]
    ldp q<load_lo_139>, q<load_hi_140>, [x15, #32] // @slothy:reads=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_133>, q<load_hi_134>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    add v<add_162>.4s, v<load_hi_136>.4s, v<load_hi_140>.4s
    sub v<sub_163>.4s, v<load_hi_136>.4s, v<load_hi_140>.4s
    add v<add_145>.4s, v<load_lo_135>.4s, v<load_lo_139>.4s
    sub v<sub_146>.4s, v<load_lo_135>.4s, v<load_lo_139>.4s
    add v<add_158>.4s, v<load_hi_134>.4s, v<load_hi_138>.4s
    sub v<sub_159>.4s, v<load_hi_134>.4s, v<load_hi_138>.4s
    add v<add_141>.4s, v<load_lo_133>.4s, v<load_lo_137>.4s
    sub v<sub_142>.4s, v<load_lo_133>.4s, v<load_lo_137>.4s
    add v<add_149>.4s, v<add_141>.4s, v<add_145>.4s
    sub v<sub_150>.4s, v<add_141>.4s, v<add_145>.4s
    add v<add_166>.4s, v<add_158>.4s, v<add_162>.4s
    sub v<sub_167>.4s, v<add_158>.4s, v<add_162>.4s
    mul v<column_product_160>.4s, v<sub_159>.4s, v<load_hi_89>.s[2]
    sqrdmulh v<column_quotient_161>.4s, v<sub_159>.4s, v<load_hi_89>.s[3]
    mls v<column_product_160>.4s, v<column_quotient_161>.4s, v28.4s
    srshr v<reduce_quotient_153>.4s, v<add_149>.4s, #28
    mls v<add_149>.4s, v<reduce_quotient_153>.4s, v28.4s
    mul v<column_product_143>.4s, v<sub_142>.4s, v<load_hi_89>.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_142>.4s, v<load_hi_89>.s[1]
    mul v<column_product_147>.4s, v<sub_146>.4s, v<input_90>.s[0]
    sqrdmulh v<column_quotient_148>.4s, v<sub_146>.4s, v<input_90>.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    srshr v<reduce_quotient_170>.4s, v<add_166>.4s, #28
    mls v<column_product_147>.4s, v<column_quotient_148>.4s, v28.4s
    mul v<column_product_164>.4s, v<sub_163>.4s, v<input_90>.s[2]
    sqrdmulh v<column_quotient_165>.4s, v<sub_163>.4s, v<input_90>.s[3]
    sqrdmulh v<column_quotient_152>.4s, v<sub_150>.4s, v<load_lo_88>.s[1]
    mls v<column_product_164>.4s, v<column_quotient_165>.4s, v28.4s
    sqrdmulh v<column_quotient_169>.4s, v<sub_167>.4s, v<load_lo_88>.s[3]
    mul v<column_product_168>.4s, v<sub_167>.4s, v<load_lo_88>.s[2]
    mul v<column_product_151>.4s, v<sub_150>.4s, v<load_lo_88>.s[0]
    mls v<add_166>.4s, v<reduce_quotient_170>.4s, v28.4s
    sub v<sub_172>.4s, v<column_product_160>.4s, v<column_product_164>.4s
    mls v<column_product_168>.4s, v<column_quotient_169>.4s, v28.4s
    sub v<sub_155>.4s, v<column_product_143>.4s, v<column_product_147>.4s
    stp q<add_149>, q<add_166>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    mls v<column_product_151>.4s, v<column_quotient_152>.4s, v28.4s
    sqrdmulh v<column_quotient_174>.4s, v<sub_172>.4s, v<load_lo_88>.s[3]
    sqrdmulh v<column_quotient_157>.4s, v<sub_155>.4s, v<load_lo_88>.s[1]
    mul v<column_product_156>.4s, v<sub_155>.4s, v<load_lo_88>.s[0]
    add v<add_154>.4s, v<column_product_143>.4s, v<column_product_147>.4s
    stp q<column_product_151>, q<column_product_168>, [x13, #32] // @slothy:writes=[ntt_x13_32,ntt_x13_48]
    mul v<column_product_173>.4s, v<sub_172>.4s, v<load_lo_88>.s[2]
    add v<add_171>.4s, v<column_product_160>.4s, v<column_product_164>.4s
    stp q<add_154>, q<add_171>, [x14, #32] // @slothy:writes=[ntt_x14_32,ntt_x14_48]
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    mls v<column_product_156>.4s, v<column_quotient_157>.4s, v28.4s
    stp q<column_product_156>, q<column_product_173>, [x15, #32] // @slothy:writes=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_184>, q<load_hi_185>, [x10, #64] // @slothy:reads=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_180>, q<load_hi_181>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    ldp q<load_lo_182>, q<load_hi_183>, [x11, #64] // @slothy:reads=[ntt_x11_64,ntt_x11_80]
    ldp q<load_lo_178>, q<load_hi_179>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    add v<add_186>.4s, v<load_lo_178>.4s, v<load_lo_182>.4s
    add v<add_207>.4s, v<load_hi_181>.4s, v<load_hi_185>.4s
    add v<add_190>.4s, v<load_lo_180>.4s, v<load_lo_184>.4s
    add v<add_203>.4s, v<load_hi_179>.4s, v<load_hi_183>.4s
    sub v<sub_187>.4s, v<load_lo_178>.4s, v<load_lo_182>.4s
    add v<add_194>.4s, v<add_186>.4s, v<add_190>.4s
    sub v<sub_208>.4s, v<load_hi_181>.4s, v<load_hi_185>.4s
    sub v<sub_204>.4s, v<load_hi_179>.4s, v<load_hi_183>.4s
    ldp q<load_lo_175>, q<load_hi_176>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    sub v<sub_191>.4s, v<load_lo_180>.4s, v<load_lo_184>.4s
    ldr q<input_177>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_195>.4s, v<add_186>.4s, v<add_190>.4s
    add v<add_211>.4s, v<add_203>.4s, v<add_207>.4s
    sub v<sub_212>.4s, v<add_203>.4s, v<add_207>.4s
    srshr v<reduce_quotient_198>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_198>.4s, v28.4s
    sqrdmulh v<column_quotient_206>.4s, v<sub_204>.4s, v<load_hi_176>.s[3]
    mul v<column_product_205>.4s, v<sub_204>.4s, v<load_hi_176>.s[2]
    mls v<column_product_205>.4s, v<column_quotient_206>.4s, v28.4s
    srshr v<reduce_quotient_215>.4s, v<add_211>.4s, #28
    mls v<add_211>.4s, v<reduce_quotient_215>.4s, v28.4s
    sqrdmulh v<column_quotient_210>.4s, v<sub_208>.4s, v<input_177>.s[3]
    mul v<column_product_209>.4s, v<sub_208>.4s, v<input_177>.s[2]
    mls v<column_product_209>.4s, v<column_quotient_210>.4s, v28.4s
    mul v<column_product_192>.4s, v<sub_191>.4s, v<input_177>.s[0]
    sqrdmulh v<column_quotient_193>.4s, v<sub_191>.4s, v<input_177>.s[1]
    mls v<column_product_192>.4s, v<column_quotient_193>.4s, v28.4s
    mul v<column_product_188>.4s, v<sub_187>.4s, v<load_hi_176>.s[0]
    sqrdmulh v<column_quotient_189>.4s, v<sub_187>.4s, v<load_hi_176>.s[1]
    mls v<column_product_188>.4s, v<column_quotient_189>.4s, v28.4s
    sqrdmulh v<column_quotient_214>.4s, v<sub_212>.4s, v<load_lo_175>.s[3]
    mul v<column_product_213>.4s, v<sub_212>.4s, v<load_lo_175>.s[2]
    stp q<add_194>, q<add_211>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_lo_175>.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_lo_175>.s[1]
    sub v<sub_200>.4s, v<column_product_188>.4s, v<column_product_192>.4s
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    sub v<sub_217>.4s, v<column_product_205>.4s, v<column_product_209>.4s
    mls v<column_product_213>.4s, v<column_quotient_214>.4s, v28.4s
    add v<add_199>.4s, v<column_product_188>.4s, v<column_product_192>.4s
    stp q<column_product_196>, q<column_product_213>, [x8, #64] // @slothy:writes=[ntt_x8_64,ntt_x8_80]
    sqrdmulh v<column_quotient_202>.4s, v<sub_200>.4s, v<load_lo_175>.s[1]
    add v<add_216>.4s, v<column_product_205>.4s, v<column_product_209>.4s
    mul v<column_product_218>.4s, v<sub_217>.4s, v<load_lo_175>.s[2]
    sqrdmulh v<column_quotient_219>.4s, v<sub_217>.4s, v<load_lo_175>.s[3]
    mul v<column_product_201>.4s, v<sub_200>.4s, v<load_lo_175>.s[0]
    mls v<column_product_218>.4s, v<column_quotient_219>.4s, v28.4s
    stp q<add_199>, q<add_216>, [x11, #64] // @slothy:writes=[ntt_x11_64,ntt_x11_80]
    mls v<column_product_201>.4s, v<column_quotient_202>.4s, v28.4s
    stp q<column_product_201>, q<column_product_218>, [x10, #64] // @slothy:writes=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_220>, q<load_hi_221>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_224>, q<load_hi_225>, [x14, #64] // @slothy:reads=[ntt_x14_64,ntt_x14_80]
    ldp q<load_lo_222>, q<load_hi_223>, [x13, #64] // @slothy:reads=[ntt_x13_64,ntt_x13_80]
    ldp q<load_lo_226>, q<load_hi_227>, [x15, #64] // @slothy:reads=[ntt_x15_64,ntt_x15_80]
    add v<add_245>.4s, v<load_hi_221>.4s, v<load_hi_225>.4s
    sub v<sub_246>.4s, v<load_hi_221>.4s, v<load_hi_225>.4s
    add v<add_228>.4s, v<load_lo_220>.4s, v<load_lo_224>.4s
    sub v<sub_229>.4s, v<load_lo_220>.4s, v<load_lo_224>.4s
    add v<add_232>.4s, v<load_lo_222>.4s, v<load_lo_226>.4s
    sub v<sub_233>.4s, v<load_lo_222>.4s, v<load_lo_226>.4s
    add v<add_249>.4s, v<load_hi_223>.4s, v<load_hi_227>.4s
    sub v<sub_250>.4s, v<load_hi_223>.4s, v<load_hi_227>.4s
    add v<add_236>.4s, v<add_228>.4s, v<add_232>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<add_232>.4s
    add v<add_253>.4s, v<add_245>.4s, v<add_249>.4s
    sub v<sub_254>.4s, v<add_245>.4s, v<add_249>.4s
    mul v<column_product_230>.4s, v<sub_229>.4s, v<load_hi_176>.s[0]
    sqrdmulh v<column_quotient_231>.4s, v<sub_229>.4s, v<load_hi_176>.s[1]
    mls v<column_product_230>.4s, v<column_quotient_231>.4s, v28.4s
    sqrdmulh v<column_quotient_235>.4s, v<sub_233>.4s, v<input_177>.s[1]
    mul v<column_product_234>.4s, v<sub_233>.4s, v<input_177>.s[0]
    mls v<column_product_234>.4s, v<column_quotient_235>.4s, v28.4s
    sqrdmulh v<column_quotient_252>.4s, v<sub_250>.4s, v<input_177>.s[3]
    mul v<column_product_251>.4s, v<sub_250>.4s, v<input_177>.s[2]
    sqrdmulh v<column_quotient_248>.4s, v<sub_246>.4s, v<load_hi_176>.s[3]
    mul v<column_product_247>.4s, v<sub_246>.4s, v<load_hi_176>.s[2]
    srshr v<reduce_quotient_240>.4s, v<add_236>.4s, #28
    mls v<column_product_251>.4s, v<column_quotient_252>.4s, v28.4s
    srshr v<reduce_quotient_257>.4s, v<add_253>.4s, #28
    mls v<column_product_247>.4s, v<column_quotient_248>.4s, v28.4s
    mul v<column_product_238>.4s, v<sub_237>.4s, v<load_lo_175>.s[0]
    mls v<add_236>.4s, v<reduce_quotient_240>.4s, v28.4s
    mul v<column_product_255>.4s, v<sub_254>.4s, v<load_lo_175>.s[2]
    sqrdmulh v<column_quotient_256>.4s, v<sub_254>.4s, v<load_lo_175>.s[3]
    mls v<add_253>.4s, v<reduce_quotient_257>.4s, v28.4s
    sub v<sub_259>.4s, v<column_product_247>.4s, v<column_product_251>.4s
    mls v<column_product_255>.4s, v<column_quotient_256>.4s, v28.4s
    stp q<add_236>, q<add_253>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    sub v<sub_242>.4s, v<column_product_230>.4s, v<column_product_234>.4s
    sqrdmulh v<column_quotient_261>.4s, v<sub_259>.4s, v<load_lo_175>.s[3]
    mul v<column_product_243>.4s, v<sub_242>.4s, v<load_lo_175>.s[0]
    mul v<column_product_260>.4s, v<sub_259>.4s, v<load_lo_175>.s[2]
    add v<add_258>.4s, v<column_product_247>.4s, v<column_product_251>.4s
    sqrdmulh v<column_quotient_244>.4s, v<sub_242>.4s, v<load_lo_175>.s[1]
    add v<add_241>.4s, v<column_product_230>.4s, v<column_product_234>.4s
    mls v<column_product_243>.4s, v<column_quotient_244>.4s, v28.4s
    mls v<column_product_260>.4s, v<column_quotient_261>.4s, v28.4s
    sqrdmulh v<column_quotient_239>.4s, v<sub_237>.4s, v<load_lo_175>.s[1]
    mls v<column_product_238>.4s, v<column_quotient_239>.4s, v28.4s
    stp q<column_product_238>, q<column_product_255>, [x13, #64] // @slothy:writes=[ntt_x13_64,ntt_x13_80]
    stp q<add_241>, q<add_258>, [x14, #64] // @slothy:writes=[ntt_x14_64,ntt_x14_80]
    stp q<column_product_243>, q<column_product_260>, [x15, #64] // @slothy:writes=[ntt_x15_64,ntt_x15_80]
    ldp q<load_lo_267>, q<load_hi_268>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    ldp q<load_lo_269>, q<load_hi_270>, [x11, #96] // @slothy:reads=[ntt_x11_96,ntt_x11_112]
    ldp q<load_lo_265>, q<load_hi_266>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_271>, q<load_hi_272>, [x10, #96] // @slothy:reads=[ntt_x10_96,ntt_x10_112]
    add v<add_273>.4s, v<load_lo_265>.4s, v<load_lo_269>.4s
    add v<add_277>.4s, v<load_lo_267>.4s, v<load_lo_271>.4s
    add v<add_290>.4s, v<load_hi_266>.4s, v<load_hi_270>.4s
    add v<add_294>.4s, v<load_hi_268>.4s, v<load_hi_272>.4s
    sub v<sub_278>.4s, v<load_lo_267>.4s, v<load_lo_271>.4s
    add v<add_298>.4s, v<add_290>.4s, v<add_294>.4s
    sub v<sub_274>.4s, v<load_lo_265>.4s, v<load_lo_269>.4s
    add v<add_281>.4s, v<add_273>.4s, v<add_277>.4s
    sub v<sub_295>.4s, v<load_hi_268>.4s, v<load_hi_272>.4s
    sub v<sub_291>.4s, v<load_hi_266>.4s, v<load_hi_270>.4s
    ldp q<load_lo_262>, q<load_hi_263>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    sub v<sub_282>.4s, v<add_273>.4s, v<add_277>.4s
    ldr q<input_264>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    sub v<sub_299>.4s, v<add_290>.4s, v<add_294>.4s
    mul v<column_product_279>.4s, v<sub_278>.4s, v<input_264>.s[0]
    sqrdmulh v<column_quotient_280>.4s, v<sub_278>.4s, v<input_264>.s[1]
    mls v<column_product_279>.4s, v<column_quotient_280>.4s, v28.4s
    srshr v<reduce_quotient_285>.4s, v<add_281>.4s, #28
    mls v<add_281>.4s, v<reduce_quotient_285>.4s, v28.4s
    srshr v<reduce_quotient_302>.4s, v<add_298>.4s, #28
    mls v<add_298>.4s, v<reduce_quotient_302>.4s, v28.4s
    sqrdmulh v<column_quotient_276>.4s, v<sub_274>.4s, v<load_hi_263>.s[1]
    mul v<column_product_275>.4s, v<sub_274>.4s, v<load_hi_263>.s[0]
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    mul v<column_product_296>.4s, v<sub_295>.4s, v<input_264>.s[2]
    sqrdmulh v<column_quotient_297>.4s, v<sub_295>.4s, v<input_264>.s[3]
    mls v<column_product_296>.4s, v<column_quotient_297>.4s, v28.4s
    mul v<column_product_292>.4s, v<sub_291>.4s, v<load_hi_263>.s[2]
    sqrdmulh v<column_quotient_293>.4s, v<sub_291>.4s, v<load_hi_263>.s[3]
    mls v<column_product_292>.4s, v<column_quotient_293>.4s, v28.4s
    sqrdmulh v<column_quotient_284>.4s, v<sub_282>.4s, v<load_lo_262>.s[1]
    mul v<column_product_283>.4s, v<sub_282>.4s, v<load_lo_262>.s[0]
    mls v<column_product_283>.4s, v<column_quotient_284>.4s, v28.4s
    sqrdmulh v<column_quotient_301>.4s, v<sub_299>.4s, v<load_lo_262>.s[3]
    mul v<column_product_300>.4s, v<sub_299>.4s, v<load_lo_262>.s[2]
    mls v<column_product_300>.4s, v<column_quotient_301>.4s, v28.4s
    sub v<sub_287>.4s, v<column_product_275>.4s, v<column_product_279>.4s
    stp q<add_281>, q<add_298>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    sub v<sub_304>.4s, v<column_product_292>.4s, v<column_product_296>.4s
    add v<add_286>.4s, v<column_product_275>.4s, v<column_product_279>.4s
    stp q<column_product_283>, q<column_product_300>, [x8, #96] // @slothy:writes=[ntt_x8_96,ntt_x8_112]
    mul v<column_product_305>.4s, v<sub_304>.4s, v<load_lo_262>.s[2]
    mul v<column_product_288>.4s, v<sub_287>.4s, v<load_lo_262>.s[0]
    add v<add_303>.4s, v<column_product_292>.4s, v<column_product_296>.4s
    sqrdmulh v<column_quotient_289>.4s, v<sub_287>.4s, v<load_lo_262>.s[1]
    sqrdmulh v<column_quotient_306>.4s, v<sub_304>.4s, v<load_lo_262>.s[3]
    mls v<column_product_288>.4s, v<column_quotient_289>.4s, v28.4s
    mls v<column_product_305>.4s, v<column_quotient_306>.4s, v28.4s
    stp q<add_286>, q<add_303>, [x11, #96] // @slothy:writes=[ntt_x11_96,ntt_x11_112]
    stp q<column_product_288>, q<column_product_305>, [x10, #96] // @slothy:writes=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_311>, q<load_hi_312>, [x14, #96] // @slothy:reads=[ntt_x14_96,ntt_x14_112]
    ldp q<load_lo_313>, q<load_hi_314>, [x15, #96] // @slothy:reads=[ntt_x15_96,ntt_x15_112]
    ldp q<load_lo_309>, q<load_hi_310>, [x13, #96] // @slothy:reads=[ntt_x13_96,ntt_x13_112]
    ldp q<load_lo_307>, q<load_hi_308>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    add v<add_315>.4s, v<load_lo_307>.4s, v<load_lo_311>.4s
    sub v<sub_316>.4s, v<load_lo_307>.4s, v<load_lo_311>.4s
    add v<add_319>.4s, v<load_lo_309>.4s, v<load_lo_313>.4s
    sub v<sub_320>.4s, v<load_lo_309>.4s, v<load_lo_313>.4s
    add v<add_332>.4s, v<load_hi_308>.4s, v<load_hi_312>.4s
    sub v<sub_333>.4s, v<load_hi_308>.4s, v<load_hi_312>.4s
    add v<add_336>.4s, v<load_hi_310>.4s, v<load_hi_314>.4s
    sub v<sub_337>.4s, v<load_hi_310>.4s, v<load_hi_314>.4s
    add v<add_340>.4s, v<add_332>.4s, v<add_336>.4s
    sub v<sub_341>.4s, v<add_332>.4s, v<add_336>.4s
    add v<add_323>.4s, v<add_315>.4s, v<add_319>.4s
    sub v<sub_324>.4s, v<add_315>.4s, v<add_319>.4s
    sqrdmulh v<column_quotient_339>.4s, v<sub_337>.4s, v<input_264>.s[3]
    mul v<column_product_338>.4s, v<sub_337>.4s, v<input_264>.s[2]
    mls v<column_product_338>.4s, v<column_quotient_339>.4s, v28.4s
    mul v<column_product_334>.4s, v<sub_333>.4s, v<load_hi_263>.s[2]
    sqrdmulh v<column_quotient_335>.4s, v<sub_333>.4s, v<load_hi_263>.s[3]
    mls v<column_product_334>.4s, v<column_quotient_335>.4s, v28.4s
    mul v<column_product_317>.4s, v<sub_316>.4s, v<load_hi_263>.s[0]
    sqrdmulh v<column_quotient_318>.4s, v<sub_316>.4s, v<load_hi_263>.s[1]
    srshr v<reduce_quotient_327>.4s, v<add_323>.4s, #28
    mls v<column_product_317>.4s, v<column_quotient_318>.4s, v28.4s
    srshr v<reduce_quotient_344>.4s, v<add_340>.4s, #28
    mls v<add_340>.4s, v<reduce_quotient_344>.4s, v28.4s
    mul v<column_product_321>.4s, v<sub_320>.4s, v<input_264>.s[0]
    sqrdmulh v<column_quotient_322>.4s, v<sub_320>.4s, v<input_264>.s[1]
    mul v<column_product_342>.4s, v<sub_341>.4s, v<load_lo_262>.s[2]
    sqrdmulh v<column_quotient_343>.4s, v<sub_341>.4s, v<load_lo_262>.s[3]
    mls v<add_323>.4s, v<reduce_quotient_327>.4s, v28.4s
    mul v<column_product_325>.4s, v<sub_324>.4s, v<load_lo_262>.s[0]
    sqrdmulh v<column_quotient_326>.4s, v<sub_324>.4s, v<load_lo_262>.s[1]
    mls v<column_product_321>.4s, v<column_quotient_322>.4s, v28.4s
    sub v<sub_346>.4s, v<column_product_334>.4s, v<column_product_338>.4s
    stp q<add_323>, q<add_340>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    sub v<sub_329>.4s, v<column_product_317>.4s, v<column_product_321>.4s
    mls v<column_product_325>.4s, v<column_quotient_326>.4s, v28.4s
    mls v<column_product_342>.4s, v<column_quotient_343>.4s, v28.4s
    mul v<column_product_347>.4s, v<sub_346>.4s, v<load_lo_262>.s[2]
    sqrdmulh v<column_quotient_331>.4s, v<sub_329>.4s, v<load_lo_262>.s[1]
    sqrdmulh v<column_quotient_348>.4s, v<sub_346>.4s, v<load_lo_262>.s[3]
    add v<add_328>.4s, v<column_product_317>.4s, v<column_product_321>.4s
    stp q<column_product_325>, q<column_product_342>, [x13, #96] // @slothy:writes=[ntt_x13_96,ntt_x13_112]
    mul v<column_product_330>.4s, v<sub_329>.4s, v<load_lo_262>.s[0]
    add v<add_345>.4s, v<column_product_334>.4s, v<column_product_338>.4s
    stp q<add_328>, q<add_345>, [x14, #96] // @slothy:writes=[ntt_x14_96,ntt_x14_112]
    mls v<column_product_330>.4s, v<column_quotient_331>.4s, v28.4s
    mls v<column_product_347>.4s, v<column_quotient_348>.4s, v28.4s
    stp q<column_product_330>, q<column_product_347>, [x15, #96] // @slothy:writes=[ntt_x15_96,ntt_x15_112]
slothy_zone24_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x10, x10, #128
    add x12, x12, #128
    add x13, x13, #128
    add x14, x14, #128
    add x15, x15, #128
    add x7, x7, #192
    subs x16, x16, #128
    b.ne .Lwntt_pair_dif_010_loop
.Lwntt_pair_dif_010_next:
    mov x5, x10
    mov x12, x15
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_010_group
    ret
.Lwntt_pair_dif_100:
.Lwntt_pair_dif_100_group:
    add x8, x5, x6
    add x11, x8, x6
    add x10, x11, x6
    add x13, x12, x6
    add x14, x13, x6
    add x15, x14, x6
    mov x16, x6
.Lwntt_pair_dif_100_loop:

    // Share three Shoup pairs between two transforms and retain the first DIF layer.
slothy_zone25_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    add v<add_30>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    add v<add_35>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_36>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    srshr v<reduce_quotient_39>.4s, v<add_35>.4s, #28
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    srshr v<reduce_quotient_34>.4s, v<add_30>.4s, #28
    mls v<add_30>.4s, v<reduce_quotient_34>.4s, v28.4s
    srshr v<reduce_quotient_21>.4s, v<add_17>.4s, #28
    mls v<add_17>.4s, v<reduce_quotient_21>.4s, v28.4s
    srshr v<reduce_quotient_16>.4s, v<add_12>.4s, #28
    mls v<add_12>.4s, v<reduce_quotient_16>.4s, v28.4s
    mls v<add_35>.4s, v<reduce_quotient_39>.4s, v28.4s
    sub v<sub_31>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    sub v<sub_18>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_41>.4s, v<add_30>.4s, v<add_35>.4s
    add v<add_40>.4s, v<add_30>.4s, v<add_35>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    mul v<column_product_19>.4s, v<sub_18>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_20>.4s, v<sub_18>.4s, v<input_3>.s[1]
    mls v<column_product_19>.4s, v<column_quotient_20>.4s, v28.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_3>.s[3]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    mul v<column_product_32>.4s, v<sub_31>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v<load_hi_2>.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    sub v<sub_23>.4s, v<add_12>.4s, v<add_17>.4s
    add v<add_22>.4s, v<add_12>.4s, v<add_17>.4s
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<load_lo_1>.s[1]
    stp q<add_22>, q<add_40>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_45>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    sub v<sub_27>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    mul v<column_product_28>.4s, v<sub_27>.4s, v<load_lo_1>.s[0]
    stp q<column_product_24>, q<column_product_42>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    mul v<column_product_46>.4s, v<sub_45>.4s, v<load_lo_1>.s[2]
    add v<add_26>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    sqrdmulh v<column_quotient_29>.4s, v<sub_27>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_47>.4s, v<sub_45>.4s, v<load_lo_1>.s[3]
    add v<add_44>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    mls v<column_product_46>.4s, v<column_quotient_47>.4s, v28.4s
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    stp q<add_26>, q<add_44>, [x11, #0] // @slothy:writes=[ntt_x11_0,ntt_x11_16]
    stp q<column_product_28>, q<column_product_46>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_54>, q<load_hi_55>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_50>, q<load_hi_51>, [x13, #0] // @slothy:reads=[ntt_x13_0,ntt_x13_16]
    ldp q<load_lo_52>, q<load_hi_53>, [x14, #0] // @slothy:reads=[ntt_x14_0,ntt_x14_16]
    add v<add_74>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_75>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    add v<add_61>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    sub v<sub_62>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    add v<add_56>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    sub v<sub_57>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_79>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    sub v<sub_80>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    srshr v<reduce_quotient_78>.4s, v<add_74>.4s, #28
    mls v<add_74>.4s, v<reduce_quotient_78>.4s, v28.4s
    srshr v<reduce_quotient_65>.4s, v<add_61>.4s, #28
    mls v<add_61>.4s, v<reduce_quotient_65>.4s, v28.4s
    srshr v<reduce_quotient_60>.4s, v<add_56>.4s, #28
    mls v<add_56>.4s, v<reduce_quotient_60>.4s, v28.4s
    sqrdmulh v<column_quotient_77>.4s, v<sub_75>.4s, v<load_hi_2>.s[3]
    mul v<column_product_76>.4s, v<sub_75>.4s, v<load_hi_2>.s[2]
    mls v<column_product_76>.4s, v<column_quotient_77>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_80>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<input_3>.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_3>.s[1]
    sub v<sub_67>.4s, v<add_56>.4s, v<add_61>.4s
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<load_hi_2>.s[1]
    sub v<sub_85>.4s, v<add_74>.4s, v<add_79>.4s
    add v<add_84>.4s, v<add_74>.4s, v<add_79>.4s
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    add v<add_66>.4s, v<add_56>.4s, v<add_61>.4s
    mul v<column_product_68>.4s, v<sub_67>.4s, v<load_lo_1>.s[0]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_87>.4s, v<sub_85>.4s, v<load_lo_1>.s[3]
    sqrdmulh v<column_quotient_69>.4s, v<sub_67>.4s, v<load_lo_1>.s[1]
    stp q<add_66>, q<add_84>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    mls v<column_product_68>.4s, v<column_quotient_69>.4s, v28.4s
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    sub v<sub_89>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    sub v<sub_71>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    add v<add_70>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    mul v<column_product_72>.4s, v<sub_71>.4s, v<load_lo_1>.s[0]
    stp q<column_product_68>, q<column_product_86>, [x13, #0] // @slothy:writes=[ntt_x13_0,ntt_x13_16]
    sqrdmulh v<column_quotient_73>.4s, v<sub_71>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_91>.4s, v<sub_89>.4s, v<load_lo_1>.s[3]
    mul v<column_product_90>.4s, v<sub_89>.4s, v<load_lo_1>.s[2]
    add v<add_88>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    mls v<column_product_90>.4s, v<column_quotient_91>.4s, v28.4s
    stp q<add_70>, q<add_88>, [x14, #0] // @slothy:writes=[ntt_x14_0,ntt_x14_16]
    stp q<column_product_72>, q<column_product_90>, [x15, #0] // @slothy:writes=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_95>, q<load_hi_96>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_101>, q<load_hi_102>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_99>, q<load_hi_100>, [x11, #32] // @slothy:reads=[ntt_x11_32,ntt_x11_48]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    add v<add_126>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    add v<add_108>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    add v<add_103>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    add v<add_121>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    sub v<sub_127>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    srshr v<reduce_quotient_112>.4s, v<add_108>.4s, #28
    mls v<add_108>.4s, v<reduce_quotient_112>.4s, v28.4s
    srshr v<reduce_quotient_107>.4s, v<add_103>.4s, #28
    sub v<sub_109>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    srshr v<reduce_quotient_125>.4s, v<add_121>.4s, #28
    sub v<sub_104>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    srshr v<reduce_quotient_130>.4s, v<add_126>.4s, #28
    mls v<add_121>.4s, v<reduce_quotient_125>.4s, v28.4s
    mls v<add_103>.4s, v<reduce_quotient_107>.4s, v28.4s
    ldp q<load_lo_92>, q<load_hi_93>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    sub v<sub_122>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    ldr q<input_94>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<add_126>.4s, v<reduce_quotient_130>.4s, v28.4s
    mul v<column_product_128>.4s, v<sub_127>.4s, v<input_94>.s[2]
    sqrdmulh v<column_quotient_129>.4s, v<sub_127>.4s, v<input_94>.s[3]
    mls v<column_product_128>.4s, v<column_quotient_129>.4s, v28.4s
    sub v<sub_114>.4s, v<add_103>.4s, v<add_108>.4s
    add v<add_113>.4s, v<add_103>.4s, v<add_108>.4s
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_hi_93>.s[1]
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_hi_93>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    sqrdmulh v<column_quotient_111>.4s, v<sub_109>.4s, v<input_94>.s[1]
    mul v<column_product_110>.4s, v<sub_109>.4s, v<input_94>.s[0]
    mls v<column_product_110>.4s, v<column_quotient_111>.4s, v28.4s
    sub v<sub_132>.4s, v<add_121>.4s, v<add_126>.4s
    add v<add_131>.4s, v<add_121>.4s, v<add_126>.4s
    mul v<column_product_123>.4s, v<sub_122>.4s, v<load_hi_93>.s[2]
    sqrdmulh v<column_quotient_124>.4s, v<sub_122>.4s, v<load_hi_93>.s[3]
    mls v<column_product_123>.4s, v<column_quotient_124>.4s, v28.4s
    sqrdmulh v<column_quotient_116>.4s, v<sub_114>.4s, v<load_lo_92>.s[1]
    mul v<column_product_115>.4s, v<sub_114>.4s, v<load_lo_92>.s[0]
    stp q<add_113>, q<add_131>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sqrdmulh v<column_quotient_134>.4s, v<sub_132>.4s, v<load_lo_92>.s[3]
    mul v<column_product_133>.4s, v<sub_132>.4s, v<load_lo_92>.s[2]
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    mls v<column_product_115>.4s, v<column_quotient_116>.4s, v28.4s
    sub v<sub_118>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    sub v<sub_136>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_lo_92>.s[3]
    stp q<column_product_115>, q<column_product_133>, [x8, #32] // @slothy:writes=[ntt_x8_32,ntt_x8_48]
    add v<add_117>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    add v<add_135>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    sqrdmulh v<column_quotient_120>.4s, v<sub_118>.4s, v<load_lo_92>.s[1]
    mul v<column_product_119>.4s, v<sub_118>.4s, v<load_lo_92>.s[0]
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_lo_92>.s[2]
    mls v<column_product_119>.4s, v<column_quotient_120>.4s, v28.4s
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    stp q<add_117>, q<add_135>, [x11, #32] // @slothy:writes=[ntt_x11_32,ntt_x11_48]
    stp q<column_product_119>, q<column_product_137>, [x10, #32] // @slothy:writes=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_145>, q<load_hi_146>, [x15, #32] // @slothy:reads=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_141>, q<load_hi_142>, [x13, #32] // @slothy:reads=[ntt_x13_32,ntt_x13_48]
    ldp q<load_lo_143>, q<load_hi_144>, [x14, #32] // @slothy:reads=[ntt_x14_32,ntt_x14_48]
    ldp q<load_lo_139>, q<load_hi_140>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    add v<add_147>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    sub v<sub_148>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    add v<add_152>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    sub v<sub_153>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    add v<add_165>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    sub v<sub_166>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    add v<add_170>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    sub v<sub_171>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    srshr v<reduce_quotient_156>.4s, v<add_152>.4s, #28
    mls v<add_152>.4s, v<reduce_quotient_156>.4s, v28.4s
    srshr v<reduce_quotient_174>.4s, v<add_170>.4s, #28
    mls v<add_170>.4s, v<reduce_quotient_174>.4s, v28.4s
    srshr v<reduce_quotient_151>.4s, v<add_147>.4s, #28
    mls v<add_147>.4s, v<reduce_quotient_151>.4s, v28.4s
    srshr v<reduce_quotient_169>.4s, v<add_165>.4s, #28
    mls v<add_165>.4s, v<reduce_quotient_169>.4s, v28.4s
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_hi_93>.s[1]
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_hi_93>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_173>.4s, v<sub_171>.4s, v<input_94>.s[3]
    mul v<column_product_172>.4s, v<sub_171>.4s, v<input_94>.s[2]
    mls v<column_product_172>.4s, v<column_quotient_173>.4s, v28.4s
    sub v<sub_176>.4s, v<add_165>.4s, v<add_170>.4s
    add v<add_175>.4s, v<add_165>.4s, v<add_170>.4s
    sub v<sub_158>.4s, v<add_147>.4s, v<add_152>.4s
    add v<add_157>.4s, v<add_147>.4s, v<add_152>.4s
    sqrdmulh v<column_quotient_155>.4s, v<sub_153>.4s, v<input_94>.s[1]
    mul v<column_product_154>.4s, v<sub_153>.4s, v<input_94>.s[0]
    sqrdmulh v<column_quotient_168>.4s, v<sub_166>.4s, v<load_hi_93>.s[3]
    mul v<column_product_167>.4s, v<sub_166>.4s, v<load_hi_93>.s[2]
    sqrdmulh v<column_quotient_178>.4s, v<sub_176>.4s, v<load_lo_92>.s[3]
    mls v<column_product_154>.4s, v<column_quotient_155>.4s, v28.4s
    mul v<column_product_159>.4s, v<sub_158>.4s, v<load_lo_92>.s[0]
    mul v<column_product_177>.4s, v<sub_176>.4s, v<load_lo_92>.s[2]
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    sqrdmulh v<column_quotient_160>.4s, v<sub_158>.4s, v<load_lo_92>.s[1]
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    sub v<sub_180>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    stp q<add_157>, q<add_175>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    sub v<sub_162>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    add v<add_179>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    sqrdmulh v<column_quotient_182>.4s, v<sub_180>.4s, v<load_lo_92>.s[3]
    mul v<column_product_163>.4s, v<sub_162>.4s, v<load_lo_92>.s[0]
    add v<add_161>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    sqrdmulh v<column_quotient_164>.4s, v<sub_162>.4s, v<load_lo_92>.s[1]
    stp q<column_product_159>, q<column_product_177>, [x13, #32] // @slothy:writes=[ntt_x13_32,ntt_x13_48]
    mul v<column_product_181>.4s, v<sub_180>.4s, v<load_lo_92>.s[2]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    mls v<column_product_181>.4s, v<column_quotient_182>.4s, v28.4s
    stp q<add_161>, q<add_179>, [x14, #32] // @slothy:writes=[ntt_x14_32,ntt_x14_48]
    stp q<column_product_163>, q<column_product_181>, [x15, #32] // @slothy:writes=[ntt_x15_32,ntt_x15_48]
    ldp q<load_lo_192>, q<load_hi_193>, [x10, #64] // @slothy:reads=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_190>, q<load_hi_191>, [x11, #64] // @slothy:reads=[ntt_x11_64,ntt_x11_80]
    ldp q<load_lo_188>, q<load_hi_189>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_194>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    add v<add_217>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    add v<add_212>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    add v<add_199>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    sub v<sub_195>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    srshr v<reduce_quotient_216>.4s, v<add_212>.4s, #28
    mls v<add_212>.4s, v<reduce_quotient_216>.4s, v28.4s
    srshr v<reduce_quotient_221>.4s, v<add_217>.4s, #28
    sub v<sub_218>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    srshr v<reduce_quotient_203>.4s, v<add_199>.4s, #28
    sub v<sub_200>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    srshr v<reduce_quotient_198>.4s, v<add_194>.4s, #28
    mls v<add_199>.4s, v<reduce_quotient_203>.4s, v28.4s
    mls v<add_217>.4s, v<reduce_quotient_221>.4s, v28.4s
    ldp q<load_lo_183>, q<load_hi_184>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    sub v<sub_213>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    mls v<add_194>.4s, v<reduce_quotient_198>.4s, v28.4s
    ldr q<input_185>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_205>.4s, v<add_194>.4s, v<add_199>.4s
    add v<add_204>.4s, v<add_194>.4s, v<add_199>.4s
    sqrdmulh v<column_quotient_215>.4s, v<sub_213>.4s, v<load_hi_184>.s[3]
    mul v<column_product_214>.4s, v<sub_213>.4s, v<load_hi_184>.s[2]
    mls v<column_product_214>.4s, v<column_quotient_215>.4s, v28.4s
    mul v<column_product_201>.4s, v<sub_200>.4s, v<input_185>.s[0]
    sqrdmulh v<column_quotient_202>.4s, v<sub_200>.4s, v<input_185>.s[1]
    mls v<column_product_201>.4s, v<column_quotient_202>.4s, v28.4s
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_184>.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    sqrdmulh v<column_quotient_220>.4s, v<sub_218>.4s, v<input_185>.s[3]
    mul v<column_product_219>.4s, v<sub_218>.4s, v<input_185>.s[2]
    mls v<column_product_219>.4s, v<column_quotient_220>.4s, v28.4s
    sub v<sub_223>.4s, v<add_212>.4s, v<add_217>.4s
    add v<add_222>.4s, v<add_212>.4s, v<add_217>.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<load_lo_183>.s[2]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<load_lo_183>.s[3]
    stp q<add_204>, q<add_222>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sqrdmulh v<column_quotient_207>.4s, v<sub_205>.4s, v<load_lo_183>.s[1]
    mul v<column_product_206>.4s, v<sub_205>.4s, v<load_lo_183>.s[0]
    sub v<sub_227>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    sub v<sub_209>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    add v<add_208>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    mul v<column_product_210>.4s, v<sub_209>.4s, v<load_lo_183>.s[0]
    add v<add_226>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    stp q<column_product_206>, q<column_product_224>, [x8, #64] // @slothy:writes=[ntt_x8_64,ntt_x8_80]
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_183>.s[3]
    sqrdmulh v<column_quotient_211>.4s, v<sub_209>.4s, v<load_lo_183>.s[1]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_183>.s[2]
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    stp q<add_208>, q<add_226>, [x11, #64] // @slothy:writes=[ntt_x11_64,ntt_x11_80]
    stp q<column_product_210>, q<column_product_228>, [x10, #64] // @slothy:writes=[ntt_x10_64,ntt_x10_80]
    ldp q<load_lo_236>, q<load_hi_237>, [x15, #64] // @slothy:reads=[ntt_x15_64,ntt_x15_80]
    ldp q<load_lo_234>, q<load_hi_235>, [x14, #64] // @slothy:reads=[ntt_x14_64,ntt_x14_80]
    ldp q<load_lo_230>, q<load_hi_231>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_232>, q<load_hi_233>, [x13, #64] // @slothy:reads=[ntt_x13_64,ntt_x13_80]
    add v<add_261>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    sub v<sub_262>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    add v<add_238>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    sub v<sub_239>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    add v<add_256>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    sub v<sub_257>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    add v<add_243>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    sub v<sub_244>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    srshr v<reduce_quotient_242>.4s, v<add_238>.4s, #28
    mls v<add_238>.4s, v<reduce_quotient_242>.4s, v28.4s
    srshr v<reduce_quotient_247>.4s, v<add_243>.4s, #28
    mls v<add_243>.4s, v<reduce_quotient_247>.4s, v28.4s
    srshr v<reduce_quotient_260>.4s, v<add_256>.4s, #28
    mls v<add_256>.4s, v<reduce_quotient_260>.4s, v28.4s
    srshr v<reduce_quotient_265>.4s, v<add_261>.4s, #28
    mls v<add_261>.4s, v<reduce_quotient_265>.4s, v28.4s
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<input_185>.s[3]
    mul v<column_product_263>.4s, v<sub_262>.4s, v<input_185>.s[2]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    mul v<column_product_258>.4s, v<sub_257>.4s, v<load_hi_184>.s[2]
    sqrdmulh v<column_quotient_259>.4s, v<sub_257>.4s, v<load_hi_184>.s[3]
    mls v<column_product_258>.4s, v<column_quotient_259>.4s, v28.4s
    mul v<column_product_240>.4s, v<sub_239>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<load_hi_184>.s[1]
    sub v<sub_267>.4s, v<add_256>.4s, v<add_261>.4s
    add v<add_266>.4s, v<add_256>.4s, v<add_261>.4s
    sqrdmulh v<column_quotient_246>.4s, v<sub_244>.4s, v<input_185>.s[1]
    mul v<column_product_245>.4s, v<sub_244>.4s, v<input_185>.s[0]
    sub v<sub_249>.4s, v<add_238>.4s, v<add_243>.4s
    add v<add_248>.4s, v<add_238>.4s, v<add_243>.4s
    sqrdmulh v<column_quotient_269>.4s, v<sub_267>.4s, v<load_lo_183>.s[3]
    mls v<column_product_245>.4s, v<column_quotient_246>.4s, v28.4s
    mul v<column_product_268>.4s, v<sub_267>.4s, v<load_lo_183>.s[2]
    mul v<column_product_250>.4s, v<sub_249>.4s, v<load_lo_183>.s[0]
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    sqrdmulh v<column_quotient_251>.4s, v<sub_249>.4s, v<load_lo_183>.s[1]
    mls v<column_product_268>.4s, v<column_quotient_269>.4s, v28.4s
    sub v<sub_253>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    sub v<sub_271>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    stp q<add_248>, q<add_266>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    mls v<column_product_250>.4s, v<column_quotient_251>.4s, v28.4s
    sqrdmulh v<column_quotient_255>.4s, v<sub_253>.4s, v<load_lo_183>.s[1]
    stp q<column_product_250>, q<column_product_268>, [x13, #64] // @slothy:writes=[ntt_x13_64,ntt_x13_80]
    mul v<column_product_254>.4s, v<sub_253>.4s, v<load_lo_183>.s[0]
    add v<add_252>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    mul v<column_product_272>.4s, v<sub_271>.4s, v<load_lo_183>.s[2]
    add v<add_270>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    sqrdmulh v<column_quotient_273>.4s, v<sub_271>.4s, v<load_lo_183>.s[3]
    mls v<column_product_272>.4s, v<column_quotient_273>.4s, v28.4s
    stp q<add_252>, q<add_270>, [x14, #64] // @slothy:writes=[ntt_x14_64,ntt_x14_80]
    mls v<column_product_254>.4s, v<column_quotient_255>.4s, v28.4s
    stp q<column_product_254>, q<column_product_272>, [x15, #64] // @slothy:writes=[ntt_x15_64,ntt_x15_80]
    ldp q<load_lo_281>, q<load_hi_282>, [x11, #96] // @slothy:reads=[ntt_x11_96,ntt_x11_112]
    ldp q<load_lo_279>, q<load_hi_280>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    ldp q<load_lo_283>, q<load_hi_284>, [x10, #96] // @slothy:reads=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_277>, q<load_hi_278>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    add v<add_290>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    add v<add_285>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    add v<add_308>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    add v<add_303>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    sub v<sub_291>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    srshr v<reduce_quotient_294>.4s, v<add_290>.4s, #28
    mls v<add_290>.4s, v<reduce_quotient_294>.4s, v28.4s
    srshr v<reduce_quotient_307>.4s, v<add_303>.4s, #28
    mls v<add_303>.4s, v<reduce_quotient_307>.4s, v28.4s
    srshr v<reduce_quotient_289>.4s, v<add_285>.4s, #28
    sub v<sub_304>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    srshr v<reduce_quotient_312>.4s, v<add_308>.4s, #28
    sub v<sub_309>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    ldr q<input_276>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    mls v<add_285>.4s, v<reduce_quotient_289>.4s, v28.4s
    sub v<sub_286>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    ldp q<load_lo_274>, q<load_hi_275>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    mls v<add_308>.4s, v<reduce_quotient_312>.4s, v28.4s
    mul v<column_product_310>.4s, v<sub_309>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_311>.4s, v<sub_309>.4s, v<input_276>.s[3]
    mls v<column_product_310>.4s, v<column_quotient_311>.4s, v28.4s
    mul v<column_product_305>.4s, v<sub_304>.4s, v<load_hi_275>.s[2]
    sqrdmulh v<column_quotient_306>.4s, v<sub_304>.4s, v<load_hi_275>.s[3]
    mls v<column_product_305>.4s, v<column_quotient_306>.4s, v28.4s
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_hi_275>.s[1]
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    sqrdmulh v<column_quotient_293>.4s, v<sub_291>.4s, v<input_276>.s[1]
    mul v<column_product_292>.4s, v<sub_291>.4s, v<input_276>.s[0]
    mls v<column_product_292>.4s, v<column_quotient_293>.4s, v28.4s
    sub v<sub_296>.4s, v<add_285>.4s, v<add_290>.4s
    add v<add_295>.4s, v<add_285>.4s, v<add_290>.4s
    sub v<sub_314>.4s, v<add_303>.4s, v<add_308>.4s
    add v<add_313>.4s, v<add_303>.4s, v<add_308>.4s
    sqrdmulh v<column_quotient_298>.4s, v<sub_296>.4s, v<load_lo_274>.s[1]
    mul v<column_product_297>.4s, v<sub_296>.4s, v<load_lo_274>.s[0]
    stp q<add_295>, q<add_313>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_274>.s[3]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    sub v<sub_300>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    sub v<sub_318>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    mls v<column_product_297>.4s, v<column_quotient_298>.4s, v28.4s
    mul v<column_product_301>.4s, v<sub_300>.4s, v<load_lo_274>.s[0]
    stp q<column_product_297>, q<column_product_315>, [x8, #96] // @slothy:writes=[ntt_x8_96,ntt_x8_112]
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_lo_274>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_lo_274>.s[2]
    add v<add_317>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    add v<add_299>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    sqrdmulh v<column_quotient_302>.4s, v<sub_300>.4s, v<load_lo_274>.s[1]
    mls v<column_product_301>.4s, v<column_quotient_302>.4s, v28.4s
    stp q<add_299>, q<add_317>, [x11, #96] // @slothy:writes=[ntt_x11_96,ntt_x11_112]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    stp q<column_product_301>, q<column_product_319>, [x10, #96] // @slothy:writes=[ntt_x10_96,ntt_x10_112]
    ldp q<load_lo_325>, q<load_hi_326>, [x14, #96] // @slothy:reads=[ntt_x14_96,ntt_x14_112]
    ldp q<load_lo_321>, q<load_hi_322>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    ldp q<load_lo_327>, q<load_hi_328>, [x15, #96] // @slothy:reads=[ntt_x15_96,ntt_x15_112]
    ldp q<load_lo_323>, q<load_hi_324>, [x13, #96] // @slothy:reads=[ntt_x13_96,ntt_x13_112]
    add v<add_334>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    sub v<sub_335>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    add v<add_347>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    sub v<sub_348>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    add v<add_329>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    sub v<sub_330>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    add v<add_352>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    sub v<sub_353>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    srshr v<reduce_quotient_356>.4s, v<add_352>.4s, #28
    mls v<add_352>.4s, v<reduce_quotient_356>.4s, v28.4s
    srshr v<reduce_quotient_338>.4s, v<add_334>.4s, #28
    mls v<add_334>.4s, v<reduce_quotient_338>.4s, v28.4s
    srshr v<reduce_quotient_333>.4s, v<add_329>.4s, #28
    mls v<add_329>.4s, v<reduce_quotient_333>.4s, v28.4s
    srshr v<reduce_quotient_351>.4s, v<add_347>.4s, #28
    mls v<add_347>.4s, v<reduce_quotient_351>.4s, v28.4s
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_hi_275>.s[1]
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    mul v<column_product_354>.4s, v<sub_353>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_355>.4s, v<sub_353>.4s, v<input_276>.s[3]
    mls v<column_product_354>.4s, v<column_quotient_355>.4s, v28.4s
    sqrdmulh v<column_quotient_350>.4s, v<sub_348>.4s, v<load_hi_275>.s[3]
    mul v<column_product_349>.4s, v<sub_348>.4s, v<load_hi_275>.s[2]
    sub v<sub_340>.4s, v<add_329>.4s, v<add_334>.4s
    add v<add_339>.4s, v<add_329>.4s, v<add_334>.4s
    mul v<column_product_336>.4s, v<sub_335>.4s, v<input_276>.s[0]
    sqrdmulh v<column_quotient_337>.4s, v<sub_335>.4s, v<input_276>.s[1]
    sub v<sub_358>.4s, v<add_347>.4s, v<add_352>.4s
    mls v<column_product_336>.4s, v<column_quotient_337>.4s, v28.4s
    sqrdmulh v<column_quotient_360>.4s, v<sub_358>.4s, v<load_lo_274>.s[3]
    mul v<column_product_359>.4s, v<sub_358>.4s, v<load_lo_274>.s[2]
    mls v<column_product_349>.4s, v<column_quotient_350>.4s, v28.4s
    sqrdmulh v<column_quotient_342>.4s, v<sub_340>.4s, v<load_lo_274>.s[1]
    mul v<column_product_341>.4s, v<sub_340>.4s, v<load_lo_274>.s[0]
    add v<add_357>.4s, v<add_347>.4s, v<add_352>.4s
    mls v<column_product_359>.4s, v<column_quotient_360>.4s, v28.4s
    mls v<column_product_341>.4s, v<column_quotient_342>.4s, v28.4s
    sub v<sub_362>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    sub v<sub_344>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    stp q<add_339>, q<add_357>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    add v<add_343>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    stp q<column_product_341>, q<column_product_359>, [x13, #96] // @slothy:writes=[ntt_x13_96,ntt_x13_112]
    mul v<column_product_345>.4s, v<sub_344>.4s, v<load_lo_274>.s[0]
    mul v<column_product_363>.4s, v<sub_362>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_364>.4s, v<sub_362>.4s, v<load_lo_274>.s[3]
    sqrdmulh v<column_quotient_346>.4s, v<sub_344>.4s, v<load_lo_274>.s[1]
    add v<add_361>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    stp q<add_343>, q<add_361>, [x14, #96] // @slothy:writes=[ntt_x14_96,ntt_x14_112]
    mls v<column_product_363>.4s, v<column_quotient_364>.4s, v28.4s
    mls v<column_product_345>.4s, v<column_quotient_346>.4s, v28.4s
    stp q<column_product_345>, q<column_product_363>, [x15, #96] // @slothy:writes=[ntt_x15_96,ntt_x15_112]
slothy_zone25_end:
    add x5, x5, #128
    add x8, x8, #128
    add x11, x11, #128
    add x10, x10, #128
    add x12, x12, #128
    add x13, x13, #128
    add x14, x14, #128
    add x15, x15, #128
    add x7, x7, #192
    subs x16, x16, #128
    b.ne .Lwntt_pair_dif_100_loop
.Lwntt_pair_dif_100_next:
    mov x5, x10
    mov x12, x15
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_group
    ret
.Lwntt_pair_dif_000_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone26_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    sub v<sub_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_29>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_33>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_32>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    sqrdmulh v<column_quotient_35>.4s, v<sub_33>.4s, v<input_3>.s[3]
    mul v<column_product_34>.4s, v<sub_33>.4s, v<input_3>.s[2]
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_3>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    add v<add_28>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_16>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    mul v<column_product_30>.4s, v<sub_29>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_31>.4s, v<sub_29>.4s, v<load_hi_2>.s[3]
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    sub v<sub_41>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    add v<add_40>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    sub v<sub_37>.4s, v<add_28>.4s, v<add_32>.4s
    add v<add_36>.4s, v<add_28>.4s, v<add_32>.4s
    sub v<sub_25>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    add v<add_24>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    sub v<sub_21>.4s, v<add_12>.4s, v<add_16>.4s
    add v<add_20>.4s, v<add_12>.4s, v<add_16>.4s
    mul v<column_product_38>.4s, v<sub_37>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<sub_37>.4s, v<load_lo_1>.s[3]
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<load_lo_1>.s[1]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<load_lo_1>.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_26>.4s, v<sub_25>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_27>.4s, v<sub_25>.4s, v<load_lo_1>.s[1]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    stp q<add_24>, q<add_40>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    stp q<column_product_22>, q<column_product_38>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<add_20>, q<add_36>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<column_product_26>, q<column_product_42>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_50>, q<load_hi_51>, [x12, #384] // @slothy:reads=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_46>, q<load_hi_47>, [x12, #128] // @slothy:reads=[ntt_x12_128,ntt_x12_144]
    ldp q<load_lo_44>, q<load_hi_45>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #256] // @slothy:reads=[ntt_x12_256,ntt_x12_272]
    sub v<sub_53>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    add v<add_52>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    sub v<sub_73>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    add v<add_72>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    sub v<sub_57>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    add v<add_56>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sub v<sub_69>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    add v<add_68>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    mul v<column_product_74>.4s, v<sub_73>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_75>.4s, v<sub_73>.4s, v<input_3>.s[3]
    mls v<column_product_74>.4s, v<column_quotient_75>.4s, v28.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<input_3>.s[1]
    sqrdmulh v<column_quotient_55>.4s, v<sub_53>.4s, v<load_hi_2>.s[1]
    mul v<column_product_54>.4s, v<sub_53>.4s, v<load_hi_2>.s[0]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_71>.4s, v<sub_69>.4s, v<load_hi_2>.s[3]
    mul v<column_product_70>.4s, v<sub_69>.4s, v<load_hi_2>.s[2]
    mls v<column_product_54>.4s, v<column_quotient_55>.4s, v28.4s
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    sub v<sub_77>.4s, v<add_68>.4s, v<add_72>.4s
    sub v<sub_61>.4s, v<add_52>.4s, v<add_56>.4s
    sub v<sub_81>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    add v<add_80>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    sub v<sub_65>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    add v<add_76>.4s, v<add_68>.4s, v<add_72>.4s
    sqrdmulh v<column_quotient_83>.4s, v<sub_81>.4s, v<load_lo_1>.s[3]
    mul v<column_product_82>.4s, v<sub_81>.4s, v<load_lo_1>.s[2]
    add v<add_60>.4s, v<add_52>.4s, v<add_56>.4s
    mul v<column_product_78>.4s, v<sub_77>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_79>.4s, v<sub_77>.4s, v<load_lo_1>.s[3]
    add v<add_64>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    mul v<column_product_66>.4s, v<sub_65>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_67>.4s, v<sub_65>.4s, v<load_lo_1>.s[1]
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    mul v<column_product_62>.4s, v<sub_61>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_63>.4s, v<sub_61>.4s, v<load_lo_1>.s[1]
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    mls v<column_product_78>.4s, v<column_quotient_79>.4s, v28.4s
    mls v<column_product_82>.4s, v<column_quotient_83>.4s, v28.4s
    stp q<column_product_62>, q<column_product_78>, [x12, #128] // @slothy:writes=[ntt_x12_128,ntt_x12_144]
    stp q<add_64>, q<add_80>, [x12, #256] // @slothy:writes=[ntt_x12_256,ntt_x12_272]
    stp q<add_60>, q<add_76>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    stp q<column_product_66>, q<column_product_82>, [x12, #384] // @slothy:writes=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_91>, q<load_hi_92>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_93>, q<load_hi_94>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_89>, q<load_hi_90>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    sub v<sub_112>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    ldp q<load_lo_84>, q<load_hi_85>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    sub v<sub_116>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    add v<add_115>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    sub v<sub_100>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    add v<add_99>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    ldr q<input_86>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_111>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    sub v<sub_96>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    add v<add_95>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    sqrdmulh v<column_quotient_118>.4s, v<sub_116>.4s, v<input_86>.s[3]
    mul v<column_product_117>.4s, v<sub_116>.4s, v<input_86>.s[2]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<input_86>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_114>.4s, v<sub_112>.4s, v<load_hi_85>.s[3]
    mul v<column_product_113>.4s, v<sub_112>.4s, v<load_hi_85>.s[2]
    mls v<column_product_113>.4s, v<column_quotient_114>.4s, v28.4s
    mul v<column_product_97>.4s, v<sub_96>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<load_hi_85>.s[1]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    sub v<sub_120>.4s, v<add_111>.4s, v<add_115>.4s
    add v<add_119>.4s, v<add_111>.4s, v<add_115>.4s
    sub v<sub_108>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    add v<add_107>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    sub v<sub_124>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    add v<add_123>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    sub v<sub_104>.4s, v<add_95>.4s, v<add_99>.4s
    add v<add_103>.4s, v<add_95>.4s, v<add_99>.4s
    sqrdmulh v<column_quotient_122>.4s, v<sub_120>.4s, v<load_lo_84>.s[3]
    mul v<column_product_121>.4s, v<sub_120>.4s, v<load_lo_84>.s[2]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_lo_84>.s[1]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    mul v<column_product_109>.4s, v<sub_108>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<load_lo_84>.s[1]
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    sqrdmulh v<column_quotient_126>.4s, v<sub_124>.4s, v<load_lo_84>.s[3]
    mul v<column_product_125>.4s, v<sub_124>.4s, v<load_lo_84>.s[2]
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
    stp q<add_107>, q<add_123>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    stp q<add_103>, q<add_119>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<column_product_105>, q<column_product_121>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    stp q<column_product_109>, q<column_product_125>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_133>, q<load_hi_134>, [x12, #416] // @slothy:reads=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_127>, q<load_hi_128>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    ldp q<load_lo_129>, q<load_hi_130>, [x12, #160] // @slothy:reads=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_131>, q<load_hi_132>, [x12, #288] // @slothy:reads=[ntt_x12_288,ntt_x12_304]
    sub v<sub_136>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    add v<add_135>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    sub v<sub_140>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    add v<add_139>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    sub v<sub_152>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    add v<add_151>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    sub v<sub_156>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    add v<add_155>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    sqrdmulh v<column_quotient_158>.4s, v<sub_156>.4s, v<input_86>.s[3]
    mul v<column_product_157>.4s, v<sub_156>.4s, v<input_86>.s[2]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_hi_85>.s[1]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    sqrdmulh v<column_quotient_154>.4s, v<sub_152>.4s, v<load_hi_85>.s[3]
    mul v<column_product_153>.4s, v<sub_152>.4s, v<load_hi_85>.s[2]
    mul v<column_product_141>.4s, v<sub_140>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_142>.4s, v<sub_140>.4s, v<input_86>.s[1]
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    mls v<column_product_141>.4s, v<column_quotient_142>.4s, v28.4s
    sub v<sub_148>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    sub v<sub_164>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    sub v<sub_160>.4s, v<add_151>.4s, v<add_155>.4s
    add v<add_163>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    sub v<sub_144>.4s, v<add_135>.4s, v<add_139>.4s
    add v<add_143>.4s, v<add_135>.4s, v<add_139>.4s
    mul v<column_product_161>.4s, v<sub_160>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_162>.4s, v<sub_160>.4s, v<load_lo_84>.s[3]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    mul v<column_product_165>.4s, v<sub_164>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_166>.4s, v<sub_164>.4s, v<load_lo_84>.s[3]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_lo_84>.s[1]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_146>.4s, v<sub_144>.4s, v<load_lo_84>.s[1]
    mul v<column_product_145>.4s, v<sub_144>.4s, v<load_lo_84>.s[0]
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    add v<add_159>.4s, v<add_151>.4s, v<add_155>.4s
    add v<add_147>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    stp q<column_product_149>, q<column_product_165>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    stp q<add_143>, q<add_159>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    stp q<column_product_145>, q<column_product_161>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
    stp q<add_147>, q<add_163>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    ldp q<load_lo_172>, q<load_hi_173>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_176>, q<load_hi_177>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_174>, q<load_hi_175>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    ldr q<input_169>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_199>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    sub v<sub_183>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    sub v<sub_195>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    add v<add_194>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    sub v<sub_179>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    add v<add_198>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    sqrdmulh v<column_quotient_185>.4s, v<sub_183>.4s, v<input_169>.s[1]
    mul v<column_product_184>.4s, v<sub_183>.4s, v<input_169>.s[0]
    add v<add_182>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    sqrdmulh v<column_quotient_201>.4s, v<sub_199>.4s, v<input_169>.s[3]
    mul v<column_product_200>.4s, v<sub_199>.4s, v<input_169>.s[2]
    mls v<column_product_200>.4s, v<column_quotient_201>.4s, v28.4s
    mls v<column_product_184>.4s, v<column_quotient_185>.4s, v28.4s
    ldp q<load_lo_167>, q<load_hi_168>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    add v<add_178>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_168>.s[3]
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_168>.s[2]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    mul v<column_product_180>.4s, v<sub_179>.4s, v<load_hi_168>.s[0]
    sqrdmulh v<column_quotient_181>.4s, v<sub_179>.4s, v<load_hi_168>.s[1]
    mls v<column_product_180>.4s, v<column_quotient_181>.4s, v28.4s
    sub v<sub_203>.4s, v<add_194>.4s, v<add_198>.4s
    add v<add_202>.4s, v<add_194>.4s, v<add_198>.4s
    sub v<sub_191>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    add v<add_190>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    sub v<sub_207>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    add v<add_206>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    sub v<sub_187>.4s, v<add_178>.4s, v<add_182>.4s
    add v<add_186>.4s, v<add_178>.4s, v<add_182>.4s
    sqrdmulh v<column_quotient_205>.4s, v<sub_203>.4s, v<load_lo_167>.s[3]
    mul v<column_product_204>.4s, v<sub_203>.4s, v<load_lo_167>.s[2]
    mls v<column_product_204>.4s, v<column_quotient_205>.4s, v28.4s
    mul v<column_product_192>.4s, v<sub_191>.4s, v<load_lo_167>.s[0]
    sqrdmulh v<column_quotient_193>.4s, v<sub_191>.4s, v<load_lo_167>.s[1]
    mls v<column_product_192>.4s, v<column_quotient_193>.4s, v28.4s
    sqrdmulh v<column_quotient_189>.4s, v<sub_187>.4s, v<load_lo_167>.s[1]
    mul v<column_product_188>.4s, v<sub_187>.4s, v<load_lo_167>.s[0]
    mls v<column_product_188>.4s, v<column_quotient_189>.4s, v28.4s
    mul v<column_product_208>.4s, v<sub_207>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_209>.4s, v<sub_207>.4s, v<load_lo_167>.s[3]
    mls v<column_product_208>.4s, v<column_quotient_209>.4s, v28.4s
    stp q<column_product_188>, q<column_product_204>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<column_product_192>, q<column_product_208>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_186>, q<add_202>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<add_190>, q<add_206>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_216>, q<load_hi_217>, [x12, #448] // @slothy:reads=[ntt_x12_448,ntt_x12_464]
    ldp q<load_lo_214>, q<load_hi_215>, [x12, #320] // @slothy:reads=[ntt_x12_320,ntt_x12_336]
    ldp q<load_lo_212>, q<load_hi_213>, [x12, #192] // @slothy:reads=[ntt_x12_192,ntt_x12_208]
    ldp q<load_lo_210>, q<load_hi_211>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    sub v<sub_219>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    add v<add_218>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    sub v<sub_223>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    add v<add_222>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    sub v<sub_235>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    add v<add_234>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    sub v<sub_239>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    add v<add_238>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    sqrdmulh v<column_quotient_221>.4s, v<sub_219>.4s, v<load_hi_168>.s[1]
    mul v<column_product_220>.4s, v<sub_219>.4s, v<load_hi_168>.s[0]
    mls v<column_product_220>.4s, v<column_quotient_221>.4s, v28.4s
    mul v<column_product_236>.4s, v<sub_235>.4s, v<load_hi_168>.s[2]
    sqrdmulh v<column_quotient_237>.4s, v<sub_235>.4s, v<load_hi_168>.s[3]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<input_169>.s[3]
    mul v<column_product_240>.4s, v<sub_239>.4s, v<input_169>.s[2]
    mls v<column_product_236>.4s, v<column_quotient_237>.4s, v28.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<input_169>.s[0]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<input_169>.s[1]
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    sub v<sub_227>.4s, v<add_218>.4s, v<add_222>.4s
    sub v<sub_243>.4s, v<add_234>.4s, v<add_238>.4s
    sub v<sub_231>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    add v<add_230>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    sub v<sub_247>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    add v<add_242>.4s, v<add_234>.4s, v<add_238>.4s
    mul v<column_product_244>.4s, v<sub_243>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_245>.4s, v<sub_243>.4s, v<load_lo_167>.s[3]
    add v<add_246>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_167>.s[1]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_167>.s[0]
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    sqrdmulh v<column_quotient_249>.4s, v<sub_247>.4s, v<load_lo_167>.s[3]
    mul v<column_product_248>.4s, v<sub_247>.4s, v<load_lo_167>.s[2]
    mls v<column_product_248>.4s, v<column_quotient_249>.4s, v28.4s
    sqrdmulh v<column_quotient_233>.4s, v<sub_231>.4s, v<load_lo_167>.s[1]
    mul v<column_product_232>.4s, v<sub_231>.4s, v<load_lo_167>.s[0]
    add v<add_226>.4s, v<add_218>.4s, v<add_222>.4s
    mls v<column_product_244>.4s, v<column_quotient_245>.4s, v28.4s
    mls v<column_product_232>.4s, v<column_quotient_233>.4s, v28.4s
    stp q<add_230>, q<add_246>, [x12, #320] // @slothy:writes=[ntt_x12_320,ntt_x12_336]
    stp q<column_product_228>, q<column_product_244>, [x12, #192] // @slothy:writes=[ntt_x12_192,ntt_x12_208]
    stp q<column_product_232>, q<column_product_248>, [x12, #448] // @slothy:writes=[ntt_x12_448,ntt_x12_464]
    stp q<add_226>, q<add_242>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_253>, q<load_hi_254>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_259>, q<load_hi_260>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_257>, q<load_hi_258>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_255>, q<load_hi_256>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    sub v<sub_262>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    sub v<sub_278>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    ldr q<input_252>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    sub v<sub_266>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    add v<add_261>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    sub v<sub_282>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    add v<add_281>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    sqrdmulh v<column_quotient_284>.4s, v<sub_282>.4s, v<input_252>.s[3]
    mul v<column_product_283>.4s, v<sub_282>.4s, v<input_252>.s[2]
    mls v<column_product_283>.4s, v<column_quotient_284>.4s, v28.4s
    sqrdmulh v<column_quotient_268>.4s, v<sub_266>.4s, v<input_252>.s[1]
    mul v<column_product_267>.4s, v<sub_266>.4s, v<input_252>.s[0]
    mls v<column_product_267>.4s, v<column_quotient_268>.4s, v28.4s
    add v<add_265>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    ldp q<load_lo_250>, q<load_hi_251>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    add v<add_277>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    mul v<column_product_279>.4s, v<sub_278>.4s, v<load_hi_251>.s[2]
    sqrdmulh v<column_quotient_280>.4s, v<sub_278>.4s, v<load_hi_251>.s[3]
    mls v<column_product_279>.4s, v<column_quotient_280>.4s, v28.4s
    mul v<column_product_263>.4s, v<sub_262>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<load_hi_251>.s[1]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    sub v<sub_286>.4s, v<add_277>.4s, v<add_281>.4s
    add v<add_285>.4s, v<add_277>.4s, v<add_281>.4s
    sub v<sub_274>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    add v<add_273>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    sub v<sub_270>.4s, v<add_261>.4s, v<add_265>.4s
    add v<add_269>.4s, v<add_261>.4s, v<add_265>.4s
    sub v<sub_290>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    add v<add_289>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    mul v<column_product_291>.4s, v<sub_290>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_292>.4s, v<sub_290>.4s, v<load_lo_250>.s[3]
    mls v<column_product_291>.4s, v<column_quotient_292>.4s, v28.4s
    mul v<column_product_271>.4s, v<sub_270>.4s, v<load_lo_250>.s[0]
    sqrdmulh v<column_quotient_272>.4s, v<sub_270>.4s, v<load_lo_250>.s[1]
    mls v<column_product_271>.4s, v<column_quotient_272>.4s, v28.4s
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_lo_250>.s[3]
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    sqrdmulh v<column_quotient_276>.4s, v<sub_274>.4s, v<load_lo_250>.s[1]
    mul v<column_product_275>.4s, v<sub_274>.4s, v<load_lo_250>.s[0]
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    stp q<column_product_271>, q<column_product_287>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<add_273>, q<add_289>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<add_269>, q<add_285>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<column_product_275>, q<column_product_291>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_297>, q<load_hi_298>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
    ldp q<load_lo_295>, q<load_hi_296>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    ldp q<load_lo_299>, q<load_hi_300>, [x12, #480] // @slothy:reads=[ntt_x12_480,ntt_x12_496]
    ldp q<load_lo_293>, q<load_hi_294>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    sub v<sub_318>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    add v<add_317>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    sub v<sub_322>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_321>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_305>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    sub v<sub_306>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    add v<add_301>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sub v<sub_302>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_hi_251>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_hi_251>.s[2]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    sqrdmulh v<column_quotient_308>.4s, v<sub_306>.4s, v<input_252>.s[1]
    mul v<column_product_307>.4s, v<sub_306>.4s, v<input_252>.s[0]
    mls v<column_product_307>.4s, v<column_quotient_308>.4s, v28.4s
    sqrdmulh v<column_quotient_324>.4s, v<sub_322>.4s, v<input_252>.s[3]
    mul v<column_product_323>.4s, v<sub_322>.4s, v<input_252>.s[2]
    sub v<sub_310>.4s, v<add_301>.4s, v<add_305>.4s
    add v<add_309>.4s, v<add_301>.4s, v<add_305>.4s
    mul v<column_product_303>.4s, v<sub_302>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_304>.4s, v<sub_302>.4s, v<load_hi_251>.s[1]
    add v<add_325>.4s, v<add_317>.4s, v<add_321>.4s
    sub v<sub_326>.4s, v<add_317>.4s, v<add_321>.4s
    mul v<column_product_311>.4s, v<sub_310>.4s, v<load_lo_250>.s[0]
    mls v<column_product_323>.4s, v<column_quotient_324>.4s, v28.4s
    sqrdmulh v<column_quotient_328>.4s, v<sub_326>.4s, v<load_lo_250>.s[3]
    sqrdmulh v<column_quotient_312>.4s, v<sub_310>.4s, v<load_lo_250>.s[1]
    stp q<add_309>, q<add_325>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    mul v<column_product_327>.4s, v<sub_326>.4s, v<load_lo_250>.s[2]
    mls v<column_product_303>.4s, v<column_quotient_304>.4s, v28.4s
    mls v<column_product_311>.4s, v<column_quotient_312>.4s, v28.4s
    mls v<column_product_327>.4s, v<column_quotient_328>.4s, v28.4s
    add v<add_313>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    sub v<sub_314>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    add v<add_329>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    sub v<sub_330>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_250>.s[0]
    stp q<add_313>, q<add_329>, [x12, #352] // @slothy:writes=[ntt_x12_352,ntt_x12_368]
    stp q<column_product_311>, q<column_product_327>, [x12, #224] // @slothy:writes=[ntt_x12_224,ntt_x12_240]
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_lo_250>.s[3]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_250>.s[1]
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_lo_250>.s[2]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    stp q<column_product_315>, q<column_product_331>, [x12, #480] // @slothy:writes=[ntt_x12_480,ntt_x12_496]
slothy_zone26_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_000_short
    ret
.Lwntt_pair_dif_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone27_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    sub v<sub_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_34>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_30>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    add v<add_29>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_3>.s[3]
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_3>.s[2]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_3>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    add v<add_33>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_16>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_31>.4s, v<sub_30>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<load_hi_2>.s[3]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    add v<add_37>.4s, v<add_29>.4s, v<add_33>.4s
    sub v<sub_38>.4s, v<add_29>.4s, v<add_33>.4s
    add v<add_20>.4s, v<add_12>.4s, v<add_16>.4s
    sub v<sub_21>.4s, v<add_12>.4s, v<add_16>.4s
    sub v<sub_43>.4s, v<column_product_31>.4s, v<column_product_35>.4s
    add v<add_42>.4s, v<column_product_31>.4s, v<column_product_35>.4s
    sub v<sub_26>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    add v<add_25>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    sqrdmulh v<column_quotient_45>.4s, v<sub_43>.4s, v<load_lo_1>.s[3]
    mul v<column_product_44>.4s, v<sub_43>.4s, v<load_lo_1>.s[2]
    mls v<column_product_44>.4s, v<column_quotient_45>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<load_lo_1>.s[1]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<load_lo_1>.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    mul v<column_product_27>.4s, v<sub_26>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_28>.4s, v<sub_26>.4s, v<load_lo_1>.s[1]
    mls v<column_product_27>.4s, v<column_quotient_28>.4s, v28.4s
    srshr v<reduce_quotient_41>.4s, v<add_37>.4s, #28
    mls v<add_37>.4s, v<reduce_quotient_41>.4s, v28.4s
    mul v<column_product_39>.4s, v<sub_38>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_40>.4s, v<sub_38>.4s, v<load_lo_1>.s[3]
    mls v<column_product_39>.4s, v<column_quotient_40>.4s, v28.4s
    srshr v<reduce_quotient_24>.4s, v<add_20>.4s, #28
    mls v<add_20>.4s, v<reduce_quotient_24>.4s, v28.4s
    stp q<column_product_27>, q<column_product_44>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<column_product_22>, q<column_product_39>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<add_20>, q<add_37>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<add_25>, q<add_42>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #128] // @slothy:reads=[ntt_x12_128,ntt_x12_144]
    ldp q<load_lo_52>, q<load_hi_53>, [x12, #384] // @slothy:reads=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_46>, q<load_hi_47>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_50>, q<load_hi_51>, [x12, #256] // @slothy:reads=[ntt_x12_256,ntt_x12_272]
    sub v<sub_72>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    add v<add_71>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    sub v<sub_76>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    add v<add_75>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_59>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_58>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    sub v<sub_55>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    add v<add_54>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sqrdmulh v<column_quotient_74>.4s, v<sub_72>.4s, v<load_hi_2>.s[3]
    mul v<column_product_73>.4s, v<sub_72>.4s, v<load_hi_2>.s[2]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    sqrdmulh v<column_quotient_57>.4s, v<sub_55>.4s, v<load_hi_2>.s[1]
    mul v<column_product_56>.4s, v<sub_55>.4s, v<load_hi_2>.s[0]
    mul v<column_product_60>.4s, v<sub_59>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_61>.4s, v<sub_59>.4s, v<input_3>.s[1]
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    mul v<column_product_77>.4s, v<sub_76>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_78>.4s, v<sub_76>.4s, v<input_3>.s[3]
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    mls v<column_product_60>.4s, v<column_quotient_61>.4s, v28.4s
    sub v<sub_85>.4s, v<column_product_73>.4s, v<column_product_77>.4s
    add v<add_79>.4s, v<add_71>.4s, v<add_75>.4s
    sub v<sub_68>.4s, v<column_product_56>.4s, v<column_product_60>.4s
    sub v<sub_80>.4s, v<add_71>.4s, v<add_75>.4s
    sub v<sub_63>.4s, v<add_54>.4s, v<add_58>.4s
    add v<add_62>.4s, v<add_54>.4s, v<add_58>.4s
    srshr v<reduce_quotient_66>.4s, v<add_62>.4s, #28
    add v<add_84>.4s, v<column_product_73>.4s, v<column_product_77>.4s
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_80>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<load_lo_1>.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    sqrdmulh v<column_quotient_87>.4s, v<sub_85>.4s, v<load_lo_1>.s[3]
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    sqrdmulh v<column_quotient_65>.4s, v<sub_63>.4s, v<load_lo_1>.s[1]
    mul v<column_product_64>.4s, v<sub_63>.4s, v<load_lo_1>.s[0]
    mls v<column_product_64>.4s, v<column_quotient_65>.4s, v28.4s
    sqrdmulh v<column_quotient_70>.4s, v<sub_68>.4s, v<load_lo_1>.s[1]
    mul v<column_product_69>.4s, v<sub_68>.4s, v<load_lo_1>.s[0]
    add v<add_67>.4s, v<column_product_56>.4s, v<column_product_60>.4s
    mls v<add_62>.4s, v<reduce_quotient_66>.4s, v28.4s
    mls v<column_product_69>.4s, v<column_quotient_70>.4s, v28.4s
    stp q<add_67>, q<add_84>, [x12, #256] // @slothy:writes=[ntt_x12_256,ntt_x12_272]
    stp q<column_product_64>, q<column_product_81>, [x12, #128] // @slothy:writes=[ntt_x12_128,ntt_x12_144]
    stp q<column_product_69>, q<column_product_86>, [x12, #384] // @slothy:writes=[ntt_x12_384,ntt_x12_400]
    stp q<add_62>, q<add_79>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_95>, q<load_hi_96>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_93>, q<load_hi_94>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    ldp q<load_lo_91>, q<load_hi_92>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    sub v<sub_117>.4s, v<load_hi_92>.4s, v<load_hi_96>.4s
    ldp q<load_lo_88>, q<load_hi_89>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    ldr q<input_90>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_116>.4s, v<load_hi_92>.4s, v<load_hi_96>.4s
    sub v<sub_104>.4s, v<load_lo_93>.4s, v<load_lo_97>.4s
    add v<add_103>.4s, v<load_lo_93>.4s, v<load_lo_97>.4s
    sub v<sub_121>.4s, v<load_hi_94>.4s, v<load_hi_98>.4s
    add v<add_120>.4s, v<load_hi_94>.4s, v<load_hi_98>.4s
    sub v<sub_100>.4s, v<load_lo_91>.4s, v<load_lo_95>.4s
    add v<add_99>.4s, v<load_lo_91>.4s, v<load_lo_95>.4s
    sqrdmulh v<column_quotient_119>.4s, v<sub_117>.4s, v<load_hi_89>.s[3]
    mul v<column_product_118>.4s, v<sub_117>.4s, v<load_hi_89>.s[2]
    mls v<column_product_118>.4s, v<column_quotient_119>.4s, v28.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<load_hi_89>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<load_hi_89>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<input_90>.s[1]
    mul v<column_product_105>.4s, v<sub_104>.4s, v<input_90>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    sqrdmulh v<column_quotient_123>.4s, v<sub_121>.4s, v<input_90>.s[3]
    mul v<column_product_122>.4s, v<sub_121>.4s, v<input_90>.s[2]
    mls v<column_product_122>.4s, v<column_quotient_123>.4s, v28.4s
    sub v<sub_130>.4s, v<column_product_118>.4s, v<column_product_122>.4s
    add v<add_129>.4s, v<column_product_118>.4s, v<column_product_122>.4s
    sub v<sub_108>.4s, v<add_99>.4s, v<add_103>.4s
    add v<add_107>.4s, v<add_99>.4s, v<add_103>.4s
    sub v<sub_113>.4s, v<column_product_101>.4s, v<column_product_105>.4s
    add v<add_112>.4s, v<column_product_101>.4s, v<column_product_105>.4s
    add v<add_124>.4s, v<add_116>.4s, v<add_120>.4s
    sub v<sub_125>.4s, v<add_116>.4s, v<add_120>.4s
    mul v<column_product_131>.4s, v<sub_130>.4s, v<load_lo_88>.s[2]
    sqrdmulh v<column_quotient_132>.4s, v<sub_130>.4s, v<load_lo_88>.s[3]
    mls v<column_product_131>.4s, v<column_quotient_132>.4s, v28.4s
    sqrdmulh v<column_quotient_115>.4s, v<sub_113>.4s, v<load_lo_88>.s[1]
    mul v<column_product_114>.4s, v<sub_113>.4s, v<load_lo_88>.s[0]
    mls v<column_product_114>.4s, v<column_quotient_115>.4s, v28.4s
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<load_lo_88>.s[1]
    mul v<column_product_109>.4s, v<sub_108>.4s, v<load_lo_88>.s[0]
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    srshr v<reduce_quotient_111>.4s, v<add_107>.4s, #28
    mls v<add_107>.4s, v<reduce_quotient_111>.4s, v28.4s
    srshr v<reduce_quotient_128>.4s, v<add_124>.4s, #28
    mls v<add_124>.4s, v<reduce_quotient_128>.4s, v28.4s
    mul v<column_product_126>.4s, v<sub_125>.4s, v<load_lo_88>.s[2]
    sqrdmulh v<column_quotient_127>.4s, v<sub_125>.4s, v<load_lo_88>.s[3]
    mls v<column_product_126>.4s, v<column_quotient_127>.4s, v28.4s
    stp q<add_112>, q<add_129>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    stp q<column_product_114>, q<column_product_131>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<column_product_109>, q<column_product_126>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    stp q<add_107>, q<add_124>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_137>, q<load_hi_138>, [x12, #288] // @slothy:reads=[ntt_x12_288,ntt_x12_304]
    ldp q<load_lo_135>, q<load_hi_136>, [x12, #160] // @slothy:reads=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_139>, q<load_hi_140>, [x12, #416] // @slothy:reads=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_133>, q<load_hi_134>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sub v<sub_159>.4s, v<load_hi_134>.4s, v<load_hi_138>.4s
    add v<add_158>.4s, v<load_hi_134>.4s, v<load_hi_138>.4s
    sub v<sub_163>.4s, v<load_hi_136>.4s, v<load_hi_140>.4s
    add v<add_162>.4s, v<load_hi_136>.4s, v<load_hi_140>.4s
    sub v<sub_146>.4s, v<load_lo_135>.4s, v<load_lo_139>.4s
    add v<add_145>.4s, v<load_lo_135>.4s, v<load_lo_139>.4s
    sub v<sub_142>.4s, v<load_lo_133>.4s, v<load_lo_137>.4s
    add v<add_141>.4s, v<load_lo_133>.4s, v<load_lo_137>.4s
    mul v<column_product_160>.4s, v<sub_159>.4s, v<load_hi_89>.s[2]
    sqrdmulh v<column_quotient_161>.4s, v<sub_159>.4s, v<load_hi_89>.s[3]
    mls v<column_product_160>.4s, v<column_quotient_161>.4s, v28.4s
    mul v<column_product_143>.4s, v<sub_142>.4s, v<load_hi_89>.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_142>.4s, v<load_hi_89>.s[1]
    mul v<column_product_147>.4s, v<sub_146>.4s, v<input_90>.s[0]
    sqrdmulh v<column_quotient_148>.4s, v<sub_146>.4s, v<input_90>.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    mul v<column_product_164>.4s, v<sub_163>.4s, v<input_90>.s[2]
    sqrdmulh v<column_quotient_165>.4s, v<sub_163>.4s, v<input_90>.s[3]
    mls v<column_product_164>.4s, v<column_quotient_165>.4s, v28.4s
    mls v<column_product_147>.4s, v<column_quotient_148>.4s, v28.4s
    sub v<sub_167>.4s, v<add_158>.4s, v<add_162>.4s
    sub v<sub_150>.4s, v<add_141>.4s, v<add_145>.4s
    sub v<sub_172>.4s, v<column_product_160>.4s, v<column_product_164>.4s
    add v<add_149>.4s, v<add_141>.4s, v<add_145>.4s
    sub v<sub_155>.4s, v<column_product_143>.4s, v<column_product_147>.4s
    add v<add_166>.4s, v<add_158>.4s, v<add_162>.4s
    sqrdmulh v<column_quotient_152>.4s, v<sub_150>.4s, v<load_lo_88>.s[1]
    mul v<column_product_151>.4s, v<sub_150>.4s, v<load_lo_88>.s[0]
    add v<add_154>.4s, v<column_product_143>.4s, v<column_product_147>.4s
    sqrdmulh v<column_quotient_169>.4s, v<sub_167>.4s, v<load_lo_88>.s[3]
    mul v<column_product_168>.4s, v<sub_167>.4s, v<load_lo_88>.s[2]
    mls v<column_product_168>.4s, v<column_quotient_169>.4s, v28.4s
    sqrdmulh v<column_quotient_174>.4s, v<sub_172>.4s, v<load_lo_88>.s[3]
    mul v<column_product_173>.4s, v<sub_172>.4s, v<load_lo_88>.s[2]
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    srshr v<reduce_quotient_153>.4s, v<add_149>.4s, #28
    mls v<add_149>.4s, v<reduce_quotient_153>.4s, v28.4s
    sqrdmulh v<column_quotient_157>.4s, v<sub_155>.4s, v<load_lo_88>.s[1]
    mul v<column_product_156>.4s, v<sub_155>.4s, v<load_lo_88>.s[0]
    srshr v<reduce_quotient_170>.4s, v<add_166>.4s, #28
    add v<add_171>.4s, v<column_product_160>.4s, v<column_product_164>.4s
    mls v<column_product_151>.4s, v<column_quotient_152>.4s, v28.4s
    mls v<add_166>.4s, v<reduce_quotient_170>.4s, v28.4s
    mls v<column_product_156>.4s, v<column_quotient_157>.4s, v28.4s
    stp q<add_154>, q<add_171>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    stp q<add_149>, q<add_166>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    stp q<column_product_151>, q<column_product_168>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
    stp q<column_product_156>, q<column_product_173>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_184>, q<load_hi_185>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_182>, q<load_hi_183>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_178>, q<load_hi_179>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    sub v<sub_187>.4s, v<load_lo_178>.4s, v<load_lo_182>.4s
    ldp q<load_lo_175>, q<load_hi_176>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    sub v<sub_208>.4s, v<load_hi_181>.4s, v<load_hi_185>.4s
    add v<add_186>.4s, v<load_lo_178>.4s, v<load_lo_182>.4s
    sub v<sub_204>.4s, v<load_hi_179>.4s, v<load_hi_183>.4s
    add v<add_207>.4s, v<load_hi_181>.4s, v<load_hi_185>.4s
    ldr q<input_177>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    add v<add_203>.4s, v<load_hi_179>.4s, v<load_hi_183>.4s
    sub v<sub_191>.4s, v<load_lo_180>.4s, v<load_lo_184>.4s
    add v<add_190>.4s, v<load_lo_180>.4s, v<load_lo_184>.4s
    sqrdmulh v<column_quotient_206>.4s, v<sub_204>.4s, v<load_hi_176>.s[3]
    mul v<column_product_205>.4s, v<sub_204>.4s, v<load_hi_176>.s[2]
    mls v<column_product_205>.4s, v<column_quotient_206>.4s, v28.4s
    sqrdmulh v<column_quotient_210>.4s, v<sub_208>.4s, v<input_177>.s[3]
    mul v<column_product_209>.4s, v<sub_208>.4s, v<input_177>.s[2]
    mls v<column_product_209>.4s, v<column_quotient_210>.4s, v28.4s
    mul v<column_product_192>.4s, v<sub_191>.4s, v<input_177>.s[0]
    sqrdmulh v<column_quotient_193>.4s, v<sub_191>.4s, v<input_177>.s[1]
    mls v<column_product_192>.4s, v<column_quotient_193>.4s, v28.4s
    mul v<column_product_188>.4s, v<sub_187>.4s, v<load_hi_176>.s[0]
    sqrdmulh v<column_quotient_189>.4s, v<sub_187>.4s, v<load_hi_176>.s[1]
    mls v<column_product_188>.4s, v<column_quotient_189>.4s, v28.4s
    add v<add_194>.4s, v<add_186>.4s, v<add_190>.4s
    sub v<sub_195>.4s, v<add_186>.4s, v<add_190>.4s
    sub v<sub_200>.4s, v<column_product_188>.4s, v<column_product_192>.4s
    add v<add_199>.4s, v<column_product_188>.4s, v<column_product_192>.4s
    sub v<sub_212>.4s, v<add_203>.4s, v<add_207>.4s
    add v<add_211>.4s, v<add_203>.4s, v<add_207>.4s
    sub v<sub_217>.4s, v<column_product_205>.4s, v<column_product_209>.4s
    add v<add_216>.4s, v<column_product_205>.4s, v<column_product_209>.4s
    srshr v<reduce_quotient_198>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_198>.4s, v28.4s
    sqrdmulh v<column_quotient_214>.4s, v<sub_212>.4s, v<load_lo_175>.s[3]
    mul v<column_product_213>.4s, v<sub_212>.4s, v<load_lo_175>.s[2]
    mls v<column_product_213>.4s, v<column_quotient_214>.4s, v28.4s
    srshr v<reduce_quotient_215>.4s, v<add_211>.4s, #28
    mls v<add_211>.4s, v<reduce_quotient_215>.4s, v28.4s
    sqrdmulh v<column_quotient_202>.4s, v<sub_200>.4s, v<load_lo_175>.s[1]
    mul v<column_product_201>.4s, v<sub_200>.4s, v<load_lo_175>.s[0]
    mls v<column_product_201>.4s, v<column_quotient_202>.4s, v28.4s
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_lo_175>.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_lo_175>.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    mul v<column_product_218>.4s, v<sub_217>.4s, v<load_lo_175>.s[2]
    sqrdmulh v<column_quotient_219>.4s, v<sub_217>.4s, v<load_lo_175>.s[3]
    mls v<column_product_218>.4s, v<column_quotient_219>.4s, v28.4s
    stp q<column_product_196>, q<column_product_213>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<add_199>, q<add_216>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    stp q<column_product_201>, q<column_product_218>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_194>, q<add_211>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_220>, q<load_hi_221>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_224>, q<load_hi_225>, [x12, #320] // @slothy:reads=[ntt_x12_320,ntt_x12_336]
    ldp q<load_lo_222>, q<load_hi_223>, [x12, #192] // @slothy:reads=[ntt_x12_192,ntt_x12_208]
    ldp q<load_lo_226>, q<load_hi_227>, [x12, #448] // @slothy:reads=[ntt_x12_448,ntt_x12_464]
    sub v<sub_246>.4s, v<load_hi_221>.4s, v<load_hi_225>.4s
    add v<add_245>.4s, v<load_hi_221>.4s, v<load_hi_225>.4s
    sub v<sub_250>.4s, v<load_hi_223>.4s, v<load_hi_227>.4s
    add v<add_249>.4s, v<load_hi_223>.4s, v<load_hi_227>.4s
    sub v<sub_229>.4s, v<load_lo_220>.4s, v<load_lo_224>.4s
    add v<add_228>.4s, v<load_lo_220>.4s, v<load_lo_224>.4s
    sub v<sub_233>.4s, v<load_lo_222>.4s, v<load_lo_226>.4s
    add v<add_232>.4s, v<load_lo_222>.4s, v<load_lo_226>.4s
    mul v<column_product_230>.4s, v<sub_229>.4s, v<load_hi_176>.s[0]
    sqrdmulh v<column_quotient_231>.4s, v<sub_229>.4s, v<load_hi_176>.s[1]
    mls v<column_product_230>.4s, v<column_quotient_231>.4s, v28.4s
    sqrdmulh v<column_quotient_235>.4s, v<sub_233>.4s, v<input_177>.s[1]
    mul v<column_product_234>.4s, v<sub_233>.4s, v<input_177>.s[0]
    mls v<column_product_234>.4s, v<column_quotient_235>.4s, v28.4s
    sqrdmulh v<column_quotient_252>.4s, v<sub_250>.4s, v<input_177>.s[3]
    mul v<column_product_251>.4s, v<sub_250>.4s, v<input_177>.s[2]
    sqrdmulh v<column_quotient_248>.4s, v<sub_246>.4s, v<load_hi_176>.s[3]
    mul v<column_product_247>.4s, v<sub_246>.4s, v<load_hi_176>.s[2]
    mls v<column_product_251>.4s, v<column_quotient_252>.4s, v28.4s
    mls v<column_product_247>.4s, v<column_quotient_248>.4s, v28.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<add_232>.4s
    sub v<sub_259>.4s, v<column_product_247>.4s, v<column_product_251>.4s
    add v<add_236>.4s, v<add_228>.4s, v<add_232>.4s
    sub v<sub_242>.4s, v<column_product_230>.4s, v<column_product_234>.4s
    add v<add_253>.4s, v<add_245>.4s, v<add_249>.4s
    sub v<sub_254>.4s, v<add_245>.4s, v<add_249>.4s
    mul v<column_product_238>.4s, v<sub_237>.4s, v<load_lo_175>.s[0]
    sqrdmulh v<column_quotient_239>.4s, v<sub_237>.4s, v<load_lo_175>.s[1]
    add v<add_258>.4s, v<column_product_247>.4s, v<column_product_251>.4s
    mul v<column_product_255>.4s, v<sub_254>.4s, v<load_lo_175>.s[2]
    sqrdmulh v<column_quotient_256>.4s, v<sub_254>.4s, v<load_lo_175>.s[3]
    mls v<column_product_255>.4s, v<column_quotient_256>.4s, v28.4s
    sqrdmulh v<column_quotient_261>.4s, v<sub_259>.4s, v<load_lo_175>.s[3]
    mul v<column_product_260>.4s, v<sub_259>.4s, v<load_lo_175>.s[2]
    mls v<column_product_238>.4s, v<column_quotient_239>.4s, v28.4s
    mul v<column_product_243>.4s, v<sub_242>.4s, v<load_lo_175>.s[0]
    sqrdmulh v<column_quotient_244>.4s, v<sub_242>.4s, v<load_lo_175>.s[1]
    srshr v<reduce_quotient_240>.4s, v<add_236>.4s, #28
    mls v<column_product_243>.4s, v<column_quotient_244>.4s, v28.4s
    srshr v<reduce_quotient_257>.4s, v<add_253>.4s, #28
    mls v<add_236>.4s, v<reduce_quotient_240>.4s, v28.4s
    mls v<add_253>.4s, v<reduce_quotient_257>.4s, v28.4s
    mls v<column_product_260>.4s, v<column_quotient_261>.4s, v28.4s
    add v<add_241>.4s, v<column_product_230>.4s, v<column_product_234>.4s
    stp q<column_product_238>, q<column_product_255>, [x12, #192] // @slothy:writes=[ntt_x12_192,ntt_x12_208]
    stp q<add_241>, q<add_258>, [x12, #320] // @slothy:writes=[ntt_x12_320,ntt_x12_336]
    stp q<column_product_243>, q<column_product_260>, [x12, #448] // @slothy:writes=[ntt_x12_448,ntt_x12_464]
    stp q<add_236>, q<add_253>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_267>, q<load_hi_268>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_269>, q<load_hi_270>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_265>, q<load_hi_266>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_271>, q<load_hi_272>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_262>, q<load_hi_263>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    sub v<sub_278>.4s, v<load_lo_267>.4s, v<load_lo_271>.4s
    sub v<sub_274>.4s, v<load_lo_265>.4s, v<load_lo_269>.4s
    add v<add_273>.4s, v<load_lo_265>.4s, v<load_lo_269>.4s
    sub v<sub_295>.4s, v<load_hi_268>.4s, v<load_hi_272>.4s
    add v<add_277>.4s, v<load_lo_267>.4s, v<load_lo_271>.4s
    sub v<sub_291>.4s, v<load_hi_266>.4s, v<load_hi_270>.4s
    add v<add_290>.4s, v<load_hi_266>.4s, v<load_hi_270>.4s
    ldr q<input_264>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    add v<add_294>.4s, v<load_hi_268>.4s, v<load_hi_272>.4s
    mul v<column_product_279>.4s, v<sub_278>.4s, v<input_264>.s[0]
    sqrdmulh v<column_quotient_280>.4s, v<sub_278>.4s, v<input_264>.s[1]
    mls v<column_product_279>.4s, v<column_quotient_280>.4s, v28.4s
    sqrdmulh v<column_quotient_276>.4s, v<sub_274>.4s, v<load_hi_263>.s[1]
    mul v<column_product_275>.4s, v<sub_274>.4s, v<load_hi_263>.s[0]
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    mul v<column_product_296>.4s, v<sub_295>.4s, v<input_264>.s[2]
    sqrdmulh v<column_quotient_297>.4s, v<sub_295>.4s, v<input_264>.s[3]
    mls v<column_product_296>.4s, v<column_quotient_297>.4s, v28.4s
    mul v<column_product_292>.4s, v<sub_291>.4s, v<load_hi_263>.s[2]
    sqrdmulh v<column_quotient_293>.4s, v<sub_291>.4s, v<load_hi_263>.s[3]
    mls v<column_product_292>.4s, v<column_quotient_293>.4s, v28.4s
    add v<add_298>.4s, v<add_290>.4s, v<add_294>.4s
    sub v<sub_299>.4s, v<add_290>.4s, v<add_294>.4s
    sub v<sub_287>.4s, v<column_product_275>.4s, v<column_product_279>.4s
    add v<add_286>.4s, v<column_product_275>.4s, v<column_product_279>.4s
    sub v<sub_282>.4s, v<add_273>.4s, v<add_277>.4s
    add v<add_281>.4s, v<add_273>.4s, v<add_277>.4s
    sub v<sub_304>.4s, v<column_product_292>.4s, v<column_product_296>.4s
    add v<add_303>.4s, v<column_product_292>.4s, v<column_product_296>.4s
    sqrdmulh v<column_quotient_284>.4s, v<sub_282>.4s, v<load_lo_262>.s[1]
    mul v<column_product_283>.4s, v<sub_282>.4s, v<load_lo_262>.s[0]
    mls v<column_product_283>.4s, v<column_quotient_284>.4s, v28.4s
    mul v<column_product_305>.4s, v<sub_304>.4s, v<load_lo_262>.s[2]
    sqrdmulh v<column_quotient_306>.4s, v<sub_304>.4s, v<load_lo_262>.s[3]
    mls v<column_product_305>.4s, v<column_quotient_306>.4s, v28.4s
    srshr v<reduce_quotient_285>.4s, v<add_281>.4s, #28
    mls v<add_281>.4s, v<reduce_quotient_285>.4s, v28.4s
    srshr v<reduce_quotient_302>.4s, v<add_298>.4s, #28
    mls v<add_298>.4s, v<reduce_quotient_302>.4s, v28.4s
    sqrdmulh v<column_quotient_301>.4s, v<sub_299>.4s, v<load_lo_262>.s[3]
    mul v<column_product_300>.4s, v<sub_299>.4s, v<load_lo_262>.s[2]
    mls v<column_product_300>.4s, v<column_quotient_301>.4s, v28.4s
    mul v<column_product_288>.4s, v<sub_287>.4s, v<load_lo_262>.s[0]
    sqrdmulh v<column_quotient_289>.4s, v<sub_287>.4s, v<load_lo_262>.s[1]
    mls v<column_product_288>.4s, v<column_quotient_289>.4s, v28.4s
    stp q<column_product_283>, q<column_product_300>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<column_product_288>, q<column_product_305>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    stp q<add_281>, q<add_298>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<add_286>, q<add_303>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_311>, q<load_hi_312>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
    ldp q<load_lo_313>, q<load_hi_314>, [x12, #480] // @slothy:reads=[ntt_x12_480,ntt_x12_496]
    ldp q<load_lo_309>, q<load_hi_310>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    ldp q<load_lo_307>, q<load_hi_308>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    sub v<sub_316>.4s, v<load_lo_307>.4s, v<load_lo_311>.4s
    add v<add_315>.4s, v<load_lo_307>.4s, v<load_lo_311>.4s
    add v<add_319>.4s, v<load_lo_309>.4s, v<load_lo_313>.4s
    sub v<sub_320>.4s, v<load_lo_309>.4s, v<load_lo_313>.4s
    add v<add_332>.4s, v<load_hi_308>.4s, v<load_hi_312>.4s
    sub v<sub_333>.4s, v<load_hi_308>.4s, v<load_hi_312>.4s
    add v<add_336>.4s, v<load_hi_310>.4s, v<load_hi_314>.4s
    sub v<sub_337>.4s, v<load_hi_310>.4s, v<load_hi_314>.4s
    sqrdmulh v<column_quotient_339>.4s, v<sub_337>.4s, v<input_264>.s[3]
    mul v<column_product_338>.4s, v<sub_337>.4s, v<input_264>.s[2]
    mls v<column_product_338>.4s, v<column_quotient_339>.4s, v28.4s
    mul v<column_product_334>.4s, v<sub_333>.4s, v<load_hi_263>.s[2]
    sqrdmulh v<column_quotient_335>.4s, v<sub_333>.4s, v<load_hi_263>.s[3]
    mls v<column_product_334>.4s, v<column_quotient_335>.4s, v28.4s
    mul v<column_product_317>.4s, v<sub_316>.4s, v<load_hi_263>.s[0]
    sqrdmulh v<column_quotient_318>.4s, v<sub_316>.4s, v<load_hi_263>.s[1]
    sub v<sub_341>.4s, v<add_332>.4s, v<add_336>.4s
    add v<add_340>.4s, v<add_332>.4s, v<add_336>.4s
    sub v<sub_324>.4s, v<add_315>.4s, v<add_319>.4s
    add v<add_323>.4s, v<add_315>.4s, v<add_319>.4s
    mul v<column_product_321>.4s, v<sub_320>.4s, v<input_264>.s[0]
    sqrdmulh v<column_quotient_322>.4s, v<sub_320>.4s, v<input_264>.s[1]
    mul v<column_product_342>.4s, v<sub_341>.4s, v<load_lo_262>.s[2]
    sqrdmulh v<column_quotient_343>.4s, v<sub_341>.4s, v<load_lo_262>.s[3]
    mls v<column_product_317>.4s, v<column_quotient_318>.4s, v28.4s
    srshr v<reduce_quotient_327>.4s, v<add_323>.4s, #28
    mls v<column_product_321>.4s, v<column_quotient_322>.4s, v28.4s
    srshr v<reduce_quotient_344>.4s, v<add_340>.4s, #28
    mls v<column_product_342>.4s, v<column_quotient_343>.4s, v28.4s
    mul v<column_product_325>.4s, v<sub_324>.4s, v<load_lo_262>.s[0]
    sqrdmulh v<column_quotient_326>.4s, v<sub_324>.4s, v<load_lo_262>.s[1]
    mls v<column_product_325>.4s, v<column_quotient_326>.4s, v28.4s
    sub v<sub_346>.4s, v<column_product_334>.4s, v<column_product_338>.4s
    add v<add_345>.4s, v<column_product_334>.4s, v<column_product_338>.4s
    sub v<sub_329>.4s, v<column_product_317>.4s, v<column_product_321>.4s
    add v<add_328>.4s, v<column_product_317>.4s, v<column_product_321>.4s
    mls v<add_340>.4s, v<reduce_quotient_344>.4s, v28.4s
    mls v<add_323>.4s, v<reduce_quotient_327>.4s, v28.4s
    stp q<add_328>, q<add_345>, [x12, #352] // @slothy:writes=[ntt_x12_352,ntt_x12_368]
    mul v<column_product_347>.4s, v<sub_346>.4s, v<load_lo_262>.s[2]
    sqrdmulh v<column_quotient_331>.4s, v<sub_329>.4s, v<load_lo_262>.s[1]
    sqrdmulh v<column_quotient_348>.4s, v<sub_346>.4s, v<load_lo_262>.s[3]
    stp q<column_product_325>, q<column_product_342>, [x12, #224] // @slothy:writes=[ntt_x12_224,ntt_x12_240]
    stp q<add_323>, q<add_340>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    mul v<column_product_330>.4s, v<sub_329>.4s, v<load_lo_262>.s[0]
    mls v<column_product_330>.4s, v<column_quotient_331>.4s, v28.4s
    mls v<column_product_347>.4s, v<column_quotient_348>.4s, v28.4s
    stp q<column_product_330>, q<column_product_347>, [x12, #480] // @slothy:writes=[ntt_x12_480,ntt_x12_496]
slothy_zone27_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_010_short
    ret
.Lwntt_pair_dit_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone28_begin:
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    sqrdmulh v<column_quotient_35>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    mul v<column_product_17>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_18>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    mul v<column_product_34>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    mul v<column_product_30>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[2]
    add v<add_36>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    sub v<sub_37>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    mul v<column_product_13>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_14>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_31>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[3]
    add v<add_19>.4s, v<load_lo_8>.4s, v<column_product_17>.4s
    sub v<sub_20>.4s, v<load_lo_8>.4s, v<column_product_17>.4s
    srshr v<reduce_quotient_12>.4s, v<load_lo_4>.4s, #28
    mls v<load_lo_4>.4s, v<reduce_quotient_12>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<load_hi_5>.4s, #28
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    mul v<column_product_42>.4s, v<sub_37>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_43>.4s, v<sub_37>.4s, v<input_3>.s[3]
    mls v<load_hi_5>.4s, v<reduce_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_22>.4s, v<add_19>.4s, v<load_hi_2>.s[1]
    mul v<column_product_21>.4s, v<add_19>.4s, v<load_hi_2>.s[0]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_38>.4s, v<add_36>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<add_36>.4s, v<load_hi_2>.s[3]
    mul v<column_product_25>.4s, v<sub_20>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_26>.4s, v<sub_20>.4s, v<input_3>.s[1]
    sub v<sub_16>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    sub v<sub_33>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    add v<add_32>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    add v<add_44>.4s, v<sub_33>.4s, v<column_product_42>.4s
    sub v<sub_28>.4s, v<sub_16>.4s, v<column_product_25>.4s
    add v<add_40>.4s, v<add_32>.4s, v<column_product_38>.4s
    sub v<sub_24>.4s, v<add_15>.4s, v<column_product_21>.4s
    add v<add_23>.4s, v<add_15>.4s, v<column_product_21>.4s
    add v<add_27>.4s, v<sub_16>.4s, v<column_product_25>.4s
    sub v<sub_41>.4s, v<add_32>.4s, v<column_product_38>.4s
    sub v<sub_45>.4s, v<sub_33>.4s, v<column_product_42>.4s
    stp q<sub_28>, q<sub_45>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<add_27>, q<add_44>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<add_23>, q<add_40>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<sub_24>, q<sub_41>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    ldp q<load_lo_46>, q<load_hi_47>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    ldp q<load_lo_55>, q<load_hi_56>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    mul v<column_product_79>.4s, v<load_hi_56>.4s, v<load_lo_46>.s[2]
    sqrdmulh v<column_quotient_80>.4s, v<load_hi_56>.4s, v<load_lo_46>.s[3]
    sqrdmulh v<column_quotient_63>.4s, v<load_lo_55>.4s, v<load_lo_46>.s[1]
    mul v<column_product_62>.4s, v<load_lo_55>.4s, v<load_lo_46>.s[0]
    ldp q<load_lo_53>, q<load_hi_54>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_51>, q<load_hi_52>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    sqrdmulh v<column_quotient_59>.4s, v<load_lo_51>.4s, v<load_lo_46>.s[1]
    sqrdmulh v<column_quotient_76>.4s, v<load_hi_52>.4s, v<load_lo_46>.s[3]
    mul v<column_product_75>.4s, v<load_hi_52>.4s, v<load_lo_46>.s[2]
    mul v<column_product_58>.4s, v<load_lo_51>.4s, v<load_lo_46>.s[0]
    add v<add_81>.4s, v<load_hi_54>.4s, v<column_product_79>.4s
    sub v<sub_82>.4s, v<load_hi_54>.4s, v<column_product_79>.4s
    ldr q<input_48>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<column_product_75>.4s, v<column_quotient_76>.4s, v28.4s
    sub v<sub_65>.4s, v<load_lo_53>.4s, v<column_product_62>.4s
    add v<add_64>.4s, v<load_lo_53>.4s, v<column_product_62>.4s
    srshr v<reduce_quotient_74>.4s, v<load_hi_50>.4s, #28
    mls v<load_hi_50>.4s, v<reduce_quotient_74>.4s, v28.4s
    srshr v<reduce_quotient_57>.4s, v<load_lo_49>.4s, #28
    mls v<load_lo_49>.4s, v<reduce_quotient_57>.4s, v28.4s
    sqrdmulh v<column_quotient_67>.4s, v<add_64>.4s, v<load_hi_47>.s[1]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_84>.4s, v<add_81>.4s, v<load_hi_47>.s[3]
    mul v<column_product_83>.4s, v<add_81>.4s, v<load_hi_47>.s[2]
    mul v<column_product_66>.4s, v<add_64>.4s, v<load_hi_47>.s[0]
    sqrdmulh v<column_quotient_88>.4s, v<sub_82>.4s, v<input_48>.s[3]
    mul v<column_product_87>.4s, v<sub_82>.4s, v<input_48>.s[2]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    sqrdmulh v<column_quotient_71>.4s, v<sub_65>.4s, v<input_48>.s[1]
    mul v<column_product_70>.4s, v<sub_65>.4s, v<input_48>.s[0]
    add v<add_60>.4s, v<load_lo_49>.4s, v<column_product_58>.4s
    sub v<sub_61>.4s, v<load_lo_49>.4s, v<column_product_58>.4s
    add v<add_77>.4s, v<load_hi_50>.4s, v<column_product_75>.4s
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    sub v<sub_78>.4s, v<load_hi_50>.4s, v<column_product_75>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<column_product_70>.4s
    add v<add_89>.4s, v<sub_78>.4s, v<column_product_87>.4s
    add v<add_85>.4s, v<add_77>.4s, v<column_product_83>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<column_product_66>.4s
    add v<add_72>.4s, v<sub_61>.4s, v<column_product_70>.4s
    sub v<sub_86>.4s, v<add_77>.4s, v<column_product_83>.4s
    sub v<sub_90>.4s, v<sub_78>.4s, v<column_product_87>.4s
    add v<add_68>.4s, v<add_60>.4s, v<column_product_66>.4s
    stp q<add_68>, q<add_85>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<sub_69>, q<sub_86>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    stp q<sub_73>, q<sub_90>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<add_72>, q<add_89>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    ldp q<load_lo_91>, q<load_hi_92>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    ldp q<load_lo_100>, q<load_hi_101>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    mul v<column_product_107>.4s, v<load_lo_100>.4s, v<load_lo_91>.s[0]
    mul v<column_product_124>.4s, v<load_hi_101>.4s, v<load_lo_91>.s[2]
    sqrdmulh v<column_quotient_125>.4s, v<load_hi_101>.4s, v<load_lo_91>.s[3]
    sqrdmulh v<column_quotient_108>.4s, v<load_lo_100>.4s, v<load_lo_91>.s[1]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    ldp q<load_lo_94>, q<load_hi_95>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_96>, q<load_hi_97>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_98>, q<load_hi_99>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    mls v<column_product_124>.4s, v<column_quotient_125>.4s, v28.4s
    sub v<sub_110>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    mul v<column_product_103>.4s, v<load_lo_96>.4s, v<load_lo_91>.s[0]
    sqrdmulh v<column_quotient_104>.4s, v<load_lo_96>.4s, v<load_lo_91>.s[1]
    add v<add_109>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    ldr q<input_93>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    mls v<column_product_103>.4s, v<column_quotient_104>.4s, v28.4s
    srshr v<reduce_quotient_102>.4s, v<load_lo_94>.4s, #28
    mls v<load_lo_94>.4s, v<reduce_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_121>.4s, v<load_hi_97>.4s, v<load_lo_91>.s[3]
    mul v<column_product_120>.4s, v<load_hi_97>.4s, v<load_lo_91>.s[2]
    add v<add_126>.4s, v<load_hi_99>.4s, v<column_product_124>.4s
    sub v<sub_127>.4s, v<load_hi_99>.4s, v<column_product_124>.4s
    srshr v<reduce_quotient_119>.4s, v<load_hi_95>.4s, #28
    mls v<load_hi_95>.4s, v<reduce_quotient_119>.4s, v28.4s
    mul v<column_product_132>.4s, v<sub_127>.4s, v<input_93>.s[2]
    sqrdmulh v<column_quotient_133>.4s, v<sub_127>.4s, v<input_93>.s[3]
    mls v<column_product_120>.4s, v<column_quotient_121>.4s, v28.4s
    sqrdmulh v<column_quotient_116>.4s, v<sub_110>.4s, v<input_93>.s[1]
    mul v<column_product_115>.4s, v<sub_110>.4s, v<input_93>.s[0]
    sqrdmulh v<column_quotient_112>.4s, v<add_109>.4s, v<load_hi_92>.s[1]
    mul v<column_product_111>.4s, v<add_109>.4s, v<load_hi_92>.s[0]
    mls v<column_product_115>.4s, v<column_quotient_116>.4s, v28.4s
    mul v<column_product_128>.4s, v<add_126>.4s, v<load_hi_92>.s[2]
    sqrdmulh v<column_quotient_129>.4s, v<add_126>.4s, v<load_hi_92>.s[3]
    mls v<column_product_111>.4s, v<column_quotient_112>.4s, v28.4s
    sub v<sub_106>.4s, v<load_lo_94>.4s, v<column_product_103>.4s
    mls v<column_product_132>.4s, v<column_quotient_133>.4s, v28.4s
    add v<add_105>.4s, v<load_lo_94>.4s, v<column_product_103>.4s
    sub v<sub_123>.4s, v<load_hi_95>.4s, v<column_product_120>.4s
    add v<add_122>.4s, v<load_hi_95>.4s, v<column_product_120>.4s
    mls v<column_product_128>.4s, v<column_quotient_129>.4s, v28.4s
    add v<add_130>.4s, v<add_122>.4s, v<column_product_128>.4s
    sub v<sub_131>.4s, v<add_122>.4s, v<column_product_128>.4s
    sub v<sub_118>.4s, v<sub_106>.4s, v<column_product_115>.4s
    sub v<sub_114>.4s, v<add_105>.4s, v<column_product_111>.4s
    add v<add_117>.4s, v<sub_106>.4s, v<column_product_115>.4s
    add v<add_113>.4s, v<add_105>.4s, v<column_product_111>.4s
    sub v<sub_135>.4s, v<sub_123>.4s, v<column_product_132>.4s
    add v<add_134>.4s, v<sub_123>.4s, v<column_product_132>.4s
    stp q<add_113>, q<add_130>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<add_117>, q<add_134>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<sub_118>, q<sub_135>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<sub_114>, q<sub_131>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_136>, q<load_hi_137>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    ldp q<load_lo_145>, q<load_hi_146>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    mul v<column_product_169>.4s, v<load_hi_146>.4s, v<load_lo_136>.s[2]
    sqrdmulh v<column_quotient_170>.4s, v<load_hi_146>.4s, v<load_lo_136>.s[3]
    mul v<column_product_152>.4s, v<load_lo_145>.4s, v<load_lo_136>.s[0]
    sqrdmulh v<column_quotient_153>.4s, v<load_lo_145>.4s, v<load_lo_136>.s[1]
    mls v<column_product_152>.4s, v<column_quotient_153>.4s, v28.4s
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    ldp q<load_lo_143>, q<load_hi_144>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_141>, q<load_hi_142>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_139>, q<load_hi_140>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    srshr v<reduce_quotient_147>.4s, v<load_lo_139>.4s, #28
    sub v<sub_155>.4s, v<load_lo_143>.4s, v<column_product_152>.4s
    add v<add_154>.4s, v<load_lo_143>.4s, v<column_product_152>.4s
    sqrdmulh v<column_quotient_149>.4s, v<load_lo_141>.4s, v<load_lo_136>.s[1]
    mul v<column_product_148>.4s, v<load_lo_141>.4s, v<load_lo_136>.s[0]
    mls v<load_lo_139>.4s, v<reduce_quotient_147>.4s, v28.4s
    mul v<column_product_165>.4s, v<load_hi_142>.4s, v<load_lo_136>.s[2]
    sqrdmulh v<column_quotient_166>.4s, v<load_hi_142>.4s, v<load_lo_136>.s[3]
    sub v<sub_172>.4s, v<load_hi_144>.4s, v<column_product_169>.4s
    add v<add_171>.4s, v<load_hi_144>.4s, v<column_product_169>.4s
    ldr q<input_138>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    srshr v<reduce_quotient_164>.4s, v<load_hi_140>.4s, #28
    mls v<load_hi_140>.4s, v<reduce_quotient_164>.4s, v28.4s
    mul v<column_product_156>.4s, v<add_154>.4s, v<load_hi_137>.s[0]
    sqrdmulh v<column_quotient_157>.4s, v<add_154>.4s, v<load_hi_137>.s[1]
    mls v<column_product_148>.4s, v<column_quotient_149>.4s, v28.4s
    sqrdmulh v<column_quotient_161>.4s, v<sub_155>.4s, v<input_138>.s[1]
    mul v<column_product_160>.4s, v<sub_155>.4s, v<input_138>.s[0]
    mls v<column_product_160>.4s, v<column_quotient_161>.4s, v28.4s
    sqrdmulh v<column_quotient_178>.4s, v<sub_172>.4s, v<input_138>.s[3]
    mul v<column_product_177>.4s, v<sub_172>.4s, v<input_138>.s[2]
    sqrdmulh v<column_quotient_174>.4s, v<add_171>.4s, v<load_hi_137>.s[3]
    mul v<column_product_173>.4s, v<add_171>.4s, v<load_hi_137>.s[2]
    add v<add_167>.4s, v<load_hi_140>.4s, v<column_product_165>.4s
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    add v<add_150>.4s, v<load_lo_139>.4s, v<column_product_148>.4s
    mls v<column_product_156>.4s, v<column_quotient_157>.4s, v28.4s
    sub v<sub_151>.4s, v<load_lo_139>.4s, v<column_product_148>.4s
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    sub v<sub_168>.4s, v<load_hi_140>.4s, v<column_product_165>.4s
    add v<add_162>.4s, v<sub_151>.4s, v<column_product_160>.4s
    sub v<sub_176>.4s, v<add_167>.4s, v<column_product_173>.4s
    add v<add_179>.4s, v<sub_168>.4s, v<column_product_177>.4s
    sub v<sub_159>.4s, v<add_150>.4s, v<column_product_156>.4s
    sub v<sub_163>.4s, v<sub_151>.4s, v<column_product_160>.4s
    add v<add_158>.4s, v<add_150>.4s, v<column_product_156>.4s
    add v<add_175>.4s, v<add_167>.4s, v<column_product_173>.4s
    sub v<sub_180>.4s, v<sub_168>.4s, v<column_product_177>.4s
    stp q<sub_163>, q<sub_180>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    stp q<add_158>, q<add_175>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<sub_159>, q<sub_176>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<add_162>, q<add_179>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
slothy_zone28_end:
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_010_short
    ret
.Lwntt_pair_dif_100_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone29_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    add v<add_30>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sub v<sub_36>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    add v<add_35>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    sub v<sub_31>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    sub v<sub_18>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    mul v<column_product_19>.4s, v<sub_18>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_20>.4s, v<sub_18>.4s, v<input_3>.s[1]
    mls v<column_product_19>.4s, v<column_quotient_20>.4s, v28.4s
    srshr v<reduce_quotient_39>.4s, v<add_35>.4s, #28
    mls v<add_35>.4s, v<reduce_quotient_39>.4s, v28.4s
    srshr v<reduce_quotient_34>.4s, v<add_30>.4s, #28
    mls v<add_30>.4s, v<reduce_quotient_34>.4s, v28.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_3>.s[3]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    mul v<column_product_32>.4s, v<sub_31>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v<load_hi_2>.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    srshr v<reduce_quotient_21>.4s, v<add_17>.4s, #28
    mls v<add_17>.4s, v<reduce_quotient_21>.4s, v28.4s
    srshr v<reduce_quotient_16>.4s, v<add_12>.4s, #28
    mls v<add_12>.4s, v<reduce_quotient_16>.4s, v28.4s
    sub v<sub_41>.4s, v<add_30>.4s, v<add_35>.4s
    add v<add_40>.4s, v<add_30>.4s, v<add_35>.4s
    sub v<sub_45>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    add v<add_44>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    sub v<sub_23>.4s, v<add_12>.4s, v<add_17>.4s
    add v<add_22>.4s, v<add_12>.4s, v<add_17>.4s
    sub v<sub_27>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    add v<add_26>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    mul v<column_product_28>.4s, v<sub_27>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_29>.4s, v<sub_27>.4s, v<load_lo_1>.s[1]
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_46>.4s, v<sub_45>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_47>.4s, v<sub_45>.4s, v<load_lo_1>.s[3]
    mls v<column_product_46>.4s, v<column_quotient_47>.4s, v28.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<load_lo_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    stp q<column_product_24>, q<column_product_42>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<column_product_28>, q<column_product_46>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<add_22>, q<add_40>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<add_26>, q<add_44>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_54>, q<load_hi_55>, [x12, #384] // @slothy:reads=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_50>, q<load_hi_51>, [x12, #128] // @slothy:reads=[ntt_x12_128,ntt_x12_144]
    ldp q<load_lo_52>, q<load_hi_53>, [x12, #256] // @slothy:reads=[ntt_x12_256,ntt_x12_272]
    sub v<sub_57>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_56>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_74>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_75>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_80>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    add v<add_79>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    add v<add_61>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    sub v<sub_62>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    sqrdmulh v<column_quotient_77>.4s, v<sub_75>.4s, v<load_hi_2>.s[3]
    mul v<column_product_76>.4s, v<sub_75>.4s, v<load_hi_2>.s[2]
    mls v<column_product_76>.4s, v<column_quotient_77>.4s, v28.4s
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_80>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<input_3>.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_3>.s[1]
    mul v<column_product_58>.4s, v<sub_57>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<load_hi_2>.s[1]
    srshr v<reduce_quotient_78>.4s, v<add_74>.4s, #28
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    srshr v<reduce_quotient_65>.4s, v<add_61>.4s, #28
    mls v<add_74>.4s, v<reduce_quotient_78>.4s, v28.4s
    srshr v<reduce_quotient_60>.4s, v<add_56>.4s, #28
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    mls v<add_56>.4s, v<reduce_quotient_60>.4s, v28.4s
    mls v<add_61>.4s, v<reduce_quotient_65>.4s, v28.4s
    sub v<sub_67>.4s, v<add_56>.4s, v<add_61>.4s
    sub v<sub_89>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    sub v<sub_71>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    add v<add_70>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    sub v<sub_85>.4s, v<add_74>.4s, v<add_79>.4s
    add v<add_84>.4s, v<add_74>.4s, v<add_79>.4s
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_87>.4s, v<sub_85>.4s, v<load_lo_1>.s[3]
    add v<add_66>.4s, v<add_56>.4s, v<add_61>.4s
    mul v<column_product_72>.4s, v<sub_71>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_73>.4s, v<sub_71>.4s, v<load_lo_1>.s[1]
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    mul v<column_product_68>.4s, v<sub_67>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_69>.4s, v<sub_67>.4s, v<load_lo_1>.s[1]
    mls v<column_product_68>.4s, v<column_quotient_69>.4s, v28.4s
    sqrdmulh v<column_quotient_91>.4s, v<sub_89>.4s, v<load_lo_1>.s[3]
    mul v<column_product_90>.4s, v<sub_89>.4s, v<load_lo_1>.s[2]
    mls v<column_product_90>.4s, v<column_quotient_91>.4s, v28.4s
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    add v<add_88>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    stp q<add_66>, q<add_84>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    stp q<column_product_68>, q<column_product_86>, [x12, #128] // @slothy:writes=[ntt_x12_128,ntt_x12_144]
    stp q<add_70>, q<add_88>, [x12, #256] // @slothy:writes=[ntt_x12_256,ntt_x12_272]
    stp q<column_product_72>, q<column_product_90>, [x12, #384] // @slothy:writes=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_95>, q<load_hi_96>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_101>, q<load_hi_102>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_99>, q<load_hi_100>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    add v<add_126>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    sub v<sub_127>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    sub v<sub_109>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    add v<add_108>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    sub v<sub_104>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    ldp q<load_lo_92>, q<load_hi_93>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    add v<add_103>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    add v<add_121>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    ldr q<input_94>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    sub v<sub_122>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    mul v<column_product_128>.4s, v<sub_127>.4s, v<input_94>.s[2]
    sqrdmulh v<column_quotient_129>.4s, v<sub_127>.4s, v<input_94>.s[3]
    mls v<column_product_128>.4s, v<column_quotient_129>.4s, v28.4s
    srshr v<reduce_quotient_112>.4s, v<add_108>.4s, #28
    mls v<add_108>.4s, v<reduce_quotient_112>.4s, v28.4s
    srshr v<reduce_quotient_107>.4s, v<add_103>.4s, #28
    mls v<add_103>.4s, v<reduce_quotient_107>.4s, v28.4s
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_hi_93>.s[1]
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_hi_93>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    sqrdmulh v<column_quotient_111>.4s, v<sub_109>.4s, v<input_94>.s[1]
    mul v<column_product_110>.4s, v<sub_109>.4s, v<input_94>.s[0]
    mls v<column_product_110>.4s, v<column_quotient_111>.4s, v28.4s
    srshr v<reduce_quotient_125>.4s, v<add_121>.4s, #28
    mls v<add_121>.4s, v<reduce_quotient_125>.4s, v28.4s
    mul v<column_product_123>.4s, v<sub_122>.4s, v<load_hi_93>.s[2]
    sqrdmulh v<column_quotient_124>.4s, v<sub_122>.4s, v<load_hi_93>.s[3]
    mls v<column_product_123>.4s, v<column_quotient_124>.4s, v28.4s
    srshr v<reduce_quotient_130>.4s, v<add_126>.4s, #28
    mls v<add_126>.4s, v<reduce_quotient_130>.4s, v28.4s
    sub v<sub_114>.4s, v<add_103>.4s, v<add_108>.4s
    add v<add_113>.4s, v<add_103>.4s, v<add_108>.4s
    sub v<sub_132>.4s, v<add_121>.4s, v<add_126>.4s
    add v<add_131>.4s, v<add_121>.4s, v<add_126>.4s
    sub v<sub_118>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    add v<add_117>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    sub v<sub_136>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    add v<add_135>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    sqrdmulh v<column_quotient_116>.4s, v<sub_114>.4s, v<load_lo_92>.s[1]
    mul v<column_product_115>.4s, v<sub_114>.4s, v<load_lo_92>.s[0]
    mls v<column_product_115>.4s, v<column_quotient_116>.4s, v28.4s
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_lo_92>.s[3]
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_lo_92>.s[2]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    sqrdmulh v<column_quotient_134>.4s, v<sub_132>.4s, v<load_lo_92>.s[3]
    mul v<column_product_133>.4s, v<sub_132>.4s, v<load_lo_92>.s[2]
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    sqrdmulh v<column_quotient_120>.4s, v<sub_118>.4s, v<load_lo_92>.s[1]
    mul v<column_product_119>.4s, v<sub_118>.4s, v<load_lo_92>.s[0]
    mls v<column_product_119>.4s, v<column_quotient_120>.4s, v28.4s
    stp q<add_113>, q<add_131>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<column_product_119>, q<column_product_137>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<column_product_115>, q<column_product_133>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    stp q<add_117>, q<add_135>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_145>, q<load_hi_146>, [x12, #416] // @slothy:reads=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_141>, q<load_hi_142>, [x12, #160] // @slothy:reads=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_143>, q<load_hi_144>, [x12, #288] // @slothy:reads=[ntt_x12_288,ntt_x12_304]
    ldp q<load_lo_139>, q<load_hi_140>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sub v<sub_148>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    add v<add_147>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    sub v<sub_153>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    add v<add_152>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    sub v<sub_166>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    add v<add_165>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    sub v<sub_171>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    add v<add_170>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    srshr v<reduce_quotient_156>.4s, v<add_152>.4s, #28
    mls v<add_152>.4s, v<reduce_quotient_156>.4s, v28.4s
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_hi_93>.s[1]
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_hi_93>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_173>.4s, v<sub_171>.4s, v<input_94>.s[3]
    mul v<column_product_172>.4s, v<sub_171>.4s, v<input_94>.s[2]
    mls v<column_product_172>.4s, v<column_quotient_173>.4s, v28.4s
    srshr v<reduce_quotient_174>.4s, v<add_170>.4s, #28
    mls v<add_170>.4s, v<reduce_quotient_174>.4s, v28.4s
    sqrdmulh v<column_quotient_155>.4s, v<sub_153>.4s, v<input_94>.s[1]
    mul v<column_product_154>.4s, v<sub_153>.4s, v<input_94>.s[0]
    srshr v<reduce_quotient_151>.4s, v<add_147>.4s, #28
    mls v<column_product_154>.4s, v<column_quotient_155>.4s, v28.4s
    srshr v<reduce_quotient_169>.4s, v<add_165>.4s, #28
    mls v<add_165>.4s, v<reduce_quotient_169>.4s, v28.4s
    sqrdmulh v<column_quotient_168>.4s, v<sub_166>.4s, v<load_hi_93>.s[3]
    mul v<column_product_167>.4s, v<sub_166>.4s, v<load_hi_93>.s[2]
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    mls v<add_147>.4s, v<reduce_quotient_151>.4s, v28.4s
    sub v<sub_176>.4s, v<add_165>.4s, v<add_170>.4s
    sub v<sub_158>.4s, v<add_147>.4s, v<add_152>.4s
    sub v<sub_180>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    add v<add_179>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    sub v<sub_162>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    add v<add_161>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    sqrdmulh v<column_quotient_178>.4s, v<sub_176>.4s, v<load_lo_92>.s[3]
    mul v<column_product_177>.4s, v<sub_176>.4s, v<load_lo_92>.s[2]
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    sqrdmulh v<column_quotient_182>.4s, v<sub_180>.4s, v<load_lo_92>.s[3]
    mul v<column_product_181>.4s, v<sub_180>.4s, v<load_lo_92>.s[2]
    add v<add_175>.4s, v<add_165>.4s, v<add_170>.4s
    mul v<column_product_163>.4s, v<sub_162>.4s, v<load_lo_92>.s[0]
    sqrdmulh v<column_quotient_164>.4s, v<sub_162>.4s, v<load_lo_92>.s[1]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    mul v<column_product_159>.4s, v<sub_158>.4s, v<load_lo_92>.s[0]
    sqrdmulh v<column_quotient_160>.4s, v<sub_158>.4s, v<load_lo_92>.s[1]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    mls v<column_product_181>.4s, v<column_quotient_182>.4s, v28.4s
    add v<add_157>.4s, v<add_147>.4s, v<add_152>.4s
    stp q<column_product_159>, q<column_product_177>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
    stp q<column_product_163>, q<column_product_181>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    stp q<add_161>, q<add_179>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    stp q<add_157>, q<add_175>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    ldp q<load_lo_192>, q<load_hi_193>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_190>, q<load_hi_191>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_188>, q<load_hi_189>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    sub v<sub_195>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    ldp q<load_lo_183>, q<load_hi_184>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    add v<add_194>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    sub v<sub_218>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    add v<add_217>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    sub v<sub_200>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    sub v<sub_213>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    add v<add_212>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    add v<add_199>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    ldr q<input_185>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sqrdmulh v<column_quotient_215>.4s, v<sub_213>.4s, v<load_hi_184>.s[3]
    mul v<column_product_214>.4s, v<sub_213>.4s, v<load_hi_184>.s[2]
    mls v<column_product_214>.4s, v<column_quotient_215>.4s, v28.4s
    mul v<column_product_201>.4s, v<sub_200>.4s, v<input_185>.s[0]
    sqrdmulh v<column_quotient_202>.4s, v<sub_200>.4s, v<input_185>.s[1]
    mls v<column_product_201>.4s, v<column_quotient_202>.4s, v28.4s
    srshr v<reduce_quotient_221>.4s, v<add_217>.4s, #28
    mls v<add_217>.4s, v<reduce_quotient_221>.4s, v28.4s
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_184>.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    srshr v<reduce_quotient_203>.4s, v<add_199>.4s, #28
    mls v<add_199>.4s, v<reduce_quotient_203>.4s, v28.4s
    srshr v<reduce_quotient_198>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_198>.4s, v28.4s
    sqrdmulh v<column_quotient_220>.4s, v<sub_218>.4s, v<input_185>.s[3]
    mul v<column_product_219>.4s, v<sub_218>.4s, v<input_185>.s[2]
    mls v<column_product_219>.4s, v<column_quotient_220>.4s, v28.4s
    srshr v<reduce_quotient_216>.4s, v<add_212>.4s, #28
    mls v<add_212>.4s, v<reduce_quotient_216>.4s, v28.4s
    sub v<sub_205>.4s, v<add_194>.4s, v<add_199>.4s
    add v<add_204>.4s, v<add_194>.4s, v<add_199>.4s
    sub v<sub_227>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    add v<add_226>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    sub v<sub_209>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    add v<add_208>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    sub v<sub_223>.4s, v<add_212>.4s, v<add_217>.4s
    add v<add_222>.4s, v<add_212>.4s, v<add_217>.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<load_lo_183>.s[2]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<load_lo_183>.s[3]
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    mul v<column_product_210>.4s, v<sub_209>.4s, v<load_lo_183>.s[0]
    sqrdmulh v<column_quotient_211>.4s, v<sub_209>.4s, v<load_lo_183>.s[1]
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    sqrdmulh v<column_quotient_207>.4s, v<sub_205>.4s, v<load_lo_183>.s[1]
    mul v<column_product_206>.4s, v<sub_205>.4s, v<load_lo_183>.s[0]
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_183>.s[3]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_183>.s[2]
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    stp q<add_204>, q<add_222>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<column_product_206>, q<column_product_224>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<column_product_210>, q<column_product_228>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_208>, q<add_226>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_236>, q<load_hi_237>, [x12, #448] // @slothy:reads=[ntt_x12_448,ntt_x12_464]
    ldp q<load_lo_234>, q<load_hi_235>, [x12, #320] // @slothy:reads=[ntt_x12_320,ntt_x12_336]
    ldp q<load_lo_230>, q<load_hi_231>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_232>, q<load_hi_233>, [x12, #192] // @slothy:reads=[ntt_x12_192,ntt_x12_208]
    sub v<sub_257>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    add v<add_256>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    sub v<sub_239>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    add v<add_238>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    add v<add_261>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    sub v<sub_262>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    sub v<sub_244>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    add v<add_243>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<input_185>.s[3]
    mul v<column_product_263>.4s, v<sub_262>.4s, v<input_185>.s[2]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    mul v<column_product_258>.4s, v<sub_257>.4s, v<load_hi_184>.s[2]
    sqrdmulh v<column_quotient_259>.4s, v<sub_257>.4s, v<load_hi_184>.s[3]
    mls v<column_product_258>.4s, v<column_quotient_259>.4s, v28.4s
    mul v<column_product_240>.4s, v<sub_239>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<load_hi_184>.s[1]
    sqrdmulh v<column_quotient_246>.4s, v<sub_244>.4s, v<input_185>.s[1]
    mul v<column_product_245>.4s, v<sub_244>.4s, v<input_185>.s[0]
    srshr v<reduce_quotient_242>.4s, v<add_238>.4s, #28
    mls v<column_product_245>.4s, v<column_quotient_246>.4s, v28.4s
    srshr v<reduce_quotient_247>.4s, v<add_243>.4s, #28
    mls v<add_238>.4s, v<reduce_quotient_242>.4s, v28.4s
    srshr v<reduce_quotient_260>.4s, v<add_256>.4s, #28
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    srshr v<reduce_quotient_265>.4s, v<add_261>.4s, #28
    mls v<add_261>.4s, v<reduce_quotient_265>.4s, v28.4s
    mls v<add_256>.4s, v<reduce_quotient_260>.4s, v28.4s
    mls v<add_243>.4s, v<reduce_quotient_247>.4s, v28.4s
    sub v<sub_253>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    sub v<sub_267>.4s, v<add_256>.4s, v<add_261>.4s
    sub v<sub_271>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    add v<add_266>.4s, v<add_256>.4s, v<add_261>.4s
    sub v<sub_249>.4s, v<add_238>.4s, v<add_243>.4s
    add v<add_248>.4s, v<add_238>.4s, v<add_243>.4s
    sqrdmulh v<column_quotient_269>.4s, v<sub_267>.4s, v<load_lo_183>.s[3]
    mul v<column_product_268>.4s, v<sub_267>.4s, v<load_lo_183>.s[2]
    mls v<column_product_268>.4s, v<column_quotient_269>.4s, v28.4s
    sqrdmulh v<column_quotient_255>.4s, v<sub_253>.4s, v<load_lo_183>.s[1]
    mul v<column_product_254>.4s, v<sub_253>.4s, v<load_lo_183>.s[0]
    add v<add_252>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    mul v<column_product_272>.4s, v<sub_271>.4s, v<load_lo_183>.s[2]
    sqrdmulh v<column_quotient_273>.4s, v<sub_271>.4s, v<load_lo_183>.s[3]
    mls v<column_product_272>.4s, v<column_quotient_273>.4s, v28.4s
    mul v<column_product_250>.4s, v<sub_249>.4s, v<load_lo_183>.s[0]
    sqrdmulh v<column_quotient_251>.4s, v<sub_249>.4s, v<load_lo_183>.s[1]
    add v<add_270>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    mls v<column_product_250>.4s, v<column_quotient_251>.4s, v28.4s
    mls v<column_product_254>.4s, v<column_quotient_255>.4s, v28.4s
    stp q<column_product_254>, q<column_product_272>, [x12, #448] // @slothy:writes=[ntt_x12_448,ntt_x12_464]
    stp q<column_product_250>, q<column_product_268>, [x12, #192] // @slothy:writes=[ntt_x12_192,ntt_x12_208]
    stp q<add_252>, q<add_270>, [x12, #320] // @slothy:writes=[ntt_x12_320,ntt_x12_336]
    stp q<add_248>, q<add_266>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_281>, q<load_hi_282>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_279>, q<load_hi_280>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_283>, q<load_hi_284>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_277>, q<load_hi_278>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    sub v<sub_291>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    add v<add_290>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    ldp q<load_lo_274>, q<load_hi_275>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    add v<add_285>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    sub v<sub_304>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    sub v<sub_286>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    ldr q<input_276>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    add v<add_303>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    sub v<sub_309>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    add v<add_308>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    srshr v<reduce_quotient_294>.4s, v<add_290>.4s, #28
    mls v<add_290>.4s, v<reduce_quotient_294>.4s, v28.4s
    srshr v<reduce_quotient_307>.4s, v<add_303>.4s, #28
    mls v<add_303>.4s, v<reduce_quotient_307>.4s, v28.4s
    mul v<column_product_310>.4s, v<sub_309>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_311>.4s, v<sub_309>.4s, v<input_276>.s[3]
    mls v<column_product_310>.4s, v<column_quotient_311>.4s, v28.4s
    mul v<column_product_305>.4s, v<sub_304>.4s, v<load_hi_275>.s[2]
    sqrdmulh v<column_quotient_306>.4s, v<sub_304>.4s, v<load_hi_275>.s[3]
    mls v<column_product_305>.4s, v<column_quotient_306>.4s, v28.4s
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_hi_275>.s[1]
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    srshr v<reduce_quotient_289>.4s, v<add_285>.4s, #28
    mls v<add_285>.4s, v<reduce_quotient_289>.4s, v28.4s
    sqrdmulh v<column_quotient_293>.4s, v<sub_291>.4s, v<input_276>.s[1]
    mul v<column_product_292>.4s, v<sub_291>.4s, v<input_276>.s[0]
    mls v<column_product_292>.4s, v<column_quotient_293>.4s, v28.4s
    srshr v<reduce_quotient_312>.4s, v<add_308>.4s, #28
    mls v<add_308>.4s, v<reduce_quotient_312>.4s, v28.4s
    sub v<sub_296>.4s, v<add_285>.4s, v<add_290>.4s
    add v<add_295>.4s, v<add_285>.4s, v<add_290>.4s
    sub v<sub_314>.4s, v<add_303>.4s, v<add_308>.4s
    add v<add_313>.4s, v<add_303>.4s, v<add_308>.4s
    sub v<sub_300>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    add v<add_299>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    sub v<sub_318>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    add v<add_317>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    mul v<column_product_301>.4s, v<sub_300>.4s, v<load_lo_274>.s[0]
    sqrdmulh v<column_quotient_302>.4s, v<sub_300>.4s, v<load_lo_274>.s[1]
    mls v<column_product_301>.4s, v<column_quotient_302>.4s, v28.4s
    sqrdmulh v<column_quotient_298>.4s, v<sub_296>.4s, v<load_lo_274>.s[1]
    mul v<column_product_297>.4s, v<sub_296>.4s, v<load_lo_274>.s[0]
    mls v<column_product_297>.4s, v<column_quotient_298>.4s, v28.4s
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_lo_274>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_lo_274>.s[2]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_274>.s[3]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    stp q<add_295>, q<add_313>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<add_299>, q<add_317>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<column_product_297>, q<column_product_315>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<column_product_301>, q<column_product_319>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_325>, q<load_hi_326>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
    ldp q<load_lo_321>, q<load_hi_322>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    ldp q<load_lo_327>, q<load_hi_328>, [x12, #480] // @slothy:reads=[ntt_x12_480,ntt_x12_496]
    ldp q<load_lo_323>, q<load_hi_324>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    add v<add_334>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    sub v<sub_335>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    add v<add_347>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    sub v<sub_348>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    add v<add_329>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    sub v<sub_330>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    sub v<sub_353>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    add v<add_352>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    srshr v<reduce_quotient_356>.4s, v<add_352>.4s, #28
    mls v<add_352>.4s, v<reduce_quotient_356>.4s, v28.4s
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_hi_275>.s[1]
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    srshr v<reduce_quotient_338>.4s, v<add_334>.4s, #28
    mls v<add_334>.4s, v<reduce_quotient_338>.4s, v28.4s
    mul v<column_product_354>.4s, v<sub_353>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_355>.4s, v<sub_353>.4s, v<input_276>.s[3]
    mls v<column_product_354>.4s, v<column_quotient_355>.4s, v28.4s
    sqrdmulh v<column_quotient_350>.4s, v<sub_348>.4s, v<load_hi_275>.s[3]
    mul v<column_product_349>.4s, v<sub_348>.4s, v<load_hi_275>.s[2]
    mul v<column_product_336>.4s, v<sub_335>.4s, v<input_276>.s[0]
    sqrdmulh v<column_quotient_337>.4s, v<sub_335>.4s, v<input_276>.s[1]
    srshr v<reduce_quotient_333>.4s, v<add_329>.4s, #28
    mls v<add_329>.4s, v<reduce_quotient_333>.4s, v28.4s
    srshr v<reduce_quotient_351>.4s, v<add_347>.4s, #28
    mls v<add_347>.4s, v<reduce_quotient_351>.4s, v28.4s
    mls v<column_product_336>.4s, v<column_quotient_337>.4s, v28.4s
    mls v<column_product_349>.4s, v<column_quotient_350>.4s, v28.4s
    add v<add_343>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    add v<add_339>.4s, v<add_329>.4s, v<add_334>.4s
    sub v<sub_362>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    sub v<sub_340>.4s, v<add_329>.4s, v<add_334>.4s
    sub v<sub_344>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    add v<add_357>.4s, v<add_347>.4s, v<add_352>.4s
    add v<add_361>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    sub v<sub_358>.4s, v<add_347>.4s, v<add_352>.4s
    sqrdmulh v<column_quotient_346>.4s, v<sub_344>.4s, v<load_lo_274>.s[1]
    sqrdmulh v<column_quotient_360>.4s, v<sub_358>.4s, v<load_lo_274>.s[3]
    stp q<add_343>, q<add_361>, [x12, #352] // @slothy:writes=[ntt_x12_352,ntt_x12_368]
    sqrdmulh v<column_quotient_342>.4s, v<sub_340>.4s, v<load_lo_274>.s[1]
    mul v<column_product_341>.4s, v<sub_340>.4s, v<load_lo_274>.s[0]
    mul v<column_product_359>.4s, v<sub_358>.4s, v<load_lo_274>.s[2]
    mul v<column_product_345>.4s, v<sub_344>.4s, v<load_lo_274>.s[0]
    mul v<column_product_363>.4s, v<sub_362>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_364>.4s, v<sub_362>.4s, v<load_lo_274>.s[3]
    stp q<add_339>, q<add_357>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    mls v<column_product_359>.4s, v<column_quotient_360>.4s, v28.4s
    mls v<column_product_341>.4s, v<column_quotient_342>.4s, v28.4s
    mls v<column_product_363>.4s, v<column_quotient_364>.4s, v28.4s
    mls v<column_product_345>.4s, v<column_quotient_346>.4s, v28.4s
    stp q<column_product_341>, q<column_product_359>, [x12, #224] // @slothy:writes=[ntt_x12_224,ntt_x12_240]
    stp q<column_product_345>, q<column_product_363>, [x12, #480] // @slothy:writes=[ntt_x12_480,ntt_x12_496]
slothy_zone29_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_short
    ret
.Lwntt_restore_gprs:
    add sp, sp, #12, lsl #12
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    ldp d8, d9, [sp], #64
    ret
.size mul65536, .-mul65536

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word 7655905, 7655905, 7655905, 7655905
    .word 122524393, 122524393, 122524393, 122524393
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117962872, 117962872, 117962872, 117962872
    .word 194669848, 194669848, 194669848, 194669848
    .word 3115478172, 3115478172, 3115478172, 3115478172
    .word -12451778, -12451778, -12451778, -12451778
.Lwntt_f0_512:
    .word 1, 8
    .word 71064168, 568652173
    .word 39593842, 316828085
    .word -64217206, -513863101
    .word -102773617, -822389712
    .word -37051834, -296487055
    .word 49823188, 398682837
    .word 120936039, 967724569
    .word -47600907, -380900248
    .word 2419351, 19359534
    .word 122985686, 984125749
    .word -21625356, -173045095
    .word -51997749, -416083573
    .word 83853696, 670993382
    .word 66112528, 529029380
    .word 87844233, 702925474
    .word -90670588, -725541836
    .word -133081916, -1064915313
    .word 111284191, 890490930
    .word 53818192, 430650674
    .word -73825164, -590745535
    .word 9757140, 78076181
    .word -34809444, -278543555
    .word 132703565, 1061887766
    .word -133035932, -1064547351
    .word -14542514, -116368522
    .word 115504656, 924262895
    .word 104784816, 838483233
    .word 62061822, 496615818
    .word 54284329, 434380680
    .word 128164980, 1025570220
    .word 96648403, 773376034
    .word -69574326, -556730526
    .word -6576175, -52622247
    .word 119224607, 954029770
    .word -47751177, -382102701
    .word -102579498, -820836380
    .word 117496916, 940204867
    .word 120670867, 965602675
    .word 123954975, 991881955
    .word -7802111, -62432130
    .word 119707826, 957896466
    .word -33165861, -265391680
    .word 34119889, 273025768
    .word -47713731, -381803060
    .word 78488715, 628063053
    .word 4690923, 37536548
    .word 37667151, 301410793
    .word 87759933, 702250909
    .word 21713495, 173750379
    .word 91114882, 729097055
    .word 63703579, 509753082
    .word 83571649, 668736455
    .word 106640438, 853331834
    .word -95727610, -766007891
    .word -106338196, -850913307
    .word -46265048, -370210766
    .word -123185272, -985722827
    .word -41084242, -328754197
    .word 96142103, 769324645
    .word -39264098, -314189489
    .word 59208162, 473780963
    .word 6323336, 50599041
    .word -9446767, -75592591
    .word -84873119, -679150758
    .word 68136911, 545228398
    .word -124918999, -999596030
    .word 39153512, 313304585
    .word -84893967, -679317582
    .word -75673633, -605536898
    .word -71460019, -571819754
    .word -58071669, -464686799
    .word -125976015, -1008054223
    .word 12328961, 98655774
    .word 74680748, 597591878
    .word 2795054, 22365892
    .word 94135184, 753265372
    .word 27244461, 218008912
    .word 75324254, 602741183
    .word -13250338, -106028589
    .word -71274504, -570335272
    .word 7055647, 56458960
    .word 109254766, 874251565
    .word -33479018, -267897548
    .word 99790517, 798519084
    .word 90597117, 724953924
    .word 114407843, 915486248
    .word 19493867, 155989019
    .word 105312654, 842706968
    .word 98142515, 785331848
    .word -118939950, -951751958
    .word 41086336, 328770953
    .word 35289455, 282384580
    .word 22463657, 179753140
    .word -76707105, -613806693
    .word 18399308, 147230408
    .word -18186460, -145527209
    .word 18729522, 149872765
    .word 99093252, 792939602
    .word 13860432, 110910533
    .word -72061017, -576628912
    .word -18203709, -145665234
    .word -121675103, -973638525
    .word -122008382, -976305408
    .word 133782759, 1070523426
    .word 86730411, 694012722
    .word 100099056, 800987999
    .word 67012048, 536227297
    .word -108349160, -867004948
    .word -10130658, -81065055
    .word -47317233, -378630302
    .word -84143174, -673309772
    .word 48587502, 388794935
    .word -91452641, -731799787
    .word 111341228, 890947337
    .word -118518376, -948378542
    .word -92744225, -742134983
    .word -34339674, -274784477
    .word 70582130, 564794927
    .word -47994339, -384048472
    .word 131414476, 1051572536
    .word -97765534, -782315264
    .word -67307067, -538588025
    .word -113201512, -905833243
    .word -124730815, -998090191
    .word 37011073, 296160888
    .word 88552238, 708590897
    .word -28824907, -230655568
    .word -75074761, -600744752
    .word -101483624, -812067248
    .word 29274521, 234253358
    .word -66148505, -529317266
    .word -3179002, -25438226
    .word 130557622, 1044716030
    .word 78852289, 630972356
    .word 42733001, 341947490
    .word -33383981, -267137066
    .word 27692847, 221596876
    .word -112472991, -900003652
    .word 104174682, 833600969
    .word 46529833, 372329563
    .word 91898237, 735365426
    .word 25574347, 204644737
    .word 69161747, 553429088
    .word 105446074, 843774589
    .word -29871855, -239033197
    .word -102065274, -816721584
    .word -108810259, -870694641
    .word 72052889, 576563873
    .word -59283803, -474386239
    .word 78462606, 627854130
    .word 99962405, 799894524
    .word 42982065, 343940489
    .word -40475021, -323879239
    .word -92760331, -742263862
    .word 3883583, 31076251
    .word 19095174, 152798696
    .word -63350037, -506924055
    .word 97617150, 781127902
    .word 72738487, 582049996
    .word -93509205, -748256317
    .word -80159028, -641428820
    .word 70982951, 568002278
    .word -15417588, -123370823
    .word 119480423, 956076798
    .word -74998629, -600135547
    .word 86517113, 692305921
    .word 56700993, 453718713
    .word 112745081, 902180904
    .word -39141691, -313209994
    .word -131798756, -1054647526
    .word 77337691, 618852613
    .word -89995519, -720139965
    .word 81777479, 654379590
    .word 115957373, 927885515
    .word -124400208, -995444689
    .word -96332896, -770851361
    .word 78607636, 629014654
    .word 57801361, 462523807
    .word 26687688, 213553640
    .word 47877183, 383110996
    .word -85021501, -680338104
    .word -52673254, -421488933
    .word 15927889, 127454228
    .word -25800822, -206456980
    .word 85922744, 687549808
    .word -76642651, -613290935
    .word 118841873, 950967150
    .word 33727019, 269882040
    .word 32225581, 257867603
    .word 103143177, 825346914
    .word 98878775, 791223367
    .word -82776351, -662372518
    .word -11101448, -88833271
    .word 82771912, 662336997
    .word -108083129, -864876180
    .word -57538295, -460418765
    .word -108965460, -871936552
    .word 40758458, 326147289
    .word 71295013, 570499384
    .word -69075086, -552735631
    .word 101839787, 814917247
    .word -105996489, -848178984
    .word -106542036, -852544426
    .word 36955649, 295717388
    .word 25065602, 200573783
    .word -17079898, -136672551
    .word -22541719, -180377789
    .word -128108241, -1025116197
    .word 23486645, 187939043
    .word 59966873, 479852134
    .word 44942358, 359626662
    .word 18533839, 148306919
    .word -94666956, -757520587
    .word 11695616, 93587776
    .word -9720223, -77780773
    .word -73648196, -589329445
    .word 10571783, 84594917
    .word -62045777, -496487427
    .word -133503098, -1068285592
    .word -76573097, -612734367
    .word 78777967, 630377634
    .word -68315815, -546659980
    .word -50725340, -405901816
    .word 88202115, 705789229
    .word -116401819, -931441951
    .word 126821849, 1014822548
    .word 55721255, 445878895
    .word 129001811, 1032266502
    .word -100484142, -804069439
    .word 66003795, 528159303
    .word -25569479, -204605784
    .word -57620092, -461073301
    .word -52226496, -417913996
    .word 71471012, 571907720
    .word 41630462, 333125024
    .word 85069259, 680720261
    .word 129187632, 1033753433
    .word -27685019, -221534237
    .word 71933862, 575611424
    .word -130838261, -1046961690
    .word -81956368, -655811052
    .word -30748955, -246051710
    .word 40553702, 324508841
    .word 5258704, 42079905
    .word 41155851, 329327209
    .word -92577793, -740803201
    .word -13519489, -108182323
    .word -70516281, -564268007
    .word -13919506, -111383241
    .word -130295133, -1042615605
    .word -104557084, -836660932
    .word 11699091, 93615583
    .word 37936257, 303564167
    .word 109553202, 876639636
    .word -128814716, -1030769377
.Lwntt_f0_256:
    .word 1, 8
    .word 39593842, 316828085
    .word -102773617, -822389712
    .word 49823188, 398682837
    .word -47600907, -380900248
    .word 122985686, 984125749
    .word -51997749, -416083573
    .word 66112528, 529029380
    .word -90670588, -725541836
    .word 111284191, 890490930
    .word -73825164, -590745535
    .word -34809444, -278543555
    .word -133035932, -1064547351
    .word 115504656, 924262895
    .word 62061822, 496615818
    .word 128164980, 1025570220
    .word -69574326, -556730526
    .word 119224607, 954029770
    .word -102579498, -820836380
    .word 120670867, 965602675
    .word -7802111, -62432130
    .word -33165861, -265391680
    .word -47713731, -381803060
    .word 4690923, 37536548
    .word 87759933, 702250909
    .word 91114882, 729097055
    .word 83571649, 668736455
    .word -95727610, -766007891
    .word -46265048, -370210766
    .word -41084242, -328754197
    .word -39264098, -314189489
    .word 6323336, 50599041
    .word -84873119, -679150758
    .word -124918999, -999596030
    .word -84893967, -679317582
    .word -71460019, -571819754
    .word -125976015, -1008054223
    .word 74680748, 597591878
    .word 94135184, 753265372
    .word 75324254, 602741183
    .word -71274504, -570335272
    .word 109254766, 874251565
    .word 99790517, 798519084
    .word 114407843, 915486248
    .word 105312654, 842706968
    .word -118939950, -951751958
    .word 35289455, 282384580
    .word -76707105, -613806693
    .word -18186460, -145527209
    .word 99093252, 792939602
    .word -72061017, -576628912
    .word -121675103, -973638525
    .word 133782759, 1070523426
    .word 100099056, 800987999
    .word -108349160, -867004948
    .word -47317233, -378630302
    .word 48587502, 388794935
    .word 111341228, 890947337
    .word -92744225, -742134983
    .word 70582130, 564794927
    .word 131414476, 1051572536
    .word -67307067, -538588025
    .word -124730815, -998090191
    .word 88552238, 708590897
    .word -75074761, -600744752
    .word 29274521, 234253358
    .word -3179002, -25438226
    .word 78852289, 630972356
    .word -33383981, -267137066
    .word -112472991, -900003652
    .word 46529833, 372329563
    .word 25574347, 204644737
    .word 105446074, 843774589
    .word -102065274, -816721584
    .word 72052889, 576563873
    .word 78462606, 627854130
    .word 42982065, 343940489
    .word -92760331, -742263862
    .word 19095174, 152798696
    .word 97617150, 781127902
    .word -93509205, -748256317
    .word 70982951, 568002278
    .word 119480423, 956076798
    .word 86517113, 692305921
    .word 112745081, 902180904
    .word -131798756, -1054647526
    .word -89995519, -720139965
    .word 115957373, 927885515
    .word -96332896, -770851361
    .word 57801361, 462523807
    .word 47877183, 383110996
    .word -52673254, -421488933
    .word -25800822, -206456980
    .word -76642651, -613290935
    .word 33727019, 269882040
    .word 103143177, 825346914
    .word -82776351, -662372518
    .word 82771912, 662336997
    .word -57538295, -460418765
    .word 40758458, 326147289
    .word -69075086, -552735631
    .word -105996489, -848178984
    .word 36955649, 295717388
    .word -17079898, -136672551
    .word -128108241, -1025116197
    .word 59966873, 479852134
    .word 18533839, 148306919
    .word 11695616, 93587776
    .word -73648196, -589329445
    .word -62045777, -496487427
    .word -76573097, -612734367
    .word -68315815, -546659980
    .word 88202115, 705789229
    .word 126821849, 1014822548
    .word 129001811, 1032266502
    .word 66003795, 528159303
    .word -57620092, -461073301
    .word 71471012, 571907720
    .word 85069259, 680720261
    .word -27685019, -221534237
    .word -130838261, -1046961690
    .word -30748955, -246051710
    .word 5258704, 42079905
    .word -92577793, -740803201
    .word -70516281, -564268007
    .word -130295133, -1042615605
    .word 11699091, 93615583
    .word 109553202, 876639636
.Lwntt_f0_8:
    .word 1, 8
    .word -84873119, -679150758
    .word -75074761, -600744752
    .word -82776351, -662372518
.Lwntt_f0_pair512:
    .word 1, 8, -75074761, -600744752, 1, 8
    .word 71064168, 568652173, -101483624, -812067248, 39593842, 316828085
    .word 39593842, 316828085, 29274521, 234253358, -102773617, -822389712
    .word -64217206, -513863101, -66148505, -529317266, 49823188, 398682837
    .word -102773617, -822389712, -3179002, -25438226, -47600907, -380900248
    .word -37051834, -296487055, 130557622, 1044716030, 122985686, 984125749
    .word 49823188, 398682837, 78852289, 630972356, -51997749, -416083573
    .word 120936039, 967724569, 42733001, 341947490, 66112528, 529029380
    .word -47600907, -380900248, -33383981, -267137066, -90670588, -725541836
    .word 2419351, 19359534, 27692847, 221596876, 111284191, 890490930
    .word 122985686, 984125749, -112472991, -900003652, -73825164, -590745535
    .word -21625356, -173045095, 104174682, 833600969, -34809444, -278543555
    .word -51997749, -416083573, 46529833, 372329563, -133035932, -1064547351
    .word 83853696, 670993382, 91898237, 735365426, 115504656, 924262895
    .word 66112528, 529029380, 25574347, 204644737, 62061822, 496615818
    .word 87844233, 702925474, 69161747, 553429088, 128164980, 1025570220
    .word -90670588, -725541836, 105446074, 843774589, -69574326, -556730526
    .word -133081916, -1064915313, -29871855, -239033197, 119224607, 954029770
    .word 111284191, 890490930, -102065274, -816721584, -102579498, -820836380
    .word 53818192, 430650674, -108810259, -870694641, 120670867, 965602675
    .word -73825164, -590745535, 72052889, 576563873, -7802111, -62432130
    .word 9757140, 78076181, -59283803, -474386239, -33165861, -265391680
    .word -34809444, -278543555, 78462606, 627854130, -47713731, -381803060
    .word 132703565, 1061887766, 99962405, 799894524, 4690923, 37536548
    .word -133035932, -1064547351, 42982065, 343940489, 87759933, 702250909
    .word -14542514, -116368522, -40475021, -323879239, 91114882, 729097055
    .word 115504656, 924262895, -92760331, -742263862, 83571649, 668736455
    .word 104784816, 838483233, 3883583, 31076251, -95727610, -766007891
    .word 62061822, 496615818, 19095174, 152798696, -46265048, -370210766
    .word 54284329, 434380680, -63350037, -506924055, -41084242, -328754197
    .word 128164980, 1025570220, 97617150, 781127902, -39264098, -314189489
    .word 96648403, 773376034, 72738487, 582049996, 6323336, 50599041
    .word -69574326, -556730526, -93509205, -748256317, -84873119, -679150758
    .word -6576175, -52622247, -80159028, -641428820, -124918999, -999596030
    .word 119224607, 954029770, 70982951, 568002278, -84893967, -679317582
    .word -47751177, -382102701, -15417588, -123370823, -71460019, -571819754
    .word -102579498, -820836380, 119480423, 956076798, -125976015, -1008054223
    .word 117496916, 940204867, -74998629, -600135547, 74680748, 597591878
    .word 120670867, 965602675, 86517113, 692305921, 94135184, 753265372
    .word 123954975, 991881955, 56700993, 453718713, 75324254, 602741183
    .word -7802111, -62432130, 112745081, 902180904, -71274504, -570335272
    .word 119707826, 957896466, -39141691, -313209994, 109254766, 874251565
    .word -33165861, -265391680, -131798756, -1054647526, 99790517, 798519084
    .word 34119889, 273025768, 77337691, 618852613, 114407843, 915486248
    .word -47713731, -381803060, -89995519, -720139965, 105312654, 842706968
    .word 78488715, 628063053, 81777479, 654379590, -118939950, -951751958
    .word 4690923, 37536548, 115957373, 927885515, 35289455, 282384580
    .word 37667151, 301410793, -124400208, -995444689, -76707105, -613806693
    .word 87759933, 702250909, -96332896, -770851361, -18186460, -145527209
    .word 21713495, 173750379, 78607636, 629014654, 99093252, 792939602
    .word 91114882, 729097055, 57801361, 462523807, -72061017, -576628912
    .word 63703579, 509753082, 26687688, 213553640, -121675103, -973638525
    .word 83571649, 668736455, 47877183, 383110996, 133782759, 1070523426
    .word 106640438, 853331834, -85021501, -680338104, 100099056, 800987999
    .word -95727610, -766007891, -52673254, -421488933, -108349160, -867004948
    .word -106338196, -850913307, 15927889, 127454228, -47317233, -378630302
    .word -46265048, -370210766, -25800822, -206456980, 48587502, 388794935
    .word -123185272, -985722827, 85922744, 687549808, 111341228, 890947337
    .word -41084242, -328754197, -76642651, -613290935, -92744225, -742134983
    .word 96142103, 769324645, 118841873, 950967150, 70582130, 564794927
    .word -39264098, -314189489, 33727019, 269882040, 131414476, 1051572536
    .word 59208162, 473780963, 32225581, 257867603, -67307067, -538588025
    .word 6323336, 50599041, 103143177, 825346914, -124730815, -998090191
    .word -9446767, -75592591, 98878775, 791223367, 88552238, 708590897
    .word -84873119, -679150758, -82776351, -662372518, -75074761, -600744752
    .word 68136911, 545228398, -11101448, -88833271, 29274521, 234253358
    .word -124918999, -999596030, 82771912, 662336997, -3179002, -25438226
    .word 39153512, 313304585, -108083129, -864876180, 78852289, 630972356
    .word -84893967, -679317582, -57538295, -460418765, -33383981, -267137066
    .word -75673633, -605536898, -108965460, -871936552, -112472991, -900003652
    .word -71460019, -571819754, 40758458, 326147289, 46529833, 372329563
    .word -58071669, -464686799, 71295013, 570499384, 25574347, 204644737
    .word -125976015, -1008054223, -69075086, -552735631, 105446074, 843774589
    .word 12328961, 98655774, 101839787, 814917247, -102065274, -816721584
    .word 74680748, 597591878, -105996489, -848178984, 72052889, 576563873
    .word 2795054, 22365892, -106542036, -852544426, 78462606, 627854130
    .word 94135184, 753265372, 36955649, 295717388, 42982065, 343940489
    .word 27244461, 218008912, 25065602, 200573783, -92760331, -742263862
    .word 75324254, 602741183, -17079898, -136672551, 19095174, 152798696
    .word -13250338, -106028589, -22541719, -180377789, 97617150, 781127902
    .word -71274504, -570335272, -128108241, -1025116197, -93509205, -748256317
    .word 7055647, 56458960, 23486645, 187939043, 70982951, 568002278
    .word 109254766, 874251565, 59966873, 479852134, 119480423, 956076798
    .word -33479018, -267897548, 44942358, 359626662, 86517113, 692305921
    .word 99790517, 798519084, 18533839, 148306919, 112745081, 902180904
    .word 90597117, 724953924, -94666956, -757520587, -131798756, -1054647526
    .word 114407843, 915486248, 11695616, 93587776, -89995519, -720139965
    .word 19493867, 155989019, -9720223, -77780773, 115957373, 927885515
    .word 105312654, 842706968, -73648196, -589329445, -96332896, -770851361
    .word 98142515, 785331848, 10571783, 84594917, 57801361, 462523807
    .word -118939950, -951751958, -62045777, -496487427, 47877183, 383110996
    .word 41086336, 328770953, -133503098, -1068285592, -52673254, -421488933
    .word 35289455, 282384580, -76573097, -612734367, -25800822, -206456980
    .word 22463657, 179753140, 78777967, 630377634, -76642651, -613290935
    .word -76707105, -613806693, -68315815, -546659980, 33727019, 269882040
    .word 18399308, 147230408, -50725340, -405901816, 103143177, 825346914
    .word -18186460, -145527209, 88202115, 705789229, -82776351, -662372518
    .word 18729522, 149872765, -116401819, -931441951, 82771912, 662336997
    .word 99093252, 792939602, 126821849, 1014822548, -57538295, -460418765
    .word 13860432, 110910533, 55721255, 445878895, 40758458, 326147289
    .word -72061017, -576628912, 129001811, 1032266502, -69075086, -552735631
    .word -18203709, -145665234, -100484142, -804069439, -105996489, -848178984
    .word -121675103, -973638525, 66003795, 528159303, 36955649, 295717388
    .word -122008382, -976305408, -25569479, -204605784, -17079898, -136672551
    .word 133782759, 1070523426, -57620092, -461073301, -128108241, -1025116197
    .word 86730411, 694012722, -52226496, -417913996, 59966873, 479852134
    .word 100099056, 800987999, 71471012, 571907720, 18533839, 148306919
    .word 67012048, 536227297, 41630462, 333125024, 11695616, 93587776
    .word -108349160, -867004948, 85069259, 680720261, -73648196, -589329445
    .word -10130658, -81065055, 129187632, 1033753433, -62045777, -496487427
    .word -47317233, -378630302, -27685019, -221534237, -76573097, -612734367
    .word -84143174, -673309772, 71933862, 575611424, -68315815, -546659980
    .word 48587502, 388794935, -130838261, -1046961690, 88202115, 705789229
    .word -91452641, -731799787, -81956368, -655811052, 126821849, 1014822548
    .word 111341228, 890947337, -30748955, -246051710, 129001811, 1032266502
    .word -118518376, -948378542, 40553702, 324508841, 66003795, 528159303
    .word -92744225, -742134983, 5258704, 42079905, -57620092, -461073301
    .word -34339674, -274784477, 41155851, 329327209, 71471012, 571907720
    .word 70582130, 564794927, -92577793, -740803201, 85069259, 680720261
    .word -47994339, -384048472, -13519489, -108182323, -27685019, -221534237
    .word 131414476, 1051572536, -70516281, -564268007, -130838261, -1046961690
    .word -97765534, -782315264, -13919506, -111383241, -30748955, -246051710
    .word -67307067, -538588025, -130295133, -1042615605, 5258704, 42079905
    .word -113201512, -905833243, -104557084, -836660932, -92577793, -740803201
    .word -124730815, -998090191, 11699091, 93615583, -70516281, -564268007
    .word 37011073, 296160888, 37936257, 303564167, -130295133, -1042615605
    .word 88552238, 708590897, 109553202, 876639636, 11699091, 93615583
    .word -28824907, -230655568, -128814716, -1030769377, 109553202, 876639636
.Lwntt_i0_8:
    .word 1, 8
    .word 82776351, 662372518
    .word 75074761, 600744752
    .word 84873119, 679150758
.Lwntt_bottom0:
    .word -75074761, -600744752
    .word 75074761, 600744752
.Lwntt_quartic_twists0:
    .word 1, 8
    .word -1, -8
    .word -75074761, -600744752
    .word 75074761, 600744752
    .word -84873119, -679150758
    .word 84873119, 679150758
    .word -82776351, -662372518
    .word 82776351, 662372518
    .word -69574326, -556730526
    .word 69574326, 556730526
    .word -93509205, -748256317
    .word 93509205, 748256317
    .word -18186460, -145527209
    .word 18186460, 145527209
    .word 88202115, 705789229
    .word -88202115, -705789229
    .word -90670588, -725541836
    .word 90670588, 725541836
    .word 105446074, 843774589
    .word -105446074, -843774589
    .word -71274504, -570335272
    .word 71274504, 570335272
    .word -128108241, -1025116197
    .word 128108241, 1025116197
    .word 87759933, 702250909
    .word -87759933, -702250909
    .word -96332896, -770851361
    .word 96332896, 770851361
    .word 48587502, 388794935
    .word -48587502, -388794935
    .word -130838261, -1046961690
    .word 130838261, 1046961690
    .word -47600907, -380900248
    .word 47600907, 380900248
    .word -33383981, -267137066
    .word 33383981, 267137066
    .word -125976015, -1008054223
    .word 125976015, 1008054223
    .word -69075086, -552735631
    .word 69075086, 552735631
    .word -7802111, -62432130
    .word 7802111, 62432130
    .word 112745081, 902180904
    .word -112745081, -902180904
    .word 133782759, 1070523426
    .word -133782759, -1070523426
    .word -57620092, -461073301
    .word 57620092, 461073301
    .word -133035932, -1064547351
    .word 133035932, 1064547351
    .word 42982065, 343940489
    .word -42982065, -343940489
    .word 105312654, 842706968
    .word -105312654, -842706968
    .word -73648196, -589329445
    .word 73648196, 589329445
    .word -46265048, -370210766
    .word 46265048, 370210766
    .word -25800822, -206456980
    .word 25800822, 206456980
    .word 131414476, 1051572536
    .word -131414476, -1051572536
    .word -70516281, -564268007
    .word 70516281, 564268007
    .word -102773617, -822389712
    .word 102773617, 822389712
    .word -3179002, -25438226
    .word 3179002, 25438226
    .word -84893967, -679317582
    .word 84893967, 679317582
    .word -57538295, -460418765
    .word 57538295, 460418765
    .word -102579498, -820836380
    .word 102579498, 820836380
    .word 119480423, 956076798
    .word -119480423, -956076798
    .word -72061017, -576628912
    .word 72061017, 576628912
    .word 129001811, 1032266502
    .word -129001811, -1032266502
    .word -73825164, -590745535
    .word 73825164, 590745535
    .word 72052889, 576563873
    .word -72052889, -576563873
    .word 99790517, 798519084
    .word -99790517, -798519084
    .word 18533839, 148306919
    .word -18533839, -148306919
    .word 83571649, 668736455
    .word -83571649, -668736455
    .word 47877183, 383110996
    .word -47877183, -383110996
    .word -92744225, -742134983
    .word 92744225, 742134983
    .word 5258704, 42079905
    .word -5258704, -42079905
    .word -51997749, -416083573
    .word 51997749, 416083573
    .word 46529833, 372329563
    .word -46529833, -372329563
    .word 94135184, 753265372
    .word -94135184, -753265372
    .word 36955649, 295717388
    .word -36955649, -295717388
    .word -47713731, -381803060
    .word 47713731, 381803060
    .word -89995519, -720139965
    .word 89995519, 720139965
    .word -108349160, -867004948
    .word 108349160, 867004948
    .word 85069259, 680720261
    .word -85069259, -680720261
    .word 62061822, 496615818
    .word -62061822, -496615818
    .word 19095174, 152798696
    .word -19095174, -152798696
    .word 35289455, 282384580
    .word -35289455, -282384580
    .word -76573097, -612734367
    .word 76573097, 612734367
    .word -39264098, -314189489
    .word 39264098, 314189489
    .word 33727019, 269882040
    .word -33727019, -269882040
    .word -124730815, -998090191
    .word 124730815, 998090191
    .word 11699091, 93615583
    .word -11699091, -93615583
    .word 39593842, 316828085
    .word -39593842, -316828085
    .word 29274521, 234253358
    .word -29274521, -234253358
    .word -124918999, -999596030
    .word 124918999, 999596030
    .word 82771912, 662336997
    .word -82771912, -662336997
    .word 119224607, 954029770
    .word -119224607, -954029770
    .word 70982951, 568002278
    .word -70982951, -568002278
    .word 99093252, 792939602
    .word -99093252, -792939602
    .word 126821849, 1014822548
    .word -126821849, -1014822548
    .word 111284191, 890490930
    .word -111284191, -890490930
    .word -102065274, -816721584
    .word 102065274, 816721584
    .word 109254766, 874251565
    .word -109254766, -874251565
    .word 59966873, 479852134
    .word -59966873, -479852134
    .word 91114882, 729097055
    .word -91114882, -729097055
    .word 57801361, 462523807
    .word -57801361, -462523807
    .word 111341228, 890947337
    .word -111341228, -890947337
    .word -30748955, -246051710
    .word 30748955, 246051710
    .word 122985686, 984125749
    .word -122985686, -984125749
    .word -112472991, -900003652
    .word 112472991, 900003652
    .word 74680748, 597591878
    .word -74680748, -597591878
    .word -105996489, -848178984
    .word 105996489, 848178984
    .word -33165861, -265391680
    .word 33165861, 265391680
    .word -131798756, -1054647526
    .word 131798756, 1054647526
    .word 100099056, 800987999
    .word -100099056, -800987999
    .word 71471012, 571907720
    .word -71471012, -571907720
    .word 115504656, 924262895
    .word -115504656, -924262895
    .word -92760331, -742263862
    .word 92760331, 742263862
    .word -118939950, -951751958
    .word 118939950, 951751958
    .word -62045777, -496487427
    .word 62045777, 496487427
    .word -41084242, -328754197
    .word 41084242, 328754197
    .word -76642651, -613290935
    .word 76642651, 613290935
    .word -67307067, -538588025
    .word 67307067, 538588025
    .word -130295133, -1042615605
    .word 130295133, 1042615605
    .word 49823188, 398682837
    .word -49823188, -398682837
    .word 78852289, 630972356
    .word -78852289, -630972356
    .word -71460019, -571819754
    .word 71460019, 571819754
    .word 40758458, 326147289
    .word -40758458, -326147289
    .word 120670867, 965602675
    .word -120670867, -965602675
    .word 86517113, 692305921
    .word -86517113, -692305921
    .word -121675103, -973638525
    .word 121675103, 973638525
    .word 66003795, 528159303
    .word -66003795, -528159303
    .word -34809444, -278543555
    .word 34809444, 278543555
    .word 78462606, 627854130
    .word -78462606, -627854130
    .word 114407843, 915486248
    .word -114407843, -915486248
    .word 11695616, 93587776
    .word -11695616, -93587776
    .word -95727610, -766007891
    .word 95727610, 766007891
    .word -52673254, -421488933
    .word 52673254, 421488933
    .word 70582130, 564794927
    .word -70582130, -564794927
    .word -92577793, -740803201
    .word 92577793, 740803201
    .word 66112528, 529029380
    .word -66112528, -529029380
    .word 25574347, 204644737
    .word -25574347, -204644737
    .word 75324254, 602741183
    .word -75324254, -602741183
    .word -17079898, -136672551
    .word 17079898, 136672551
    .word 4690923, 37536548
    .word -4690923, -37536548
    .word 115957373, 927885515
    .word -115957373, -927885515
    .word -47317233, -378630302
    .word 47317233, 378630302
    .word -27685019, -221534237
    .word 27685019, 221534237
    .word 128164980, 1025570220
    .word -128164980, -1025570220
    .word 97617150, 781127902
    .word -97617150, -781127902
    .word -76707105, -613806693
    .word 76707105, 613806693
    .word -68315815, -546659980
    .word 68315815, 546659980
    .word 6323336, 50599041
    .word -6323336, -50599041
    .word 103143177, 825346914
    .word -103143177, -825346914
    .word 88552238, 708590897
    .word -88552238, -708590897
    .word 109553202, 876639636
    .word -109553202, -876639636
    .word 71064168, 568652173
    .word -71064168, -568652173
    .word -101483624, -812067248
    .word 101483624, 812067248
    .word 68136911, 545228398
    .word -68136911, -545228398
    .word -11101448, -88833271
    .word 11101448, 88833271
    .word -6576175, -52622247
    .word 6576175, 52622247
    .word -80159028, -641428820
    .word 80159028, 641428820
    .word 18729522, 149872765
    .word -18729522, -149872765
    .word -116401819, -931441951
    .word 116401819, 931441951
    .word -133081916, -1064915313
    .word 133081916, 1064915313
    .word -29871855, -239033197
    .word 29871855, 239033197
    .word 7055647, 56458960
    .word -7055647, -56458960
    .word 23486645, 187939043
    .word -23486645, -187939043
    .word 21713495, 173750379
    .word -21713495, -173750379
    .word 78607636, 629014654
    .word -78607636, -629014654
    .word -91452641, -731799787
    .word 91452641, 731799787
    .word -81956368, -655811052
    .word 81956368, 655811052
    .word 2419351, 19359534
    .word -2419351, -19359534
    .word 27692847, 221596876
    .word -27692847, -221596876
    .word 12328961, 98655774
    .word -12328961, -98655774
    .word 101839787, 814917247
    .word -101839787, -814917247
    .word 119707826, 957896466
    .word -119707826, -957896466
    .word -39141691, -313209994
    .word 39141691, 313209994
    .word 86730411, 694012722
    .word -86730411, -694012722
    .word -52226496, -417913996
    .word 52226496, 417913996
    .word -14542514, -116368522
    .word 14542514, 116368522
    .word -40475021, -323879239
    .word 40475021, 323879239
    .word 98142515, 785331848
    .word -98142515, -785331848
    .word 10571783, 84594917
    .word -10571783, -84594917
    .word -123185272, -985722827
    .word 123185272, 985722827
    .word 85922744, 687549808
    .word -85922744, -687549808
    .word -97765534, -782315264
    .word 97765534, 782315264
    .word -13919506, -111383241
    .word 13919506, 111383241
    .word -37051834, -296487055
    .word 37051834, 296487055
    .word 130557622, 1044716030
    .word -130557622, -1044716030
    .word -75673633, -605536898
    .word 75673633, 605536898
    .word -108965460, -871936552
    .word 108965460, 871936552
    .word 117496916, 940204867
    .word -117496916, -940204867
    .word -74998629, -600135547
    .word 74998629, 600135547
    .word -18203709, -145665234
    .word 18203709, 145665234
    .word -100484142, -804069439
    .word 100484142, 804069439
    .word 9757140, 78076181
    .word -9757140, -78076181
    .word -59283803, -474386239
    .word 59283803, 474386239
    .word 90597117, 724953924
    .word -90597117, -724953924
    .word -94666956, -757520587
    .word 94666956, 757520587
    .word 106640438, 853331834
    .word -106640438, -853331834
    .word -85021501, -680338104
    .word 85021501, 680338104
    .word -34339674, -274784477
    .word 34339674, 274784477
    .word 41155851, 329327209
    .word -41155851, -329327209
    .word 83853696, 670993382
    .word -83853696, -670993382
    .word 91898237, 735365426
    .word -91898237, -735365426
    .word 27244461, 218008912
    .word -27244461, -218008912
    .word 25065602, 200573783
    .word -25065602, -200573783
    .word 78488715, 628063053
    .word -78488715, -628063053
    .word 81777479, 654379590
    .word -81777479, -654379590
    .word -10130658, -81065055
    .word 10130658, 81065055
    .word 129187632, 1033753433
    .word -129187632, -1033753433
    .word 54284329, 434380680
    .word -54284329, -434380680
    .word -63350037, -506924055
    .word 63350037, 506924055
    .word 22463657, 179753140
    .word -22463657, -179753140
    .word 78777967, 630377634
    .word -78777967, -630377634
    .word 59208162, 473780963
    .word -59208162, -473780963
    .word 32225581, 257867603
    .word -32225581, -257867603
    .word 37011073, 296160888
    .word -37011073, -296160888
    .word 37936257, 303564167
    .word -37936257, -303564167
    .word -64217206, -513863101
    .word 64217206, 513863101
    .word -66148505, -529317266
    .word 66148505, 529317266
    .word 39153512, 313304585
    .word -39153512, -313304585
    .word -108083129, -864876180
    .word 108083129, 864876180
    .word -47751177, -382102701
    .word 47751177, 382102701
    .word -15417588, -123370823
    .word 15417588, 123370823
    .word 13860432, 110910533
    .word -13860432, -110910533
    .word 55721255, 445878895
    .word -55721255, -445878895
    .word 53818192, 430650674
    .word -53818192, -430650674
    .word -108810259, -870694641
    .word 108810259, 870694641
    .word -33479018, -267897548
    .word 33479018, 267897548
    .word 44942358, 359626662
    .word -44942358, -359626662
    .word 63703579, 509753082
    .word -63703579, -509753082
    .word 26687688, 213553640
    .word -26687688, -213553640
    .word -118518376, -948378542
    .word 118518376, 948378542
    .word 40553702, 324508841
    .word -40553702, -324508841
    .word -21625356, -173045095
    .word 21625356, 173045095
    .word 104174682, 833600969
    .word -104174682, -833600969
    .word 2795054, 22365892
    .word -2795054, -22365892
    .word -106542036, -852544426
    .word 106542036, 852544426
    .word 34119889, 273025768
    .word -34119889, -273025768
    .word 77337691, 618852613
    .word -77337691, -618852613
    .word 67012048, 536227297
    .word -67012048, -536227297
    .word 41630462, 333125024
    .word -41630462, -333125024
    .word 104784816, 838483233
    .word -104784816, -838483233
    .word 3883583, 31076251
    .word -3883583, -31076251
    .word 41086336, 328770953
    .word -41086336, -328770953
    .word -133503098, -1068285592
    .word 133503098, 1068285592
    .word 96142103, 769324645
    .word -96142103, -769324645
    .word 118841873, 950967150
    .word -118841873, -950967150
    .word -113201512, -905833243
    .word 113201512, 905833243
    .word -104557084, -836660932
    .word 104557084, 836660932
    .word 120936039, 967724569
    .word -120936039, -967724569
    .word 42733001, 341947490
    .word -42733001, -341947490
    .word -58071669, -464686799
    .word 58071669, 464686799
    .word 71295013, 570499384
    .word -71295013, -570499384
    .word 123954975, 991881955
    .word -123954975, -991881955
    .word 56700993, 453718713
    .word -56700993, -453718713
    .word -122008382, -976305408
    .word 122008382, 976305408
    .word -25569479, -204605784
    .word 25569479, 204605784
    .word 132703565, 1061887766
    .word -132703565, -1061887766
    .word 99962405, 799894524
    .word -99962405, -799894524
    .word 19493867, 155989019
    .word -19493867, -155989019
    .word -9720223, -77780773
    .word 9720223, 77780773
    .word -106338196, -850913307
    .word 106338196, 850913307
    .word 15927889, 127454228
    .word -15927889, -127454228
    .word -47994339, -384048472
    .word 47994339, 384048472
    .word -13519489, -108182323
    .word 13519489, 108182323
    .word 87844233, 702925474
    .word -87844233, -702925474
    .word 69161747, 553429088
    .word -69161747, -553429088
    .word -13250338, -106028589
    .word 13250338, 106028589
    .word -22541719, -180377789
    .word 22541719, 180377789
    .word 37667151, 301410793
    .word -37667151, -301410793
    .word -124400208, -995444689
    .word 124400208, 995444689
    .word -84143174, -673309772
    .word 84143174, 673309772
    .word 71933862, 575611424
    .word -71933862, -575611424
    .word 96648403, 773376034
    .word -96648403, -773376034
    .word 72738487, 582049996
    .word -72738487, -582049996
    .word 18399308, 147230408
    .word -18399308, -147230408
    .word -50725340, -405901816
    .word 50725340, 405901816
    .word -9446767, -75592591
    .word 9446767, 75592591
    .word 98878775, 791223367
    .word -98878775, -791223367
    .word -28824907, -230655568
    .word 28824907, 230655568
    .word -128814716, -1030769377
    .word 128814716, 1030769377
.Lwntt_radix8_0:
    .word 1, 8, -84873119, -679150758, -75074761, -600744752, -82776351, -662372518
    .word 1, 8, 82776351, 662372518, 75074761, 600744752, 84873119, 679150758
    .word -83824735, -670761638, -1048384, -8389120
    .word 100720451, 805960373, -2096768, -16778240
    .word 134184961, 134184961, 134184961, 134184961
.Lwntt_f0_layers_16:
    .word 1, 8
    .word -69574326, -556730526
    .word 1, 8
    .word -90670588, -725541836
    .word -75074761, -600744752
    .word 105446074, 843774589
    .word -84873119, -679150758
    .word -18186460, -145527209
    .word -69574326, -556730526
    .word 87759933, 702250909
    .word -93509205, -748256317
    .word -96332896, -770851361
    .word -75074761, -600744752
    .word -93509205, -748256317
    .word -84873119, -679150758
    .word -71274504, -570335272
    .word -82776351, -662372518
    .word -128108241, -1025116197
    .word -82776351, -662372518
    .word 88202115, 705789229
    .word -18186460, -145527209
    .word 48587502, 388794935
    .word 88202115, 705789229
    .word -130838261, -1046961690
.Lwntt_i0_layers_16:
    .word 1, 8
    .word -88202115, -705789229
    .word 1, 8
    .word 130838261, 1046961690
    .word 75074761, 600744752
    .word -48587502, -388794935
    .word 82776351, 662372518
    .word 93509205, 748256317
    .word -88202115, -705789229
    .word 128108241, 1025116197
    .word 18186460, 145527209
    .word 71274504, 570335272
    .word 75074761, 600744752
    .word 18186460, 145527209
    .word 82776351, 662372518
    .word 96332896, 770851361
    .word 84873119, 679150758
    .word -87759933, -702250909
    .word 84873119, 679150758
    .word 69574326, 556730526
    .word 93509205, 748256317
    .word -105446074, -843774589
    .word 69574326, 556730526
    .word 90670588, 725541836
.Lwntt_f0_layers_64:
    .word 1, 8
    .word -47600907, -380900248
    .word 1, 8
    .word -102773617, -822389712
    .word -75074761, -600744752
    .word -3179002, -25438226
    .word -90670588, -725541836
    .word -133035932, -1064547351
    .word -47600907, -380900248
    .word -51997749, -416083573
    .word -33383981, -267137066
    .word 46529833, 372329563
    .word -69574326, -556730526
    .word -7802111, -62432130
    .word -90670588, -725541836
    .word -73825164, -590745535
    .word 105446074, 843774589
    .word 72052889, 576563873
    .word 87759933, 702250909
    .word -46265048, -370210766
    .word -133035932, -1064547351
    .word 62061822, 496615818
    .word 42982065, 343940489
    .word 19095174, 152798696
    .word -84873119, -679150758
    .word -125976015, -1008054223
    .word -69574326, -556730526
    .word -102579498, -820836380
    .word -93509205, -748256317
    .word 119480423, 956076798
    .word -71274504, -570335272
    .word 105312654, 842706968
    .word -7802111, -62432130
    .word -47713731, -381803060
    .word 112745081, 902180904
    .word -89995519, -720139965
    .word -18186460, -145527209
    .word 133782759, 1070523426
    .word 87759933, 702250909
    .word 83571649, 668736455
    .word -96332896, -770851361
    .word 47877183, 383110996
    .word 48587502, 388794935
    .word 131414476, 1051572536
    .word -46265048, -370210766
    .word -39264098, -314189489
    .word -25800822, -206456980
    .word 33727019, 269882040
    .word -75074761, -600744752
    .word -33383981, -267137066
    .word -84873119, -679150758
    .word -84893967, -679317582
    .word -82776351, -662372518
    .word -57538295, -460418765
    .word 105446074, 843774589
    .word 42982065, 343940489
    .word -125976015, -1008054223
    .word 94135184, 753265372
    .word -69075086, -552735631
    .word 36955649, 295717388
    .word -93509205, -748256317
    .word 112745081, 902180904
    .word -71274504, -570335272
    .word 99790517, 798519084
    .word -128108241, -1025116197
    .word 18533839, 148306919
    .word -96332896, -770851361
    .word -25800822, -206456980
    .word 105312654, 842706968
    .word 35289455, 282384580
    .word -73648196, -589329445
    .word -76573097, -612734367
    .word -82776351, -662372518
    .word -69075086, -552735631
    .word -18186460, -145527209
    .word -72061017, -576628912
    .word 88202115, 705789229
    .word 129001811, 1032266502
    .word -128108241, -1025116197
    .word -73648196, -589329445
    .word 133782759, 1070523426
    .word -108349160, -867004948
    .word -57620092, -461073301
    .word 85069259, 680720261
    .word 88202115, 705789229
    .word -57620092, -461073301
    .word 48587502, 388794935
    .word -92744225, -742134983
    .word -130838261, -1046961690
    .word 5258704, 42079905
    .word -130838261, -1046961690
    .word -70516281, -564268007
    .word 131414476, 1051572536
    .word -124730815, -998090191
    .word -70516281, -564268007
    .word 11699091, 93615583
.Lwntt_i0_layers_64:
    .word 1, 8
    .word 70516281, 564268007
    .word 1, 8
    .word -11699091, -93615583
    .word 75074761, 600744752
    .word 124730815, 998090191
    .word 130838261, 1046961690
    .word 57620092, 461073301
    .word 70516281, 564268007
    .word -5258704, -42079905
    .word -131414476, -1051572536
    .word 92744225, 742134983
    .word -88202115, -705789229
    .word 73648196, 589329445
    .word 130838261, 1046961690
    .word -85069259, -680720261
    .word -48587502, -388794935
    .word 108349160, 867004948
    .word 128108241, 1025116197
    .word 69075086, 552735631
    .word 57620092, 461073301
    .word -129001811, -1032266502
    .word -133782759, -1070523426
    .word 72061017, 576628912
    .word 82776351, 662372518
    .word 25800822, 206456980
    .word -88202115, -705789229
    .word 76573097, 612734367
    .word 18186460, 145527209
    .word -35289455, -282384580
    .word 96332896, 770851361
    .word -112745081, -902180904
    .word 73648196, 589329445
    .word -18533839, -148306919
    .word -105312654, -842706968
    .word -99790517, -798519084
    .word 93509205, 748256317
    .word -42982065, -343940489
    .word 128108241, 1025116197
    .word -36955649, -295717388
    .word 71274504, 570335272
    .word -94135184, -753265372
    .word -105446074, -843774589
    .word 33383981, 267137066
    .word 69075086, 552735631
    .word 57538295, 460418765
    .word 125976015, 1008054223
    .word 84893967, 679317582
    .word 75074761, 600744752
    .word -131414476, -1051572536
    .word 82776351, 662372518
    .word -33727019, -269882040
    .word 84873119, 679150758
    .word 39264098, 314189489
    .word -48587502, -388794935
    .word -133782759, -1070523426
    .word 25800822, 206456980
    .word -47877183, -383110996
    .word 46265048, 370210766
    .word -83571649, -668736455
    .word 18186460, 145527209
    .word -105312654, -842706968
    .word 96332896, 770851361
    .word 89995519, 720139965
    .word -87759933, -702250909
    .word 47713731, 381803060
    .word 71274504, 570335272
    .word 125976015, 1008054223
    .word -112745081, -902180904
    .word -119480423, -956076798
    .word 7802111, 62432130
    .word 102579498, 820836380
    .word 84873119, 679150758
    .word 46265048, 370210766
    .word 93509205, 748256317
    .word -19095174, -152798696
    .word 69574326, 556730526
    .word -62061822, -496615818
    .word -87759933, -702250909
    .word 7802111, 62432130
    .word -42982065, -343940489
    .word -72052889, -576563873
    .word 133035932, 1064547351
    .word 73825164, 590745535
    .word 69574326, 556730526
    .word 133035932, 1064547351
    .word -105446074, -843774589
    .word -46529833, -372329563
    .word 90670588, 725541836
    .word 51997749, 416083573
    .word 90670588, 725541836
    .word 47600907, 380900248
    .word 33383981, 267137066
    .word 3179002, 25438226
    .word 47600907, 380900248
    .word 102773617, 822389712
.Lwntt_i0_layers_256:
    .word 1, 8
    .word -109553202, -876639636
    .word 1, 8
    .word 128814716, 1030769377
    .word 75074761, 600744752
    .word 28824907, 230655568
    .word -11699091, -93615583
    .word 130295133, 1042615605
    .word -109553202, -876639636
    .word -37936257, -303564167
    .word -88552238, -708590897
    .word -37011073, -296160888
    .word 70516281, 564268007
    .word 92577793, 740803201
    .word -11699091, -93615583
    .word 104557084, 836660932
    .word 124730815, 998090191
    .word 113201512, 905833243
    .word -5258704, -42079905
    .word 30748955, 246051710
    .word 130295133, 1042615605
    .word 13919506, 111383241
    .word 67307067, 538588025
    .word 97765534, 782315264
    .word 130838261, 1046961690
    .word 27685019, 221534237
    .word 70516281, 564268007
    .word 13519489, 108182323
    .word -131414476, -1051572536
    .word 47994339, 384048472
    .word -85069259, -680720261
    .word -71471012, -571907720
    .word 92577793, 740803201
    .word -41155851, -329327209
    .word -70582130, -564794927
    .word 34339674, 274784477
    .word 57620092, 461073301
    .word -66003795, -528159303
    .word -5258704, -42079905
    .word -40553702, -324508841
    .word 92744225, 742134983
    .word 118518376, 948378542
    .word -129001811, -1032266502
    .word -126821849, -1014822548
    .word 30748955, 246051710
    .word 81956368, 655811052
    .word -111341228, -890947337
    .word 91452641, 731799787
    .word -88202115, -705789229
    .word 68315815, 546659980
    .word 130838261, 1046961690
    .word -71933862, -575611424
    .word -48587502, -388794935
    .word 84143174, 673309772
    .word 76573097, 612734367
    .word 62045777, 496487427
    .word 27685019, 221534237
    .word -129187632, -1033753433
    .word 47317233, 378630302
    .word 10130658, 81065055
    .word 73648196, 589329445
    .word -11695616, -93587776
    .word -85069259, -680720261
    .word -41630462, -333125024
    .word 108349160, 867004948
    .word -67012048, -536227297
    .word -18533839, -148306919
    .word -59966873, -479852134
    .word -71471012, -571907720
    .word 52226496, 417913996
    .word -100099056, -800987999
    .word -86730411, -694012722
    .word 128108241, 1025116197
    .word 17079898, 136672551
    .word 57620092, 461073301
    .word 25569479, 204605784
    .word -133782759, -1070523426
    .word 122008382, 976305408
    .word -36955649, -295717388
    .word 105996489, 848178984
    .word -66003795, -528159303
    .word 100484142, 804069439
    .word 121675103, 973638525
    .word 18203709, 145665234
    .word 69075086, 552735631
    .word -40758458, -326147289
    .word -129001811, -1032266502
    .word -55721255, -445878895
    .word 72061017, 576628912
    .word -13860432, -110910533
    .word 57538295, 460418765
    .word -82771912, -662336997
    .word -126821849, -1014822548
    .word 116401819, 931441951
    .word -99093252, -792939602
    .word -18729522, -149872765
    .word 82776351, 662372518
    .word -103143177, -825346914
    .word -88202115, -705789229
    .word 50725340, 405901816
    .word 18186460, 145527209
    .word -18399308, -147230408
    .word -33727019, -269882040
    .word 76642651, 613290935
    .word 68315815, 546659980
    .word -78777967, -630377634
    .word 76707105, 613806693
    .word -22463657, -179753140
    .word 25800822, 206456980
    .word 52673254, 421488933
    .word 76573097, 612734367
    .word 133503098, 1068285592
    .word -35289455, -282384580
    .word -41086336, -328770953
    .word -47877183, -383110996
    .word -57801361, -462523807
    .word 62045777, 496487427
    .word -10571783, -84594917
    .word 118939950, 951751958
    .word -98142515, -785331848
    .word 96332896, 770851361
    .word -115957373, -927885515
    .word 73648196, 589329445
    .word 9720223, 77780773
    .word -105312654, -842706968
    .word -19493867, -155989019
    .word 89995519, 720139965
    .word 131798756, 1054647526
    .word -11695616, -93587776
    .word 94666956, 757520587
    .word -114407843, -915486248
    .word -90597117, -724953924
    .word -112745081, -902180904
    .word -86517113, -692305921
    .word -18533839, -148306919
    .word -44942358, -359626662
    .word -99790517, -798519084
    .word 33479018, 267897548
    .word -119480423, -956076798
    .word -70982951, -568002278
    .word -59966873, -479852134
    .word -23486645, -187939043
    .word -109254766, -874251565
    .word -7055647, -56458960
    .word 93509205, 748256317
    .word -97617150, -781127902
    .word 128108241, 1025116197
    .word 22541719, 180377789
    .word 71274504, 570335272
    .word 13250338, 106028589
    .word -19095174, -152798696
    .word 92760331, 742263862
    .word 17079898, 136672551
    .word -25065602, -200573783
    .word -75324254, -602741183
    .word -27244461, -218008912
    .word -42982065, -343940489
    .word -78462606, -627854130
    .word -36955649, -295717388
    .word 106542036, 852544426
    .word -94135184, -753265372
    .word -2795054, -22365892
    .word -72052889, -576563873
    .word 102065274, 816721584
    .word 105996489, 848178984
    .word -101839787, -814917247
    .word -74680748, -597591878
    .word -12328961, -98655774
    .word -105446074, -843774589
    .word -25574347, -204644737
    .word 69075086, 552735631
    .word -71295013, -570499384
    .word 125976015, 1008054223
    .word 58071669, 464686799
    .word -46529833, -372329563
    .word 112472991, 900003652
    .word -40758458, -326147289
    .word 108965460, 871936552
    .word 71460019, 571819754
    .word 75673633, 605536898
    .word 33383981, 267137066
    .word -78852289, -630972356
    .word 57538295, 460418765
    .word 108083129, 864876180
    .word 84893967, 679317582
    .word -39153512, -313304585
    .word 3179002, 25438226
    .word -29274521, -234253358
    .word -82771912, -662336997
    .word 11101448, 88833271
    .word 124918999, 999596030
    .word -68136911, -545228398
    .word 75074761, 600744752
    .word -88552238, -708590897
    .word 82776351, 662372518
    .word -98878775, -791223367
    .word 84873119, 679150758
    .word 9446767, 75592591
    .word 124730815, 998090191
    .word 67307067, 538588025
    .word -103143177, -825346914
    .word -32225581, -257867603
    .word -6323336, -50599041
    .word -59208162, -473780963
    .word -131414476, -1051572536
    .word -70582130, -564794927
    .word -33727019, -269882040
    .word -118841873, -950967150
    .word 39264098, 314189489
    .word -96142103, -769324645
    .word 92744225, 742134983
    .word -111341228, -890947337
    .word 76642651, 613290935
    .word -85922744, -687549808
    .word 41084242, 328754197
    .word 123185272, 985722827
    .word -48587502, -388794935
    .word 47317233, 378630302
    .word 25800822, 206456980
    .word -15927889, -127454228
    .word 46265048, 370210766
    .word 106338196, 850913307
    .word 108349160, 867004948
    .word -100099056, -800987999
    .word 52673254, 421488933
    .word 85021501, 680338104
    .word 95727610, 766007891
    .word -106640438, -853331834
    .word -133782759, -1070523426
    .word 121675103, 973638525
    .word -47877183, -383110996
    .word -26687688, -213553640
    .word -83571649, -668736455
    .word -63703579, -509753082
    .word 72061017, 576628912
    .word -99093252, -792939602
    .word -57801361, -462523807
    .word -78607636, -629014654
    .word -91114882, -729097055
    .word -21713495, -173750379
    .word 18186460, 145527209
    .word 76707105, 613806693
    .word 96332896, 770851361
    .word 124400208, 995444689
    .word -87759933, -702250909
    .word -37667151, -301410793
    .word -35289455, -282384580
    .word 118939950, 951751958
    .word -115957373, -927885515
    .word -81777479, -654379590
    .word -4690923, -37536548
    .word -78488715, -628063053
    .word -105312654, -842706968
    .word -114407843, -915486248
    .word 89995519, 720139965
    .word -77337691, -618852613
    .word 47713731, 381803060
    .word -34119889, -273025768
    .word -99790517, -798519084
    .word -109254766, -874251565
    .word 131798756, 1054647526
    .word 39141691, 313209994
    .word 33165861, 265391680
    .word -119707826, -957896466
    .word 71274504, 570335272
    .word -75324254, -602741183
    .word -112745081, -902180904
    .word -56700993, -453718713
    .word 7802111, 62432130
    .word -123954975, -991881955
    .word -94135184, -753265372
    .word -74680748, -597591878
    .word -86517113, -692305921
    .word 74998629, 600135547
    .word -120670867, -965602675
    .word -117496916, -940204867
    .word 125976015, 1008054223
    .word 71460019, 571819754
    .word -119480423, -956076798
    .word 15417588, 123370823
    .word 102579498, 820836380
    .word 47751177, 382102701
    .word 84893967, 679317582
    .word 124918999, 999596030
    .word -70982951, -568002278
    .word 80159028, 641428820
    .word -119224607, -954029770
    .word 6576175, 52622247
    .word 84873119, 679150758
    .word -6323336, -50599041
    .word 93509205, 748256317
    .word -72738487, -582049996
    .word 69574326, 556730526
    .word -96648403, -773376034
    .word 39264098, 314189489
    .word 41084242, 328754197
    .word -97617150, -781127902
    .word 63350037, 506924055
    .word -128164980, -1025570220
    .word -54284329, -434380680
    .word 46265048, 370210766
    .word 95727610, 766007891
    .word -19095174, -152798696
    .word -3883583, -31076251
    .word -62061822, -496615818
    .word -104784816, -838483233
    .word -83571649, -668736455
    .word -91114882, -729097055
    .word 92760331, 742263862
    .word 40475021, 323879239
    .word -115504656, -924262895
    .word 14542514, 116368522
    .word -87759933, -702250909
    .word -4690923, -37536548
    .word -42982065, -343940489
    .word -99962405, -799894524
    .word 133035932, 1064547351
    .word -132703565, -1061887766
    .word 47713731, 381803060
    .word 33165861, 265391680
    .word -78462606, -627854130
    .word 59283803, 474386239
    .word 34809444, 278543555
    .word -9757140, -78076181
    .word 7802111, 62432130
    .word -120670867, -965602675
    .word -72052889, -576563873
    .word 108810259, 870694641
    .word 73825164, 590745535
    .word -53818192, -430650674
    .word 102579498, 820836380
    .word -119224607, -954029770
    .word 102065274, 816721584
    .word 29871855, 239033197
    .word -111284191, -890490930
    .word 133081916, 1064915313
    .word 69574326, 556730526
    .word -128164980, -1025570220
    .word -105446074, -843774589
    .word -69161747, -553429088
    .word 90670588, 725541836
    .word -87844233, -702925474
    .word -62061822, -496615818
    .word -115504656, -924262895
    .word -25574347, -204644737
    .word -91898237, -735365426
    .word -66112528, -529029380
    .word -83853696, -670993382
    .word 133035932, 1064547351
    .word 34809444, 278543555
    .word -46529833, -372329563
    .word -104174682, -833600969
    .word 51997749, 416083573
    .word 21625356, 173045095
    .word 73825164, 590745535
    .word -111284191, -890490930
    .word 112472991, 900003652
    .word -27692847, -221596876
    .word -122985686, -984125749
    .word -2419351, -19359534
    .word 90670588, 725541836
    .word -66112528, -529029380
    .word 33383981, 267137066
    .word -42733001, -341947490
    .word 47600907, 380900248
    .word -120936039, -967724569
    .word 51997749, 416083573
    .word -122985686, -984125749
    .word -78852289, -630972356
    .word -130557622, -1044716030
    .word -49823188, -398682837
    .word 37051834, 296487055
    .word 47600907, 380900248
    .word -49823188, -398682837
    .word 3179002, 25438226
    .word 66148505, 529317266
    .word 102773617, 822389712
    .word 64217206, 513863101
    .word 102773617, 822389712
    .word -39593842, -316828085
    .word -29274521, -234253358
    .word 101483624, 812067248
    .word -39593842, -316828085
    .word -71064168, -568652173
.Lwntt_constants1:
    .word 268361729, 268361729, 268361729, 268361729
    .word 872488961, 872488961, 872488961, 872488961
    .word 213421162, 213421162, 213421162, 213421162
    .word 3415676723, 3415676723, 3415676723, 3415676723
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -95545769, -95545769, -95545769, -95545769
    .word 243345614, 243345614, 243345614, 243345614
    .word 3894599494, 3894599494, 3894599494, 3894599494
    .word 13010116, 13010116, 13010116, 13010116
.Lwntt_f1_512:
    .word 1, 8
    .word 4134539, 33085399
    .word 38966950, 311821243
    .word -52795642, -422481172
    .word 57851291, 462937476
    .word 25037710, 200356709
    .word -75049144, -600558098
    .word -95266637, -762342477
    .word 7876743, 63031256
    .word -68134589, -545226461
    .word 95419867, 763568654
    .word -74507942, -596227292
    .word -74587161, -596861219
    .word 61038907, 488445410
    .word 103195544, 825791159
    .word 103612677, 829129140
    .word -4562919, -36513381
    .word -5372370, -42990768
    .word 27021900, 216234590
    .word 86195465, 689753164
    .word 39511673, 316180224
    .word 34062287, 272573159
    .word -87560843, -700679189
    .word 9228829, 73850915
    .word -59013034, -472233973
    .word 109808184, 878706813
    .word -103003154, -824251616
    .word -83819223, -670738005
    .word -97187925, -777717003
    .word -125111089, -1001163686
    .word -51494956, -412072826
    .word 94157614, 753467855
    .word -78220446, -625935484
    .word -81349204, -650972424
    .word 55462950, 443825499
    .word -25791805, -206391126
    .word 66429461, 531581689
    .word 117346700, 939031509
    .word 117471452, 940029799
    .word 118237642, 946161003
    .word -49536793, -396403218
    .word -9552730, -76442835
    .word 2724105, 21798827
    .word 44958194, 359764363
    .word 118147258, 945437733
    .word 82178728, 657610440
    .word -19030134, -152282897
    .word -124234445, -994148607
    .word -26199714, -209655295
    .word -64134454, -513216589
    .word -55413909, -443433063
    .word -93748220, -750191804
    .word -92106720, -737056196
    .word -114464630, -915968615
    .word 115853220, 927080387
    .word 1188293, 9508956
    .word -122782605, -982530696
    .word -52252226, -418132650
    .word 108101327, 865048205
    .word -61449564, -491731568
    .word -55918284, -447469171
    .word -12860286, -102910553
    .word -39566197, -316616536
    .word -41814363, -334606805
    .word 73387536, 587261582
    .word -95911404, -767502030
    .word 98985216, 792099282
    .word -109792801, -878583715
    .word 102886818, 823320673
    .word -7691513, -61549009
    .word 4418993, 35361656
    .word -104334551, -834905719
    .word 107506771, 860290451
    .word -82981608, -664035244
    .word 114945544, 919816984
    .word -50214735, -401828244
    .word 51067937, 408655735
    .word -69051764, -552565877
    .word -49156688, -393361543
    .word 23108841, 184921518
    .word 114706887, 917907203
    .word -20811325, -166536340
    .word 123038553, 984578843
    .word 128942751, 1031825403
    .word 9520717, 76186661
    .word -59388715, -475240247
    .word 119749577, 958259806
    .word -113429154, -907682531
    .word -111265682, -890370000
    .word 83304427, 666618506
    .word 29921580, 239438403
    .word -134000090, -1072295231
    .word -102375674, -819230397
    .word 3878254, 31034556
    .word -89254573, -714232751
    .word 115806614, 926707436
    .word -9414919, -75340044
    .word 55727567, 445943016
    .word -67254375, -538182814
    .word 121124244, 969260164
    .word -132164132, -1057603532
    .word 126072923, 1008860472
    .word -60782569, -486394142
    .word -24205183, -193694663
    .word -85498686, -684177400
    .word -42722607, -341874753
    .word 88821917, 710770552
    .word -49626684, -397122543
    .word 13596686, 108803371
    .word -118091437, -944991042
    .word -79164149, -633487182
    .word 121332539, 970926981
    .word -101151488, -809434219
    .word -121932161, -975725275
    .word 66259732, 530223484
    .word 132098104, 1057075162
    .word 70826107, 566764520
    .word -65096108, -520911935
    .word -4004551, -32045209
    .word -127054605, -1016716086
    .word -38942633, -311626654
    .word -43267870, -346238056
    .word -83793240, -670530084
    .word -14152688, -113252609
    .word 92708973, 741875543
    .word 24497606, 196034690
    .word -118154191, -945493212
    .word -32232612, -257931738
    .word 101426887, 811638016
    .word 111022075, 888420609
    .word -124377663, -995294666
    .word 107729687, 862074269
    .word 17736730, 141932822
    .word -129234257, -1034158092
    .word -39921512, -319459837
    .word -93434602, -747682170
    .word 118232583, 946120520
    .word -33954732, -271712483
    .word 102518035, 820369598
    .word 75956628, 607819964
    .word -110438365, -883749646
    .word 119108456, 953129429
    .word 23951689, 191666154
    .word -42778835, -342324701
    .word 13220339, 105791768
    .word 90226001, 722006310
    .word -10491136, -83952146
    .word 100397153, 803397881
    .word -73891695, -591295962
    .word -3587154, -28705116
    .word 51202908, 409735800
    .word 49777014, 398325514
    .word 5886820, 47107498
    .word -48497404, -388085822
    .word 108437464, 867738040
    .word 133053517, 1064720566
    .word -21515166, -172168615
    .word -88798199, -710580756
    .word -107770128, -862397885
    .word -33271262, -266243221
    .word 86881995, 695246913
    .word 62563710, 500647185
    .word 106928693, 855664556
    .word 128902553, 1031503731
    .word -74767754, -598306360
    .word -25432642, -203517033
    .word -73947968, -591746270
    .word 3118742, 24956790
    .word 47713217, 381810602
    .word -13762479, -110130080
    .word 36322876, 290662840
    .word -96474984, -772011909
    .word -127973226, -1024067073
    .word 10257185, 82080024
    .word 64102303, 512959311
    .word -35093625, -280826130
    .word -20110258, -160926263
    .word -131504992, -1052328963
    .word -115610341, -925136821
    .word -18080430, -144683178
    .word 63535012, 508419736
    .word -40346014, -322856786
    .word -127801520, -1022693047
    .word 118637514, 949360858
    .word 128591575, 1029015224
    .word -104393257, -835375496
    .word -15736747, -125928563
    .word 106991417, 856166486
    .word -42065154, -336613684
    .word 117938043, 943763553
    .word 4454410, 35645070
    .word 71490907, 572084382
    .word 15602674, 124855684
    .word -1706650, -13656951
    .word 92317976, 738746708
    .word 43207719, 345756716
    .word -109901095, -879450305
    .word -15515676, -124159509
    .word 93613712, 749115444
    .word 9037396, 72319031
    .word 120883129, 967330714
    .word -67711882, -541843876
    .word -45944037, -367653274
    .word 21823146, 174633132
    .word 67715314, 541871339
    .word 12510248, 100109480
    .word 68608212, 549016486
    .word -118191583, -945792430
    .word -54558996, -436591880
    .word -14940772, -119559013
    .word -91572514, -732781374
    .word -35953266, -287705148
    .word -56611881, -453019472
    .word -3270975, -26174989
    .word 115627430, 925273571
    .word 94082674, 752868171
    .word 37223889, 297872924
    .word 47752774, 382127145
    .word 103903783, 831458628
    .word -17807350, -142497938
    .word 125651229, 1005485993
    .word -24918322, -199401342
    .word -96190084, -769732082
    .word -37440707, -299607945
    .word 106306913, 850688950
    .word -7754776, -62055252
    .word 93764011, 750318166
    .word -99649807, -797417470
    .word 88127483, 705213554
    .word -11944039, -95578563
    .word 25222372, 201834411
    .word -71927331, -575576733
    .word 36614586, 292997161
    .word -27713420, -221768270
    .word -76743979, -614120503
    .word 4794946, 38370107
    .word -63128252, -505164762
    .word -17525989, -140246431
    .word 75583593, 604834865
    .word 105024062, 840423322
    .word -104033509, -832496721
    .word 115697307, 925832740
    .word -22317756, -178591099
    .word 132686605, 1061784464
    .word 15365303, 122956194
    .word -22520666, -180214825
    .word 92142969, 737346267
    .word -26837670, -214760345
    .word 9337603, 74721347
    .word -102925652, -823631430
    .word -72682071, -581616312
    .word 44834538, 358774843
    .word 86686419, 693681875
    .word 19853723, 158873419
    .word 43095635, 344859797
    .word -64864388, -519057666
.Lwntt_f1_256:
    .word 1, 8
    .word 38966950, 311821243
    .word 57851291, 462937476
    .word -75049144, -600558098
    .word 7876743, 63031256
    .word 95419867, 763568654
    .word -74587161, -596861219
    .word 103195544, 825791159
    .word -4562919, -36513381
    .word 27021900, 216234590
    .word 39511673, 316180224
    .word -87560843, -700679189
    .word -59013034, -472233973
    .word -103003154, -824251616
    .word -97187925, -777717003
    .word -51494956, -412072826
    .word -78220446, -625935484
    .word 55462950, 443825499
    .word 66429461, 531581689
    .word 117471452, 940029799
    .word -49536793, -396403218
    .word 2724105, 21798827
    .word 118147258, 945437733
    .word -19030134, -152282897
    .word -26199714, -209655295
    .word -55413909, -443433063
    .word -92106720, -737056196
    .word 115853220, 927080387
    .word -122782605, -982530696
    .word 108101327, 865048205
    .word -55918284, -447469171
    .word -39566197, -316616536
    .word 73387536, 587261582
    .word 98985216, 792099282
    .word 102886818, 823320673
    .word 4418993, 35361656
    .word 107506771, 860290451
    .word 114945544, 919816984
    .word 51067937, 408655735
    .word -49156688, -393361543
    .word 114706887, 917907203
    .word 123038553, 984578843
    .word 9520717, 76186661
    .word 119749577, 958259806
    .word -111265682, -890370000
    .word 29921580, 239438403
    .word -102375674, -819230397
    .word -89254573, -714232751
    .word -9414919, -75340044
    .word -67254375, -538182814
    .word -132164132, -1057603532
    .word -60782569, -486394142
    .word -85498686, -684177400
    .word 88821917, 710770552
    .word 13596686, 108803371
    .word -79164149, -633487182
    .word -101151488, -809434219
    .word 66259732, 530223484
    .word 70826107, 566764520
    .word -4004551, -32045209
    .word -38942633, -311626654
    .word -83793240, -670530084
    .word 92708973, 741875543
    .word -118154191, -945493212
    .word 101426887, 811638016
    .word -124377663, -995294666
    .word 17736730, 141932822
    .word -39921512, -319459837
    .word 118232583, 946120520
    .word 102518035, 820369598
    .word -110438365, -883749646
    .word 23951689, 191666154
    .word 13220339, 105791768
    .word -10491136, -83952146
    .word -73891695, -591295962
    .word 51202908, 409735800
    .word 5886820, 47107498
    .word 108437464, 867738040
    .word -21515166, -172168615
    .word -107770128, -862397885
    .word 86881995, 695246913
    .word 106928693, 855664556
    .word -74767754, -598306360
    .word -73947968, -591746270
    .word 47713217, 381810602
    .word 36322876, 290662840
    .word -127973226, -1024067073
    .word 64102303, 512959311
    .word -20110258, -160926263
    .word -115610341, -925136821
    .word 63535012, 508419736
    .word -127801520, -1022693047
    .word 128591575, 1029015224
    .word -15736747, -125928563
    .word -42065154, -336613684
    .word 4454410, 35645070
    .word 15602674, 124855684
    .word 92317976, 738746708
    .word -109901095, -879450305
    .word 93613712, 749115444
    .word 120883129, 967330714
    .word -45944037, -367653274
    .word 67715314, 541871339
    .word 68608212, 549016486
    .word -54558996, -436591880
    .word -91572514, -732781374
    .word -56611881, -453019472
    .word 115627430, 925273571
    .word 37223889, 297872924
    .word 103903783, 831458628
    .word 125651229, 1005485993
    .word -96190084, -769732082
    .word 106306913, 850688950
    .word 93764011, 750318166
    .word 88127483, 705213554
    .word 25222372, 201834411
    .word 36614586, 292997161
    .word -76743979, -614120503
    .word -63128252, -505164762
    .word 75583593, 604834865
    .word -104033509, -832496721
    .word -22317756, -178591099
    .word 15365303, 122956194
    .word 92142969, 737346267
    .word 9337603, 74721347
    .word -72682071, -581616312
    .word 86686419, 693681875
    .word 43095635, 344859797
.Lwntt_f1_8:
    .word 1, 8
    .word 73387536, 587261582
    .word 101426887, 811638016
    .word 15602674, 124855684
.Lwntt_f1_pair512:
    .word 1, 8, 101426887, 811638016, 1, 8
    .word 4134539, 33085399, 111022075, 888420609, 38966950, 311821243
    .word 38966950, 311821243, -124377663, -995294666, 57851291, 462937476
    .word -52795642, -422481172, 107729687, 862074269, -75049144, -600558098
    .word 57851291, 462937476, 17736730, 141932822, 7876743, 63031256
    .word 25037710, 200356709, -129234257, -1034158092, 95419867, 763568654
    .word -75049144, -600558098, -39921512, -319459837, -74587161, -596861219
    .word -95266637, -762342477, -93434602, -747682170, 103195544, 825791159
    .word 7876743, 63031256, 118232583, 946120520, -4562919, -36513381
    .word -68134589, -545226461, -33954732, -271712483, 27021900, 216234590
    .word 95419867, 763568654, 102518035, 820369598, 39511673, 316180224
    .word -74507942, -596227292, 75956628, 607819964, -87560843, -700679189
    .word -74587161, -596861219, -110438365, -883749646, -59013034, -472233973
    .word 61038907, 488445410, 119108456, 953129429, -103003154, -824251616
    .word 103195544, 825791159, 23951689, 191666154, -97187925, -777717003
    .word 103612677, 829129140, -42778835, -342324701, -51494956, -412072826
    .word -4562919, -36513381, 13220339, 105791768, -78220446, -625935484
    .word -5372370, -42990768, 90226001, 722006310, 55462950, 443825499
    .word 27021900, 216234590, -10491136, -83952146, 66429461, 531581689
    .word 86195465, 689753164, 100397153, 803397881, 117471452, 940029799
    .word 39511673, 316180224, -73891695, -591295962, -49536793, -396403218
    .word 34062287, 272573159, -3587154, -28705116, 2724105, 21798827
    .word -87560843, -700679189, 51202908, 409735800, 118147258, 945437733
    .word 9228829, 73850915, 49777014, 398325514, -19030134, -152282897
    .word -59013034, -472233973, 5886820, 47107498, -26199714, -209655295
    .word 109808184, 878706813, -48497404, -388085822, -55413909, -443433063
    .word -103003154, -824251616, 108437464, 867738040, -92106720, -737056196
    .word -83819223, -670738005, 133053517, 1064720566, 115853220, 927080387
    .word -97187925, -777717003, -21515166, -172168615, -122782605, -982530696
    .word -125111089, -1001163686, -88798199, -710580756, 108101327, 865048205
    .word -51494956, -412072826, -107770128, -862397885, -55918284, -447469171
    .word 94157614, 753467855, -33271262, -266243221, -39566197, -316616536
    .word -78220446, -625935484, 86881995, 695246913, 73387536, 587261582
    .word -81349204, -650972424, 62563710, 500647185, 98985216, 792099282
    .word 55462950, 443825499, 106928693, 855664556, 102886818, 823320673
    .word -25791805, -206391126, 128902553, 1031503731, 4418993, 35361656
    .word 66429461, 531581689, -74767754, -598306360, 107506771, 860290451
    .word 117346700, 939031509, -25432642, -203517033, 114945544, 919816984
    .word 117471452, 940029799, -73947968, -591746270, 51067937, 408655735
    .word 118237642, 946161003, 3118742, 24956790, -49156688, -393361543
    .word -49536793, -396403218, 47713217, 381810602, 114706887, 917907203
    .word -9552730, -76442835, -13762479, -110130080, 123038553, 984578843
    .word 2724105, 21798827, 36322876, 290662840, 9520717, 76186661
    .word 44958194, 359764363, -96474984, -772011909, 119749577, 958259806
    .word 118147258, 945437733, -127973226, -1024067073, -111265682, -890370000
    .word 82178728, 657610440, 10257185, 82080024, 29921580, 239438403
    .word -19030134, -152282897, 64102303, 512959311, -102375674, -819230397
    .word -124234445, -994148607, -35093625, -280826130, -89254573, -714232751
    .word -26199714, -209655295, -20110258, -160926263, -9414919, -75340044
    .word -64134454, -513216589, -131504992, -1052328963, -67254375, -538182814
    .word -55413909, -443433063, -115610341, -925136821, -132164132, -1057603532
    .word -93748220, -750191804, -18080430, -144683178, -60782569, -486394142
    .word -92106720, -737056196, 63535012, 508419736, -85498686, -684177400
    .word -114464630, -915968615, -40346014, -322856786, 88821917, 710770552
    .word 115853220, 927080387, -127801520, -1022693047, 13596686, 108803371
    .word 1188293, 9508956, 118637514, 949360858, -79164149, -633487182
    .word -122782605, -982530696, 128591575, 1029015224, -101151488, -809434219
    .word -52252226, -418132650, -104393257, -835375496, 66259732, 530223484
    .word 108101327, 865048205, -15736747, -125928563, 70826107, 566764520
    .word -61449564, -491731568, 106991417, 856166486, -4004551, -32045209
    .word -55918284, -447469171, -42065154, -336613684, -38942633, -311626654
    .word -12860286, -102910553, 117938043, 943763553, -83793240, -670530084
    .word -39566197, -316616536, 4454410, 35645070, 92708973, 741875543
    .word -41814363, -334606805, 71490907, 572084382, -118154191, -945493212
    .word 73387536, 587261582, 15602674, 124855684, 101426887, 811638016
    .word -95911404, -767502030, -1706650, -13656951, -124377663, -995294666
    .word 98985216, 792099282, 92317976, 738746708, 17736730, 141932822
    .word -109792801, -878583715, 43207719, 345756716, -39921512, -319459837
    .word 102886818, 823320673, -109901095, -879450305, 118232583, 946120520
    .word -7691513, -61549009, -15515676, -124159509, 102518035, 820369598
    .word 4418993, 35361656, 93613712, 749115444, -110438365, -883749646
    .word -104334551, -834905719, 9037396, 72319031, 23951689, 191666154
    .word 107506771, 860290451, 120883129, 967330714, 13220339, 105791768
    .word -82981608, -664035244, -67711882, -541843876, -10491136, -83952146
    .word 114945544, 919816984, -45944037, -367653274, -73891695, -591295962
    .word -50214735, -401828244, 21823146, 174633132, 51202908, 409735800
    .word 51067937, 408655735, 67715314, 541871339, 5886820, 47107498
    .word -69051764, -552565877, 12510248, 100109480, 108437464, 867738040
    .word -49156688, -393361543, 68608212, 549016486, -21515166, -172168615
    .word 23108841, 184921518, -118191583, -945792430, -107770128, -862397885
    .word 114706887, 917907203, -54558996, -436591880, 86881995, 695246913
    .word -20811325, -166536340, -14940772, -119559013, 106928693, 855664556
    .word 123038553, 984578843, -91572514, -732781374, -74767754, -598306360
    .word 128942751, 1031825403, -35953266, -287705148, -73947968, -591746270
    .word 9520717, 76186661, -56611881, -453019472, 47713217, 381810602
    .word -59388715, -475240247, -3270975, -26174989, 36322876, 290662840
    .word 119749577, 958259806, 115627430, 925273571, -127973226, -1024067073
    .word -113429154, -907682531, 94082674, 752868171, 64102303, 512959311
    .word -111265682, -890370000, 37223889, 297872924, -20110258, -160926263
    .word 83304427, 666618506, 47752774, 382127145, -115610341, -925136821
    .word 29921580, 239438403, 103903783, 831458628, 63535012, 508419736
    .word -134000090, -1072295231, -17807350, -142497938, -127801520, -1022693047
    .word -102375674, -819230397, 125651229, 1005485993, 128591575, 1029015224
    .word 3878254, 31034556, -24918322, -199401342, -15736747, -125928563
    .word -89254573, -714232751, -96190084, -769732082, -42065154, -336613684
    .word 115806614, 926707436, -37440707, -299607945, 4454410, 35645070
    .word -9414919, -75340044, 106306913, 850688950, 15602674, 124855684
    .word 55727567, 445943016, -7754776, -62055252, 92317976, 738746708
    .word -67254375, -538182814, 93764011, 750318166, -109901095, -879450305
    .word 121124244, 969260164, -99649807, -797417470, 93613712, 749115444
    .word -132164132, -1057603532, 88127483, 705213554, 120883129, 967330714
    .word 126072923, 1008860472, -11944039, -95578563, -45944037, -367653274
    .word -60782569, -486394142, 25222372, 201834411, 67715314, 541871339
    .word -24205183, -193694663, -71927331, -575576733, 68608212, 549016486
    .word -85498686, -684177400, 36614586, 292997161, -54558996, -436591880
    .word -42722607, -341874753, -27713420, -221768270, -91572514, -732781374
    .word 88821917, 710770552, -76743979, -614120503, -56611881, -453019472
    .word -49626684, -397122543, 4794946, 38370107, 115627430, 925273571
    .word 13596686, 108803371, -63128252, -505164762, 37223889, 297872924
    .word -118091437, -944991042, -17525989, -140246431, 103903783, 831458628
    .word -79164149, -633487182, 75583593, 604834865, 125651229, 1005485993
    .word 121332539, 970926981, 105024062, 840423322, -96190084, -769732082
    .word -101151488, -809434219, -104033509, -832496721, 106306913, 850688950
    .word -121932161, -975725275, 115697307, 925832740, 93764011, 750318166
    .word 66259732, 530223484, -22317756, -178591099, 88127483, 705213554
    .word 132098104, 1057075162, 132686605, 1061784464, 25222372, 201834411
    .word 70826107, 566764520, 15365303, 122956194, 36614586, 292997161
    .word -65096108, -520911935, -22520666, -180214825, -76743979, -614120503
    .word -4004551, -32045209, 92142969, 737346267, -63128252, -505164762
    .word -127054605, -1016716086, -26837670, -214760345, 75583593, 604834865
    .word -38942633, -311626654, 9337603, 74721347, -104033509, -832496721
    .word -43267870, -346238056, -102925652, -823631430, -22317756, -178591099
    .word -83793240, -670530084, -72682071, -581616312, 15365303, 122956194
    .word -14152688, -113252609, 44834538, 358774843, 92142969, 737346267
    .word 92708973, 741875543, 86686419, 693681875, 9337603, 74721347
    .word 24497606, 196034690, 19853723, 158873419, -72682071, -581616312
    .word -118154191, -945493212, 43095635, 344859797, 86686419, 693681875
    .word -32232612, -257931738, -64864388, -519057666, 43095635, 344859797
.Lwntt_i1_8:
    .word 1, 8
    .word -15602674, -124855684
    .word -101426887, -811638016
    .word -73387536, -587261582
.Lwntt_bottom1:
    .word 101426887, 811638016
    .word -101426887, -811638016
.Lwntt_quartic_twists1:
    .word 1, 8
    .word -1, -8
    .word 101426887, 811638016
    .word -101426887, -811638016
    .word 73387536, 587261582
    .word -73387536, -587261582
    .word 15602674, 124855684
    .word -15602674, -124855684
    .word -78220446, -625935484
    .word 78220446, 625935484
    .word 86881995, 695246913
    .word -86881995, -695246913
    .word -9414919, -75340044
    .word 9414919, 75340044
    .word 106306913, 850688950
    .word -106306913, -850688950
    .word -4562919, -36513381
    .word 4562919, 36513381
    .word 13220339, 105791768
    .word -13220339, -105791768
    .word 114706887, 917907203
    .word -114706887, -917907203
    .word -54558996, -436591880
    .word 54558996, 436591880
    .word -26199714, -209655295
    .word 26199714, 209655295
    .word -20110258, -160926263
    .word 20110258, 160926263
    .word -101151488, -809434219
    .word 101151488, 809434219
    .word -104033509, -832496721
    .word 104033509, 832496721
    .word 7876743, 63031256
    .word -7876743, -63031256
    .word 118232583, 946120520
    .word -118232583, -946120520
    .word 107506771, 860290451
    .word -107506771, -860290451
    .word 120883129, 967330714
    .word -120883129, -967330714
    .word -49536793, -396403218
    .word 49536793, 396403218
    .word 47713217, 381810602
    .word -47713217, -381810602
    .word -85498686, -684177400
    .word 85498686, 684177400
    .word 36614586, 292997161
    .word -36614586, -292997161
    .word -59013034, -472233973
    .word 59013034, 472233973
    .word 5886820, 47107498
    .word -5886820, -47107498
    .word -111265682, -890370000
    .word 111265682, 890370000
    .word 37223889, 297872924
    .word -37223889, -297872924
    .word -122782605, -982530696
    .word 122782605, 982530696
    .word 128591575, 1029015224
    .word -128591575, -1029015224
    .word -38942633, -311626654
    .word 38942633, 311626654
    .word 9337603, 74721347
    .word -9337603, -74721347
    .word 57851291, 462937476
    .word -57851291, -462937476
    .word 17736730, 141932822
    .word -17736730, -141932822
    .word 102886818, 823320673
    .word -102886818, -823320673
    .word -109901095, -879450305
    .word 109901095, 879450305
    .word 66429461, 531581689
    .word -66429461, -531581689
    .word -74767754, -598306360
    .word 74767754, 598306360
    .word -132164132, -1057603532
    .word 132164132, 1057603532
    .word 88127483, 705213554
    .word -88127483, -705213554
    .word 39511673, 316180224
    .word -39511673, -316180224
    .word -73891695, -591295962
    .word 73891695, 591295962
    .word 9520717, 76186661
    .word -9520717, -76186661
    .word -56611881, -453019472
    .word 56611881, 453019472
    .word -92106720, -737056196
    .word 92106720, 737056196
    .word 63535012, 508419736
    .word -63535012, -508419736
    .word 70826107, 566764520
    .word -70826107, -566764520
    .word 15365303, 122956194
    .word -15365303, -122956194
    .word -74587161, -596861219
    .word 74587161, 596861219
    .word -110438365, -883749646
    .word 110438365, 883749646
    .word 51067937, 408655735
    .word -51067937, -408655735
    .word 67715314, 541871339
    .word -67715314, -541871339
    .word 118147258, 945437733
    .word -118147258, -945437733
    .word -127973226, -1024067073
    .word 127973226, 1024067073
    .word 13596686, 108803371
    .word -13596686, -108803371
    .word -63128252, -505164762
    .word 63128252, 505164762
    .word -97187925, -777717003
    .word 97187925, 777717003
    .word -21515166, -172168615
    .word 21515166, 172168615
    .word -102375674, -819230397
    .word 102375674, 819230397
    .word 125651229, 1005485993
    .word -125651229, -1005485993
    .word -55918284, -447469171
    .word 55918284, 447469171
    .word -42065154, -336613684
    .word 42065154, 336613684
    .word 92708973, 741875543
    .word -92708973, -741875543
    .word 86686419, 693681875
    .word -86686419, -693681875
    .word 38966950, 311821243
    .word -38966950, -311821243
    .word -124377663, -995294666
    .word 124377663, 995294666
    .word 98985216, 792099282
    .word -98985216, -792099282
    .word 92317976, 738746708
    .word -92317976, -738746708
    .word 55462950, 443825499
    .word -55462950, -443825499
    .word 106928693, 855664556
    .word -106928693, -855664556
    .word -67254375, -538182814
    .word 67254375, 538182814
    .word 93764011, 750318166
    .word -93764011, -750318166
    .word 27021900, 216234590
    .word -27021900, -216234590
    .word -10491136, -83952146
    .word 10491136, 83952146
    .word 123038553, 984578843
    .word -123038553, -984578843
    .word -91572514, -732781374
    .word 91572514, 732781374
    .word -55413909, -443433063
    .word 55413909, 443433063
    .word -115610341, -925136821
    .word 115610341, 925136821
    .word 66259732, 530223484
    .word -66259732, -530223484
    .word -22317756, -178591099
    .word 22317756, 178591099
    .word 95419867, 763568654
    .word -95419867, -763568654
    .word 102518035, 820369598
    .word -102518035, -820369598
    .word 114945544, 919816984
    .word -114945544, -919816984
    .word -45944037, -367653274
    .word 45944037, 367653274
    .word 2724105, 21798827
    .word -2724105, -21798827
    .word 36322876, 290662840
    .word -36322876, -290662840
    .word 88821917, 710770552
    .word -88821917, -710770552
    .word -76743979, -614120503
    .word 76743979, 614120503
    .word -103003154, -824251616
    .word 103003154, 824251616
    .word 108437464, 867738040
    .word -108437464, -867738040
    .word 29921580, 239438403
    .word -29921580, -239438403
    .word 103903783, 831458628
    .word -103903783, -831458628
    .word 108101327, 865048205
    .word -108101327, -865048205
    .word -15736747, -125928563
    .word 15736747, 125928563
    .word -83793240, -670530084
    .word 83793240, 670530084
    .word -72682071, -581616312
    .word 72682071, 581616312
    .word -75049144, -600558098
    .word 75049144, 600558098
    .word -39921512, -319459837
    .word 39921512, 319459837
    .word 4418993, 35361656
    .word -4418993, -35361656
    .word 93613712, 749115444
    .word -93613712, -749115444
    .word 117471452, 940029799
    .word -117471452, -940029799
    .word -73947968, -591746270
    .word 73947968, 591746270
    .word -60782569, -486394142
    .word 60782569, 486394142
    .word 25222372, 201834411
    .word -25222372, -201834411
    .word -87560843, -700679189
    .word 87560843, 700679189
    .word 51202908, 409735800
    .word -51202908, -409735800
    .word 119749577, 958259806
    .word -119749577, -958259806
    .word 115627430, 925273571
    .word -115627430, -925273571
    .word 115853220, 927080387
    .word -115853220, -927080387
    .word -127801520, -1022693047
    .word 127801520, 1022693047
    .word -4004551, -32045209
    .word 4004551, 32045209
    .word 92142969, 737346267
    .word -92142969, -737346267
    .word 103195544, 825791159
    .word -103195544, -825791159
    .word 23951689, 191666154
    .word -23951689, -191666154
    .word -49156688, -393361543
    .word 49156688, 393361543
    .word 68608212, 549016486
    .word -68608212, -549016486
    .word -19030134, -152282897
    .word 19030134, 152282897
    .word 64102303, 512959311
    .word -64102303, -512959311
    .word -79164149, -633487182
    .word 79164149, 633487182
    .word 75583593, 604834865
    .word -75583593, -604834865
    .word -51494956, -412072826
    .word 51494956, 412072826
    .word -107770128, -862397885
    .word 107770128, 862397885
    .word -89254573, -714232751
    .word 89254573, 714232751
    .word -96190084, -769732082
    .word 96190084, 769732082
    .word -39566197, -316616536
    .word 39566197, 316616536
    .word 4454410, 35645070
    .word -4454410, -35645070
    .word -118154191, -945493212
    .word 118154191, 945493212
    .word 43095635, 344859797
    .word -43095635, -344859797
    .word 4134539, 33085399
    .word -4134539, -33085399
    .word 111022075, 888420609
    .word -111022075, -888420609
    .word -95911404, -767502030
    .word 95911404, 767502030
    .word -1706650, -13656951
    .word 1706650, 13656951
    .word -81349204, -650972424
    .word 81349204, 650972424
    .word 62563710, 500647185
    .word -62563710, -500647185
    .word 55727567, 445943016
    .word -55727567, -445943016
    .word -7754776, -62055252
    .word 7754776, 62055252
    .word -5372370, -42990768
    .word 5372370, 42990768
    .word 90226001, 722006310
    .word -90226001, -722006310
    .word -20811325, -166536340
    .word 20811325, 166536340
    .word -14940772, -119559013
    .word 14940772, 119559013
    .word -64134454, -513216589
    .word 64134454, 513216589
    .word -131504992, -1052328963
    .word 131504992, 1052328963
    .word -121932161, -975725275
    .word 121932161, 975725275
    .word 115697307, 925832740
    .word -115697307, -925832740
    .word -68134589, -545226461
    .word 68134589, 545226461
    .word -33954732, -271712483
    .word 33954732, 271712483
    .word -82981608, -664035244
    .word 82981608, 664035244
    .word -67711882, -541843876
    .word 67711882, 541843876
    .word -9552730, -76442835
    .word 9552730, 76442835
    .word -13762479, -110130080
    .word 13762479, 110130080
    .word -42722607, -341874753
    .word 42722607, 341874753
    .word -27713420, -221768270
    .word 27713420, 221768270
    .word 109808184, 878706813
    .word -109808184, -878706813
    .word -48497404, -388085822
    .word 48497404, 388085822
    .word 83304427, 666618506
    .word -83304427, -666618506
    .word 47752774, 382127145
    .word -47752774, -382127145
    .word -52252226, -418132650
    .word 52252226, 418132650
    .word -104393257, -835375496
    .word 104393257, 835375496
    .word -43267870, -346238056
    .word 43267870, 346238056
    .word -102925652, -823631430
    .word 102925652, 823631430
    .word 25037710, 200356709
    .word -25037710, -200356709
    .word -129234257, -1034158092
    .word 129234257, 1034158092
    .word -7691513, -61549009
    .word 7691513, 61549009
    .word -15515676, -124159509
    .word 15515676, 124159509
    .word 117346700, 939031509
    .word -117346700, -939031509
    .word -25432642, -203517033
    .word 25432642, 203517033
    .word 126072923, 1008860472
    .word -126072923, -1008860472
    .word -11944039, -95578563
    .word 11944039, 95578563
    .word 34062287, 272573159
    .word -34062287, -272573159
    .word -3587154, -28705116
    .word 3587154, 28705116
    .word -59388715, -475240247
    .word 59388715, 475240247
    .word -3270975, -26174989
    .word 3270975, 26174989
    .word -114464630, -915968615
    .word 114464630, 915968615
    .word -40346014, -322856786
    .word 40346014, 322856786
    .word -65096108, -520911935
    .word 65096108, 520911935
    .word -22520666, -180214825
    .word 22520666, 180214825
    .word 61038907, 488445410
    .word -61038907, -488445410
    .word 119108456, 953129429
    .word -119108456, -953129429
    .word -69051764, -552565877
    .word 69051764, 552565877
    .word 12510248, 100109480
    .word -12510248, -100109480
    .word 82178728, 657610440
    .word -82178728, -657610440
    .word 10257185, 82080024
    .word -10257185, -82080024
    .word -118091437, -944991042
    .word 118091437, 944991042
    .word -17525989, -140246431
    .word 17525989, 140246431
    .word -125111089, -1001163686
    .word 125111089, 1001163686
    .word -88798199, -710580756
    .word 88798199, 710580756
    .word 3878254, 31034556
    .word -3878254, -31034556
    .word -24918322, -199401342
    .word 24918322, 199401342
    .word -12860286, -102910553
    .word 12860286, 102910553
    .word 117938043, 943763553
    .word -117938043, -943763553
    .word 24497606, 196034690
    .word -24497606, -196034690
    .word 19853723, 158873419
    .word -19853723, -158873419
    .word -52795642, -422481172
    .word 52795642, 422481172
    .word 107729687, 862074269
    .word -107729687, -862074269
    .word -109792801, -878583715
    .word 109792801, 878583715
    .word 43207719, 345756716
    .word -43207719, -345756716
    .word -25791805, -206391126
    .word 25791805, 206391126
    .word 128902553, 1031503731
    .word -128902553, -1031503731
    .word 121124244, 969260164
    .word -121124244, -969260164
    .word -99649807, -797417470
    .word 99649807, 797417470
    .word 86195465, 689753164
    .word -86195465, -689753164
    .word 100397153, 803397881
    .word -100397153, -803397881
    .word 128942751, 1031825403
    .word -128942751, -1031825403
    .word -35953266, -287705148
    .word 35953266, 287705148
    .word -93748220, -750191804
    .word 93748220, 750191804
    .word -18080430, -144683178
    .word 18080430, 144683178
    .word 132098104, 1057075162
    .word -132098104, -1057075162
    .word 132686605, 1061784464
    .word -132686605, -1061784464
    .word -74507942, -596227292
    .word 74507942, 596227292
    .word 75956628, 607819964
    .word -75956628, -607819964
    .word -50214735, -401828244
    .word 50214735, 401828244
    .word 21823146, 174633132
    .word -21823146, -174633132
    .word 44958194, 359764363
    .word -44958194, -359764363
    .word -96474984, -772011909
    .word 96474984, 772011909
    .word -49626684, -397122543
    .word 49626684, 397122543
    .word 4794946, 38370107
    .word -4794946, -38370107
    .word -83819223, -670738005
    .word 83819223, 670738005
    .word 133053517, 1064720566
    .word -133053517, -1064720566
    .word -134000090, -1072295231
    .word 134000090, 1072295231
    .word -17807350, -142497938
    .word 17807350, 142497938
    .word -61449564, -491731568
    .word 61449564, 491731568
    .word 106991417, 856166486
    .word -106991417, -856166486
    .word -14152688, -113252609
    .word 14152688, 113252609
    .word 44834538, 358774843
    .word -44834538, -358774843
    .word -95266637, -762342477
    .word 95266637, 762342477
    .word -93434602, -747682170
    .word 93434602, 747682170
    .word -104334551, -834905719
    .word 104334551, 834905719
    .word 9037396, 72319031
    .word -9037396, -72319031
    .word 118237642, 946161003
    .word -118237642, -946161003
    .word 3118742, 24956790
    .word -3118742, -24956790
    .word -24205183, -193694663
    .word 24205183, 193694663
    .word -71927331, -575576733
    .word 71927331, 575576733
    .word 9228829, 73850915
    .word -9228829, -73850915
    .word 49777014, 398325514
    .word -49777014, -398325514
    .word -113429154, -907682531
    .word 113429154, 907682531
    .word 94082674, 752868171
    .word -94082674, -752868171
    .word 1188293, 9508956
    .word -1188293, -9508956
    .word 118637514, 949360858
    .word -118637514, -949360858
    .word -127054605, -1016716086
    .word 127054605, 1016716086
    .word -26837670, -214760345
    .word 26837670, 214760345
    .word 103612677, 829129140
    .word -103612677, -829129140
    .word -42778835, -342324701
    .word 42778835, 342324701
    .word 23108841, 184921518
    .word -23108841, -184921518
    .word -118191583, -945792430
    .word 118191583, 945792430
    .word -124234445, -994148607
    .word 124234445, 994148607
    .word -35093625, -280826130
    .word 35093625, 280826130
    .word 121332539, 970926981
    .word -121332539, -970926981
    .word 105024062, 840423322
    .word -105024062, -840423322
    .word 94157614, 753467855
    .word -94157614, -753467855
    .word -33271262, -266243221
    .word 33271262, 266243221
    .word 115806614, 926707436
    .word -115806614, -926707436
    .word -37440707, -299607945
    .word 37440707, 299607945
    .word -41814363, -334606805
    .word 41814363, 334606805
    .word 71490907, 572084382
    .word -71490907, -572084382
    .word -32232612, -257931738
    .word 32232612, 257931738
    .word -64864388, -519057666
    .word 64864388, 519057666
.Lwntt_radix8_1:
    .word 1, 8, 73387536, 587261582, 101426887, 811638016, 15602674, 124855684
    .word 1, 8, -15602674, -124855684, -101426887, -811638016, -73387536, -587261582
    .word 44495105, 356058633, 28892431, 231202949
    .word 88990210, 712117266, 57784862, 462405898
    .word 134180865, 134180865, 134180865, 134180865
.Lwntt_f1_layers_16:
    .word 1, 8
    .word -78220446, -625935484
    .word 1, 8
    .word -4562919, -36513381
    .word 101426887, 811638016
    .word 13220339, 105791768
    .word 73387536, 587261582
    .word -9414919, -75340044
    .word -78220446, -625935484
    .word -26199714, -209655295
    .word 86881995, 695246913
    .word -20110258, -160926263
    .word 101426887, 811638016
    .word 86881995, 695246913
    .word 73387536, 587261582
    .word 114706887, 917907203
    .word 15602674, 124855684
    .word -54558996, -436591880
    .word 15602674, 124855684
    .word 106306913, 850688950
    .word -9414919, -75340044
    .word -101151488, -809434219
    .word 106306913, 850688950
    .word -104033509, -832496721
.Lwntt_i1_layers_16:
    .word 1, 8
    .word -106306913, -850688950
    .word 1, 8
    .word 104033509, 832496721
    .word -101426887, -811638016
    .word 101151488, 809434219
    .word -15602674, -124855684
    .word -86881995, -695246913
    .word -106306913, -850688950
    .word 54558996, 436591880
    .word 9414919, 75340044
    .word -114706887, -917907203
    .word -101426887, -811638016
    .word 9414919, 75340044
    .word -15602674, -124855684
    .word 20110258, 160926263
    .word -73387536, -587261582
    .word 26199714, 209655295
    .word -73387536, -587261582
    .word 78220446, 625935484
    .word -86881995, -695246913
    .word -13220339, -105791768
    .word 78220446, 625935484
    .word 4562919, 36513381
.Lwntt_f1_layers_64:
    .word 1, 8
    .word 7876743, 63031256
    .word 1, 8
    .word 57851291, 462937476
    .word 101426887, 811638016
    .word 17736730, 141932822
    .word -4562919, -36513381
    .word -59013034, -472233973
    .word 7876743, 63031256
    .word -74587161, -596861219
    .word 118232583, 946120520
    .word -110438365, -883749646
    .word -78220446, -625935484
    .word -49536793, -396403218
    .word -4562919, -36513381
    .word 39511673, 316180224
    .word 13220339, 105791768
    .word -73891695, -591295962
    .word -26199714, -209655295
    .word -122782605, -982530696
    .word -59013034, -472233973
    .word -97187925, -777717003
    .word 5886820, 47107498
    .word -21515166, -172168615
    .word 73387536, 587261582
    .word 107506771, 860290451
    .word -78220446, -625935484
    .word 66429461, 531581689
    .word 86881995, 695246913
    .word -74767754, -598306360
    .word 114706887, 917907203
    .word -111265682, -890370000
    .word -49536793, -396403218
    .word 118147258, 945437733
    .word 47713217, 381810602
    .word -127973226, -1024067073
    .word -9414919, -75340044
    .word -85498686, -684177400
    .word -26199714, -209655295
    .word -92106720, -737056196
    .word -20110258, -160926263
    .word 63535012, 508419736
    .word -101151488, -809434219
    .word -38942633, -311626654
    .word -122782605, -982530696
    .word -55918284, -447469171
    .word 128591575, 1029015224
    .word -42065154, -336613684
    .word 101426887, 811638016
    .word 118232583, 946120520
    .word 73387536, 587261582
    .word 102886818, 823320673
    .word 15602674, 124855684
    .word -109901095, -879450305
    .word 13220339, 105791768
    .word 5886820, 47107498
    .word 107506771, 860290451
    .word 51067937, 408655735
    .word 120883129, 967330714
    .word 67715314, 541871339
    .word 86881995, 695246913
    .word 47713217, 381810602
    .word 114706887, 917907203
    .word 9520717, 76186661
    .word -54558996, -436591880
    .word -56611881, -453019472
    .word -20110258, -160926263
    .word 128591575, 1029015224
    .word -111265682, -890370000
    .word -102375674, -819230397
    .word 37223889, 297872924
    .word 125651229, 1005485993
    .word 15602674, 124855684
    .word 120883129, 967330714
    .word -9414919, -75340044
    .word -132164132, -1057603532
    .word 106306913, 850688950
    .word 88127483, 705213554
    .word -54558996, -436591880
    .word 37223889, 297872924
    .word -85498686, -684177400
    .word 13596686, 108803371
    .word 36614586, 292997161
    .word -63128252, -505164762
    .word 106306913, 850688950
    .word 36614586, 292997161
    .word -101151488, -809434219
    .word 70826107, 566764520
    .word -104033509, -832496721
    .word 15365303, 122956194
    .word -104033509, -832496721
    .word 9337603, 74721347
    .word -38942633, -311626654
    .word 92708973, 741875543
    .word 9337603, 74721347
    .word 86686419, 693681875
.Lwntt_i1_layers_64:
    .word 1, 8
    .word -9337603, -74721347
    .word 1, 8
    .word -86686419, -693681875
    .word -101426887, -811638016
    .word -92708973, -741875543
    .word 104033509, 832496721
    .word -36614586, -292997161
    .word -9337603, -74721347
    .word -15365303, -122956194
    .word 38942633, 311626654
    .word -70826107, -566764520
    .word -106306913, -850688950
    .word -37223889, -297872924
    .word 104033509, 832496721
    .word 63128252, 505164762
    .word 101151488, 809434219
    .word -13596686, -108803371
    .word 54558996, 436591880
    .word -120883129, -967330714
    .word -36614586, -292997161
    .word -88127483, -705213554
    .word 85498686, 684177400
    .word 132164132, 1057603532
    .word -15602674, -124855684
    .word -128591575, -1029015224
    .word -106306913, -850688950
    .word -125651229, -1005485993
    .word 9414919, 75340044
    .word 102375674, 819230397
    .word 20110258, 160926263
    .word -47713217, -381810602
    .word -37223889, -297872924
    .word 56611881, 453019472
    .word 111265682, 890370000
    .word -9520717, -76186661
    .word -86881995, -695246913
    .word -5886820, -47107498
    .word 54558996, 436591880
    .word -67715314, -541871339
    .word -114706887, -917907203
    .word -51067937, -408655735
    .word -13220339, -105791768
    .word -118232583, -946120520
    .word -120883129, -967330714
    .word 109901095, 879450305
    .word -107506771, -860290451
    .word -102886818, -823320673
    .word -101426887, -811638016
    .word 38942633, 311626654
    .word -15602674, -124855684
    .word 42065154, 336613684
    .word -73387536, -587261582
    .word 55918284, 447469171
    .word 101151488, 809434219
    .word 85498686, 684177400
    .word -128591575, -1029015224
    .word -63535012, -508419736
    .word 122782605, 982530696
    .word 92106720, 737056196
    .word 9414919, 75340044
    .word 111265682, 890370000
    .word 20110258, 160926263
    .word 127973226, 1024067073
    .word 26199714, 209655295
    .word -118147258, -945437733
    .word -114706887, -917907203
    .word -107506771, -860290451
    .word -47713217, -381810602
    .word 74767754, 598306360
    .word 49536793, 396403218
    .word -66429461, -531581689
    .word -73387536, -587261582
    .word 122782605, 982530696
    .word -86881995, -695246913
    .word 21515166, 172168615
    .word 78220446, 625935484
    .word 97187925, 777717003
    .word 26199714, 209655295
    .word 49536793, 396403218
    .word -5886820, -47107498
    .word 73891695, 591295962
    .word 59013034, 472233973
    .word -39511673, -316180224
    .word 78220446, 625935484
    .word 59013034, 472233973
    .word -13220339, -105791768
    .word 110438365, 883749646
    .word 4562919, 36513381
    .word 74587161, 596861219
    .word 4562919, 36513381
    .word -7876743, -63031256
    .word -118232583, -946120520
    .word -17736730, -141932822
    .word -7876743, -63031256
    .word -57851291, -462937476
.Lwntt_i1_layers_256:
    .word 1, 8
    .word -43095635, -344859797
    .word 1, 8
    .word 64864388, 519057666
    .word -101426887, -811638016
    .word 32232612, 257931738
    .word -86686419, -693681875
    .word 72682071, 581616312
    .word -43095635, -344859797
    .word -19853723, -158873419
    .word 118154191, 945493212
    .word -24497606, -196034690
    .word -9337603, -74721347
    .word -92142969, -737346267
    .word -86686419, -693681875
    .word -44834538, -358774843
    .word -92708973, -741875543
    .word 14152688, 113252609
    .word -15365303, -122956194
    .word 22317756, 178591099
    .word 72682071, 581616312
    .word 102925652, 823631430
    .word 83793240, 670530084
    .word 43267870, 346238056
    .word 104033509, 832496721
    .word -75583593, -604834865
    .word -9337603, -74721347
    .word 26837670, 214760345
    .word 38942633, 311626654
    .word 127054605, 1016716086
    .word 63128252, 505164762
    .word 76743979, 614120503
    .word -92142969, -737346267
    .word 22520666, 180214825
    .word 4004551, 32045209
    .word 65096108, 520911935
    .word -36614586, -292997161
    .word -25222372, -201834411
    .word -15365303, -122956194
    .word -132686605, -1061784464
    .word -70826107, -566764520
    .word -132098104, -1057075162
    .word -88127483, -705213554
    .word -93764011, -750318166
    .word 22317756, 178591099
    .word -115697307, -925832740
    .word -66259732, -530223484
    .word 121932161, 975725275
    .word -106306913, -850688950
    .word 96190084, 769732082
    .word 104033509, 832496721
    .word -105024062, -840423322
    .word 101151488, 809434219
    .word -121332539, -970926981
    .word -125651229, -1005485993
    .word -103903783, -831458628
    .word -75583593, -604834865
    .word 17525989, 140246431
    .word 79164149, 633487182
    .word 118091437, 944991042
    .word -37223889, -297872924
    .word -115627430, -925273571
    .word 63128252, 505164762
    .word -4794946, -38370107
    .word -13596686, -108803371
    .word 49626684, 397122543
    .word 56611881, 453019472
    .word 91572514, 732781374
    .word 76743979, 614120503
    .word 27713420, 221768270
    .word -88821917, -710770552
    .word 42722607, 341874753
    .word 54558996, 436591880
    .word -68608212, -549016486
    .word -36614586, -292997161
    .word 71927331, 575576733
    .word 85498686, 684177400
    .word 24205183, 193694663
    .word -67715314, -541871339
    .word 45944037, 367653274
    .word -25222372, -201834411
    .word 11944039, 95578563
    .word 60782569, 486394142
    .word -126072923, -1008860472
    .word -120883129, -967330714
    .word -93613712, -749115444
    .word -88127483, -705213554
    .word 99649807, 797417470
    .word 132164132, 1057603532
    .word -121124244, -969260164
    .word 109901095, 879450305
    .word -92317976, -738746708
    .word -93764011, -750318166
    .word 7754776, 62055252
    .word 67254375, 538182814
    .word -55727567, -445943016
    .word -15602674, -124855684
    .word -4454410, -35645070
    .word -106306913, -850688950
    .word 37440707, 299607945
    .word 9414919, 75340044
    .word -115806614, -926707436
    .word 42065154, 336613684
    .word 15736747, 125928563
    .word 96190084, 769732082
    .word 24918322, 199401342
    .word 89254573, 714232751
    .word -3878254, -31034556
    .word -128591575, -1029015224
    .word 127801520, 1022693047
    .word -125651229, -1005485993
    .word 17807350, 142497938
    .word 102375674, 819230397
    .word 134000090, 1072295231
    .word -63535012, -508419736
    .word 115610341, 925136821
    .word -103903783, -831458628
    .word -47752774, -382127145
    .word -29921580, -239438403
    .word -83304427, -666618506
    .word 20110258, 160926263
    .word -64102303, -512959311
    .word -37223889, -297872924
    .word -94082674, -752868171
    .word 111265682, 890370000
    .word 113429154, 907682531
    .word 127973226, 1024067073
    .word -36322876, -290662840
    .word -115627430, -925273571
    .word 3270975, 26174989
    .word -119749577, -958259806
    .word 59388715, 475240247
    .word -47713217, -381810602
    .word 73947968, 591746270
    .word 56611881, 453019472
    .word 35953266, 287705148
    .word -9520717, -76186661
    .word -128942751, -1031825403
    .word 74767754, 598306360
    .word -106928693, -855664556
    .word 91572514, 732781374
    .word 14940772, 119559013
    .word -123038553, -984578843
    .word 20811325, 166536340
    .word -86881995, -695246913
    .word 107770128, 862397885
    .word 54558996, 436591880
    .word 118191583, 945792430
    .word -114706887, -917907203
    .word -23108841, -184921518
    .word 21515166, 172168615
    .word -108437464, -867738040
    .word -68608212, -549016486
    .word -12510248, -100109480
    .word 49156688, 393361543
    .word 69051764, 552565877
    .word -5886820, -47107498
    .word -51202908, -409735800
    .word -67715314, -541871339
    .word -21823146, -174633132
    .word -51067937, -408655735
    .word 50214735, 401828244
    .word 73891695, 591295962
    .word 10491136, 83952146
    .word 45944037, 367653274
    .word 67711882, 541843876
    .word -114945544, -919816984
    .word 82981608, 664035244
    .word -13220339, -105791768
    .word -23951689, -191666154
    .word -120883129, -967330714
    .word -9037396, -72319031
    .word -107506771, -860290451
    .word 104334551, 834905719
    .word 110438365, 883749646
    .word -102518035, -820369598
    .word -93613712, -749115444
    .word 15515676, 124159509
    .word -4418993, -35361656
    .word 7691513, 61549009
    .word -118232583, -946120520
    .word 39921512, 319459837
    .word 109901095, 879450305
    .word -43207719, -345756716
    .word -102886818, -823320673
    .word 109792801, 878583715
    .word -17736730, -141932822
    .word 124377663, 995294666
    .word -92317976, -738746708
    .word 1706650, 13656951
    .word -98985216, -792099282
    .word 95911404, 767502030
    .word -101426887, -811638016
    .word 118154191, 945493212
    .word -15602674, -124855684
    .word -71490907, -572084382
    .word -73387536, -587261582
    .word 41814363, 334606805
    .word -92708973, -741875543
    .word 83793240, 670530084
    .word -4454410, -35645070
    .word -117938043, -943763553
    .word 39566197, 316616536
    .word 12860286, 102910553
    .word 38942633, 311626654
    .word 4004551, 32045209
    .word 42065154, 336613684
    .word -106991417, -856166486
    .word 55918284, 447469171
    .word 61449564, 491731568
    .word -70826107, -566764520
    .word -66259732, -530223484
    .word 15736747, 125928563
    .word 104393257, 835375496
    .word -108101327, -865048205
    .word 52252226, 418132650
    .word 101151488, 809434219
    .word 79164149, 633487182
    .word -128591575, -1029015224
    .word -118637514, -949360858
    .word 122782605, 982530696
    .word -1188293, -9508956
    .word -13596686, -108803371
    .word -88821917, -710770552
    .word 127801520, 1022693047
    .word 40346014, 322856786
    .word -115853220, -927080387
    .word 114464630, 915968615
    .word 85498686, 684177400
    .word 60782569, 486394142
    .word -63535012, -508419736
    .word 18080430, 144683178
    .word 92106720, 737056196
    .word 93748220, 750191804
    .word 132164132, 1057603532
    .word 67254375, 538182814
    .word 115610341, 925136821
    .word 131504992, 1052328963
    .word 55413909, 443433063
    .word 64134454, 513216589
    .word 9414919, 75340044
    .word 89254573, 714232751
    .word 20110258, 160926263
    .word 35093625, 280826130
    .word 26199714, 209655295
    .word 124234445, 994148607
    .word 102375674, 819230397
    .word -29921580, -239438403
    .word -64102303, -512959311
    .word -10257185, -82080024
    .word 19030134, 152282897
    .word -82178728, -657610440
    .word 111265682, 890370000
    .word -119749577, -958259806
    .word 127973226, 1024067073
    .word 96474984, 772011909
    .word -118147258, -945437733
    .word -44958194, -359764363
    .word -9520717, -76186661
    .word -123038553, -984578843
    .word -36322876, -290662840
    .word 13762479, 110130080
    .word -2724105, -21798827
    .word 9552730, 76442835
    .word -114706887, -917907203
    .word 49156688, 393361543
    .word -47713217, -381810602
    .word -3118742, -24956790
    .word 49536793, 396403218
    .word -118237642, -946161003
    .word -51067937, -408655735
    .word -114945544, -919816984
    .word 73947968, 591746270
    .word 25432642, 203517033
    .word -117471452, -940029799
    .word -117346700, -939031509
    .word -107506771, -860290451
    .word -4418993, -35361656
    .word 74767754, 598306360
    .word -128902553, -1031503731
    .word -66429461, -531581689
    .word 25791805, 206391126
    .word -102886818, -823320673
    .word -98985216, -792099282
    .word -106928693, -855664556
    .word -62563710, -500647185
    .word -55462950, -443825499
    .word 81349204, 650972424
    .word -73387536, -587261582
    .word 39566197, 316616536
    .word -86881995, -695246913
    .word 33271262, 266243221
    .word 78220446, 625935484
    .word -94157614, -753467855
    .word 55918284, 447469171
    .word -108101327, -865048205
    .word 107770128, 862397885
    .word 88798199, 710580756
    .word 51494956, 412072826
    .word 125111089, 1001163686
    .word 122782605, 982530696
    .word -115853220, -927080387
    .word 21515166, 172168615
    .word -133053517, -1064720566
    .word 97187925, 777717003
    .word 83819223, 670738005
    .word 92106720, 737056196
    .word 55413909, 443433063
    .word -108437464, -867738040
    .word 48497404, 388085822
    .word 103003154, 824251616
    .word -109808184, -878706813
    .word 26199714, 209655295
    .word 19030134, 152282897
    .word -5886820, -47107498
    .word -49777014, -398325514
    .word 59013034, 472233973
    .word -9228829, -73850915
    .word -118147258, -945437733
    .word -2724105, -21798827
    .word -51202908, -409735800
    .word 3587154, 28705116
    .word 87560843, 700679189
    .word -34062287, -272573159
    .word 49536793, 396403218
    .word -117471452, -940029799
    .word 73891695, 591295962
    .word -100397153, -803397881
    .word -39511673, -316180224
    .word -86195465, -689753164
    .word -66429461, -531581689
    .word -55462950, -443825499
    .word 10491136, 83952146
    .word -90226001, -722006310
    .word -27021900, -216234590
    .word 5372370, 42990768
    .word 78220446, 625935484
    .word 51494956, 412072826
    .word -13220339, -105791768
    .word 42778835, 342324701
    .word 4562919, 36513381
    .word -103612677, -829129140
    .word 97187925, 777717003
    .word 103003154, 824251616
    .word -23951689, -191666154
    .word -119108456, -953129429
    .word -103195544, -825791159
    .word -61038907, -488445410
    .word 59013034, 472233973
    .word 87560843, 700679189
    .word 110438365, 883749646
    .word -75956628, -607819964
    .word 74587161, 596861219
    .word 74507942, 596227292
    .word -39511673, -316180224
    .word -27021900, -216234590
    .word -102518035, -820369598
    .word 33954732, 271712483
    .word -95419867, -763568654
    .word 68134589, 545226461
    .word 4562919, 36513381
    .word -103195544, -825791159
    .word -118232583, -946120520
    .word 93434602, 747682170
    .word -7876743, -63031256
    .word 95266637, 762342477
    .word 74587161, 596861219
    .word -95419867, -763568654
    .word 39921512, 319459837
    .word 129234257, 1034158092
    .word 75049144, 600558098
    .word -25037710, -200356709
    .word -7876743, -63031256
    .word 75049144, 600558098
    .word -17736730, -141932822
    .word -107729687, -862074269
    .word -57851291, -462937476
    .word 52795642, 422481172
    .word -57851291, -462937476
    .word -38966950, -311821243
    .word 124377663, 995294666
    .word -111022075, -888420609
    .word -38966950, -311821243
    .word -4134539, -33085399
.Lwntt_constants2:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word 116174805, 116174805, 116174805, 116174805
    .word 1859932086, 1859932086, 1859932086, 1859932086
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -89665936, -89665936, -89665936, -89665936
    .word 141045835, 141045835, 141045835, 141045835
    .word 2258111594, 2258111594, 2258111594, 2258111594
    .word -127020560, -127020560, -127020560, -127020560
.Lwntt_f2_512:
    .word 1, 8
    .word -16639045, -133193654
    .word -99861677, -799381317
    .word -98069413, -785034448
    .word -49928339, -399670650
    .word -56227049, -450091104
    .word 131649596, 1053839977
    .word 47646620, 381405750
    .word -117892436, -943715483
    .word -75494166, -604322175
    .word 98216542, 786212199
    .word -57618341, -461228238
    .word -60800045, -486697415
    .word 2605472, 20856506
    .word 127452960, 1020246385
    .word -88018073, -704574620
    .word 69885033, 559421706
    .word -104286389, -834800631
    .word 31070849, 248718597
    .word -70590718, -565070634
    .word 48352741, 387058168
    .word -73248749, -586347868
    .word -113005484, -904595990
    .word -89535838, -716724155
    .word -55190071, -441790214
    .word -34637442, -277268766
    .word -128925401, -1032033107
    .word -73617224, -589297468
    .word -120434027, -964060628
    .word 38637400, 309287973
    .word -115044796, -920920450
    .word 47396574, 379404161
    .word 52517198, 420394171
    .word 20097467, 160877927
    .word 58964421, 472003454
    .word 35866541, 287107563
    .word -22737910, -182014372
    .word 84759658, 678491380
    .word -45052207, -360637770
    .word -46056828, -368679647
    .word -116485153, -932450343
    .word -100840673, -807218068
    .word 7845167, 62799666
    .word 53197579, 425840543
    .word -76012895, -608474541
    .word -117615011, -941494727
    .word -12839572, -102779307
    .word 114090790, 913283741
    .word 69789806, 558659425
    .word -30118176, -241092558
    .word -133292888, -1066994342
    .word -17858354, -142954084
    .word -3577397, -28636654
    .word 95014288, 760578521
    .word -108149749, -865726386
    .word -56360257, -451157419
    .word 125456302, 1004263366
    .word -94484126, -756334635
    .word 26084653, 208804667
    .word 57030299, 456521029
    .word 115684711, 926042896
    .word 78600981, 629191874
    .word 66429598, 531761343
    .word -133967403, -1072393757
    .word 124482626, 996469201
    .word 21344664, 170861597
    .word 42890591, 343334281
    .word 96262358, 770569179
    .word 104829071, 839144738
    .word 13067064, 104600355
    .word -51200060, -409850631
    .word -25343096, -202868588
    .word 27428934, 219565483
    .word -80682354, -645853027
    .word 4725806, 37829537
    .word -73308017, -586822302
    .word -116550516, -932973566
    .word -96077656, -769090661
    .word -50074309, -400839123
    .word 82222900, 658184922
    .word 134059974, 1073134777
    .word -1892507, -15149302
    .word 55003972, 440300512
    .word -115002134, -920578945
    .word 39157366, 313450242
    .word -93069016, -745006841
    .word -121332824, -971255396
    .word 92804983, 742893287
    .word -105970300, -848280146
    .word -122246870, -978572229
    .word 90820089, 727004438
    .word -15881323, -127128176
    .word 90866982, 727379811
    .word 131515345, 1052765313
    .word -41677844, -333626380
    .word 74590150, 597085630
    .word -124877012, -999626216
    .word -6966731, -55767886
    .word 121449429, 972188805
    .word 119958553, 960254513
    .word 64659600, 517592712
    .word 84290247, 674733798
    .word 45842950, 366967578
    .word -49119459, -393195658
    .word -128193376, -1026173331
    .word 65693302, 525867378
    .word -31623622, -253143482
    .word -6976342, -55844821
    .word -118844425, -951336046
    .word 14690574, 117596367
    .word -96674195, -773865887
    .word 7633563, 61105800
    .word -123297366, -986981330
    .word 103830774, 831153485
    .word -120207977, -962251124
    .word -49414510, -395557508
    .word -131918181, -1055989969
    .word 81658719, 653668717
    .word -61586562, -492993393
    .word 68341243, 547063843
    .word 79666411, 637720519
    .word -14561775, -116565345
    .word -42006164, -336254544
    .word -77364038, -619290286
    .word -86484410, -692297822
    .word -85034528, -680691683
    .word 124824741, 999207792
    .word 9905612, 79293292
    .word -12582931, -100724925
    .word -67729266, -542165037
    .word -6741907, -53968195
    .word 44223797, 354006443
    .word -66627799, -533347920
    .word -121933950, -976067341
    .word 16401425, 131291534
    .word 82643231, 661549623
    .word 68691269, 549865761
    .word -110165306, -881860690
    .word -15849979, -126877271
    .word 76663950, 613686162
    .word -7933004, -63502791
    .word -73171330, -585728138
    .word -50925505, -407652850
    .word 39022822, 312373232
    .word 132229216, 1058479769
    .word 89014870, 712553866
    .word 72697127, 581932197
    .word -68817564, -550876738
    .word -101493997, -812447852
    .word 61088290, 489004783
    .word 35837229, 286872924
    .word -16850576, -134886936
    .word 118622795, 949561923
    .word 35205494, 281815958
    .word 31745205, 254116740
    .word 18231904, 145944309
    .word 73411920, 587654033
    .word 12157829, 97322032
    .word 109583034, 877199669
    .word 104683881, 837982509
    .word 50099529, 401041007
    .word 126142805, 1009758744
    .word -111613518, -893453461
    .word -112666230, -901880301
    .word 19256646, 154147251
    .word -115677801, -925987583
    .word 34121762, 273140807
    .word -116018744, -928716792
    .word 128428115, 1028052390
    .word -132005654, -1056690181
    .word -92951838, -744068845
    .word -53235478, -426143920
    .word -27392217, -219271568
    .word -661002, -5291246
    .word 110540941, 884867605
    .word 314270, 2515695
    .word -2313586, -18519992
    .word -42387662, -339308392
    .word 110295535, 882903158
    .word -40490817, -324124365
    .word 40179326, 321630915
    .word 133217946, 1066394440
    .word 54692928, 437810641
    .word 132347299, 1059425010
    .word 121987043, 976492344
    .word -14782829, -118334857
    .word 81578196, 653024140
    .word 15778675, 126306491
    .word 56710356, 453959921
    .word 79691398, 637920537
    .word 46627160, 373245089
    .word -91419646, -731803823
    .word 123434626, 988080081
    .word 85399664, 683614555
    .word -91849662, -735246052
    .word 106712339, 854220083
    .word -33436694, -267656916
    .word 99745014, 798447443
    .word 45555636, 364667662
    .word -18759269, -150165805
    .word -119765948, -958712732
    .word -55185143, -441750766
    .word 59263600, 474398348
    .word 31147538, 249332484
    .word 65769346, 526476102
    .word 106055787, 848964460
    .word 76320289, 610935195
    .word -26605614, -212974901
    .word 112275059, 898749022
    .word -113356605, -907406674
    .word 77580198, 621020623
    .word 108086329, 865218716
    .word -75947121, -607948028
    .word 14036519, 112360731
    .word 47488058, 380136479
    .word 19279276, 154328402
    .word -3915883, -31346196
    .word 84472860, 676195595
    .word -15747493, -126056883
    .word -58104268, -465118028
    .word 130426524, 1044049425
    .word -18901143, -151301491
    .word 6146399, 49201222
    .word 28012168, 224234205
    .word -79980526, -640234974
    .word 120539556, 964905376
    .word -102683940, -821973210
    .word 57791657, 462615612
    .word -100312042, -802986437
    .word -85645649, -685583636
    .word 27273418, 218320596
    .word 77293901, 618728848
    .word 117649625, 941771808
    .word 48097641, 385016122
    .word -46393423, -371374051
    .word 64590130, 517036612
    .word 16348744, 130869828
    .word -67471480, -540101490
    .word 75287936, 602671327
    .word -90219239, -722194702
    .word 124043812, 992956545
    .word -81362595, -651298278
    .word -82457196, -660060434
    .word 72760719, 582441244
    .word -115709756, -926243379
    .word 20459843, 163778706
    .word -127014424, -1016735955
    .word -12509264, -100135229
    .word -83239208, -666320351
    .word 27379908, 219173036
    .word 119422136, 955960556
    .word -133707842, -1070316001
    .word -86186153, -689910309
    .word -40036210, -320485288
    .word 361943, 2897312
    .word 43665598, 349538124
.Lwntt_f2_256:
    .word 1, 8
    .word -99861677, -799381317
    .word -49928339, -399670650
    .word 131649596, 1053839977
    .word -117892436, -943715483
    .word 98216542, 786212199
    .word -60800045, -486697415
    .word 127452960, 1020246385
    .word 69885033, 559421706
    .word 31070849, 248718597
    .word 48352741, 387058168
    .word -113005484, -904595990
    .word -55190071, -441790214
    .word -128925401, -1032033107
    .word -120434027, -964060628
    .word -115044796, -920920450
    .word 52517198, 420394171
    .word 58964421, 472003454
    .word -22737910, -182014372
    .word -45052207, -360637770
    .word -116485153, -932450343
    .word 7845167, 62799666
    .word -76012895, -608474541
    .word -12839572, -102779307
    .word 69789806, 558659425
    .word -133292888, -1066994342
    .word -3577397, -28636654
    .word -108149749, -865726386
    .word 125456302, 1004263366
    .word 26084653, 208804667
    .word 115684711, 926042896
    .word 66429598, 531761343
    .word 124482626, 996469201
    .word 42890591, 343334281
    .word 104829071, 839144738
    .word -51200060, -409850631
    .word 27428934, 219565483
    .word 4725806, 37829537
    .word -116550516, -932973566
    .word -50074309, -400839123
    .word 134059974, 1073134777
    .word 55003972, 440300512
    .word 39157366, 313450242
    .word -121332824, -971255396
    .word -105970300, -848280146
    .word 90820089, 727004438
    .word 90866982, 727379811
    .word -41677844, -333626380
    .word -124877012, -999626216
    .word 121449429, 972188805
    .word 64659600, 517592712
    .word 45842950, 366967578
    .word -128193376, -1026173331
    .word -31623622, -253143482
    .word -118844425, -951336046
    .word -96674195, -773865887
    .word -123297366, -986981330
    .word -120207977, -962251124
    .word -131918181, -1055989969
    .word -61586562, -492993393
    .word 79666411, 637720519
    .word -42006164, -336254544
    .word -86484410, -692297822
    .word 124824741, 999207792
    .word -12582931, -100724925
    .word -6741907, -53968195
    .word -66627799, -533347920
    .word 16401425, 131291534
    .word 68691269, 549865761
    .word -15849979, -126877271
    .word -7933004, -63502791
    .word -50925505, -407652850
    .word 132229216, 1058479769
    .word 72697127, 581932197
    .word -101493997, -812447852
    .word 35837229, 286872924
    .word 118622795, 949561923
    .word 31745205, 254116740
    .word 73411920, 587654033
    .word 109583034, 877199669
    .word 50099529, 401041007
    .word -111613518, -893453461
    .word 19256646, 154147251
    .word 34121762, 273140807
    .word 128428115, 1028052390
    .word -92951838, -744068845
    .word -27392217, -219271568
    .word 110540941, 884867605
    .word -2313586, -18519992
    .word 110295535, 882903158
    .word 40179326, 321630915
    .word 54692928, 437810641
    .word 121987043, 976492344
    .word 81578196, 653024140
    .word 56710356, 453959921
    .word 46627160, 373245089
    .word 123434626, 988080081
    .word -91849662, -735246052
    .word -33436694, -267656916
    .word 45555636, 364667662
    .word -119765948, -958712732
    .word 59263600, 474398348
    .word 65769346, 526476102
    .word 76320289, 610935195
    .word 112275059, 898749022
    .word 77580198, 621020623
    .word -75947121, -607948028
    .word 47488058, 380136479
    .word -3915883, -31346196
    .word -15747493, -126056883
    .word 130426524, 1044049425
    .word 6146399, 49201222
    .word -79980526, -640234974
    .word -102683940, -821973210
    .word -100312042, -802986437
    .word 27273418, 218320596
    .word 117649625, 941771808
    .word -46393423, -371374051
    .word 16348744, 130869828
    .word 75287936, 602671327
    .word 124043812, 992956545
    .word -82457196, -660060434
    .word -115709756, -926243379
    .word -127014424, -1016735955
    .word -83239208, -666320351
    .word 119422136, 955960556
    .word -86186153, -689910309
    .word 361943, 2897312
.Lwntt_f2_8:
    .word 1, 8
    .word 124482626, 996469201
    .word -12582931, -100724925
    .word 123434626, 988080081
.Lwntt_f2_pair512:
    .word 1, 8, -12582931, -100724925, 1, 8
    .word -16639045, -133193654, -67729266, -542165037, -99861677, -799381317
    .word -99861677, -799381317, -6741907, -53968195, -49928339, -399670650
    .word -98069413, -785034448, 44223797, 354006443, 131649596, 1053839977
    .word -49928339, -399670650, -66627799, -533347920, -117892436, -943715483
    .word -56227049, -450091104, -121933950, -976067341, 98216542, 786212199
    .word 131649596, 1053839977, 16401425, 131291534, -60800045, -486697415
    .word 47646620, 381405750, 82643231, 661549623, 127452960, 1020246385
    .word -117892436, -943715483, 68691269, 549865761, 69885033, 559421706
    .word -75494166, -604322175, -110165306, -881860690, 31070849, 248718597
    .word 98216542, 786212199, -15849979, -126877271, 48352741, 387058168
    .word -57618341, -461228238, 76663950, 613686162, -113005484, -904595990
    .word -60800045, -486697415, -7933004, -63502791, -55190071, -441790214
    .word 2605472, 20856506, -73171330, -585728138, -128925401, -1032033107
    .word 127452960, 1020246385, -50925505, -407652850, -120434027, -964060628
    .word -88018073, -704574620, 39022822, 312373232, -115044796, -920920450
    .word 69885033, 559421706, 132229216, 1058479769, 52517198, 420394171
    .word -104286389, -834800631, 89014870, 712553866, 58964421, 472003454
    .word 31070849, 248718597, 72697127, 581932197, -22737910, -182014372
    .word -70590718, -565070634, -68817564, -550876738, -45052207, -360637770
    .word 48352741, 387058168, -101493997, -812447852, -116485153, -932450343
    .word -73248749, -586347868, 61088290, 489004783, 7845167, 62799666
    .word -113005484, -904595990, 35837229, 286872924, -76012895, -608474541
    .word -89535838, -716724155, -16850576, -134886936, -12839572, -102779307
    .word -55190071, -441790214, 118622795, 949561923, 69789806, 558659425
    .word -34637442, -277268766, 35205494, 281815958, -133292888, -1066994342
    .word -128925401, -1032033107, 31745205, 254116740, -3577397, -28636654
    .word -73617224, -589297468, 18231904, 145944309, -108149749, -865726386
    .word -120434027, -964060628, 73411920, 587654033, 125456302, 1004263366
    .word 38637400, 309287973, 12157829, 97322032, 26084653, 208804667
    .word -115044796, -920920450, 109583034, 877199669, 115684711, 926042896
    .word 47396574, 379404161, 104683881, 837982509, 66429598, 531761343
    .word 52517198, 420394171, 50099529, 401041007, 124482626, 996469201
    .word 20097467, 160877927, 126142805, 1009758744, 42890591, 343334281
    .word 58964421, 472003454, -111613518, -893453461, 104829071, 839144738
    .word 35866541, 287107563, -112666230, -901880301, -51200060, -409850631
    .word -22737910, -182014372, 19256646, 154147251, 27428934, 219565483
    .word 84759658, 678491380, -115677801, -925987583, 4725806, 37829537
    .word -45052207, -360637770, 34121762, 273140807, -116550516, -932973566
    .word -46056828, -368679647, -116018744, -928716792, -50074309, -400839123
    .word -116485153, -932450343, 128428115, 1028052390, 134059974, 1073134777
    .word -100840673, -807218068, -132005654, -1056690181, 55003972, 440300512
    .word 7845167, 62799666, -92951838, -744068845, 39157366, 313450242
    .word 53197579, 425840543, -53235478, -426143920, -121332824, -971255396
    .word -76012895, -608474541, -27392217, -219271568, -105970300, -848280146
    .word -117615011, -941494727, -661002, -5291246, 90820089, 727004438
    .word -12839572, -102779307, 110540941, 884867605, 90866982, 727379811
    .word 114090790, 913283741, 314270, 2515695, -41677844, -333626380
    .word 69789806, 558659425, -2313586, -18519992, -124877012, -999626216
    .word -30118176, -241092558, -42387662, -339308392, 121449429, 972188805
    .word -133292888, -1066994342, 110295535, 882903158, 64659600, 517592712
    .word -17858354, -142954084, -40490817, -324124365, 45842950, 366967578
    .word -3577397, -28636654, 40179326, 321630915, -128193376, -1026173331
    .word 95014288, 760578521, 133217946, 1066394440, -31623622, -253143482
    .word -108149749, -865726386, 54692928, 437810641, -118844425, -951336046
    .word -56360257, -451157419, 132347299, 1059425010, -96674195, -773865887
    .word 125456302, 1004263366, 121987043, 976492344, -123297366, -986981330
    .word -94484126, -756334635, -14782829, -118334857, -120207977, -962251124
    .word 26084653, 208804667, 81578196, 653024140, -131918181, -1055989969
    .word 57030299, 456521029, 15778675, 126306491, -61586562, -492993393
    .word 115684711, 926042896, 56710356, 453959921, 79666411, 637720519
    .word 78600981, 629191874, 79691398, 637920537, -42006164, -336254544
    .word 66429598, 531761343, 46627160, 373245089, -86484410, -692297822
    .word -133967403, -1072393757, -91419646, -731803823, 124824741, 999207792
    .word 124482626, 996469201, 123434626, 988080081, -12582931, -100724925
    .word 21344664, 170861597, 85399664, 683614555, -6741907, -53968195
    .word 42890591, 343334281, -91849662, -735246052, -66627799, -533347920
    .word 96262358, 770569179, 106712339, 854220083, 16401425, 131291534
    .word 104829071, 839144738, -33436694, -267656916, 68691269, 549865761
    .word 13067064, 104600355, 99745014, 798447443, -15849979, -126877271
    .word -51200060, -409850631, 45555636, 364667662, -7933004, -63502791
    .word -25343096, -202868588, -18759269, -150165805, -50925505, -407652850
    .word 27428934, 219565483, -119765948, -958712732, 132229216, 1058479769
    .word -80682354, -645853027, -55185143, -441750766, 72697127, 581932197
    .word 4725806, 37829537, 59263600, 474398348, -101493997, -812447852
    .word -73308017, -586822302, 31147538, 249332484, 35837229, 286872924
    .word -116550516, -932973566, 65769346, 526476102, 118622795, 949561923
    .word -96077656, -769090661, 106055787, 848964460, 31745205, 254116740
    .word -50074309, -400839123, 76320289, 610935195, 73411920, 587654033
    .word 82222900, 658184922, -26605614, -212974901, 109583034, 877199669
    .word 134059974, 1073134777, 112275059, 898749022, 50099529, 401041007
    .word -1892507, -15149302, -113356605, -907406674, -111613518, -893453461
    .word 55003972, 440300512, 77580198, 621020623, 19256646, 154147251
    .word -115002134, -920578945, 108086329, 865218716, 34121762, 273140807
    .word 39157366, 313450242, -75947121, -607948028, 128428115, 1028052390
    .word -93069016, -745006841, 14036519, 112360731, -92951838, -744068845
    .word -121332824, -971255396, 47488058, 380136479, -27392217, -219271568
    .word 92804983, 742893287, 19279276, 154328402, 110540941, 884867605
    .word -105970300, -848280146, -3915883, -31346196, -2313586, -18519992
    .word -122246870, -978572229, 84472860, 676195595, 110295535, 882903158
    .word 90820089, 727004438, -15747493, -126056883, 40179326, 321630915
    .word -15881323, -127128176, -58104268, -465118028, 54692928, 437810641
    .word 90866982, 727379811, 130426524, 1044049425, 121987043, 976492344
    .word 131515345, 1052765313, -18901143, -151301491, 81578196, 653024140
    .word -41677844, -333626380, 6146399, 49201222, 56710356, 453959921
    .word 74590150, 597085630, 28012168, 224234205, 46627160, 373245089
    .word -124877012, -999626216, -79980526, -640234974, 123434626, 988080081
    .word -6966731, -55767886, 120539556, 964905376, -91849662, -735246052
    .word 121449429, 972188805, -102683940, -821973210, -33436694, -267656916
    .word 119958553, 960254513, 57791657, 462615612, 45555636, 364667662
    .word 64659600, 517592712, -100312042, -802986437, -119765948, -958712732
    .word 84290247, 674733798, -85645649, -685583636, 59263600, 474398348
    .word 45842950, 366967578, 27273418, 218320596, 65769346, 526476102
    .word -49119459, -393195658, 77293901, 618728848, 76320289, 610935195
    .word -128193376, -1026173331, 117649625, 941771808, 112275059, 898749022
    .word 65693302, 525867378, 48097641, 385016122, 77580198, 621020623
    .word -31623622, -253143482, -46393423, -371374051, -75947121, -607948028
    .word -6976342, -55844821, 64590130, 517036612, 47488058, 380136479
    .word -118844425, -951336046, 16348744, 130869828, -3915883, -31346196
    .word 14690574, 117596367, -67471480, -540101490, -15747493, -126056883
    .word -96674195, -773865887, 75287936, 602671327, 130426524, 1044049425
    .word 7633563, 61105800, -90219239, -722194702, 6146399, 49201222
    .word -123297366, -986981330, 124043812, 992956545, -79980526, -640234974
    .word 103830774, 831153485, -81362595, -651298278, -102683940, -821973210
    .word -120207977, -962251124, -82457196, -660060434, -100312042, -802986437
    .word -49414510, -395557508, 72760719, 582441244, 27273418, 218320596
    .word -131918181, -1055989969, -115709756, -926243379, 117649625, 941771808
    .word 81658719, 653668717, 20459843, 163778706, -46393423, -371374051
    .word -61586562, -492993393, -127014424, -1016735955, 16348744, 130869828
    .word 68341243, 547063843, -12509264, -100135229, 75287936, 602671327
    .word 79666411, 637720519, -83239208, -666320351, 124043812, 992956545
    .word -14561775, -116565345, 27379908, 219173036, -82457196, -660060434
    .word -42006164, -336254544, 119422136, 955960556, -115709756, -926243379
    .word -77364038, -619290286, -133707842, -1070316001, -127014424, -1016735955
    .word -86484410, -692297822, -86186153, -689910309, -83239208, -666320351
    .word -85034528, -680691683, -40036210, -320485288, 119422136, 955960556
    .word 124824741, 999207792, 361943, 2897312, -86186153, -689910309
    .word 9905612, 79293292, 43665598, 349538124, 361943, 2897312
.Lwntt_i2_8:
    .word 1, 8
    .word -123434626, -988080081
    .word 12582931, 100724925
    .word -124482626, -996469201
.Lwntt_bottom2:
    .word -12582931, -100724925
    .word 12582931, 100724925
.Lwntt_quartic_twists2:
    .word 1, 8
    .word -1, -8
    .word -12582931, -100724925
    .word 12582931, 100724925
    .word 124482626, 996469201
    .word -124482626, -996469201
    .word 123434626, 988080081
    .word -123434626, -988080081
    .word 52517198, 420394171
    .word -52517198, -420394171
    .word 50099529, 401041007
    .word -50099529, -401041007
    .word -124877012, -999626216
    .word 124877012, 999626216
    .word -79980526, -640234974
    .word 79980526, 640234974
    .word 69885033, 559421706
    .word -69885033, -559421706
    .word 132229216, 1058479769
    .word -132229216, -1058479769
    .word 134059974, 1073134777
    .word -134059974, -1073134777
    .word 112275059, 898749022
    .word -112275059, -898749022
    .word 69789806, 558659425
    .word -69789806, -558659425
    .word -2313586, -18519992
    .word 2313586, 18519992
    .word -123297366, -986981330
    .word 123297366, 986981330
    .word 124043812, 992956545
    .word -124043812, -992956545
    .word -117892436, -943715483
    .word 117892436, 943715483
    .word 68691269, 549865761
    .word -68691269, -549865761
    .word 27428934, 219565483
    .word -27428934, -219565483
    .word -119765948, -958712732
    .word 119765948, 958712732
    .word -116485153, -932450343
    .word 116485153, 932450343
    .word 128428115, 1028052390
    .word -128428115, -1028052390
    .word -128193376, -1026173331
    .word 128193376, 1026173331
    .word 117649625, 941771808
    .word -117649625, -941771808
    .word -55190071, -441790214
    .word 55190071, 441790214
    .word 118622795, 949561923
    .word -118622795, -949561923
    .word -105970300, -848280146
    .word 105970300, 848280146
    .word -3915883, -31346196
    .word 3915883, 31346196
    .word 125456302, 1004263366
    .word -125456302, -1004263366
    .word 121987043, 976492344
    .word -121987043, -976492344
    .word 79666411, 637720519
    .word -79666411, -637720519
    .word -83239208, -666320351
    .word 83239208, 666320351
    .word -49928339, -399670650
    .word 49928339, 399670650
    .word -66627799, -533347920
    .word 66627799, 533347920
    .word 104829071, 839144738
    .word -104829071, -839144738
    .word -33436694, -267656916
    .word 33436694, 267656916
    .word -22737910, -182014372
    .word 22737910, 182014372
    .word 19256646, 154147251
    .word -19256646, -154147251
    .word 64659600, 517592712
    .word -64659600, -517592712
    .word -100312042, -802986437
    .word 100312042, 802986437
    .word 48352741, 387058168
    .word -48352741, -387058168
    .word -101493997, -812447852
    .word 101493997, 812447852
    .word 39157366, 313450242
    .word -39157366, -313450242
    .word -75947121, -607948028
    .word 75947121, 607948028
    .word -3577397, -28636654
    .word 3577397, 28636654
    .word 40179326, 321630915
    .word -40179326, -321630915
    .word -131918181, -1055989969
    .word 131918181, 1055989969
    .word -115709756, -926243379
    .word 115709756, 926243379
    .word -60800045, -486697415
    .word 60800045, 486697415
    .word -7933004, -63502791
    .word 7933004, 63502791
    .word -116550516, -932973566
    .word 116550516, 932973566
    .word 65769346, 526476102
    .word -65769346, -526476102
    .word -76012895, -608474541
    .word 76012895, 608474541
    .word -27392217, -219271568
    .word 27392217, 219271568
    .word -118844425, -951336046
    .word 118844425, 951336046
    .word 16348744, 130869828
    .word -16348744, -130869828
    .word -120434027, -964060628
    .word 120434027, 964060628
    .word 73411920, 587654033
    .word -73411920, -587654033
    .word 90866982, 727379811
    .word -90866982, -727379811
    .word 130426524, 1044049425
    .word -130426524, -1044049425
    .word 115684711, 926042896
    .word -115684711, -926042896
    .word 56710356, 453959921
    .word -56710356, -453959921
    .word -86484410, -692297822
    .word 86484410, 692297822
    .word -86186153, -689910309
    .word 86186153, 689910309
    .word -99861677, -799381317
    .word 99861677, 799381317
    .word -6741907, -53968195
    .word 6741907, 53968195
    .word 42890591, 343334281
    .word -42890591, -343334281
    .word -91849662, -735246052
    .word 91849662, 735246052
    .word 58964421, 472003454
    .word -58964421, -472003454
    .word -111613518, -893453461
    .word 111613518, 893453461
    .word 121449429, 972188805
    .word -121449429, -972188805
    .word -102683940, -821973210
    .word 102683940, 821973210
    .word 31070849, 248718597
    .word -31070849, -248718597
    .word 72697127, 581932197
    .word -72697127, -581932197
    .word 55003972, 440300512
    .word -55003972, -440300512
    .word 77580198, 621020623
    .word -77580198, -621020623
    .word -133292888, -1066994342
    .word 133292888, 1066994342
    .word 110295535, 882903158
    .word -110295535, -882903158
    .word -120207977, -962251124
    .word 120207977, 962251124
    .word -82457196, -660060434
    .word 82457196, 660060434
    .word 98216542, 786212199
    .word -98216542, -786212199
    .word -15849979, -126877271
    .word 15849979, 126877271
    .word 4725806, 37829537
    .word -4725806, -37829537
    .word 59263600, 474398348
    .word -59263600, -474398348
    .word 7845167, 62799666
    .word -7845167, -62799666
    .word -92951838, -744068845
    .word 92951838, 744068845
    .word -31623622, -253143482
    .word 31623622, 253143482
    .word -46393423, -371374051
    .word 46393423, 371374051
    .word -128925401, -1032033107
    .word 128925401, 1032033107
    .word 31745205, 254116740
    .word -31745205, -254116740
    .word 90820089, 727004438
    .word -90820089, -727004438
    .word -15747493, -126056883
    .word 15747493, 126056883
    .word 26084653, 208804667
    .word -26084653, -208804667
    .word 81578196, 653024140
    .word -81578196, -653024140
    .word -42006164, -336254544
    .word 42006164, 336254544
    .word 119422136, 955960556
    .word -119422136, -955960556
    .word 131649596, 1053839977
    .word -131649596, -1053839977
    .word 16401425, 131291534
    .word -16401425, -131291534
    .word -51200060, -409850631
    .word 51200060, 409850631
    .word 45555636, 364667662
    .word -45555636, -364667662
    .word -45052207, -360637770
    .word 45052207, 360637770
    .word 34121762, 273140807
    .word -34121762, -273140807
    .word 45842950, 366967578
    .word -45842950, -366967578
    .word 27273418, 218320596
    .word -27273418, -218320596
    .word -113005484, -904595990
    .word 113005484, 904595990
    .word 35837229, 286872924
    .word -35837229, -286872924
    .word -121332824, -971255396
    .word 121332824, 971255396
    .word 47488058, 380136479
    .word -47488058, -380136479
    .word -108149749, -865726386
    .word 108149749, 865726386
    .word 54692928, 437810641
    .word -54692928, -437810641
    .word -61586562, -492993393
    .word 61586562, 492993393
    .word -127014424, -1016735955
    .word 127014424, 1016735955
    .word 127452960, 1020246385
    .word -127452960, -1020246385
    .word -50925505, -407652850
    .word 50925505, 407652850
    .word -50074309, -400839123
    .word 50074309, 400839123
    .word 76320289, 610935195
    .word -76320289, -610935195
    .word -12839572, -102779307
    .word 12839572, 102779307
    .word 110540941, 884867605
    .word -110540941, -884867605
    .word -96674195, -773865887
    .word 96674195, 773865887
    .word 75287936, 602671327
    .word -75287936, -602671327
    .word -115044796, -920920450
    .word 115044796, 920920450
    .word 109583034, 877199669
    .word -109583034, -877199669
    .word -41677844, -333626380
    .word 41677844, 333626380
    .word 6146399, 49201222
    .word -6146399, -49201222
    .word 66429598, 531761343
    .word -66429598, -531761343
    .word 46627160, 373245089
    .word -46627160, -373245089
    .word 124824741, 999207792
    .word -124824741, -999207792
    .word 361943, 2897312
    .word -361943, -2897312
    .word -16639045, -133193654
    .word 16639045, 133193654
    .word -67729266, -542165037
    .word 67729266, 542165037
    .word 21344664, 170861597
    .word -21344664, -170861597
    .word 85399664, 683614555
    .word -85399664, -683614555
    .word 20097467, 160877927
    .word -20097467, -160877927
    .word 126142805, 1009758744
    .word -126142805, -1009758744
    .word -6966731, -55767886
    .word 6966731, 55767886
    .word 120539556, 964905376
    .word -120539556, -964905376
    .word -104286389, -834800631
    .word 104286389, 834800631
    .word 89014870, 712553866
    .word -89014870, -712553866
    .word -1892507, -15149302
    .word 1892507, 15149302
    .word -113356605, -907406674
    .word 113356605, 907406674
    .word -30118176, -241092558
    .word 30118176, 241092558
    .word -42387662, -339308392
    .word 42387662, 339308392
    .word 103830774, 831153485
    .word -103830774, -831153485
    .word -81362595, -651298278
    .word 81362595, 651298278
    .word -75494166, -604322175
    .word 75494166, 604322175
    .word -110165306, -881860690
    .word 110165306, 881860690
    .word -80682354, -645853027
    .word 80682354, 645853027
    .word -55185143, -441750766
    .word 55185143, 441750766
    .word -100840673, -807218068
    .word 100840673, 807218068
    .word -132005654, -1056690181
    .word 132005654, 1056690181
    .word 65693302, 525867378
    .word -65693302, -525867378
    .word 48097641, 385016122
    .word -48097641, -385016122
    .word -34637442, -277268766
    .word 34637442, 277268766
    .word 35205494, 281815958
    .word -35205494, -281815958
    .word -122246870, -978572229
    .word 122246870, 978572229
    .word 84472860, 676195595
    .word -84472860, -676195595
    .word -94484126, -756334635
    .word 94484126, 756334635
    .word -14782829, -118334857
    .word 14782829, 118334857
    .word -14561775, -116565345
    .word 14561775, 116565345
    .word 27379908, 219173036
    .word -27379908, -219173036
    .word -56227049, -450091104
    .word 56227049, 450091104
    .word -121933950, -976067341
    .word 121933950, 976067341
    .word 13067064, 104600355
    .word -13067064, -104600355
    .word 99745014, 798447443
    .word -99745014, -798447443
    .word 84759658, 678491380
    .word -84759658, -678491380
    .word -115677801, -925987583
    .word 115677801, 925987583
    .word 84290247, 674733798
    .word -84290247, -674733798
    .word -85645649, -685583636
    .word 85645649, 685583636
    .word -73248749, -586347868
    .word 73248749, 586347868
    .word 61088290, 489004783
    .word -61088290, -489004783
    .word -93069016, -745006841
    .word 93069016, 745006841
    .word 14036519, 112360731
    .word -14036519, -112360731
    .word 95014288, 760578521
    .word -95014288, -760578521
    .word 133217946, 1066394440
    .word -133217946, -1066394440
    .word 81658719, 653668717
    .word -81658719, -653668717
    .word 20459843, 163778706
    .word -20459843, -163778706
    .word 2605472, 20856506
    .word -2605472, -20856506
    .word -73171330, -585728138
    .word 73171330, 585728138
    .word -96077656, -769090661
    .word 96077656, 769090661
    .word 106055787, 848964460
    .word -106055787, -848964460
    .word -117615011, -941494727
    .word 117615011, 941494727
    .word -661002, -5291246
    .word 661002, 5291246
    .word 14690574, 117596367
    .word -14690574, -117596367
    .word -67471480, -540101490
    .word 67471480, 540101490
    .word 38637400, 309287973
    .word -38637400, -309287973
    .word 12157829, 97322032
    .word -12157829, -97322032
    .word 131515345, 1052765313
    .word -131515345, -1052765313
    .word -18901143, -151301491
    .word 18901143, 151301491
    .word 78600981, 629191874
    .word -78600981, -629191874
    .word 79691398, 637920537
    .word -79691398, -637920537
    .word -85034528, -680691683
    .word 85034528, 680691683
    .word -40036210, -320485288
    .word 40036210, 320485288
    .word -98069413, -785034448
    .word 98069413, 785034448
    .word 44223797, 354006443
    .word -44223797, -354006443
    .word 96262358, 770569179
    .word -96262358, -770569179
    .word 106712339, 854220083
    .word -106712339, -854220083
    .word 35866541, 287107563
    .word -35866541, -287107563
    .word -112666230, -901880301
    .word 112666230, 901880301
    .word 119958553, 960254513
    .word -119958553, -960254513
    .word 57791657, 462615612
    .word -57791657, -462615612
    .word -70590718, -565070634
    .word 70590718, 565070634
    .word -68817564, -550876738
    .word 68817564, 550876738
    .word -115002134, -920578945
    .word 115002134, 920578945
    .word 108086329, 865218716
    .word -108086329, -865218716
    .word -17858354, -142954084
    .word 17858354, 142954084
    .word -40490817, -324124365
    .word 40490817, 324124365
    .word -49414510, -395557508
    .word 49414510, 395557508
    .word 72760719, 582441244
    .word -72760719, -582441244
    .word -57618341, -461228238
    .word 57618341, 461228238
    .word 76663950, 613686162
    .word -76663950, -613686162
    .word -73308017, -586822302
    .word 73308017, 586822302
    .word 31147538, 249332484
    .word -31147538, -249332484
    .word 53197579, 425840543
    .word -53197579, -425840543
    .word -53235478, -426143920
    .word 53235478, 426143920
    .word -6976342, -55844821
    .word 6976342, 55844821
    .word 64590130, 517036612
    .word -64590130, -517036612
    .word -73617224, -589297468
    .word 73617224, 589297468
    .word 18231904, 145944309
    .word -18231904, -145944309
    .word -15881323, -127128176
    .word 15881323, 127128176
    .word -58104268, -465118028
    .word 58104268, 465118028
    .word 57030299, 456521029
    .word -57030299, -456521029
    .word 15778675, 126306491
    .word -15778675, -126306491
    .word -77364038, -619290286
    .word 77364038, 619290286
    .word -133707842, -1070316001
    .word 133707842, 1070316001
    .word 47646620, 381405750
    .word -47646620, -381405750
    .word 82643231, 661549623
    .word -82643231, -661549623
    .word -25343096, -202868588
    .word 25343096, 202868588
    .word -18759269, -150165805
    .word 18759269, 150165805
    .word -46056828, -368679647
    .word 46056828, 368679647
    .word -116018744, -928716792
    .word 116018744, 928716792
    .word -49119459, -393195658
    .word 49119459, 393195658
    .word 77293901, 618728848
    .word -77293901, -618728848
    .word -89535838, -716724155
    .word 89535838, 716724155
    .word -16850576, -134886936
    .word 16850576, 134886936
    .word 92804983, 742893287
    .word -92804983, -742893287
    .word 19279276, 154328402
    .word -19279276, -154328402
    .word -56360257, -451157419
    .word 56360257, 451157419
    .word 132347299, 1059425010
    .word -132347299, -1059425010
    .word 68341243, 547063843
    .word -68341243, -547063843
    .word -12509264, -100135229
    .word 12509264, 100135229
    .word -88018073, -704574620
    .word 88018073, 704574620
    .word 39022822, 312373232
    .word -39022822, -312373232
    .word 82222900, 658184922
    .word -82222900, -658184922
    .word -26605614, -212974901
    .word 26605614, 212974901
    .word 114090790, 913283741
    .word -114090790, -913283741
    .word 314270, 2515695
    .word -314270, -2515695
    .word 7633563, 61105800
    .word -7633563, -61105800
    .word -90219239, -722194702
    .word 90219239, 722194702
    .word 47396574, 379404161
    .word -47396574, -379404161
    .word 104683881, 837982509
    .word -104683881, -837982509
    .word 74590150, 597085630
    .word -74590150, -597085630
    .word 28012168, 224234205
    .word -28012168, -224234205
    .word -133967403, -1072393757
    .word 133967403, 1072393757
    .word -91419646, -731803823
    .word 91419646, 731803823
    .word 9905612, 79293292
    .word -9905612, -79293292
    .word 43665598, 349538124
    .word -43665598, -349538124
.Lwntt_radix8_2:
    .word 1, 8, 124482626, 996469201, -12582931, -100724925, 123434626, 988080081
    .word 1, 8, -123434626, -988080081, 12582931, 100724925, -124482626, -996469201
    .word 123958626, 992274641, 524000, 4194560
    .word -20354365, -162934367, 1048000, 8389120
    .word 134135809, 134135809, 134135809, 134135809
.Lwntt_f2_layers_16:
    .word 1, 8
    .word 52517198, 420394171
    .word 1, 8
    .word 69885033, 559421706
    .word -12582931, -100724925
    .word 132229216, 1058479769
    .word 124482626, 996469201
    .word -124877012, -999626216
    .word 52517198, 420394171
    .word 69789806, 558659425
    .word 50099529, 401041007
    .word -2313586, -18519992
    .word -12582931, -100724925
    .word 50099529, 401041007
    .word 124482626, 996469201
    .word 134059974, 1073134777
    .word 123434626, 988080081
    .word 112275059, 898749022
    .word 123434626, 988080081
    .word -79980526, -640234974
    .word -124877012, -999626216
    .word -123297366, -986981330
    .word -79980526, -640234974
    .word 124043812, 992956545
.Lwntt_i2_layers_16:
    .word 1, 8
    .word 79980526, 640234974
    .word 1, 8
    .word -124043812, -992956545
    .word 12582931, 100724925
    .word 123297366, 986981330
    .word -123434626, -988080081
    .word -50099529, -401041007
    .word 79980526, 640234974
    .word -112275059, -898749022
    .word 124877012, 999626216
    .word -134059974, -1073134777
    .word 12582931, 100724925
    .word 124877012, 999626216
    .word -123434626, -988080081
    .word 2313586, 18519992
    .word -124482626, -996469201
    .word -69789806, -558659425
    .word -124482626, -996469201
    .word -52517198, -420394171
    .word -50099529, -401041007
    .word -132229216, -1058479769
    .word -52517198, -420394171
    .word -69885033, -559421706
.Lwntt_f2_layers_64:
    .word 1, 8
    .word -117892436, -943715483
    .word 1, 8
    .word -49928339, -399670650
    .word -12582931, -100724925
    .word -66627799, -533347920
    .word 69885033, 559421706
    .word -55190071, -441790214
    .word -117892436, -943715483
    .word -60800045, -486697415
    .word 68691269, 549865761
    .word -7933004, -63502791
    .word 52517198, 420394171
    .word -116485153, -932450343
    .word 69885033, 559421706
    .word 48352741, 387058168
    .word 132229216, 1058479769
    .word -101493997, -812447852
    .word 69789806, 558659425
    .word 125456302, 1004263366
    .word -55190071, -441790214
    .word -120434027, -964060628
    .word 118622795, 949561923
    .word 73411920, 587654033
    .word 124482626, 996469201
    .word 27428934, 219565483
    .word 52517198, 420394171
    .word -22737910, -182014372
    .word 50099529, 401041007
    .word 19256646, 154147251
    .word 134059974, 1073134777
    .word -105970300, -848280146
    .word -116485153, -932450343
    .word -76012895, -608474541
    .word 128428115, 1028052390
    .word -27392217, -219271568
    .word -124877012, -999626216
    .word -128193376, -1026173331
    .word 69789806, 558659425
    .word -3577397, -28636654
    .word -2313586, -18519992
    .word 40179326, 321630915
    .word -123297366, -986981330
    .word 79666411, 637720519
    .word 125456302, 1004263366
    .word 115684711, 926042896
    .word 121987043, 976492344
    .word 56710356, 453959921
    .word -12582931, -100724925
    .word 68691269, 549865761
    .word 124482626, 996469201
    .word 104829071, 839144738
    .word 123434626, 988080081
    .word -33436694, -267656916
    .word 132229216, 1058479769
    .word 118622795, 949561923
    .word 27428934, 219565483
    .word -116550516, -932973566
    .word -119765948, -958712732
    .word 65769346, 526476102
    .word 50099529, 401041007
    .word 128428115, 1028052390
    .word 134059974, 1073134777
    .word 39157366, 313450242
    .word 112275059, 898749022
    .word -75947121, -607948028
    .word -2313586, -18519992
    .word 121987043, 976492344
    .word -105970300, -848280146
    .word 90866982, 727379811
    .word -3915883, -31346196
    .word 130426524, 1044049425
    .word 123434626, 988080081
    .word -119765948, -958712732
    .word -124877012, -999626216
    .word 64659600, 517592712
    .word -79980526, -640234974
    .word -100312042, -802986437
    .word 112275059, 898749022
    .word -3915883, -31346196
    .word -128193376, -1026173331
    .word -118844425, -951336046
    .word 117649625, 941771808
    .word 16348744, 130869828
    .word -79980526, -640234974
    .word 117649625, 941771808
    .word -123297366, -986981330
    .word -131918181, -1055989969
    .word 124043812, 992956545
    .word -115709756, -926243379
    .word 124043812, 992956545
    .word -83239208, -666320351
    .word 79666411, 637720519
    .word -86484410, -692297822
    .word -83239208, -666320351
    .word -86186153, -689910309
.Lwntt_i2_layers_64:
    .word 1, 8
    .word 83239208, 666320351
    .word 1, 8
    .word 86186153, 689910309
    .word 12582931, 100724925
    .word 86484410, 692297822
    .word -124043812, -992956545
    .word -117649625, -941771808
    .word 83239208, 666320351
    .word 115709756, 926243379
    .word -79666411, -637720519
    .word 131918181, 1055989969
    .word 79980526, 640234974
    .word 3915883, 31346196
    .word -124043812, -992956545
    .word -16348744, -130869828
    .word 123297366, 986981330
    .word 118844425, 951336046
    .word -112275059, -898749022
    .word 119765948, 958712732
    .word -117649625, -941771808
    .word 100312042, 802986437
    .word 128193376, 1026173331
    .word -64659600, -517592712
    .word -123434626, -988080081
    .word -121987043, -976492344
    .word 79980526, 640234974
    .word -130426524, -1044049425
    .word 124877012, 999626216
    .word -90866982, -727379811
    .word 2313586, 18519992
    .word -128428115, -1028052390
    .word 3915883, 31346196
    .word 75947121, 607948028
    .word 105970300, 848280146
    .word -39157366, -313450242
    .word -50099529, -401041007
    .word -118622795, -949561923
    .word -112275059, -898749022
    .word -65769346, -526476102
    .word -134059974, -1073134777
    .word 116550516, 932973566
    .word -132229216, -1058479769
    .word -68691269, -549865761
    .word 119765948, 958712732
    .word 33436694, 267656916
    .word -27428934, -219565483
    .word -104829071, -839144738
    .word 12582931, 100724925
    .word -79666411, -637720519
    .word -123434626, -988080081
    .word -56710356, -453959921
    .word -124482626, -996469201
    .word -115684711, -926042896
    .word 123297366, 986981330
    .word 128193376, 1026173331
    .word -121987043, -976492344
    .word -40179326, -321630915
    .word -125456302, -1004263366
    .word 3577397, 28636654
    .word 124877012, 999626216
    .word 105970300, 848280146
    .word 2313586, 18519992
    .word 27392217, 219271568
    .word -69789806, -558659425
    .word 76012895, 608474541
    .word -134059974, -1073134777
    .word -27428934, -219565483
    .word -128428115, -1028052390
    .word -19256646, -154147251
    .word 116485153, 932450343
    .word 22737910, 182014372
    .word -124482626, -996469201
    .word -125456302, -1004263366
    .word -50099529, -401041007
    .word -73411920, -587654033
    .word -52517198, -420394171
    .word 120434027, 964060628
    .word -69789806, -558659425
    .word 116485153, 932450343
    .word -118622795, -949561923
    .word 101493997, 812447852
    .word 55190071, 441790214
    .word -48352741, -387058168
    .word -52517198, -420394171
    .word 55190071, 441790214
    .word -132229216, -1058479769
    .word 7933004, 63502791
    .word -69885033, -559421706
    .word 60800045, 486697415
    .word -69885033, -559421706
    .word 117892436, 943715483
    .word -68691269, -549865761
    .word 66627799, 533347920
    .word 117892436, 943715483
    .word 49928339, 399670650
.Lwntt_i2_layers_256:
    .word 1, 8
    .word -361943, -2897312
    .word 1, 8
    .word -43665598, -349538124
    .word 12582931, 100724925
    .word -9905612, -79293292
    .word 86186153, 689910309
    .word -119422136, -955960556
    .word -361943, -2897312
    .word 40036210, 320485288
    .word -124824741, -999207792
    .word 85034528, 680691683
    .word 83239208, 666320351
    .word 127014424, 1016735955
    .word 86186153, 689910309
    .word 133707842, 1070316001
    .word 86484410, 692297822
    .word 77364038, 619290286
    .word 115709756, 926243379
    .word 82457196, 660060434
    .word -119422136, -955960556
    .word -27379908, -219173036
    .word 42006164, 336254544
    .word 14561775, 116565345
    .word -124043812, -992956545
    .word -75287936, -602671327
    .word 83239208, 666320351
    .word 12509264, 100135229
    .word -79666411, -637720519
    .word -68341243, -547063843
    .word -16348744, -130869828
    .word 46393423, 371374051
    .word 127014424, 1016735955
    .word -20459843, -163778706
    .word 61586562, 492993393
    .word -81658719, -653668717
    .word -117649625, -941771808
    .word -27273418, -218320596
    .word 115709756, 926243379
    .word -72760719, -582441244
    .word 131918181, 1055989969
    .word 49414510, 395557508
    .word 100312042, 802986437
    .word 102683940, 821973210
    .word 82457196, 660060434
    .word 81362595, 651298278
    .word 120207977, 962251124
    .word -103830774, -831153485
    .word 79980526, 640234974
    .word -6146399, -49201222
    .word -124043812, -992956545
    .word 90219239, 722194702
    .word 123297366, 986981330
    .word -7633563, -61105800
    .word -130426524, -1044049425
    .word 15747493, 126056883
    .word -75287936, -602671327
    .word 67471480, 540101490
    .word 96674195, 773865887
    .word -14690574, -117596367
    .word 3915883, 31346196
    .word -47488058, -380136479
    .word -16348744, -130869828
    .word -64590130, -517036612
    .word 118844425, 951336046
    .word 6976342, 55844821
    .word 75947121, 607948028
    .word -77580198, -621020623
    .word 46393423, 371374051
    .word -48097641, -385016122
    .word 31623622, 253143482
    .word -65693302, -525867378
    .word -112275059, -898749022
    .word -76320289, -610935195
    .word -117649625, -941771808
    .word -77293901, -618728848
    .word 128193376, 1026173331
    .word 49119459, 393195658
    .word -65769346, -526476102
    .word -59263600, -474398348
    .word -27273418, -218320596
    .word 85645649, 685583636
    .word -45842950, -366967578
    .word -84290247, -674733798
    .word 119765948, 958712732
    .word -45555636, -364667662
    .word 100312042, 802986437
    .word -57791657, -462615612
    .word -64659600, -517592712
    .word -119958553, -960254513
    .word 33436694, 267656916
    .word 91849662, 735246052
    .word 102683940, 821973210
    .word -120539556, -964905376
    .word -121449429, -972188805
    .word 6966731, 55767886
    .word -123434626, -988080081
    .word -46627160, -373245089
    .word 79980526, 640234974
    .word -28012168, -224234205
    .word 124877012, 999626216
    .word -74590150, -597085630
    .word -56710356, -453959921
    .word -81578196, -653024140
    .word -6146399, -49201222
    .word 18901143, 151301491
    .word 41677844, 333626380
    .word -131515345, -1052765313
    .word -121987043, -976492344
    .word -54692928, -437810641
    .word -130426524, -1044049425
    .word 58104268, 465118028
    .word -90866982, -727379811
    .word 15881323, 127128176
    .word -40179326, -321630915
    .word -110295535, -882903158
    .word 15747493, 126056883
    .word -84472860, -676195595
    .word -90820089, -727004438
    .word 122246870, 978572229
    .word 2313586, 18519992
    .word -110540941, -884867605
    .word 3915883, 31346196
    .word -19279276, -154328402
    .word 105970300, 848280146
    .word -92804983, -742893287
    .word 27392217, 219271568
    .word 92951838, 744068845
    .word -47488058, -380136479
    .word -14036519, -112360731
    .word 121332824, 971255396
    .word 93069016, 745006841
    .word -128428115, -1028052390
    .word -34121762, -273140807
    .word 75947121, 607948028
    .word -108086329, -865218716
    .word -39157366, -313450242
    .word 115002134, 920578945
    .word -19256646, -154147251
    .word 111613518, 893453461
    .word -77580198, -621020623
    .word 113356605, 907406674
    .word -55003972, -440300512
    .word 1892507, 15149302
    .word -50099529, -401041007
    .word -109583034, -877199669
    .word -112275059, -898749022
    .word 26605614, 212974901
    .word -134059974, -1073134777
    .word -82222900, -658184922
    .word -73411920, -587654033
    .word -31745205, -254116740
    .word -76320289, -610935195
    .word -106055787, -848964460
    .word 50074309, 400839123
    .word 96077656, 769090661
    .word -118622795, -949561923
    .word -35837229, -286872924
    .word -65769346, -526476102
    .word -31147538, -249332484
    .word 116550516, 932973566
    .word 73308017, 586822302
    .word 101493997, 812447852
    .word -72697127, -581932197
    .word -59263600, -474398348
    .word 55185143, 441750766
    .word -4725806, -37829537
    .word 80682354, 645853027
    .word -132229216, -1058479769
    .word 50925505, 407652850
    .word 119765948, 958712732
    .word 18759269, 150165805
    .word -27428934, -219565483
    .word 25343096, 202868588
    .word 7933004, 63502791
    .word 15849979, 126877271
    .word -45555636, -364667662
    .word -99745014, -798447443
    .word 51200060, 409850631
    .word -13067064, -104600355
    .word -68691269, -549865761
    .word -16401425, -131291534
    .word 33436694, 267656916
    .word -106712339, -854220083
    .word -104829071, -839144738
    .word -96262358, -770569179
    .word 66627799, 533347920
    .word 6741907, 53968195
    .word 91849662, 735246052
    .word -85399664, -683614555
    .word -42890591, -343334281
    .word -21344664, -170861597
    .word 12582931, 100724925
    .word -124824741, -999207792
    .word -123434626, -988080081
    .word 91419646, 731803823
    .word -124482626, -996469201
    .word 133967403, 1072393757
    .word 86484410, 692297822
    .word 42006164, 336254544
    .word -46627160, -373245089
    .word -79691398, -637920537
    .word -66429598, -531761343
    .word -78600981, -629191874
    .word -79666411, -637720519
    .word 61586562, 492993393
    .word -56710356, -453959921
    .word -15778675, -126306491
    .word -115684711, -926042896
    .word -57030299, -456521029
    .word 131918181, 1055989969
    .word 120207977, 962251124
    .word -81578196, -653024140
    .word 14782829, 118334857
    .word -26084653, -208804667
    .word 94484126, 756334635
    .word 123297366, 986981330
    .word 96674195, 773865887
    .word -121987043, -976492344
    .word -132347299, -1059425010
    .word -125456302, -1004263366
    .word 56360257, 451157419
    .word 118844425, 951336046
    .word 31623622, 253143482
    .word -54692928, -437810641
    .word -133217946, -1066394440
    .word 108149749, 865726386
    .word -95014288, -760578521
    .word 128193376, 1026173331
    .word -45842950, -366967578
    .word -40179326, -321630915
    .word 40490817, 324124365
    .word 3577397, 28636654
    .word 17858354, 142954084
    .word -64659600, -517592712
    .word -121449429, -972188805
    .word -110295535, -882903158
    .word 42387662, 339308392
    .word 133292888, 1066994342
    .word 30118176, 241092558
    .word 124877012, 999626216
    .word 41677844, 333626380
    .word 2313586, 18519992
    .word -314270, -2515695
    .word -69789806, -558659425
    .word -114090790, -913283741
    .word -90866982, -727379811
    .word -90820089, -727004438
    .word -110540941, -884867605
    .word 661002, 5291246
    .word 12839572, 102779307
    .word 117615011, 941494727
    .word 105970300, 848280146
    .word 121332824, 971255396
    .word 27392217, 219271568
    .word 53235478, 426143920
    .word 76012895, 608474541
    .word -53197579, -425840543
    .word -39157366, -313450242
    .word -55003972, -440300512
    .word 92951838, 744068845
    .word 132005654, 1056690181
    .word -7845167, -62799666
    .word 100840673, 807218068
    .word -134059974, -1073134777
    .word 50074309, 400839123
    .word -128428115, -1028052390
    .word 116018744, 928716792
    .word 116485153, 932450343
    .word 46056828, 368679647
    .word 116550516, 932973566
    .word -4725806, -37829537
    .word -34121762, -273140807
    .word 115677801, 925987583
    .word 45052207, 360637770
    .word -84759658, -678491380
    .word -27428934, -219565483
    .word 51200060, 409850631
    .word -19256646, -154147251
    .word 112666230, 901880301
    .word 22737910, 182014372
    .word -35866541, -287107563
    .word -104829071, -839144738
    .word -42890591, -343334281
    .word 111613518, 893453461
    .word -126142805, -1009758744
    .word -58964421, -472003454
    .word -20097467, -160877927
    .word -124482626, -996469201
    .word -66429598, -531761343
    .word -50099529, -401041007
    .word -104683881, -837982509
    .word -52517198, -420394171
    .word -47396574, -379404161
    .word -115684711, -926042896
    .word -26084653, -208804667
    .word -109583034, -877199669
    .word -12157829, -97322032
    .word 115044796, 920920450
    .word -38637400, -309287973
    .word -125456302, -1004263366
    .word 108149749, 865726386
    .word -73411920, -587654033
    .word -18231904, -145944309
    .word 120434027, 964060628
    .word 73617224, 589297468
    .word 3577397, 28636654
    .word 133292888, 1066994342
    .word -31745205, -254116740
    .word -35205494, -281815958
    .word 128925401, 1032033107
    .word 34637442, 277268766
    .word -69789806, -558659425
    .word 12839572, 102779307
    .word -118622795, -949561923
    .word 16850576, 134886936
    .word 55190071, 441790214
    .word 89535838, 716724155
    .word 76012895, 608474541
    .word -7845167, -62799666
    .word -35837229, -286872924
    .word -61088290, -489004783
    .word 113005484, 904595990
    .word 73248749, 586347868
    .word 116485153, 932450343
    .word 45052207, 360637770
    .word 101493997, 812447852
    .word 68817564, 550876738
    .word -48352741, -387058168
    .word 70590718, 565070634
    .word 22737910, 182014372
    .word -58964421, -472003454
    .word -72697127, -581932197
    .word -89014870, -712553866
    .word -31070849, -248718597
    .word 104286389, 834800631
    .word -52517198, -420394171
    .word 115044796, 920920450
    .word -132229216, -1058479769
    .word -39022822, -312373232
    .word -69885033, -559421706
    .word 88018073, 704574620
    .word 120434027, 964060628
    .word 128925401, 1032033107
    .word 50925505, 407652850
    .word 73171330, 585728138
    .word -127452960, -1020246385
    .word -2605472, -20856506
    .word 55190071, 441790214
    .word 113005484, 904595990
    .word 7933004, 63502791
    .word -76663950, -613686162
    .word 60800045, 486697415
    .word 57618341, 461228238
    .word -48352741, -387058168
    .word -31070849, -248718597
    .word 15849979, 126877271
    .word 110165306, 881860690
    .word -98216542, -786212199
    .word 75494166, 604322175
    .word -69885033, -559421706
    .word -127452960, -1020246385
    .word -68691269, -549865761
    .word -82643231, -661549623
    .word 117892436, 943715483
    .word -47646620, -381405750
    .word 60800045, 486697415
    .word -98216542, -786212199
    .word -16401425, -131291534
    .word 121933950, 976067341
    .word -131649596, -1053839977
    .word 56227049, 450091104
    .word 117892436, 943715483
    .word -131649596, -1053839977
    .word 66627799, 533347920
    .word -44223797, -354006443
    .word 49928339, 399670650
    .word 98069413, 785034448
    .word 49928339, 399670650
    .word 99861677, 799381317
    .word 6741907, 53968195
    .word 67729266, 542165037
    .word 99861677, 799381317
    .word 16639045, 133193654
.Lwntt_constants3:
    .word 268238849, 268238849, 268238849, 268238849
    .word 4026728449, 4026728449, 4026728449, 4026728449
    .word 194077344, 194077344, 194077344, 194077344
    .word 3107513504, 3107513504, 3107513504, 3107513504
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 87996523, 87996523, 87996523, 87996523
    .word 77863777, 77863777, 77863777, 77863777
    .word 1246733562, 1246733562, 1246733562, 1246733562
    .word -56444109, -56444109, -56444109, -56444109
.Lwntt_f3_512:
    .word 1, 8
    .word -107305044, -859069550
    .word -81339244, -651190896
    .word -90947684, -728114756
    .word 30300792, 242584009
    .word -116914738, -936003450
    .word -55467790, -444067563
    .word 98724991, 790378816
    .word -129606198, -1037609548
    .word 130001433, 1040773746
    .word -131129081, -1049801542
    .word -95398307, -763745837
    .word 2711661, 21709188
    .word -129076844, -1033371612
    .word 34404097, 275434509
    .word 46505174, 372314082
    .word -107095923, -857395356
    .word -30293624, -242526623
    .word -4860571, -38913069
    .word -101214325, -810308084
    .word 76918016, 615795148
    .word 52215564, 418030685
    .word 71559708, 572897264
    .word 67984579, 544275269
    .word -126188716, -1010249653
    .word -108804838, -871076696
    .word 117587162, 941386785
    .word -58729809, -470182842
    .word -120743649, -966657189
    .word -37154006, -297449906
    .word -36733967, -294087131
    .word 101925636, 816002743
    .word 29412250, 235470463
    .word -40908242, -327505807
    .word 76555294, 612891245
    .word -41082266, -328899020
    .word 13820366, 110643966
    .word -24546140, -196513050
    .word -71465614, -572143961
    .word -50279506, -402530869
    .word -17796552, -142476769
    .word 101426189, 812004239
    .word -105590735, -845345026
    .word 95047625, 760938325
    .word 57796382, 462709953
    .word 86877441, 695528946
    .word 82170291, 657844145
    .word 24918968, 199497860
    .word -38583562, -308894736
    .word -22547680, -180513651
    .word -20670559, -165485677
    .word 3127952, 25041957
    .word 98853020, 791403799
    .word 102044759, 816956426
    .word -83472765, -668271574
    .word -91967676, -736280673
    .word 14466423, 115816210
    .word 58211006, 466029376
    .word 8764521, 70167560
    .word 13473107, 107863857
    .word -50219428, -402049893
    .word -105971967, -848397117
    .word -90562610, -725031907
    .word -35195957, -281774032
    .word -31038762, -248492096
    .word -111572117, -893231155
    .word 24210948, 193829548
    .word -15249499, -122085410
    .word -18935704, -151596664
    .word -123058121, -985186537
    .word -88719717, -710277956
    .word 99328078, 795207048
    .word 93316167, 747076508
    .word -62895071, -503529362
    .word -17186069, -137589325
    .word -121480377, -972555333
    .word 44441293, 355790932
    .word 34714216, 277917280
    .word -111305820, -891099217
    .word -38984848, -312107377
    .word -124852217, -999549824
    .word -96904491, -775804141
    .word -5867666, -46975734
    .word 82259678, 658559765
    .word 33713482, 269905540
    .word -95584845, -765239235
    .word -48380745, -387329647
    .word 68565592, 548926780
    .word -69000614, -552409507
    .word 126393206, 1011886772
    .word 42922025, 343627879
    .word 43194919, 345812631
    .word -29053634, -232599432
    .word 12287829, 98374683
    .word 2752907, 22039398
    .word -91913168, -735844290
    .word -20769484, -166277657
    .word -129604674, -1037597347
    .word -45426582, -363679021
    .word 102450150, 820201931
    .word -20183790, -161588670
    .word 44036641, 352551343
    .word 71697029, 573996638
    .word -3270428, -26182601
    .word 21397169, 171302817
    .word 65090038, 521101969
    .word 131619706, 1053729419
    .word -7637510, -61144864
    .word -102778035, -822826933
    .word -82332204, -659140398
    .word -41818375, -334792208
    .word -71410868, -571705672
    .word 126813619, 1015252541
    .word 17083673, 136769557
    .word 129033063, 1033021107
    .word -47474119, -380071323
    .word -72022934, -576605789
    .word -118064278, -945206510
    .word -127572623, -1021329024
    .word 115288331, 922982657
    .word -98010531, -784658946
    .word 45063799, 360774630
    .word -87872672, -703496630
    .word 95839050, 767274366
    .word 46464384, 371987522
    .word 12349704, 98870046
    .word -48854145, -391119623
    .word 7888119, 63151205
    .word -25903813, -207382395
    .word 10584665, 84739385
    .word -11321651, -90639594
    .word -119221994, -954475027
    .word -14673942, -117477579
    .word -70834905, -567094590
    .word -36239908, -290131762
    .word 73547249, 588809247
    .word 115262638, 922776963
    .word -68405061, -547641591
    .word 45387332, 363364791
    .word 2358701, 18883439
    .word 6729992, 53879398
    .word -70042133, -560747766
    .word -6726563, -53851946
    .word -123491764, -988658223
    .word 62861847, 503263375
    .word -42574134, -340842711
    .word 30119358, 241131473
    .word -109222062, -874416935
    .word -47827327, -382899058
    .word 119788763, 959012502
    .word 99947178, 800163478
    .word 110396805, 883821767
    .word 94983846, 760427719
    .word 20204272, 161752647
    .word 83180857, 665934599
    .word -30601498, -244991420
    .word 131613045, 1053676091
    .word -105272011, -842793365
    .word 123690118, 990246218
    .word 36869878, 295175216
    .word 108459410, 868311247
    .word 280303, 2244068
    .word -35371113, -283176307
    .word 131576370, 1053382476
    .word -24936990, -199642142
    .word -112014760, -896774894
    .word -6906737, -55294395
    .word -127774632, -1022946280
    .word 50295188, 402656417
    .word -77603679, -621284472
    .word 80515247, 644594088
    .word 89970380, 720290594
    .word 30970940, 247949122
    .word -102184783, -818077439
    .word -34172914, -273583690
    .word 116740992, 934612463
    .word -63557131, -508829724
    .word 105803468, 847048137
    .word -24684128, -197617763
    .word -47518942, -380430170
    .word -128837141, -1031452583
    .word 116672775, 934066327
    .word -5320944, -42598752
    .word 36181002, 289660168
    .word 57136779, 457429261
    .word -28076412, -224775926
    .word -101852312, -815415721
    .word -82539638, -660801087
    .word -55250148, -442325151
    .word -38511921, -308321188
    .word -6031393, -48286510
    .word -24694287, -197699094
    .word -58259282, -466415867
    .word 20887735, 167224358
    .word -28640274, -229290128
    .word 107131780, 857682422
    .word 11380972, 91114510
    .word -15406360, -123341217
    .word -30203570, -241805663
    .word 51242278, 410238690
    .word 40994991, 328200308
    .word 10959597, 87741039
    .word -34072545, -272780149
    .word 74805955, 598886275
    .word 115469997, 924437050
    .word -54260458, -434401828
    .word -56561842, -452826394
    .word -17930061, -143545623
    .word -78140656, -625583437
    .word 33973545, 271987569
    .word 61413098, 491664888
    .word -60560977, -484842924
    .word -98467925, -788320780
    .word -6797791, -54422188
    .word 70657711, 565675999
    .word 3633928, 29092732
    .word 10858468, 86931414
    .word 15085836, 120775146
    .word 18668997, 149461444
    .word -78088128, -625162905
    .word 17556350, 140553744
    .word -18008862, -144176493
    .word -26605439, -212999517
    .word 80443134, 644016762
    .word 24292400, 194481642
    .word 68962429, 552103803
    .word -31706541, -253838244
    .word -41522456, -332423121
    .word -94259382, -754627759
    .word -92533149, -740807773
    .word 77818794, 623006653
    .word 20856539, 166974607
    .word 106915679, 855952347
    .word 26676064, 213564931
    .word 53025163, 424512224
    .word -5209716, -41708276
    .word -1666775, -13343973
    .word 15604219, 124925250
    .word -133598876, -1069574384
    .word 41741428, 334176181
    .word -55618382, -445273182
    .word -133069268, -1065334414
    .word 51025514, 408503307
    .word 116239270, 930595745
    .word 91301243, 730945302
    .word -64505224, -516420027
    .word 50385481, 403379290
    .word 83523158, 668675014
    .word 95842375, 767300985
    .word 14862254, 118985179
    .word -55876804, -447342073
    .word 123518227, 988870082
    .word -99785705, -798870747
    .word -89315462, -715047410
    .word 128511027, 1028841758
    .word -75077752, -601062245
.Lwntt_f3_256:
    .word 1, 8
    .word -81339244, -651190896
    .word 30300792, 242584009
    .word -55467790, -444067563
    .word -129606198, -1037609548
    .word -131129081, -1049801542
    .word 2711661, 21709188
    .word 34404097, 275434509
    .word -107095923, -857395356
    .word -4860571, -38913069
    .word 76918016, 615795148
    .word 71559708, 572897264
    .word -126188716, -1010249653
    .word 117587162, 941386785
    .word -120743649, -966657189
    .word -36733967, -294087131
    .word 29412250, 235470463
    .word 76555294, 612891245
    .word 13820366, 110643966
    .word -71465614, -572143961
    .word -17796552, -142476769
    .word -105590735, -845345026
    .word 57796382, 462709953
    .word 82170291, 657844145
    .word -38583562, -308894736
    .word -20670559, -165485677
    .word 98853020, 791403799
    .word -83472765, -668271574
    .word 14466423, 115816210
    .word 8764521, 70167560
    .word -50219428, -402049893
    .word -90562610, -725031907
    .word -31038762, -248492096
    .word 24210948, 193829548
    .word -18935704, -151596664
    .word -88719717, -710277956
    .word 93316167, 747076508
    .word -17186069, -137589325
    .word 44441293, 355790932
    .word -111305820, -891099217
    .word -124852217, -999549824
    .word -5867666, -46975734
    .word 33713482, 269905540
    .word -48380745, -387329647
    .word -69000614, -552409507
    .word 42922025, 343627879
    .word -29053634, -232599432
    .word 2752907, 22039398
    .word -20769484, -166277657
    .word -45426582, -363679021
    .word -20183790, -161588670
    .word 71697029, 573996638
    .word 21397169, 171302817
    .word 131619706, 1053729419
    .word -102778035, -822826933
    .word -41818375, -334792208
    .word 126813619, 1015252541
    .word 129033063, 1033021107
    .word -72022934, -576605789
    .word -127572623, -1021329024
    .word -98010531, -784658946
    .word -87872672, -703496630
    .word 46464384, 371987522
    .word -48854145, -391119623
    .word -25903813, -207382395
    .word -11321651, -90639594
    .word -14673942, -117477579
    .word -36239908, -290131762
    .word 115262638, 922776963
    .word 45387332, 363364791
    .word 6729992, 53879398
    .word -6726563, -53851946
    .word 62861847, 503263375
    .word 30119358, 241131473
    .word -47827327, -382899058
    .word 99947178, 800163478
    .word 94983846, 760427719
    .word 83180857, 665934599
    .word 131613045, 1053676091
    .word 123690118, 990246218
    .word 108459410, 868311247
    .word -35371113, -283176307
    .word -24936990, -199642142
    .word -6906737, -55294395
    .word 50295188, 402656417
    .word 80515247, 644594088
    .word 30970940, 247949122
    .word -34172914, -273583690
    .word -63557131, -508829724
    .word -24684128, -197617763
    .word -128837141, -1031452583
    .word -5320944, -42598752
    .word 57136779, 457429261
    .word -101852312, -815415721
    .word -55250148, -442325151
    .word -6031393, -48286510
    .word -58259282, -466415867
    .word -28640274, -229290128
    .word 11380972, 91114510
    .word -30203570, -241805663
    .word 40994991, 328200308
    .word -34072545, -272780149
    .word 115469997, 924437050
    .word -56561842, -452826394
    .word -78140656, -625583437
    .word 61413098, 491664888
    .word -98467925, -788320780
    .word 70657711, 565675999
    .word 10858468, 86931414
    .word 18668997, 149461444
    .word 17556350, 140553744
    .word -26605439, -212999517
    .word 24292400, 194481642
    .word -31706541, -253838244
    .word -94259382, -754627759
    .word 77818794, 623006653
    .word 106915679, 855952347
    .word 53025163, 424512224
    .word -1666775, -13343973
    .word -133598876, -1069574384
    .word -55618382, -445273182
    .word 51025514, 408503307
    .word 91301243, 730945302
    .word 50385481, 403379290
    .word 95842375, 767300985
    .word -55876804, -447342073
    .word -99785705, -798870747
    .word 128511027, 1028841758
.Lwntt_f3_8:
    .word 1, 8
    .word -31038762, -248492096
    .word -25903813, -207382395
    .word -58259282, -466415867
.Lwntt_f3_pair512:
    .word 1, 8, -25903813, -207382395, 1, 8
    .word -107305044, -859069550, 10584665, 84739385, -81339244, -651190896
    .word -81339244, -651190896, -11321651, -90639594, 30300792, 242584009
    .word -90947684, -728114756, -119221994, -954475027, -55467790, -444067563
    .word 30300792, 242584009, -14673942, -117477579, -129606198, -1037609548
    .word -116914738, -936003450, -70834905, -567094590, -131129081, -1049801542
    .word -55467790, -444067563, -36239908, -290131762, 2711661, 21709188
    .word 98724991, 790378816, 73547249, 588809247, 34404097, 275434509
    .word -129606198, -1037609548, 115262638, 922776963, -107095923, -857395356
    .word 130001433, 1040773746, -68405061, -547641591, -4860571, -38913069
    .word -131129081, -1049801542, 45387332, 363364791, 76918016, 615795148
    .word -95398307, -763745837, 2358701, 18883439, 71559708, 572897264
    .word 2711661, 21709188, 6729992, 53879398, -126188716, -1010249653
    .word -129076844, -1033371612, -70042133, -560747766, 117587162, 941386785
    .word 34404097, 275434509, -6726563, -53851946, -120743649, -966657189
    .word 46505174, 372314082, -123491764, -988658223, -36733967, -294087131
    .word -107095923, -857395356, 62861847, 503263375, 29412250, 235470463
    .word -30293624, -242526623, -42574134, -340842711, 76555294, 612891245
    .word -4860571, -38913069, 30119358, 241131473, 13820366, 110643966
    .word -101214325, -810308084, -109222062, -874416935, -71465614, -572143961
    .word 76918016, 615795148, -47827327, -382899058, -17796552, -142476769
    .word 52215564, 418030685, 119788763, 959012502, -105590735, -845345026
    .word 71559708, 572897264, 99947178, 800163478, 57796382, 462709953
    .word 67984579, 544275269, 110396805, 883821767, 82170291, 657844145
    .word -126188716, -1010249653, 94983846, 760427719, -38583562, -308894736
    .word -108804838, -871076696, 20204272, 161752647, -20670559, -165485677
    .word 117587162, 941386785, 83180857, 665934599, 98853020, 791403799
    .word -58729809, -470182842, -30601498, -244991420, -83472765, -668271574
    .word -120743649, -966657189, 131613045, 1053676091, 14466423, 115816210
    .word -37154006, -297449906, -105272011, -842793365, 8764521, 70167560
    .word -36733967, -294087131, 123690118, 990246218, -50219428, -402049893
    .word 101925636, 816002743, 36869878, 295175216, -90562610, -725031907
    .word 29412250, 235470463, 108459410, 868311247, -31038762, -248492096
    .word -40908242, -327505807, 280303, 2244068, 24210948, 193829548
    .word 76555294, 612891245, -35371113, -283176307, -18935704, -151596664
    .word -41082266, -328899020, 131576370, 1053382476, -88719717, -710277956
    .word 13820366, 110643966, -24936990, -199642142, 93316167, 747076508
    .word -24546140, -196513050, -112014760, -896774894, -17186069, -137589325
    .word -71465614, -572143961, -6906737, -55294395, 44441293, 355790932
    .word -50279506, -402530869, -127774632, -1022946280, -111305820, -891099217
    .word -17796552, -142476769, 50295188, 402656417, -124852217, -999549824
    .word 101426189, 812004239, -77603679, -621284472, -5867666, -46975734
    .word -105590735, -845345026, 80515247, 644594088, 33713482, 269905540
    .word 95047625, 760938325, 89970380, 720290594, -48380745, -387329647
    .word 57796382, 462709953, 30970940, 247949122, -69000614, -552409507
    .word 86877441, 695528946, -102184783, -818077439, 42922025, 343627879
    .word 82170291, 657844145, -34172914, -273583690, -29053634, -232599432
    .word 24918968, 199497860, 116740992, 934612463, 2752907, 22039398
    .word -38583562, -308894736, -63557131, -508829724, -20769484, -166277657
    .word -22547680, -180513651, 105803468, 847048137, -45426582, -363679021
    .word -20670559, -165485677, -24684128, -197617763, -20183790, -161588670
    .word 3127952, 25041957, -47518942, -380430170, 71697029, 573996638
    .word 98853020, 791403799, -128837141, -1031452583, 21397169, 171302817
    .word 102044759, 816956426, 116672775, 934066327, 131619706, 1053729419
    .word -83472765, -668271574, -5320944, -42598752, -102778035, -822826933
    .word -91967676, -736280673, 36181002, 289660168, -41818375, -334792208
    .word 14466423, 115816210, 57136779, 457429261, 126813619, 1015252541
    .word 58211006, 466029376, -28076412, -224775926, 129033063, 1033021107
    .word 8764521, 70167560, -101852312, -815415721, -72022934, -576605789
    .word 13473107, 107863857, -82539638, -660801087, -127572623, -1021329024
    .word -50219428, -402049893, -55250148, -442325151, -98010531, -784658946
    .word -105971967, -848397117, -38511921, -308321188, -87872672, -703496630
    .word -90562610, -725031907, -6031393, -48286510, 46464384, 371987522
    .word -35195957, -281774032, -24694287, -197699094, -48854145, -391119623
    .word -31038762, -248492096, -58259282, -466415867, -25903813, -207382395
    .word -111572117, -893231155, 20887735, 167224358, -11321651, -90639594
    .word 24210948, 193829548, -28640274, -229290128, -14673942, -117477579
    .word -15249499, -122085410, 107131780, 857682422, -36239908, -290131762
    .word -18935704, -151596664, 11380972, 91114510, 115262638, 922776963
    .word -123058121, -985186537, -15406360, -123341217, 45387332, 363364791
    .word -88719717, -710277956, -30203570, -241805663, 6729992, 53879398
    .word 99328078, 795207048, 51242278, 410238690, -6726563, -53851946
    .word 93316167, 747076508, 40994991, 328200308, 62861847, 503263375
    .word -62895071, -503529362, 10959597, 87741039, 30119358, 241131473
    .word -17186069, -137589325, -34072545, -272780149, -47827327, -382899058
    .word -121480377, -972555333, 74805955, 598886275, 99947178, 800163478
    .word 44441293, 355790932, 115469997, 924437050, 94983846, 760427719
    .word 34714216, 277917280, -54260458, -434401828, 83180857, 665934599
    .word -111305820, -891099217, -56561842, -452826394, 131613045, 1053676091
    .word -38984848, -312107377, -17930061, -143545623, 123690118, 990246218
    .word -124852217, -999549824, -78140656, -625583437, 108459410, 868311247
    .word -96904491, -775804141, 33973545, 271987569, -35371113, -283176307
    .word -5867666, -46975734, 61413098, 491664888, -24936990, -199642142
    .word 82259678, 658559765, -60560977, -484842924, -6906737, -55294395
    .word 33713482, 269905540, -98467925, -788320780, 50295188, 402656417
    .word -95584845, -765239235, -6797791, -54422188, 80515247, 644594088
    .word -48380745, -387329647, 70657711, 565675999, 30970940, 247949122
    .word 68565592, 548926780, 3633928, 29092732, -34172914, -273583690
    .word -69000614, -552409507, 10858468, 86931414, -63557131, -508829724
    .word 126393206, 1011886772, 15085836, 120775146, -24684128, -197617763
    .word 42922025, 343627879, 18668997, 149461444, -128837141, -1031452583
    .word 43194919, 345812631, -78088128, -625162905, -5320944, -42598752
    .word -29053634, -232599432, 17556350, 140553744, 57136779, 457429261
    .word 12287829, 98374683, -18008862, -144176493, -101852312, -815415721
    .word 2752907, 22039398, -26605439, -212999517, -55250148, -442325151
    .word -91913168, -735844290, 80443134, 644016762, -6031393, -48286510
    .word -20769484, -166277657, 24292400, 194481642, -58259282, -466415867
    .word -129604674, -1037597347, 68962429, 552103803, -28640274, -229290128
    .word -45426582, -363679021, -31706541, -253838244, 11380972, 91114510
    .word 102450150, 820201931, -41522456, -332423121, -30203570, -241805663
    .word -20183790, -161588670, -94259382, -754627759, 40994991, 328200308
    .word 44036641, 352551343, -92533149, -740807773, -34072545, -272780149
    .word 71697029, 573996638, 77818794, 623006653, 115469997, 924437050
    .word -3270428, -26182601, 20856539, 166974607, -56561842, -452826394
    .word 21397169, 171302817, 106915679, 855952347, -78140656, -625583437
    .word 65090038, 521101969, 26676064, 213564931, 61413098, 491664888
    .word 131619706, 1053729419, 53025163, 424512224, -98467925, -788320780
    .word -7637510, -61144864, -5209716, -41708276, 70657711, 565675999
    .word -102778035, -822826933, -1666775, -13343973, 10858468, 86931414
    .word -82332204, -659140398, 15604219, 124925250, 18668997, 149461444
    .word -41818375, -334792208, -133598876, -1069574384, 17556350, 140553744
    .word -71410868, -571705672, 41741428, 334176181, -26605439, -212999517
    .word 126813619, 1015252541, -55618382, -445273182, 24292400, 194481642
    .word 17083673, 136769557, -133069268, -1065334414, -31706541, -253838244
    .word 129033063, 1033021107, 51025514, 408503307, -94259382, -754627759
    .word -47474119, -380071323, 116239270, 930595745, 77818794, 623006653
    .word -72022934, -576605789, 91301243, 730945302, 106915679, 855952347
    .word -118064278, -945206510, -64505224, -516420027, 53025163, 424512224
    .word -127572623, -1021329024, 50385481, 403379290, -1666775, -13343973
    .word 115288331, 922982657, 83523158, 668675014, -133598876, -1069574384
    .word -98010531, -784658946, 95842375, 767300985, -55618382, -445273182
    .word 45063799, 360774630, 14862254, 118985179, 51025514, 408503307
    .word -87872672, -703496630, -55876804, -447342073, 91301243, 730945302
    .word 95839050, 767274366, 123518227, 988870082, 50385481, 403379290
    .word 46464384, 371987522, -99785705, -798870747, 95842375, 767300985
    .word 12349704, 98870046, -89315462, -715047410, -55876804, -447342073
    .word -48854145, -391119623, 128511027, 1028841758, -99785705, -798870747
    .word 7888119, 63151205, -75077752, -601062245, 128511027, 1028841758
.Lwntt_i3_8:
    .word 1, 8
    .word 58259282, 466415867
    .word 25903813, 207382395
    .word 31038762, 248492096
.Lwntt_bottom3:
    .word -25903813, -207382395
    .word 25903813, 207382395
.Lwntt_quartic_twists3:
    .word 1, 8
    .word -1, -8
    .word -25903813, -207382395
    .word 25903813, 207382395
    .word -31038762, -248492096
    .word 31038762, 248492096
    .word -58259282, -466415867
    .word 58259282, 466415867
    .word 29412250, 235470463
    .word -29412250, -235470463
    .word 108459410, 868311247
    .word -108459410, -868311247
    .word -20769484, -166277657
    .word 20769484, 166277657
    .word 24292400, 194481642
    .word -24292400, -194481642
    .word -107095923, -857395356
    .word 107095923, 857395356
    .word 62861847, 503263375
    .word -62861847, -503263375
    .word -124852217, -999549824
    .word 124852217, 999549824
    .word -78140656, -625583437
    .word 78140656, 625583437
    .word -38583562, -308894736
    .word 38583562, 308894736
    .word -63557131, -508829724
    .word 63557131, 508829724
    .word 126813619, 1015252541
    .word -126813619, -1015252541
    .word -55618382, -445273182
    .word 55618382, 445273182
    .word -129606198, -1037609548
    .word 129606198, 1037609548
    .word 115262638, 922776963
    .word -115262638, -922776963
    .word 93316167, 747076508
    .word -93316167, -747076508
    .word 40994991, 328200308
    .word -40994991, -328200308
    .word -17796552, -142476769
    .word 17796552, 142476769
    .word 50295188, 402656417
    .word -50295188, -402656417
    .word 21397169, 171302817
    .word -21397169, -171302817
    .word 106915679, 855952347
    .word -106915679, -855952347
    .word -126188716, -1010249653
    .word 126188716, 1010249653
    .word 94983846, 760427719
    .word -94983846, -760427719
    .word -69000614, -552409507
    .word 69000614, 552409507
    .word 10858468, 86931414
    .word -10858468, -86931414
    .word 14466423, 115816210
    .word -14466423, -115816210
    .word 57136779, 457429261
    .word -57136779, -457429261
    .word -98010531, -784658946
    .word 98010531, 784658946
    .word 95842375, 767300985
    .word -95842375, -767300985
    .word 30300792, 242584009
    .word -30300792, -242584009
    .word -14673942, -117477579
    .word 14673942, 117477579
    .word -18935704, -151596664
    .word 18935704, 151596664
    .word 11380972, 91114510
    .word -11380972, -91114510
    .word 13820366, 110643966
    .word -13820366, -110643966
    .word -24936990, -199642142
    .word 24936990, 199642142
    .word -20183790, -161588670
    .word 20183790, 161588670
    .word -94259382, -754627759
    .word 94259382, 754627759
    .word 76918016, 615795148
    .word -76918016, -615795148
    .word -47827327, -382899058
    .word 47827327, 382899058
    .word 33713482, 269905540
    .word -33713482, -269905540
    .word -98467925, -788320780
    .word 98467925, 788320780
    .word 98853020, 791403799
    .word -98853020, -791403799
    .word -128837141, -1031452583
    .word 128837141, 1031452583
    .word -72022934, -576605789
    .word 72022934, 576605789
    .word 91301243, 730945302
    .word -91301243, -730945302
    .word 2711661, 21709188
    .word -2711661, -21709188
    .word 6729992, 53879398
    .word -6729992, -53879398
    .word 44441293, 355790932
    .word -44441293, -355790932
    .word 115469997, 924437050
    .word -115469997, -924437050
    .word 57796382, 462709953
    .word -57796382, -462709953
    .word 30970940, 247949122
    .word -30970940, -247949122
    .word -102778035, -822826933
    .word 102778035, 822826933
    .word -1666775, -13343973
    .word 1666775, 13343973
    .word -120743649, -966657189
    .word 120743649, 966657189
    .word 131613045, 1053676091
    .word -131613045, -1053676091
    .word -29053634, -232599432
    .word 29053634, 232599432
    .word 17556350, 140553744
    .word -17556350, -140553744
    .word -50219428, -402049893
    .word 50219428, 402049893
    .word -55250148, -442325151
    .word 55250148, 442325151
    .word 46464384, 371987522
    .word -46464384, -371987522
    .word -99785705, -798870747
    .word 99785705, 798870747
    .word -81339244, -651190896
    .word 81339244, 651190896
    .word -11321651, -90639594
    .word 11321651, 90639594
    .word 24210948, 193829548
    .word -24210948, -193829548
    .word -28640274, -229290128
    .word 28640274, 229290128
    .word 76555294, 612891245
    .word -76555294, -612891245
    .word -35371113, -283176307
    .word 35371113, 283176307
    .word -45426582, -363679021
    .word 45426582, 363679021
    .word -31706541, -253838244
    .word 31706541, 253838244
    .word -4860571, -38913069
    .word 4860571, 38913069
    .word 30119358, 241131473
    .word -30119358, -241131473
    .word -5867666, -46975734
    .word 5867666, 46975734
    .word 61413098, 491664888
    .word -61413098, -491664888
    .word -20670559, -165485677
    .word 20670559, 165485677
    .word -24684128, -197617763
    .word 24684128, 197617763
    .word 129033063, 1033021107
    .word -129033063, -1033021107
    .word 51025514, 408503307
    .word -51025514, -408503307
    .word -131129081, -1049801542
    .word 131129081, 1049801542
    .word 45387332, 363364791
    .word -45387332, -363364791
    .word -17186069, -137589325
    .word 17186069, 137589325
    .word -34072545, -272780149
    .word 34072545, 272780149
    .word -105590735, -845345026
    .word 105590735, 845345026
    .word 80515247, 644594088
    .word -80515247, -644594088
    .word 131619706, 1053729419
    .word -131619706, -1053729419
    .word 53025163, 424512224
    .word -53025163, -424512224
    .word 117587162, 941386785
    .word -117587162, -941386785
    .word 83180857, 665934599
    .word -83180857, -665934599
    .word 42922025, 343627879
    .word -42922025, -343627879
    .word 18668997, 149461444
    .word -18668997, -149461444
    .word 8764521, 70167560
    .word -8764521, -70167560
    .word -101852312, -815415721
    .word 101852312, 815415721
    .word -87872672, -703496630
    .word 87872672, 703496630
    .word -55876804, -447342073
    .word 55876804, 447342073
    .word -55467790, -444067563
    .word 55467790, 444067563
    .word -36239908, -290131762
    .word 36239908, 290131762
    .word -88719717, -710277956
    .word 88719717, 710277956
    .word -30203570, -241805663
    .word 30203570, 241805663
    .word -71465614, -572143961
    .word 71465614, 572143961
    .word -6906737, -55294395
    .word 6906737, 55294395
    .word 71697029, 573996638
    .word -71697029, -573996638
    .word 77818794, 623006653
    .word -77818794, -623006653
    .word 71559708, 572897264
    .word -71559708, -572897264
    .word 99947178, 800163478
    .word -99947178, -800163478
    .word -48380745, -387329647
    .word 48380745, 387329647
    .word 70657711, 565675999
    .word -70657711, -565675999
    .word -83472765, -668271574
    .word 83472765, 668271574
    .word -5320944, -42598752
    .word 5320944, 42598752
    .word -127572623, -1021329024
    .word 127572623, 1021329024
    .word 50385481, 403379290
    .word -50385481, -403379290
    .word 34404097, 275434509
    .word -34404097, -275434509
    .word -6726563, -53851946
    .word 6726563, 53851946
    .word -111305820, -891099217
    .word 111305820, 891099217
    .word -56561842, -452826394
    .word 56561842, 452826394
    .word 82170291, 657844145
    .word -82170291, -657844145
    .word -34172914, -273583690
    .word 34172914, 273583690
    .word -41818375, -334792208
    .word 41818375, 334792208
    .word -133598876, -1069574384
    .word 133598876, 1069574384
    .word -36733967, -294087131
    .word 36733967, 294087131
    .word 123690118, 990246218
    .word -123690118, -990246218
    .word 2752907, 22039398
    .word -2752907, -22039398
    .word -26605439, -212999517
    .word 26605439, 212999517
    .word -90562610, -725031907
    .word 90562610, 725031907
    .word -6031393, -48286510
    .word 6031393, 48286510
    .word -48854145, -391119623
    .word 48854145, 391119623
    .word 128511027, 1028841758
    .word -128511027, -1028841758
    .word -107305044, -859069550
    .word 107305044, 859069550
    .word 10584665, 84739385
    .word -10584665, -84739385
    .word -111572117, -893231155
    .word 111572117, 893231155
    .word 20887735, 167224358
    .word -20887735, -167224358
    .word -40908242, -327505807
    .word 40908242, 327505807
    .word 280303, 2244068
    .word -280303, -2244068
    .word -129604674, -1037597347
    .word 129604674, 1037597347
    .word 68962429, 552103803
    .word -68962429, -552103803
    .word -30293624, -242526623
    .word 30293624, 242526623
    .word -42574134, -340842711
    .word 42574134, 340842711
    .word -96904491, -775804141
    .word 96904491, 775804141
    .word 33973545, 271987569
    .word -33973545, -271987569
    .word -22547680, -180513651
    .word 22547680, 180513651
    .word 105803468, 847048137
    .word -105803468, -847048137
    .word 17083673, 136769557
    .word -17083673, -136769557
    .word -133069268, -1065334414
    .word 133069268, 1065334414
    .word 130001433, 1040773746
    .word -130001433, -1040773746
    .word -68405061, -547641591
    .word 68405061, 547641591
    .word -62895071, -503529362
    .word 62895071, 503529362
    .word 10959597, 87741039
    .word -10959597, -87741039
    .word 101426189, 812004239
    .word -101426189, -812004239
    .word -77603679, -621284472
    .word 77603679, 621284472
    .word 65090038, 521101969
    .word -65090038, -521101969
    .word 26676064, 213564931
    .word -26676064, -213564931
    .word -108804838, -871076696
    .word 108804838, 871076696
    .word 20204272, 161752647
    .word -20204272, -161752647
    .word 126393206, 1011886772
    .word -126393206, -1011886772
    .word 15085836, 120775146
    .word -15085836, -120775146
    .word 58211006, 466029376
    .word -58211006, -466029376
    .word -28076412, -224775926
    .word 28076412, 224775926
    .word 45063799, 360774630
    .word -45063799, -360774630
    .word 14862254, 118985179
    .word -14862254, -118985179
    .word -116914738, -936003450
    .word 116914738, 936003450
    .word -70834905, -567094590
    .word 70834905, 567094590
    .word -123058121, -985186537
    .word 123058121, 985186537
    .word -15406360, -123341217
    .word 15406360, 123341217
    .word -24546140, -196513050
    .word 24546140, 196513050
    .word -112014760, -896774894
    .word 112014760, 896774894
    .word 44036641, 352551343
    .word -44036641, -352551343
    .word -92533149, -740807773
    .word 92533149, 740807773
    .word 52215564, 418030685
    .word -52215564, -418030685
    .word 119788763, 959012502
    .word -119788763, -959012502
    .word -95584845, -765239235
    .word 95584845, 765239235
    .word -6797791, -54422188
    .word 6797791, 54422188
    .word 102044759, 816956426
    .word -102044759, -816956426
    .word 116672775, 934066327
    .word -116672775, -934066327
    .word -118064278, -945206510
    .word 118064278, 945206510
    .word -64505224, -516420027
    .word 64505224, 516420027
    .word -129076844, -1033371612
    .word 129076844, 1033371612
    .word -70042133, -560747766
    .word 70042133, 560747766
    .word 34714216, 277917280
    .word -34714216, -277917280
    .word -54260458, -434401828
    .word 54260458, 434401828
    .word 86877441, 695528946
    .word -86877441, -695528946
    .word -102184783, -818077439
    .word 102184783, 818077439
    .word -82332204, -659140398
    .word 82332204, 659140398
    .word 15604219, 124925250
    .word -15604219, -124925250
    .word -37154006, -297449906
    .word 37154006, 297449906
    .word -105272011, -842793365
    .word 105272011, 842793365
    .word 12287829, 98374683
    .word -12287829, -98374683
    .word -18008862, -144176493
    .word 18008862, 144176493
    .word -105971967, -848397117
    .word 105971967, 848397117
    .word -38511921, -308321188
    .word 38511921, 308321188
    .word 12349704, 98870046
    .word -12349704, -98870046
    .word -89315462, -715047410
    .word 89315462, 715047410
    .word -90947684, -728114756
    .word 90947684, 728114756
    .word -119221994, -954475027
    .word 119221994, 954475027
    .word -15249499, -122085410
    .word 15249499, 122085410
    .word 107131780, 857682422
    .word -107131780, -857682422
    .word -41082266, -328899020
    .word 41082266, 328899020
    .word 131576370, 1053382476
    .word -131576370, -1053382476
    .word 102450150, 820201931
    .word -102450150, -820201931
    .word -41522456, -332423121
    .word 41522456, 332423121
    .word -101214325, -810308084
    .word 101214325, 810308084
    .word -109222062, -874416935
    .word 109222062, 874416935
    .word 82259678, 658559765
    .word -82259678, -658559765
    .word -60560977, -484842924
    .word 60560977, 484842924
    .word 3127952, 25041957
    .word -3127952, -25041957
    .word -47518942, -380430170
    .word 47518942, 380430170
    .word -47474119, -380071323
    .word 47474119, 380071323
    .word 116239270, 930595745
    .word -116239270, -930595745
    .word -95398307, -763745837
    .word 95398307, 763745837
    .word 2358701, 18883439
    .word -2358701, -18883439
    .word -121480377, -972555333
    .word 121480377, 972555333
    .word 74805955, 598886275
    .word -74805955, -598886275
    .word 95047625, 760938325
    .word -95047625, -760938325
    .word 89970380, 720290594
    .word -89970380, -720290594
    .word -7637510, -61144864
    .word 7637510, 61144864
    .word -5209716, -41708276
    .word 5209716, 41708276
    .word -58729809, -470182842
    .word 58729809, 470182842
    .word -30601498, -244991420
    .word 30601498, 244991420
    .word 43194919, 345812631
    .word -43194919, -345812631
    .word -78088128, -625162905
    .word 78088128, 625162905
    .word 13473107, 107863857
    .word -13473107, -107863857
    .word -82539638, -660801087
    .word 82539638, 660801087
    .word 95839050, 767274366
    .word -95839050, -767274366
    .word 123518227, 988870082
    .word -123518227, -988870082
    .word 98724991, 790378816
    .word -98724991, -790378816
    .word 73547249, 588809247
    .word -73547249, -588809247
    .word 99328078, 795207048
    .word -99328078, -795207048
    .word 51242278, 410238690
    .word -51242278, -410238690
    .word -50279506, -402530869
    .word 50279506, 402530869
    .word -127774632, -1022946280
    .word 127774632, 1022946280
    .word -3270428, -26182601
    .word 3270428, 26182601
    .word 20856539, 166974607
    .word -20856539, -166974607
    .word 67984579, 544275269
    .word -67984579, -544275269
    .word 110396805, 883821767
    .word -110396805, -883821767
    .word 68565592, 548926780
    .word -68565592, -548926780
    .word 3633928, 29092732
    .word -3633928, -29092732
    .word -91967676, -736280673
    .word 91967676, 736280673
    .word 36181002, 289660168
    .word -36181002, -289660168
    .word 115288331, 922982657
    .word -115288331, -922982657
    .word 83523158, 668675014
    .word -83523158, -668675014
    .word 46505174, 372314082
    .word -46505174, -372314082
    .word -123491764, -988658223
    .word 123491764, 988658223
    .word -38984848, -312107377
    .word 38984848, 312107377
    .word -17930061, -143545623
    .word 17930061, 143545623
    .word 24918968, 199497860
    .word -24918968, -199497860
    .word 116740992, 934612463
    .word -116740992, -934612463
    .word -71410868, -571705672
    .word 71410868, 571705672
    .word 41741428, 334176181
    .word -41741428, -334176181
    .word 101925636, 816002743
    .word -101925636, -816002743
    .word 36869878, 295175216
    .word -36869878, -295175216
    .word -91913168, -735844290
    .word 91913168, 735844290
    .word 80443134, 644016762
    .word -80443134, -644016762
    .word -35195957, -281774032
    .word 35195957, 281774032
    .word -24694287, -197699094
    .word 24694287, 197699094
    .word 7888119, 63151205
    .word -7888119, -63151205
    .word -75077752, -601062245
    .word 75077752, 601062245
.Lwntt_radix8_3:
    .word 1, 8, -31038762, -248492096, -25903813, -207382395, -58259282, -466415867
    .word 1, 8, 58259282, 466415867, 25903813, 207382395, 31038762, 248492096
    .word -44649022, -357453982, 13610260, 108961886
    .word -89298044, -714907964, 27220520, 217923771
    .word 134119425, 134119425, 134119425, 134119425
.Lwntt_f3_layers_16:
    .word 1, 8
    .word 29412250, 235470463
    .word 1, 8
    .word -107095923, -857395356
    .word -25903813, -207382395
    .word 62861847, 503263375
    .word -31038762, -248492096
    .word -20769484, -166277657
    .word 29412250, 235470463
    .word -38583562, -308894736
    .word 108459410, 868311247
    .word -63557131, -508829724
    .word -25903813, -207382395
    .word 108459410, 868311247
    .word -31038762, -248492096
    .word -124852217, -999549824
    .word -58259282, -466415867
    .word -78140656, -625583437
    .word -58259282, -466415867
    .word 24292400, 194481642
    .word -20769484, -166277657
    .word 126813619, 1015252541
    .word 24292400, 194481642
    .word -55618382, -445273182
.Lwntt_i3_layers_16:
    .word 1, 8
    .word -24292400, -194481642
    .word 1, 8
    .word 55618382, 445273182
    .word 25903813, 207382395
    .word -126813619, -1015252541
    .word 58259282, 466415867
    .word -108459410, -868311247
    .word -24292400, -194481642
    .word 78140656, 625583437
    .word 20769484, 166277657
    .word 124852217, 999549824
    .word 25903813, 207382395
    .word 20769484, 166277657
    .word 58259282, 466415867
    .word 63557131, 508829724
    .word 31038762, 248492096
    .word 38583562, 308894736
    .word 31038762, 248492096
    .word -29412250, -235470463
    .word -108459410, -868311247
    .word -62861847, -503263375
    .word -29412250, -235470463
    .word 107095923, 857395356
.Lwntt_f3_layers_64:
    .word 1, 8
    .word -129606198, -1037609548
    .word 1, 8
    .word 30300792, 242584009
    .word -25903813, -207382395
    .word -14673942, -117477579
    .word -107095923, -857395356
    .word -126188716, -1010249653
    .word -129606198, -1037609548
    .word 2711661, 21709188
    .word 115262638, 922776963
    .word 6729992, 53879398
    .word 29412250, 235470463
    .word -17796552, -142476769
    .word -107095923, -857395356
    .word 76918016, 615795148
    .word 62861847, 503263375
    .word -47827327, -382899058
    .word -38583562, -308894736
    .word 14466423, 115816210
    .word -126188716, -1010249653
    .word -120743649, -966657189
    .word 94983846, 760427719
    .word 131613045, 1053676091
    .word -31038762, -248492096
    .word 93316167, 747076508
    .word 29412250, 235470463
    .word 13820366, 110643966
    .word 108459410, 868311247
    .word -24936990, -199642142
    .word -124852217, -999549824
    .word -69000614, -552409507
    .word -17796552, -142476769
    .word 57796382, 462709953
    .word 50295188, 402656417
    .word 30970940, 247949122
    .word -20769484, -166277657
    .word 21397169, 171302817
    .word -38583562, -308894736
    .word 98853020, 791403799
    .word -63557131, -508829724
    .word -128837141, -1031452583
    .word 126813619, 1015252541
    .word -98010531, -784658946
    .word 14466423, 115816210
    .word -50219428, -402049893
    .word 57136779, 457429261
    .word -55250148, -442325151
    .word -25903813, -207382395
    .word 115262638, 922776963
    .word -31038762, -248492096
    .word -18935704, -151596664
    .word -58259282, -466415867
    .word 11380972, 91114510
    .word 62861847, 503263375
    .word 94983846, 760427719
    .word 93316167, 747076508
    .word 44441293, 355790932
    .word 40994991, 328200308
    .word 115469997, 924437050
    .word 108459410, 868311247
    .word 50295188, 402656417
    .word -124852217, -999549824
    .word 33713482, 269905540
    .word -78140656, -625583437
    .word -98467925, -788320780
    .word -63557131, -508829724
    .word 57136779, 457429261
    .word -69000614, -552409507
    .word -29053634, -232599432
    .word 10858468, 86931414
    .word 17556350, 140553744
    .word -58259282, -466415867
    .word 40994991, 328200308
    .word -20769484, -166277657
    .word -20183790, -161588670
    .word 24292400, 194481642
    .word -94259382, -754627759
    .word -78140656, -625583437
    .word 10858468, 86931414
    .word 21397169, 171302817
    .word -102778035, -822826933
    .word 106915679, 855952347
    .word -1666775, -13343973
    .word 24292400, 194481642
    .word 106915679, 855952347
    .word 126813619, 1015252541
    .word -72022934, -576605789
    .word -55618382, -445273182
    .word 91301243, 730945302
    .word -55618382, -445273182
    .word 95842375, 767300985
    .word -98010531, -784658946
    .word 46464384, 371987522
    .word 95842375, 767300985
    .word -99785705, -798870747
.Lwntt_i3_layers_64:
    .word 1, 8
    .word -95842375, -767300985
    .word 1, 8
    .word 99785705, 798870747
    .word 25903813, 207382395
    .word -46464384, -371987522
    .word 55618382, 445273182
    .word -106915679, -855952347
    .word -95842375, -767300985
    .word -91301243, -730945302
    .word 98010531, 784658946
    .word 72022934, 576605789
    .word -24292400, -194481642
    .word -10858468, -86931414
    .word 55618382, 445273182
    .word 1666775, 13343973
    .word -126813619, -1015252541
    .word 102778035, 822826933
    .word 78140656, 625583437
    .word -40994991, -328200308
    .word -106915679, -855952347
    .word 94259382, 754627759
    .word -21397169, -171302817
    .word 20183790, 161588670
    .word 58259282, 466415867
    .word -57136779, -457429261
    .word -24292400, -194481642
    .word -17556350, -140553744
    .word 20769484, 166277657
    .word 29053634, 232599432
    .word 63557131, 508829724
    .word -50295188, -402656417
    .word -10858468, -86931414
    .word 98467925, 788320780
    .word 69000614, 552409507
    .word -33713482, -269905540
    .word -108459410, -868311247
    .word -94983846, -760427719
    .word 78140656, 625583437
    .word -115469997, -924437050
    .word 124852217, 999549824
    .word -44441293, -355790932
    .word -62861847, -503263375
    .word -115262638, -922776963
    .word -40994991, -328200308
    .word -11380972, -91114510
    .word -93316167, -747076508
    .word 18935704, 151596664
    .word 25903813, 207382395
    .word 98010531, 784658946
    .word 58259282, 466415867
    .word 55250148, 442325151
    .word 31038762, 248492096
    .word 50219428, 402049893
    .word -126813619, -1015252541
    .word -21397169, -171302817
    .word -57136779, -457429261
    .word 128837141, 1031452583
    .word -14466423, -115816210
    .word -98853020, -791403799
    .word 20769484, 166277657
    .word 69000614, 552409507
    .word 63557131, 508829724
    .word -30970940, -247949122
    .word 38583562, 308894736
    .word -57796382, -462709953
    .word 124852217, 999549824
    .word -93316167, -747076508
    .word -50295188, -402656417
    .word 24936990, 199642142
    .word 17796552, 142476769
    .word -13820366, -110643966
    .word 31038762, 248492096
    .word -14466423, -115816210
    .word -108459410, -868311247
    .word -131613045, -1053676091
    .word -29412250, -235470463
    .word 120743649, 966657189
    .word 38583562, 308894736
    .word 17796552, 142476769
    .word -94983846, -760427719
    .word 47827327, 382899058
    .word 126188716, 1010249653
    .word -76918016, -615795148
    .word -29412250, -235470463
    .word 126188716, 1010249653
    .word -62861847, -503263375
    .word -6729992, -53879398
    .word 107095923, 857395356
    .word -2711661, -21709188
    .word 107095923, 857395356
    .word 129606198, 1037609548
    .word -115262638, -922776963
    .word 14673942, 117477579
    .word 129606198, 1037609548
    .word -30300792, -242584009
.Lwntt_i3_layers_256:
    .word 1, 8
    .word -128511027, -1028841758
    .word 1, 8
    .word 75077752, 601062245
    .word 25903813, 207382395
    .word -7888119, -63151205
    .word 99785705, 798870747
    .word 55876804, 447342073
    .word -128511027, -1028841758
    .word 89315462, 715047410
    .word 48854145, 391119623
    .word -12349704, -98870046
    .word -95842375, -767300985
    .word -50385481, -403379290
    .word 99785705, 798870747
    .word -123518227, -988870082
    .word -46464384, -371987522
    .word -95839050, -767274366
    .word -91301243, -730945302
    .word -51025514, -408503307
    .word 55876804, 447342073
    .word -14862254, -118985179
    .word 87872672, 703496630
    .word -45063799, -360774630
    .word 55618382, 445273182
    .word 133598876, 1069574384
    .word -95842375, -767300985
    .word -83523158, -668675014
    .word 98010531, 784658946
    .word -115288331, -922982657
    .word 1666775, 13343973
    .word -53025163, -424512224
    .word -50385481, -403379290
    .word 64505224, 516420027
    .word 127572623, 1021329024
    .word 118064278, 945206510
    .word -106915679, -855952347
    .word -77818794, -623006653
    .word -91301243, -730945302
    .word -116239270, -930595745
    .word 72022934, 576605789
    .word 47474119, 380071323
    .word 94259382, 754627759
    .word 31706541, 253838244
    .word -51025514, -408503307
    .word 133069268, 1065334414
    .word -129033063, -1033021107
    .word -17083673, -136769557
    .word -24292400, -194481642
    .word 26605439, 212999517
    .word 55618382, 445273182
    .word -41741428, -334176181
    .word -126813619, -1015252541
    .word 71410868, 571705672
    .word -17556350, -140553744
    .word -18668997, -149461444
    .word 133598876, 1069574384
    .word -15604219, -124925250
    .word 41818375, 334792208
    .word 82332204, 659140398
    .word -10858468, -86931414
    .word -70657711, -565675999
    .word 1666775, 13343973
    .word 5209716, 41708276
    .word 102778035, 822826933
    .word 7637510, 61144864
    .word 98467925, 788320780
    .word -61413098, -491664888
    .word -53025163, -424512224
    .word -26676064, -213564931
    .word -131619706, -1053729419
    .word -65090038, -521101969
    .word 78140656, 625583437
    .word 56561842, 452826394
    .word -106915679, -855952347
    .word -20856539, -166974607
    .word -21397169, -171302817
    .word 3270428, 26182601
    .word -115469997, -924437050
    .word 34072545, 272780149
    .word -77818794, -623006653
    .word 92533149, 740807773
    .word -71697029, -573996638
    .word -44036641, -352551343
    .word -40994991, -328200308
    .word 30203570, 241805663
    .word 94259382, 754627759
    .word 41522456, 332423121
    .word 20183790, 161588670
    .word -102450150, -820201931
    .word -11380972, -91114510
    .word 28640274, 229290128
    .word 31706541, 253838244
    .word -68962429, -552103803
    .word 45426582, 363679021
    .word 129604674, 1037597347
    .word 58259282, 466415867
    .word 6031393, 48286510
    .word -24292400, -194481642
    .word -80443134, -644016762
    .word 20769484, 166277657
    .word 91913168, 735844290
    .word 55250148, 442325151
    .word 101852312, 815415721
    .word 26605439, 212999517
    .word 18008862, 144176493
    .word -2752907, -22039398
    .word -12287829, -98374683
    .word -57136779, -457429261
    .word 5320944, 42598752
    .word -17556350, -140553744
    .word 78088128, 625162905
    .word 29053634, 232599432
    .word -43194919, -345812631
    .word 128837141, 1031452583
    .word 24684128, 197617763
    .word -18668997, -149461444
    .word -15085836, -120775146
    .word -42922025, -343627879
    .word -126393206, -1011886772
    .word 63557131, 508829724
    .word 34172914, 273583690
    .word -10858468, -86931414
    .word -3633928, -29092732
    .word 69000614, 552409507
    .word -68565592, -548926780
    .word -30970940, -247949122
    .word -80515247, -644594088
    .word -70657711, -565675999
    .word 6797791, 54422188
    .word 48380745, 387329647
    .word 95584845, 765239235
    .word -50295188, -402656417
    .word 6906737, 55294395
    .word 98467925, 788320780
    .word 60560977, 484842924
    .word -33713482, -269905540
    .word -82259678, -658559765
    .word 24936990, 199642142
    .word 35371113, 283176307
    .word -61413098, -491664888
    .word -33973545, -271987569
    .word 5867666, 46975734
    .word 96904491, 775804141
    .word -108459410, -868311247
    .word -123690118, -990246218
    .word 78140656, 625583437
    .word 17930061, 143545623
    .word 124852217, 999549824
    .word 38984848, 312107377
    .word -131613045, -1053676091
    .word -83180857, -665934599
    .word 56561842, 452826394
    .word 54260458, 434401828
    .word 111305820, 891099217
    .word -34714216, -277917280
    .word -94983846, -760427719
    .word -99947178, -800163478
    .word -115469997, -924437050
    .word -74805955, -598886275
    .word -44441293, -355790932
    .word 121480377, 972555333
    .word 47827327, 382899058
    .word -30119358, -241131473
    .word 34072545, 272780149
    .word -10959597, -87741039
    .word 17186069, 137589325
    .word 62895071, 503529362
    .word -62861847, -503263375
    .word 6726563, 53851946
    .word -40994991, -328200308
    .word -51242278, -410238690
    .word -93316167, -747076508
    .word -99328078, -795207048
    .word -6729992, -53879398
    .word -45387332, -363364791
    .word 30203570, 241805663
    .word 15406360, 123341217
    .word 88719717, 710277956
    .word 123058121, 985186537
    .word -115262638, -922776963
    .word 36239908, 290131762
    .word -11380972, -91114510
    .word -107131780, -857682422
    .word 18935704, 151596664
    .word 15249499, 122085410
    .word 14673942, 117477579
    .word 11321651, 90639594
    .word 28640274, 229290128
    .word -20887735, -167224358
    .word -24210948, -193829548
    .word 111572117, 893231155
    .word 25903813, 207382395
    .word 48854145, 391119623
    .word 58259282, 466415867
    .word 24694287, 197699094
    .word 31038762, 248492096
    .word 35195957, 281774032
    .word -46464384, -371987522
    .word 87872672, 703496630
    .word 6031393, 48286510
    .word 38511921, 308321188
    .word 90562610, 725031907
    .word 105971967, 848397117
    .word 98010531, 784658946
    .word 127572623, 1021329024
    .word 55250148, 442325151
    .word 82539638, 660801087
    .word 50219428, 402049893
    .word -13473107, -107863857
    .word 72022934, 576605789
    .word -129033063, -1033021107
    .word 101852312, 815415721
    .word 28076412, 224775926
    .word -8764521, -70167560
    .word -58211006, -466029376
    .word -126813619, -1015252541
    .word 41818375, 334792208
    .word -57136779, -457429261
    .word -36181002, -289660168
    .word -14466423, -115816210
    .word 91967676, 736280673
    .word 102778035, 822826933
    .word -131619706, -1053729419
    .word 5320944, 42598752
    .word -116672775, -934066327
    .word 83472765, 668271574
    .word -102044759, -816956426
    .word -21397169, -171302817
    .word -71697029, -573996638
    .word 128837141, 1031452583
    .word 47518942, 380430170
    .word -98853020, -791403799
    .word -3127952, -25041957
    .word 20183790, 161588670
    .word 45426582, 363679021
    .word 24684128, 197617763
    .word -105803468, -847048137
    .word 20670559, 165485677
    .word 22547680, 180513651
    .word 20769484, 166277657
    .word -2752907, -22039398
    .word 63557131, 508829724
    .word -116740992, -934612463
    .word 38583562, 308894736
    .word -24918968, -199497860
    .word 29053634, 232599432
    .word -42922025, -343627879
    .word 34172914, 273583690
    .word 102184783, 818077439
    .word -82170291, -657844145
    .word -86877441, -695528946
    .word 69000614, 552409507
    .word 48380745, 387329647
    .word -30970940, -247949122
    .word -89970380, -720290594
    .word -57796382, -462709953
    .word -95047625, -760938325
    .word -33713482, -269905540
    .word 5867666, 46975734
    .word -80515247, -644594088
    .word 77603679, 621284472
    .word 105590735, 845345026
    .word -101426189, -812004239
    .word 124852217, 999549824
    .word 111305820, 891099217
    .word -50295188, -402656417
    .word 127774632, 1022946280
    .word 17796552, 142476769
    .word 50279506, 402530869
    .word -44441293, -355790932
    .word 17186069, 137589325
    .word 6906737, 55294395
    .word 112014760, 896774894
    .word 71465614, 572143961
    .word 24546140, 196513050
    .word -93316167, -747076508
    .word 88719717, 710277956
    .word 24936990, 199642142
    .word -131576370, -1053382476
    .word -13820366, -110643966
    .word 41082266, 328899020
    .word 18935704, 151596664
    .word -24210948, -193829548
    .word 35371113, 283176307
    .word -280303, -2244068
    .word -76555294, -612891245
    .word 40908242, 327505807
    .word 31038762, 248492096
    .word 90562610, 725031907
    .word -108459410, -868311247
    .word -36869878, -295175216
    .word -29412250, -235470463
    .word -101925636, -816002743
    .word 50219428, 402049893
    .word -8764521, -70167560
    .word -123690118, -990246218
    .word 105272011, 842793365
    .word 36733967, 294087131
    .word 37154006, 297449906
    .word -14466423, -115816210
    .word 83472765, 668271574
    .word -131613045, -1053676091
    .word 30601498, 244991420
    .word 120743649, 966657189
    .word 58729809, 470182842
    .word -98853020, -791403799
    .word 20670559, 165485677
    .word -83180857, -665934599
    .word -20204272, -161752647
    .word -117587162, -941386785
    .word 108804838, 871076696
    .word 38583562, 308894736
    .word -82170291, -657844145
    .word -94983846, -760427719
    .word -110396805, -883821767
    .word 126188716, 1010249653
    .word -67984579, -544275269
    .word -57796382, -462709953
    .word 105590735, 845345026
    .word -99947178, -800163478
    .word -119788763, -959012502
    .word -71559708, -572897264
    .word -52215564, -418030685
    .word 17796552, 142476769
    .word 71465614, 572143961
    .word 47827327, 382899058
    .word 109222062, 874416935
    .word -76918016, -615795148
    .word 101214325, 810308084
    .word -13820366, -110643966
    .word -76555294, -612891245
    .word -30119358, -241131473
    .word 42574134, 340842711
    .word 4860571, 38913069
    .word 30293624, 242526623
    .word -29412250, -235470463
    .word 36733967, 294087131
    .word -62861847, -503263375
    .word 123491764, 988658223
    .word 107095923, 857395356
    .word -46505174, -372314082
    .word 120743649, 966657189
    .word -117587162, -941386785
    .word 6726563, 53851946
    .word 70042133, 560747766
    .word -34404097, -275434509
    .word 129076844, 1033371612
    .word 126188716, 1010249653
    .word -71559708, -572897264
    .word -6729992, -53879398
    .word -2358701, -18883439
    .word -2711661, -21709188
    .word 95398307, 763745837
    .word -76918016, -615795148
    .word 4860571, 38913069
    .word -45387332, -363364791
    .word 68405061, 547641591
    .word 131129081, 1049801542
    .word -130001433, -1040773746
    .word 107095923, 857395356
    .word -34404097, -275434509
    .word -115262638, -922776963
    .word -73547249, -588809247
    .word 129606198, 1037609548
    .word -98724991, -790378816
    .word -2711661, -21709188
    .word 131129081, 1049801542
    .word 36239908, 290131762
    .word 70834905, 567094590
    .word 55467790, 444067563
    .word 116914738, 936003450
    .word 129606198, 1037609548
    .word 55467790, 444067563
    .word 14673942, 117477579
    .word 119221994, 954475027
    .word -30300792, -242584009
    .word 90947684, 728114756
    .word -30300792, -242584009
    .word 81339244, 651190896
    .word 11321651, 90639594
    .word -10584665, -84739385
    .word 81339244, 651190896
    .word 107305044, 859069550
.Lwntt_constants4:
    .word 268189697, 268189697, 268189697, 268189697
    .word 245761, 245761, 245761, 245761
    .word 5263170, 5263170, 5263170, 5263170
    .word 84287888, 84287888, 84287888, 84287888
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 43978718, 43978718, 43978718, 43978718
    .word 147988081, 147988081, 147988081, 147988081
    .word 2369979068, 2369979068, 2369979068, 2369979068
    .word -85332518, -85332518, -85332518, -85332518
.Lwntt_f4_512:
    .word 1, 8
    .word -115507027, -924902987
    .word 131751217, 1054975591
    .word -79883552, -639654034
    .word 16565808, 132647906
    .word 13307025, 106553752
    .word 63844756, 511226088
    .word 78238903, 626484786
    .word 82668523, 661954219
    .word -118524314, -949063402
    .word 107681526, 862241611
    .word 105328238, 843398055
    .word -115993760, -928800419
    .word 70962504, 568220251
    .word -101968852, -816498340
    .word 103400061, 827958504
    .word 11122066, 89058063
    .word -123172019, -986279114
    .word -131191855, -1050496594
    .word -45469558, -364089797
    .word -43729975, -350160380
    .word 53265412, 426513779
    .word -2571307, -20589306
    .word 29028609, 232441678
    .word 107684629, 862266457
    .word -11541351, -92415416
    .word -13065637, -104620879
    .word -419324, -3357666
    .word 77501245, 620578114
    .word 93885298, 751770648
    .word -70786149, -566808118
    .word -59531795, -476690782
    .word -115318, -923389
    .word 129848384, 1039738978
    .word -72317259, -579068223
    .word -36452717, -291888967
    .word -20635213, -165232979
    .word 41937284, 335805710
    .word -106010364, -848860063
    .word 83970320, 672378138
    .word -97765752, -782842727
    .word -32876056, -263249459
    .word 101135226, 809823220
    .word 69627446, 557530000
    .word -60911892, -487741675
    .word 18188289, 145639649
    .word 66809971, 534969545
    .word 93883919, 751759606
    .word -91275934, -730876607
    .word 88154528, 705882476
    .word -66662577, -533789313
    .word 81723397, 654386282
    .word 82384359, 659678824
    .word -112150625, -898027165
    .word -99824256, -799325850
    .word 22665292, 181488493
    .word 11493169, 92029607
    .word -99951593, -800345479
    .word 13409820, 107376866
    .word 81459572, 652273748
    .word 133081615, 1065628528
    .word -114916571, -920175010
    .word 27322793, 218782645
    .word -32327996, -258860961
    .word -111243726, -890765325
    .word -20593511, -164899057
    .word 123045147, 985263208
    .word 49108228, 393225832
    .word -35688747, -285771607
    .word -127100008, -1017731822
    .word 12197401, 97668626
    .word -32161878, -257530800
    .word -7493350, -60001733
    .word 71469016, 572276060
    .word 53361571, 427283756
    .word 33520655, 268410977
    .word 81207529, 650255556
    .word 74509335, 596620901
    .word -106810059, -855263486
    .word 44106951, 353178952
    .word 117118853, 937809411
    .word -73395119, -587699004
    .word 5579678, 44678328
    .word 7257334, 58111875
    .word -47684634, -381826643
    .word 74015319, 592665151
    .word 27189077, 217711936
    .word 60644106, 485597424
    .word 24219832, 193936209
    .word -38996092, -312254612
    .word -11829858, -94725588
    .word 125592923, 1005664093
    .word -86647139, -693812314
    .word -108363283, -867700664
    .word -117282818, -939122333
    .word -105135269, -841852888
    .word 86218267, 690378194
    .word -17265437, -138250067
    .word 60227130, 482258559
    .word 31005348, 248270081
    .word -84163616, -673925923
    .word 83591797, 669347179
    .word 75072247, 601128323
    .word 48127391, 385371945
    .word 10931566, 87532666
    .word 73591419, 589270843
    .word 62953087, 504086199
    .word -116790429, -935179611
    .word -41989376, -336222828
    .word -5981044, -47892198
    .word -25830357, -206832216
    .word -107771813, -862964568
    .word 121250666, 970894205
    .word -20314781, -162667174
    .word -50224501, -402164199
    .word 118802125, 951287927
    .word -64923676, -519865357
    .word 106740280, 854704742
    .word 15766141, 126244708
    .word -42476736, -340125281
    .word -55082018, -441059945
    .word -53502040, -428408538
    .word -85423795, -684016593
    .word -76487423, -612460106
    .word 31234073, 250101558
    .word -61862721, -495355277
    .word 13586414, 108790913
    .word -62681737, -501913410
    .word 78522975, 628759444
    .word -24646562, -197353177
    .word 36405869, 291513840
    .word 30319740, 242780191
    .word 62925155, 503862538
    .word -96567175, -773245324
    .word -17960386, -143814754
    .word -36885620, -295355365
    .word -114752088, -918857940
    .word -88674071, -710042629
    .word 2821427, 22592100
    .word 88487476, 708548501
    .word -34117767, -273192250
    .word -61868692, -495403089
    .word -77856053, -623419179
    .word 119372554, 955855540
    .word -46258996, -370411088
    .word 22912063, 183464470
    .word -35690094, -285782393
    .word -89158899, -713924807
    .word 84887516, 679722430
    .word 26914169, 215510657
    .word -61891875, -495588723
    .word 115616040, 925775890
    .word -124821721, -999488824
    .word 44269235, 354478413
    .word 25431303, 203636858
    .word -114299119, -915230867
    .word -63199504, -506059341
    .word 39320078, 314848876
    .word 6120222, 49006643
    .word 83833822, 671285153
    .word 44498458, 356313878
    .word -82172090, -657979115
    .word -10484504, -83952893
    .word -22697531, -181746641
    .word 5607439, 44900620
    .word -107301881, -859201667
    .word -73237183, -586434359
    .word 87332740, 699302148
    .word -34745390, -278217835
    .word -88437335, -708147005
    .word -47216325, -378076738
    .word -117165912, -938186228
    .word 49799916, 398764406
    .word -76685235, -614044052
    .word 17833385, 142797815
    .word 104775141, 838969224
    .word -66362299, -531384887
    .word 31613810, 253142238
    .word 71169730, 569879578
    .word 37500993, 300282860
    .word 133560109, 1069459988
    .word 71222639, 570303238
    .word -85165011, -681944424
    .word -96093759, -769454526
    .word -86195106, -690192736
    .word -48759335, -390432130
    .word -32662659, -261540719
    .word 26766383, 214327286
    .word -14613703, -117016756
    .word -29547625, -236597611
    .word 103521908, 828934173
    .word -114677637, -918261786
    .word 68482754, 548364072
    .word -25489481, -204102709
    .word 52878196, 423413213
    .word -97562862, -781218120
    .word -33291135, -266573134
    .word 102072972, 817332063
    .word 3720967, 29795014
    .word 22590424, 180889000
    .word 14810840, 118595297
    .word -33010289, -264324307
    .word 104937856, 840272137
    .word -58294844, -466786106
    .word -80731427, -646443250
    .word -99139148, -793839963
    .word -31694834, -253791024
    .word 22519406, 180320336
    .word -25407813, -203448766
    .word 129399438, 1036144118
    .word -9816546, -78604332
    .word 19353351, 154968685
    .word -18540649, -148461112
    .word 57186423, 457910612
    .word -47965642, -384076767
    .word 10010019, 80153534
    .word -67506203, -540544505
    .word -36193772, -289815509
    .word -131783803, -1055236518
    .word -50532021, -404626613
    .word -81053394, -649021346
    .word 22919365, 183522940
    .word -11404183, -91317067
    .word -38215504, -306004186
    .word 87781787, 702897816
    .word 36890838, 295397147
    .word 21334361, 170831288
    .word -71858731, -575396637
    .word -68406625, -547754482
    .word -5183766, -41508130
    .word 9042694, 72407843
    .word 112201826, 898437148
    .word -124456624, -996565371
    .word -4052316, -32448235
    .word 31829826, 254871949
    .word 1875390, 15016868
    .word 117746825, 942837790
    .word -130324349, -1043550187
    .word 95676496, 766113363
    .word -12025057, -96288610
    .word 5739809, 45960550
    .word -9650204, -77272377
    .word -4259409, -34106497
    .word 84927816, 680045125
    .word 62296898, 498831876
    .word -107467981, -860531685
    .word -110596469, -885582524
    .word -46915154, -375665162
    .word -62017265, -496592762
    .word -42854915, -343153485
    .word 75413849, 603863643
    .word 25861262, 207079682
    .word -32030552, -256479229
    .word -5869135, -46996106
    .word -94698894, -758285380
    .word 42389168, 339424095
.Lwntt_f4_256:
    .word 1, 8
    .word 131751217, 1054975591
    .word 16565808, 132647906
    .word 63844756, 511226088
    .word 82668523, 661954219
    .word 107681526, 862241611
    .word -115993760, -928800419
    .word -101968852, -816498340
    .word 11122066, 89058063
    .word -131191855, -1050496594
    .word -43729975, -350160380
    .word -2571307, -20589306
    .word 107684629, 862266457
    .word -13065637, -104620879
    .word 77501245, 620578114
    .word -70786149, -566808118
    .word -115318, -923389
    .word -72317259, -579068223
    .word -20635213, -165232979
    .word -106010364, -848860063
    .word -97765752, -782842727
    .word 101135226, 809823220
    .word -60911892, -487741675
    .word 66809971, 534969545
    .word -91275934, -730876607
    .word -66662577, -533789313
    .word 82384359, 659678824
    .word -99824256, -799325850
    .word 11493169, 92029607
    .word 13409820, 107376866
    .word 133081615, 1065628528
    .word 27322793, 218782645
    .word -111243726, -890765325
    .word 123045147, 985263208
    .word -35688747, -285771607
    .word 12197401, 97668626
    .word -7493350, -60001733
    .word 53361571, 427283756
    .word 81207529, 650255556
    .word -106810059, -855263486
    .word 117118853, 937809411
    .word 5579678, 44678328
    .word -47684634, -381826643
    .word 27189077, 217711936
    .word 24219832, 193936209
    .word -11829858, -94725588
    .word -86647139, -693812314
    .word -117282818, -939122333
    .word 86218267, 690378194
    .word 60227130, 482258559
    .word -84163616, -673925923
    .word 75072247, 601128323
    .word 10931566, 87532666
    .word 62953087, 504086199
    .word -41989376, -336222828
    .word -25830357, -206832216
    .word 121250666, 970894205
    .word -50224501, -402164199
    .word -64923676, -519865357
    .word 15766141, 126244708
    .word -55082018, -441059945
    .word -85423795, -684016593
    .word 31234073, 250101558
    .word 13586414, 108790913
    .word 78522975, 628759444
    .word 36405869, 291513840
    .word 62925155, 503862538
    .word -17960386, -143814754
    .word -114752088, -918857940
    .word 2821427, 22592100
    .word -34117767, -273192250
    .word -77856053, -623419179
    .word -46258996, -370411088
    .word -35690094, -285782393
    .word 84887516, 679722430
    .word -61891875, -495588723
    .word -124821721, -999488824
    .word 25431303, 203636858
    .word -63199504, -506059341
    .word 6120222, 49006643
    .word 44498458, 356313878
    .word -10484504, -83952893
    .word 5607439, 44900620
    .word -73237183, -586434359
    .word -34745390, -278217835
    .word -47216325, -378076738
    .word 49799916, 398764406
    .word 17833385, 142797815
    .word -66362299, -531384887
    .word 71169730, 569879578
    .word 133560109, 1069459988
    .word -85165011, -681944424
    .word -86195106, -690192736
    .word -32662659, -261540719
    .word -14613703, -117016756
    .word 103521908, 828934173
    .word 68482754, 548364072
    .word 52878196, 423413213
    .word -33291135, -266573134
    .word 3720967, 29795014
    .word 14810840, 118595297
    .word 104937856, 840272137
    .word -80731427, -646443250
    .word -31694834, -253791024
    .word -25407813, -203448766
    .word -9816546, -78604332
    .word -18540649, -148461112
    .word -47965642, -384076767
    .word -67506203, -540544505
    .word -131783803, -1055236518
    .word -81053394, -649021346
    .word -11404183, -91317067
    .word 87781787, 702897816
    .word 21334361, 170831288
    .word -68406625, -547754482
    .word 9042694, 72407843
    .word -124456624, -996565371
    .word 31829826, 254871949
    .word 117746825, 942837790
    .word 95676496, 766113363
    .word 5739809, 45960550
    .word -4259409, -34106497
    .word 62296898, 498831876
    .word -110596469, -885582524
    .word -62017265, -496592762
    .word 75413849, 603863643
    .word -32030552, -256479229
    .word -94698894, -758285380
.Lwntt_f4_8:
    .word 1, 8
    .word -111243726, -890765325
    .word 78522975, 628759444
    .word 68482754, 548364072
.Lwntt_f4_pair512:
    .word 1, 8, 78522975, 628759444, 1, 8
    .word -115507027, -924902987, -24646562, -197353177, 131751217, 1054975591
    .word 131751217, 1054975591, 36405869, 291513840, 16565808, 132647906
    .word -79883552, -639654034, 30319740, 242780191, 63844756, 511226088
    .word 16565808, 132647906, 62925155, 503862538, 82668523, 661954219
    .word 13307025, 106553752, -96567175, -773245324, 107681526, 862241611
    .word 63844756, 511226088, -17960386, -143814754, -115993760, -928800419
    .word 78238903, 626484786, -36885620, -295355365, -101968852, -816498340
    .word 82668523, 661954219, -114752088, -918857940, 11122066, 89058063
    .word -118524314, -949063402, -88674071, -710042629, -131191855, -1050496594
    .word 107681526, 862241611, 2821427, 22592100, -43729975, -350160380
    .word 105328238, 843398055, 88487476, 708548501, -2571307, -20589306
    .word -115993760, -928800419, -34117767, -273192250, 107684629, 862266457
    .word 70962504, 568220251, -61868692, -495403089, -13065637, -104620879
    .word -101968852, -816498340, -77856053, -623419179, 77501245, 620578114
    .word 103400061, 827958504, 119372554, 955855540, -70786149, -566808118
    .word 11122066, 89058063, -46258996, -370411088, -115318, -923389
    .word -123172019, -986279114, 22912063, 183464470, -72317259, -579068223
    .word -131191855, -1050496594, -35690094, -285782393, -20635213, -165232979
    .word -45469558, -364089797, -89158899, -713924807, -106010364, -848860063
    .word -43729975, -350160380, 84887516, 679722430, -97765752, -782842727
    .word 53265412, 426513779, 26914169, 215510657, 101135226, 809823220
    .word -2571307, -20589306, -61891875, -495588723, -60911892, -487741675
    .word 29028609, 232441678, 115616040, 925775890, 66809971, 534969545
    .word 107684629, 862266457, -124821721, -999488824, -91275934, -730876607
    .word -11541351, -92415416, 44269235, 354478413, -66662577, -533789313
    .word -13065637, -104620879, 25431303, 203636858, 82384359, 659678824
    .word -419324, -3357666, -114299119, -915230867, -99824256, -799325850
    .word 77501245, 620578114, -63199504, -506059341, 11493169, 92029607
    .word 93885298, 751770648, 39320078, 314848876, 13409820, 107376866
    .word -70786149, -566808118, 6120222, 49006643, 133081615, 1065628528
    .word -59531795, -476690782, 83833822, 671285153, 27322793, 218782645
    .word -115318, -923389, 44498458, 356313878, -111243726, -890765325
    .word 129848384, 1039738978, -82172090, -657979115, 123045147, 985263208
    .word -72317259, -579068223, -10484504, -83952893, -35688747, -285771607
    .word -36452717, -291888967, -22697531, -181746641, 12197401, 97668626
    .word -20635213, -165232979, 5607439, 44900620, -7493350, -60001733
    .word 41937284, 335805710, -107301881, -859201667, 53361571, 427283756
    .word -106010364, -848860063, -73237183, -586434359, 81207529, 650255556
    .word 83970320, 672378138, 87332740, 699302148, -106810059, -855263486
    .word -97765752, -782842727, -34745390, -278217835, 117118853, 937809411
    .word -32876056, -263249459, -88437335, -708147005, 5579678, 44678328
    .word 101135226, 809823220, -47216325, -378076738, -47684634, -381826643
    .word 69627446, 557530000, -117165912, -938186228, 27189077, 217711936
    .word -60911892, -487741675, 49799916, 398764406, 24219832, 193936209
    .word 18188289, 145639649, -76685235, -614044052, -11829858, -94725588
    .word 66809971, 534969545, 17833385, 142797815, -86647139, -693812314
    .word 93883919, 751759606, 104775141, 838969224, -117282818, -939122333
    .word -91275934, -730876607, -66362299, -531384887, 86218267, 690378194
    .word 88154528, 705882476, 31613810, 253142238, 60227130, 482258559
    .word -66662577, -533789313, 71169730, 569879578, -84163616, -673925923
    .word 81723397, 654386282, 37500993, 300282860, 75072247, 601128323
    .word 82384359, 659678824, 133560109, 1069459988, 10931566, 87532666
    .word -112150625, -898027165, 71222639, 570303238, 62953087, 504086199
    .word -99824256, -799325850, -85165011, -681944424, -41989376, -336222828
    .word 22665292, 181488493, -96093759, -769454526, -25830357, -206832216
    .word 11493169, 92029607, -86195106, -690192736, 121250666, 970894205
    .word -99951593, -800345479, -48759335, -390432130, -50224501, -402164199
    .word 13409820, 107376866, -32662659, -261540719, -64923676, -519865357
    .word 81459572, 652273748, 26766383, 214327286, 15766141, 126244708
    .word 133081615, 1065628528, -14613703, -117016756, -55082018, -441059945
    .word -114916571, -920175010, -29547625, -236597611, -85423795, -684016593
    .word 27322793, 218782645, 103521908, 828934173, 31234073, 250101558
    .word -32327996, -258860961, -114677637, -918261786, 13586414, 108790913
    .word -111243726, -890765325, 68482754, 548364072, 78522975, 628759444
    .word -20593511, -164899057, -25489481, -204102709, 36405869, 291513840
    .word 123045147, 985263208, 52878196, 423413213, 62925155, 503862538
    .word 49108228, 393225832, -97562862, -781218120, -17960386, -143814754
    .word -35688747, -285771607, -33291135, -266573134, -114752088, -918857940
    .word -127100008, -1017731822, 102072972, 817332063, 2821427, 22592100
    .word 12197401, 97668626, 3720967, 29795014, -34117767, -273192250
    .word -32161878, -257530800, 22590424, 180889000, -77856053, -623419179
    .word -7493350, -60001733, 14810840, 118595297, -46258996, -370411088
    .word 71469016, 572276060, -33010289, -264324307, -35690094, -285782393
    .word 53361571, 427283756, 104937856, 840272137, 84887516, 679722430
    .word 33520655, 268410977, -58294844, -466786106, -61891875, -495588723
    .word 81207529, 650255556, -80731427, -646443250, -124821721, -999488824
    .word 74509335, 596620901, -99139148, -793839963, 25431303, 203636858
    .word -106810059, -855263486, -31694834, -253791024, -63199504, -506059341
    .word 44106951, 353178952, 22519406, 180320336, 6120222, 49006643
    .word 117118853, 937809411, -25407813, -203448766, 44498458, 356313878
    .word -73395119, -587699004, 129399438, 1036144118, -10484504, -83952893
    .word 5579678, 44678328, -9816546, -78604332, 5607439, 44900620
    .word 7257334, 58111875, 19353351, 154968685, -73237183, -586434359
    .word -47684634, -381826643, -18540649, -148461112, -34745390, -278217835
    .word 74015319, 592665151, 57186423, 457910612, -47216325, -378076738
    .word 27189077, 217711936, -47965642, -384076767, 49799916, 398764406
    .word 60644106, 485597424, 10010019, 80153534, 17833385, 142797815
    .word 24219832, 193936209, -67506203, -540544505, -66362299, -531384887
    .word -38996092, -312254612, -36193772, -289815509, 71169730, 569879578
    .word -11829858, -94725588, -131783803, -1055236518, 133560109, 1069459988
    .word 125592923, 1005664093, -50532021, -404626613, -85165011, -681944424
    .word -86647139, -693812314, -81053394, -649021346, -86195106, -690192736
    .word -108363283, -867700664, 22919365, 183522940, -32662659, -261540719
    .word -117282818, -939122333, -11404183, -91317067, -14613703, -117016756
    .word -105135269, -841852888, -38215504, -306004186, 103521908, 828934173
    .word 86218267, 690378194, 87781787, 702897816, 68482754, 548364072
    .word -17265437, -138250067, 36890838, 295397147, 52878196, 423413213
    .word 60227130, 482258559, 21334361, 170831288, -33291135, -266573134
    .word 31005348, 248270081, -71858731, -575396637, 3720967, 29795014
    .word -84163616, -673925923, -68406625, -547754482, 14810840, 118595297
    .word 83591797, 669347179, -5183766, -41508130, 104937856, 840272137
    .word 75072247, 601128323, 9042694, 72407843, -80731427, -646443250
    .word 48127391, 385371945, 112201826, 898437148, -31694834, -253791024
    .word 10931566, 87532666, -124456624, -996565371, -25407813, -203448766
    .word 73591419, 589270843, -4052316, -32448235, -9816546, -78604332
    .word 62953087, 504086199, 31829826, 254871949, -18540649, -148461112
    .word -116790429, -935179611, 1875390, 15016868, -47965642, -384076767
    .word -41989376, -336222828, 117746825, 942837790, -67506203, -540544505
    .word -5981044, -47892198, -130324349, -1043550187, -131783803, -1055236518
    .word -25830357, -206832216, 95676496, 766113363, -81053394, -649021346
    .word -107771813, -862964568, -12025057, -96288610, -11404183, -91317067
    .word 121250666, 970894205, 5739809, 45960550, 87781787, 702897816
    .word -20314781, -162667174, -9650204, -77272377, 21334361, 170831288
    .word -50224501, -402164199, -4259409, -34106497, -68406625, -547754482
    .word 118802125, 951287927, 84927816, 680045125, 9042694, 72407843
    .word -64923676, -519865357, 62296898, 498831876, -124456624, -996565371
    .word 106740280, 854704742, -107467981, -860531685, 31829826, 254871949
    .word 15766141, 126244708, -110596469, -885582524, 117746825, 942837790
    .word -42476736, -340125281, -46915154, -375665162, 95676496, 766113363
    .word -55082018, -441059945, -62017265, -496592762, 5739809, 45960550
    .word -53502040, -428408538, -42854915, -343153485, -4259409, -34106497
    .word -85423795, -684016593, 75413849, 603863643, 62296898, 498831876
    .word -76487423, -612460106, 25861262, 207079682, -110596469, -885582524
    .word 31234073, 250101558, -32030552, -256479229, -62017265, -496592762
    .word -61862721, -495355277, -5869135, -46996106, 75413849, 603863643
    .word 13586414, 108790913, -94698894, -758285380, -32030552, -256479229
    .word -62681737, -501913410, 42389168, 339424095, -94698894, -758285380
.Lwntt_i4_8:
    .word 1, 8
    .word -68482754, -548364072
    .word -78522975, -628759444
    .word 111243726, 890765325
.Lwntt_bottom4:
    .word 78522975, 628759444
    .word -78522975, -628759444
.Lwntt_quartic_twists4:
    .word 1, 8
    .word -1, -8
    .word 78522975, 628759444
    .word -78522975, -628759444
    .word -111243726, -890765325
    .word 111243726, 890765325
    .word 68482754, 548364072
    .word -68482754, -548364072
    .word -115318, -923389
    .word 115318, 923389
    .word 44498458, 356313878
    .word -44498458, -356313878
    .word 86218267, 690378194
    .word -86218267, -690378194
    .word 87781787, 702897816
    .word -87781787, -702897816
    .word 11122066, 89058063
    .word -11122066, -89058063
    .word -46258996, -370411088
    .word 46258996, 370411088
    .word 117118853, 937809411
    .word -117118853, -937809411
    .word -25407813, -203448766
    .word 25407813, 203448766
    .word -91275934, -730876607
    .word 91275934, 730876607
    .word -66362299, -531384887
    .word 66362299, 531384887
    .word 121250666, 970894205
    .word -121250666, -970894205
    .word 5739809, 45960550
    .word -5739809, -45960550
    .word 82668523, 661954219
    .word -82668523, -661954219
    .word -114752088, -918857940
    .word 114752088, 918857940
    .word -7493350, -60001733
    .word 7493350, 60001733
    .word 14810840, 118595297
    .word -14810840, -118595297
    .word -97765752, -782842727
    .word 97765752, 782842727
    .word -34745390, -278217835
    .word 34745390, 278217835
    .word 10931566, 87532666
    .word -10931566, -87532666
    .word -124456624, -996565371
    .word 124456624, 996565371
    .word 107684629, 862266457
    .word -107684629, -862266457
    .word -124821721, -999488824
    .word 124821721, 999488824
    .word 24219832, 193936209
    .word -24219832, -193936209
    .word -67506203, -540544505
    .word 67506203, 540544505
    .word 11493169, 92029607
    .word -11493169, -92029607
    .word -86195106, -690192736
    .word 86195106, 690192736
    .word -55082018, -441059945
    .word 55082018, 441059945
    .word -62017265, -496592762
    .word 62017265, 496592762
    .word 16565808, 132647906
    .word -16565808, -132647906
    .word 62925155, 503862538
    .word -62925155, -503862538
    .word -35688747, -285771607
    .word 35688747, 285771607
    .word -33291135, -266573134
    .word 33291135, 266573134
    .word -20635213, -165232979
    .word 20635213, 165232979
    .word 5607439, 44900620
    .word -5607439, -44900620
    .word -84163616, -673925923
    .word 84163616, 673925923
    .word -68406625, -547754482
    .word 68406625, 547754482
    .word -43729975, -350160380
    .word 43729975, 350160380
    .word 84887516, 679722430
    .word -84887516, -679722430
    .word -47684634, -381826643
    .word 47684634, 381826643
    .word -18540649, -148461112
    .word 18540649, 148461112
    .word 82384359, 659678824
    .word -82384359, -659678824
    .word 133560109, 1069459988
    .word -133560109, -1069459988
    .word -64923676, -519865357
    .word 64923676, 519865357
    .word 62296898, 498831876
    .word -62296898, -498831876
    .word -115993760, -928800419
    .word 115993760, 928800419
    .word -34117767, -273192250
    .word 34117767, 273192250
    .word 81207529, 650255556
    .word -81207529, -650255556
    .word -80731427, -646443250
    .word 80731427, 646443250
    .word -60911892, -487741675
    .word 60911892, 487741675
    .word 49799916, 398764406
    .word -49799916, -398764406
    .word -41989376, -336222828
    .word 41989376, 336222828
    .word 117746825, 942837790
    .word -117746825, -942837790
    .word 77501245, 620578114
    .word -77501245, -620578114
    .word -63199504, -506059341
    .word 63199504, 506059341
    .word -86647139, -693812314
    .word 86647139, 693812314
    .word -81053394, -649021346
    .word 81053394, 649021346
    .word 133081615, 1065628528
    .word -133081615, -1065628528
    .word -14613703, -117016756
    .word 14613703, 117016756
    .word 31234073, 250101558
    .word -31234073, -250101558
    .word -32030552, -256479229
    .word 32030552, 256479229
    .word 131751217, 1054975591
    .word -131751217, -1054975591
    .word 36405869, 291513840
    .word -36405869, -291513840
    .word 123045147, 985263208
    .word -123045147, -985263208
    .word 52878196, 423413213
    .word -52878196, -423413213
    .word -72317259, -579068223
    .word 72317259, 579068223
    .word -10484504, -83952893
    .word 10484504, 83952893
    .word 60227130, 482258559
    .word -60227130, -482258559
    .word 21334361, 170831288
    .word -21334361, -170831288
    .word -131191855, -1050496594
    .word 131191855, 1050496594
    .word -35690094, -285782393
    .word 35690094, 285782393
    .word 5579678, 44678328
    .word -5579678, -44678328
    .word -9816546, -78604332
    .word 9816546, 78604332
    .word -66662577, -533789313
    .word 66662577, 533789313
    .word 71169730, 569879578
    .word -71169730, -569879578
    .word -50224501, -402164199
    .word 50224501, 402164199
    .word -4259409, -34106497
    .word 4259409, 34106497
    .word 107681526, 862241611
    .word -107681526, -862241611
    .word 2821427, 22592100
    .word -2821427, -22592100
    .word 53361571, 427283756
    .word -53361571, -427283756
    .word 104937856, 840272137
    .word -104937856, -840272137
    .word 101135226, 809823220
    .word -101135226, -809823220
    .word -47216325, -378076738
    .word 47216325, 378076738
    .word 62953087, 504086199
    .word -62953087, -504086199
    .word 31829826, 254871949
    .word -31829826, -254871949
    .word -13065637, -104620879
    .word 13065637, 104620879
    .word 25431303, 203636858
    .word -25431303, -203636858
    .word -11829858, -94725588
    .word 11829858, 94725588
    .word -131783803, -1055236518
    .word 131783803, 1055236518
    .word 13409820, 107376866
    .word -13409820, -107376866
    .word -32662659, -261540719
    .word 32662659, 261540719
    .word -85423795, -684016593
    .word 85423795, 684016593
    .word 75413849, 603863643
    .word -75413849, -603863643
    .word 63844756, 511226088
    .word -63844756, -511226088
    .word -17960386, -143814754
    .word 17960386, 143814754
    .word 12197401, 97668626
    .word -12197401, -97668626
    .word 3720967, 29795014
    .word -3720967, -29795014
    .word -106010364, -848860063
    .word 106010364, 848860063
    .word -73237183, -586434359
    .word 73237183, 586434359
    .word 75072247, 601128323
    .word -75072247, -601128323
    .word 9042694, 72407843
    .word -9042694, -72407843
    .word -2571307, -20589306
    .word 2571307, 20589306
    .word -61891875, -495588723
    .word 61891875, 495588723
    .word 27189077, 217711936
    .word -27189077, -217711936
    .word -47965642, -384076767
    .word 47965642, 384076767
    .word -99824256, -799325850
    .word 99824256, 799325850
    .word -85165011, -681944424
    .word 85165011, 681944424
    .word 15766141, 126244708
    .word -15766141, -126244708
    .word -110596469, -885582524
    .word 110596469, 885582524
    .word -101968852, -816498340
    .word 101968852, 816498340
    .word -77856053, -623419179
    .word 77856053, 623419179
    .word -106810059, -855263486
    .word 106810059, 855263486
    .word -31694834, -253791024
    .word 31694834, 253791024
    .word 66809971, 534969545
    .word -66809971, -534969545
    .word 17833385, 142797815
    .word -17833385, -142797815
    .word -25830357, -206832216
    .word 25830357, 206832216
    .word 95676496, 766113363
    .word -95676496, -766113363
    .word -70786149, -566808118
    .word 70786149, 566808118
    .word 6120222, 49006643
    .word -6120222, -49006643
    .word -117282818, -939122333
    .word 117282818, 939122333
    .word -11404183, -91317067
    .word 11404183, 91317067
    .word 27322793, 218782645
    .word -27322793, -218782645
    .word 103521908, 828934173
    .word -103521908, -828934173
    .word 13586414, 108790913
    .word -13586414, -108790913
    .word -94698894, -758285380
    .word 94698894, 758285380
    .word -115507027, -924902987
    .word 115507027, 924902987
    .word -24646562, -197353177
    .word 24646562, 197353177
    .word -20593511, -164899057
    .word 20593511, 164899057
    .word -25489481, -204102709
    .word 25489481, 204102709
    .word 129848384, 1039738978
    .word -129848384, -1039738978
    .word -82172090, -657979115
    .word 82172090, 657979115
    .word -17265437, -138250067
    .word 17265437, 138250067
    .word 36890838, 295397147
    .word -36890838, -295397147
    .word -123172019, -986279114
    .word 123172019, 986279114
    .word 22912063, 183464470
    .word -22912063, -183464470
    .word -73395119, -587699004
    .word 73395119, 587699004
    .word 129399438, 1036144118
    .word -129399438, -1036144118
    .word 88154528, 705882476
    .word -88154528, -705882476
    .word 31613810, 253142238
    .word -31613810, -253142238
    .word -20314781, -162667174
    .word 20314781, 162667174
    .word -9650204, -77272377
    .word 9650204, 77272377
    .word -118524314, -949063402
    .word 118524314, 949063402
    .word -88674071, -710042629
    .word 88674071, 710042629
    .word 71469016, 572276060
    .word -71469016, -572276060
    .word -33010289, -264324307
    .word 33010289, 264324307
    .word -32876056, -263249459
    .word 32876056, 263249459
    .word -88437335, -708147005
    .word 88437335, 708147005
    .word 73591419, 589270843
    .word -73591419, -589270843
    .word -4052316, -32448235
    .word 4052316, 32448235
    .word -11541351, -92415416
    .word 11541351, 92415416
    .word 44269235, 354478413
    .word -44269235, -354478413
    .word -38996092, -312254612
    .word 38996092, 312254612
    .word -36193772, -289815509
    .word 36193772, 289815509
    .word -99951593, -800345479
    .word 99951593, 800345479
    .word -48759335, -390432130
    .word 48759335, 390432130
    .word -53502040, -428408538
    .word 53502040, 428408538
    .word -42854915, -343153485
    .word 42854915, 343153485
    .word 13307025, 106553752
    .word -13307025, -106553752
    .word -96567175, -773245324
    .word 96567175, 773245324
    .word -127100008, -1017731822
    .word 127100008, 1017731822
    .word 102072972, 817332063
    .word -102072972, -817332063
    .word 41937284, 335805710
    .word -41937284, -335805710
    .word -107301881, -859201667
    .word 107301881, 859201667
    .word 83591797, 669347179
    .word -83591797, -669347179
    .word -5183766, -41508130
    .word 5183766, 41508130
    .word 53265412, 426513779
    .word -53265412, -426513779
    .word 26914169, 215510657
    .word -26914169, -215510657
    .word 74015319, 592665151
    .word -74015319, -592665151
    .word 57186423, 457910612
    .word -57186423, -457910612
    .word -112150625, -898027165
    .word 112150625, 898027165
    .word 71222639, 570303238
    .word -71222639, -570303238
    .word 106740280, 854704742
    .word -106740280, -854704742
    .word -107467981, -860531685
    .word 107467981, 860531685
    .word 70962504, 568220251
    .word -70962504, -568220251
    .word -61868692, -495403089
    .word 61868692, 495403089
    .word 74509335, 596620901
    .word -74509335, -596620901
    .word -99139148, -793839963
    .word 99139148, 793839963
    .word 18188289, 145639649
    .word -18188289, -145639649
    .word -76685235, -614044052
    .word 76685235, 614044052
    .word -5981044, -47892198
    .word 5981044, 47892198
    .word -130324349, -1043550187
    .word 130324349, 1043550187
    .word 93885298, 751770648
    .word -93885298, -751770648
    .word 39320078, 314848876
    .word -39320078, -314848876
    .word -108363283, -867700664
    .word 108363283, 867700664
    .word 22919365, 183522940
    .word -22919365, -183522940
    .word -114916571, -920175010
    .word 114916571, 920175010
    .word -29547625, -236597611
    .word 29547625, 236597611
    .word -61862721, -495355277
    .word 61862721, 495355277
    .word -5869135, -46996106
    .word 5869135, 46996106
    .word -79883552, -639654034
    .word 79883552, 639654034
    .word 30319740, 242780191
    .word -30319740, -242780191
    .word 49108228, 393225832
    .word -49108228, -393225832
    .word -97562862, -781218120
    .word 97562862, 781218120
    .word -36452717, -291888967
    .word 36452717, 291888967
    .word -22697531, -181746641
    .word 22697531, 181746641
    .word 31005348, 248270081
    .word -31005348, -248270081
    .word -71858731, -575396637
    .word 71858731, 575396637
    .word -45469558, -364089797
    .word 45469558, 364089797
    .word -89158899, -713924807
    .word 89158899, 713924807
    .word 7257334, 58111875
    .word -7257334, -58111875
    .word 19353351, 154968685
    .word -19353351, -154968685
    .word 81723397, 654386282
    .word -81723397, -654386282
    .word 37500993, 300282860
    .word -37500993, -300282860
    .word 118802125, 951287927
    .word -118802125, -951287927
    .word 84927816, 680045125
    .word -84927816, -680045125
    .word 105328238, 843398055
    .word -105328238, -843398055
    .word 88487476, 708548501
    .word -88487476, -708548501
    .word 33520655, 268410977
    .word -33520655, -268410977
    .word -58294844, -466786106
    .word 58294844, 466786106
    .word 69627446, 557530000
    .word -69627446, -557530000
    .word -117165912, -938186228
    .word 117165912, 938186228
    .word -116790429, -935179611
    .word 116790429, 935179611
    .word 1875390, 15016868
    .word -1875390, -15016868
    .word -419324, -3357666
    .word 419324, 3357666
    .word -114299119, -915230867
    .word 114299119, 915230867
    .word 125592923, 1005664093
    .word -125592923, -1005664093
    .word -50532021, -404626613
    .word 50532021, 404626613
    .word 81459572, 652273748
    .word -81459572, -652273748
    .word 26766383, 214327286
    .word -26766383, -214327286
    .word -76487423, -612460106
    .word 76487423, 612460106
    .word 25861262, 207079682
    .word -25861262, -207079682
    .word 78238903, 626484786
    .word -78238903, -626484786
    .word -36885620, -295355365
    .word 36885620, 295355365
    .word -32161878, -257530800
    .word 32161878, 257530800
    .word 22590424, 180889000
    .word -22590424, -180889000
    .word 83970320, 672378138
    .word -83970320, -672378138
    .word 87332740, 699302148
    .word -87332740, -699302148
    .word 48127391, 385371945
    .word -48127391, -385371945
    .word 112201826, 898437148
    .word -112201826, -898437148
    .word 29028609, 232441678
    .word -29028609, -232441678
    .word 115616040, 925775890
    .word -115616040, -925775890
    .word 60644106, 485597424
    .word -60644106, -485597424
    .word 10010019, 80153534
    .word -10010019, -80153534
    .word 22665292, 181488493
    .word -22665292, -181488493
    .word -96093759, -769454526
    .word 96093759, 769454526
    .word -42476736, -340125281
    .word 42476736, 340125281
    .word -46915154, -375665162
    .word 46915154, 375665162
    .word 103400061, 827958504
    .word -103400061, -827958504
    .word 119372554, 955855540
    .word -119372554, -955855540
    .word 44106951, 353178952
    .word -44106951, -353178952
    .word 22519406, 180320336
    .word -22519406, -180320336
    .word 93883919, 751759606
    .word -93883919, -751759606
    .word 104775141, 838969224
    .word -104775141, -838969224
    .word -107771813, -862964568
    .word 107771813, 862964568
    .word -12025057, -96288610
    .word 12025057, 96288610
    .word -59531795, -476690782
    .word 59531795, 476690782
    .word 83833822, 671285153
    .word -83833822, -671285153
    .word -105135269, -841852888
    .word 105135269, 841852888
    .word -38215504, -306004186
    .word 38215504, 306004186
    .word -32327996, -258860961
    .word 32327996, 258860961
    .word -114677637, -918261786
    .word 114677637, 918261786
    .word -62681737, -501913410
    .word 62681737, 501913410
    .word 42389168, 339424095
    .word -42389168, -339424095
.Lwntt_radix8_4:
    .word 1, 8, -111243726, -890765325, 78522975, 628759444, 68482754, 548364072
    .word 1, 8, -68482754, -548364072, -78522975, -628759444, 111243726, 890765325
    .word -21380486, -171200626, -89863240, -719564698
    .word -42760972, -342401252, 88463217, 708354251
    .word 134094849, 134094849, 134094849, 134094849
.Lwntt_f4_layers_16:
    .word 1, 8
    .word -115318, -923389
    .word 1, 8
    .word 11122066, 89058063
    .word 78522975, 628759444
    .word -46258996, -370411088
    .word -111243726, -890765325
    .word 86218267, 690378194
    .word -115318, -923389
    .word -91275934, -730876607
    .word 44498458, 356313878
    .word -66362299, -531384887
    .word 78522975, 628759444
    .word 44498458, 356313878
    .word -111243726, -890765325
    .word 117118853, 937809411
    .word 68482754, 548364072
    .word -25407813, -203448766
    .word 68482754, 548364072
    .word 87781787, 702897816
    .word 86218267, 690378194
    .word 121250666, 970894205
    .word 87781787, 702897816
    .word 5739809, 45960550
.Lwntt_i4_layers_16:
    .word 1, 8
    .word -87781787, -702897816
    .word 1, 8
    .word -5739809, -45960550
    .word -78522975, -628759444
    .word -121250666, -970894205
    .word -68482754, -548364072
    .word -44498458, -356313878
    .word -87781787, -702897816
    .word 25407813, 203448766
    .word -86218267, -690378194
    .word -117118853, -937809411
    .word -78522975, -628759444
    .word -86218267, -690378194
    .word -68482754, -548364072
    .word 66362299, 531384887
    .word 111243726, 890765325
    .word 91275934, 730876607
    .word 111243726, 890765325
    .word 115318, 923389
    .word -44498458, -356313878
    .word 46258996, 370411088
    .word 115318, 923389
    .word -11122066, -89058063
.Lwntt_f4_layers_64:
    .word 1, 8
    .word 82668523, 661954219
    .word 1, 8
    .word 16565808, 132647906
    .word 78522975, 628759444
    .word 62925155, 503862538
    .word 11122066, 89058063
    .word 107684629, 862266457
    .word 82668523, 661954219
    .word -115993760, -928800419
    .word -114752088, -918857940
    .word -34117767, -273192250
    .word -115318, -923389
    .word -97765752, -782842727
    .word 11122066, 89058063
    .word -43729975, -350160380
    .word -46258996, -370411088
    .word 84887516, 679722430
    .word -91275934, -730876607
    .word 11493169, 92029607
    .word 107684629, 862266457
    .word 77501245, 620578114
    .word -124821721, -999488824
    .word -63199504, -506059341
    .word -111243726, -890765325
    .word -7493350, -60001733
    .word -115318, -923389
    .word -20635213, -165232979
    .word 44498458, 356313878
    .word 5607439, 44900620
    .word 117118853, 937809411
    .word 24219832, 193936209
    .word -97765752, -782842727
    .word -60911892, -487741675
    .word -34745390, -278217835
    .word 49799916, 398764406
    .word 86218267, 690378194
    .word 10931566, 87532666
    .word -91275934, -730876607
    .word 82384359, 659678824
    .word -66362299, -531384887
    .word 133560109, 1069459988
    .word 121250666, 970894205
    .word -55082018, -441059945
    .word 11493169, 92029607
    .word 133081615, 1065628528
    .word -86195106, -690192736
    .word -14613703, -117016756
    .word 78522975, 628759444
    .word -114752088, -918857940
    .word -111243726, -890765325
    .word -35688747, -285771607
    .word 68482754, 548364072
    .word -33291135, -266573134
    .word -46258996, -370411088
    .word -124821721, -999488824
    .word -7493350, -60001733
    .word 81207529, 650255556
    .word 14810840, 118595297
    .word -80731427, -646443250
    .word 44498458, 356313878
    .word -34745390, -278217835
    .word 117118853, 937809411
    .word -47684634, -381826643
    .word -25407813, -203448766
    .word -18540649, -148461112
    .word -66362299, -531384887
    .word -86195106, -690192736
    .word 24219832, 193936209
    .word -86647139, -693812314
    .word -67506203, -540544505
    .word -81053394, -649021346
    .word 68482754, 548364072
    .word 14810840, 118595297
    .word 86218267, 690378194
    .word -84163616, -673925923
    .word 87781787, 702897816
    .word -68406625, -547754482
    .word -25407813, -203448766
    .word -67506203, -540544505
    .word 10931566, 87532666
    .word -41989376, -336222828
    .word -124456624, -996565371
    .word 117746825, 942837790
    .word 87781787, 702897816
    .word -124456624, -996565371
    .word 121250666, 970894205
    .word -64923676, -519865357
    .word 5739809, 45960550
    .word 62296898, 498831876
    .word 5739809, 45960550
    .word -62017265, -496592762
    .word -55082018, -441059945
    .word 31234073, 250101558
    .word -62017265, -496592762
    .word -32030552, -256479229
.Lwntt_i4_layers_64:
    .word 1, 8
    .word 62017265, 496592762
    .word 1, 8
    .word 32030552, 256479229
    .word -78522975, -628759444
    .word -31234073, -250101558
    .word -5739809, -45960550
    .word 124456624, 996565371
    .word 62017265, 496592762
    .word -62296898, -498831876
    .word 55082018, 441059945
    .word 64923676, 519865357
    .word -87781787, -702897816
    .word 67506203, 540544505
    .word -5739809, -45960550
    .word -117746825, -942837790
    .word -121250666, -970894205
    .word 41989376, 336222828
    .word 25407813, 203448766
    .word -14810840, -118595297
    .word 124456624, 996565371
    .word 68406625, 547754482
    .word -10931566, -87532666
    .word 84163616, 673925923
    .word -68482754, -548364072
    .word 86195106, 690192736
    .word -87781787, -702897816
    .word 81053394, 649021346
    .word -86218267, -690378194
    .word 86647139, 693812314
    .word 66362299, 531384887
    .word 34745390, 278217835
    .word 67506203, 540544505
    .word 18540649, 148461112
    .word -24219832, -193936209
    .word 47684634, 381826643
    .word -44498458, -356313878
    .word 124821721, 999488824
    .word 25407813, 203448766
    .word 80731427, 646443250
    .word -117118853, -937809411
    .word -81207529, -650255556
    .word 46258996, 370411088
    .word 114752088, 918857940
    .word -14810840, -118595297
    .word 33291135, 266573134
    .word 7493350, 60001733
    .word 35688747, 285771607
    .word -78522975, -628759444
    .word 55082018, 441059945
    .word -68482754, -548364072
    .word 14613703, 117016756
    .word 111243726, 890765325
    .word -133081615, -1065628528
    .word -121250666, -970894205
    .word -10931566, -87532666
    .word 86195106, 690192736
    .word -133560109, -1069459988
    .word -11493169, -92029607
    .word -82384359, -659678824
    .word -86218267, -690378194
    .word -24219832, -193936209
    .word 66362299, 531384887
    .word -49799916, -398764406
    .word 91275934, 730876607
    .word 60911892, 487741675
    .word -117118853, -937809411
    .word 7493350, 60001733
    .word 34745390, 278217835
    .word -5607439, -44900620
    .word 97765752, 782842727
    .word 20635213, 165232979
    .word 111243726, 890765325
    .word -11493169, -92029607
    .word -44498458, -356313878
    .word 63199504, 506059341
    .word 115318, 923389
    .word -77501245, -620578114
    .word 91275934, 730876607
    .word 97765752, 782842727
    .word 124821721, 999488824
    .word -84887516, -679722430
    .word -107684629, -862266457
    .word 43729975, 350160380
    .word 115318, 923389
    .word -107684629, -862266457
    .word 46258996, 370411088
    .word 34117767, 273192250
    .word -11122066, -89058063
    .word 115993760, 928800419
    .word -11122066, -89058063
    .word -82668523, -661954219
    .word 114752088, 918857940
    .word -62925155, -503862538
    .word -82668523, -661954219
    .word -16565808, -132647906
.Lwntt_i4_layers_256:
    .word 1, 8
    .word 94698894, 758285380
    .word 1, 8
    .word -42389168, -339424095
    .word -78522975, -628759444
    .word 62681737, 501913410
    .word 32030552, 256479229
    .word -75413849, -603863643
    .word 94698894, 758285380
    .word 5869135, 46996106
    .word -13586414, -108790913
    .word 61862721, 495355277
    .word 62017265, 496592762
    .word 110596469, 885582524
    .word 32030552, 256479229
    .word -25861262, -207079682
    .word -31234073, -250101558
    .word 76487423, 612460106
    .word -62296898, -498831876
    .word 4259409, 34106497
    .word -75413849, -603863643
    .word 42854915, 343153485
    .word 85423795, 684016593
    .word 53502040, 428408538
    .word -5739809, -45960550
    .word -95676496, -766113363
    .word 62017265, 496592762
    .word 46915154, 375665162
    .word 55082018, 441059945
    .word 42476736, 340125281
    .word -117746825, -942837790
    .word -31829826, -254871949
    .word 110596469, 885582524
    .word 107467981, 860531685
    .word -15766141, -126244708
    .word -106740280, -854704742
    .word 124456624, 996565371
    .word -9042694, -72407843
    .word -62296898, -498831876
    .word -84927816, -680045125
    .word 64923676, 519865357
    .word -118802125, -951287927
    .word 68406625, 547754482
    .word -21334361, -170831288
    .word 4259409, 34106497
    .word 9650204, 77272377
    .word 50224501, 402164199
    .word 20314781, 162667174
    .word -87781787, -702897816
    .word 11404183, 91317067
    .word -5739809, -45960550
    .word 12025057, 96288610
    .word -121250666, -970894205
    .word 107771813, 862964568
    .word 81053394, 649021346
    .word 131783803, 1055236518
    .word -95676496, -766113363
    .word 130324349, 1043550187
    .word 25830357, 206832216
    .word 5981044, 47892198
    .word 67506203, 540544505
    .word 47965642, 384076767
    .word -117746825, -942837790
    .word -1875390, -15016868
    .word 41989376, 336222828
    .word 116790429, 935179611
    .word 18540649, 148461112
    .word 9816546, 78604332
    .word -31829826, -254871949
    .word 4052316, 32448235
    .word -62953087, -504086199
    .word -73591419, -589270843
    .word 25407813, 203448766
    .word 31694834, 253791024
    .word 124456624, 996565371
    .word -112201826, -898437148
    .word -10931566, -87532666
    .word -48127391, -385371945
    .word 80731427, 646443250
    .word -104937856, -840272137
    .word -9042694, -72407843
    .word 5183766, 41508130
    .word -75072247, -601128323
    .word -83591797, -669347179
    .word -14810840, -118595297
    .word -3720967, -29795014
    .word 68406625, 547754482
    .word 71858731, 575396637
    .word 84163616, 673925923
    .word -31005348, -248270081
    .word 33291135, 266573134
    .word -52878196, -423413213
    .word -21334361, -170831288
    .word -36890838, -295397147
    .word -60227130, -482258559
    .word 17265437, 138250067
    .word -68482754, -548364072
    .word -103521908, -828934173
    .word -87781787, -702897816
    .word 38215504, 306004186
    .word -86218267, -690378194
    .word 105135269, 841852888
    .word 14613703, 117016756
    .word 32662659, 261540719
    .word 11404183, 91317067
    .word -22919365, -183522940
    .word 117282818, 939122333
    .word 108363283, 867700664
    .word 86195106, 690192736
    .word 85165011, 681944424
    .word 81053394, 649021346
    .word 50532021, 404626613
    .word 86647139, 693812314
    .word -125592923, -1005664093
    .word -133560109, -1069459988
    .word -71169730, -569879578
    .word 131783803, 1055236518
    .word 36193772, 289815509
    .word 11829858, 94725588
    .word 38996092, 312254612
    .word 66362299, 531384887
    .word -17833385, -142797815
    .word 67506203, 540544505
    .word -10010019, -80153534
    .word -24219832, -193936209
    .word -60644106, -485597424
    .word -49799916, -398764406
    .word 47216325, 378076738
    .word 47965642, 384076767
    .word -57186423, -457910612
    .word -27189077, -217711936
    .word -74015319, -592665151
    .word 34745390, 278217835
    .word 73237183, 586434359
    .word 18540649, 148461112
    .word -19353351, -154968685
    .word 47684634, 381826643
    .word -7257334, -58111875
    .word -5607439, -44900620
    .word 10484504, 83952893
    .word 9816546, 78604332
    .word -129399438, -1036144118
    .word -5579678, -44678328
    .word 73395119, 587699004
    .word -44498458, -356313878
    .word -6120222, -49006643
    .word 25407813, 203448766
    .word -22519406, -180320336
    .word -117118853, -937809411
    .word -44106951, -353178952
    .word 63199504, 506059341
    .word -25431303, -203636858
    .word 31694834, 253791024
    .word 99139148, 793839963
    .word 106810059, 855263486
    .word -74509335, -596620901
    .word 124821721, 999488824
    .word 61891875, 495588723
    .word 80731427, 646443250
    .word 58294844, 466786106
    .word -81207529, -650255556
    .word -33520655, -268410977
    .word -84887516, -679722430
    .word 35690094, 285782393
    .word -104937856, -840272137
    .word 33010289, 264324307
    .word -53361571, -427283756
    .word -71469016, -572276060
    .word 46258996, 370411088
    .word 77856053, 623419179
    .word -14810840, -118595297
    .word -22590424, -180889000
    .word 7493350, 60001733
    .word 32161878, 257530800
    .word 34117767, 273192250
    .word -2821427, -22592100
    .word -3720967, -29795014
    .word -102072972, -817332063
    .word -12197401, -97668626
    .word 127100008, 1017731822
    .word 114752088, 918857940
    .word 17960386, 143814754
    .word 33291135, 266573134
    .word 97562862, 781218120
    .word 35688747, 285771607
    .word -49108228, -393225832
    .word -62925155, -503862538
    .word -36405869, -291513840
    .word -52878196, -423413213
    .word 25489481, 204102709
    .word -123045147, -985263208
    .word 20593511, 164899057
    .word -78522975, -628759444
    .word -13586414, -108790913
    .word -68482754, -548364072
    .word 114677637, 918261786
    .word 111243726, 890765325
    .word 32327996, 258860961
    .word -31234073, -250101558
    .word 85423795, 684016593
    .word -103521908, -828934173
    .word 29547625, 236597611
    .word -27322793, -218782645
    .word 114916571, 920175010
    .word 55082018, 441059945
    .word -15766141, -126244708
    .word 14613703, 117016756
    .word -26766383, -214327286
    .word -133081615, -1065628528
    .word -81459572, -652273748
    .word 64923676, 519865357
    .word 50224501, 402164199
    .word 32662659, 261540719
    .word 48759335, 390432130
    .word -13409820, -107376866
    .word 99951593, 800345479
    .word -121250666, -970894205
    .word 25830357, 206832216
    .word 86195106, 690192736
    .word 96093759, 769454526
    .word -11493169, -92029607
    .word -22665292, -181488493
    .word 41989376, 336222828
    .word -62953087, -504086199
    .word 85165011, 681944424
    .word -71222639, -570303238
    .word 99824256, 799325850
    .word 112150625, 898027165
    .word -10931566, -87532666
    .word -75072247, -601128323
    .word -133560109, -1069459988
    .word -37500993, -300282860
    .word -82384359, -659678824
    .word -81723397, -654386282
    .word 84163616, 673925923
    .word -60227130, -482258559
    .word -71169730, -569879578
    .word -31613810, -253142238
    .word 66662577, 533789313
    .word -88154528, -705882476
    .word -86218267, -690378194
    .word 117282818, 939122333
    .word 66362299, 531384887
    .word -104775141, -838969224
    .word 91275934, 730876607
    .word -93883919, -751759606
    .word 86647139, 693812314
    .word 11829858, 94725588
    .word -17833385, -142797815
    .word 76685235, 614044052
    .word -66809971, -534969545
    .word -18188289, -145639649
    .word -24219832, -193936209
    .word -27189077, -217711936
    .word -49799916, -398764406
    .word 117165912, 938186228
    .word 60911892, 487741675
    .word -69627446, -557530000
    .word 47684634, 381826643
    .word -5579678, -44678328
    .word 47216325, 378076738
    .word 88437335, 708147005
    .word -101135226, -809823220
    .word 32876056, 263249459
    .word -117118853, -937809411
    .word 106810059, 855263486
    .word 34745390, 278217835
    .word -87332740, -699302148
    .word 97765752, 782842727
    .word -83970320, -672378138
    .word -81207529, -650255556
    .word -53361571, -427283756
    .word 73237183, 586434359
    .word 107301881, 859201667
    .word 106010364, 848860063
    .word -41937284, -335805710
    .word 7493350, 60001733
    .word -12197401, -97668626
    .word -5607439, -44900620
    .word 22697531, 181746641
    .word 20635213, 165232979
    .word 36452717, 291888967
    .word 35688747, 285771607
    .word -123045147, -985263208
    .word 10484504, 83952893
    .word 82172090, 657979115
    .word 72317259, 579068223
    .word -129848384, -1039738978
    .word 111243726, 890765325
    .word -27322793, -218782645
    .word -44498458, -356313878
    .word -83833822, -671285153
    .word 115318, 923389
    .word 59531795, 476690782
    .word -133081615, -1065628528
    .word -13409820, -107376866
    .word -6120222, -49006643
    .word -39320078, -314848876
    .word 70786149, 566808118
    .word -93885298, -751770648
    .word -11493169, -92029607
    .word 99824256, 799325850
    .word 63199504, 506059341
    .word 114299119, 915230867
    .word -77501245, -620578114
    .word 419324, 3357666
    .word -82384359, -659678824
    .word 66662577, 533789313
    .word -25431303, -203636858
    .word -44269235, -354478413
    .word 13065637, 104620879
    .word 11541351, 92415416
    .word 91275934, 730876607
    .word -66809971, -534969545
    .word 124821721, 999488824
    .word -115616040, -925775890
    .word -107684629, -862266457
    .word -29028609, -232441678
    .word 60911892, 487741675
    .word -101135226, -809823220
    .word 61891875, 495588723
    .word -26914169, -215510657
    .word 2571307, 20589306
    .word -53265412, -426513779
    .word 97765752, 782842727
    .word 106010364, 848860063
    .word -84887516, -679722430
    .word 89158899, 713924807
    .word 43729975, 350160380
    .word 45469558, 364089797
    .word 20635213, 165232979
    .word 72317259, 579068223
    .word 35690094, 285782393
    .word -22912063, -183464470
    .word 131191855, 1050496594
    .word 123172019, 986279114
    .word 115318, 923389
    .word 70786149, 566808118
    .word 46258996, 370411088
    .word -119372554, -955855540
    .word -11122066, -89058063
    .word -103400061, -827958504
    .word -77501245, -620578114
    .word 13065637, 104620879
    .word 77856053, 623419179
    .word 61868692, 495403089
    .word 101968852, 816498340
    .word -70962504, -568220251
    .word -107684629, -862266457
    .word 2571307, 20589306
    .word 34117767, 273192250
    .word -88487476, -708548501
    .word 115993760, 928800419
    .word -105328238, -843398055
    .word 43729975, 350160380
    .word 131191855, 1050496594
    .word -2821427, -22592100
    .word 88674071, 710042629
    .word -107681526, -862241611
    .word 118524314, 949063402
    .word -11122066, -89058063
    .word 101968852, 816498340
    .word 114752088, 918857940
    .word 36885620, 295355365
    .word -82668523, -661954219
    .word -78238903, -626484786
    .word 115993760, 928800419
    .word -107681526, -862241611
    .word 17960386, 143814754
    .word 96567175, 773245324
    .word -63844756, -511226088
    .word -13307025, -106553752
    .word -82668523, -661954219
    .word -63844756, -511226088
    .word -62925155, -503862538
    .word -30319740, -242780191
    .word -16565808, -132647906
    .word 79883552, 639654034
    .word -16565808, -132647906
    .word -131751217, -1054975591
    .word -36405869, -291513840
    .word 24646562, 197353177
    .word -131751217, -1054975591
    .word 115507027, 924902987
.Lwntt_crt:
    .word -1868267581, -1064189974, 277381099, 540229622
    .word 962068292, -322185521, -1313960213, 841492403
    .word -63921036, -23031379, -21985169, -10472645
    .word 1075560442, -2079041576, -6284354, 268189697
    .word 16777216, 16777216, 16777216, 16777216
    .word 8, 524288, 0, 0, 0
    .zero 12
.Lwntt_partition_reciprocals:
    .quad 68736257793
    .quad 68738356034
    .quad 68761445136
    .quad 68769845019
    .quad 68782448693
.section .note.GNU-stack,"",%progbits
