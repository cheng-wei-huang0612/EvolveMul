// @id: mull_32768bits__18
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_32768bits__15
// @note: Use paired NEON I/O, four vector quartic products, and a three-row vector CRT.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis quartic-scalar-point compact-points quartic-radix8-overlap quartic-scalar-right scalar-reciprocal-table scalar-right-paired-stores widened-a-projection split-b-projection short-outer16 pair-outer-tiles crt-pipeline crt-scalar-row1-legacy-quotient inverse-prefold vec-save
// @m4-ntt: nova41 whole-right pair4 carry pinned short odd defer1 vector-middle delayed-top joint2-u00000 paired-io vector-quartic
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16
// @region-live-vectors: v22, v27, v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 512 unsigned radix-2^64; transform length: 1024.
// @wide-ntt-neon-pool: d8-d15
// Modulus 268369921; root 28242170; fused span-8 magnitude 1815280176; inverse residue magnitude 1111017466.
// Modulus 268361729; root 179478578; fused span-8 magnitude 1600580953; inverse residue magnitude 1044366721.
// Modulus 268271617; root 135968734; fused span-8 magnitude 1990486552; inverse residue magnitude 1066753092.
// Modulus 268238849; root 133442585; fused span-8 magnitude 2076160239; inverse residue magnitude 1083366206.
// Modulus 268189697; root 182596493; fused span-8 magnitude 1852220985; inverse residue magnitude 1058434464.
// CRT5 layout derived from __15.sym.s, SHA-256 567e025b4663b71c3e3d7580325eba176dd151b9a81073d053dafb628d68c113.
// The wide recipe gives the parent layout. The M4 pass replaces its mixed outer
// tiles, scalar quartic slot, scalar inverse rotation and scalar middle CRT row.
// All four quartic slots use 64-bit NEON dot products with one signed REDC each.
// Input B projection and the carry recurrence still use scalar registers.
// With S=sum(r_i)-q*p_4, the recovered coefficient is
// S+2^13*(L+2^32*H+2^64*N+2^96*8*S). Carry 8*S into the next upper word.
// SHADD and SSRA approximate one quarter of the sum before SRSHR #26.
// Arithmetic parent tier04r, raw SHA-256 8ba9b5fb09693b02e1bb4eead95e889a7c40ab882e4bda4b05ee8c5b118a4d84.
// Replace the split B projection by floor(X*ceil(2^64/p)/2^64).
// The reciprocal contributes less than one unit of quotient error.
// Allow residues in (-p,p) and replay every bound with magnitude p-1.
// Defer selected first inverse folds to the next mandatory rotation.
// Replay each remaining signed-32-bit merge and verify the final CRT range.
// For w of order eight, set s=w^-3*d1=-w*d1 and r=w^3*d3.
// The odd pairs use r-s and w^-2*(r+s), avoiding any parity repair.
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
.global mul32768
.type mul32768, %function
mul32768:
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
    sub sp, sp, #6, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    add x4, sp, #5, lsl #12
    add x3, sp, #1, lsl #12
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
    adr x7, .Lwntt_f0_256
    mov x9, #64
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f0_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f0_layers_16
    mov x9, #2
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
    mov x9, #8
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i0_layers_64
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i0_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #2, lsl #12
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
    adr x7, .Lwntt_f1_256
    mov x9, #64
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f1_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f1_layers_16
    mov x9, #2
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
    mov x9, #8
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i1_layers_64
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i1_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #3, lsl #12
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
    adr x7, .Lwntt_f2_256
    mov x9, #64
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f2_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f2_layers_16
    mov x9, #2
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
    mov x9, #8
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i2_layers_64
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i2_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #4, lsl #12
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
    adr x7, .Lwntt_f3_256
    mov x9, #64
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f3_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f3_layers_16
    mov x9, #2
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
    mov x9, #8
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i3_layers_64
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i3_256
    mov x9, #1
    bl .Lwntt_inverse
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
    adr x7, .Lwntt_f4_256
    mov x9, #64
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f4_layers_64
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f4_layers_16
    mov x9, #2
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
    mov x9, #8
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i4_layers_64
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i4_256
    mov x9, #1
    bl .Lwntt_inverse
    mov x4, x3
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #1, lsl #12
    add x6, x4, #2, lsl #12
    add x10, x4, #3, lsl #12
    add x12, x4, #4, lsl #12
    mov x9, #4096
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_quartic_partition_scalar_right:
    add x8, x6, #2048
    add x12, x10, #2048
.Lwntt_quartic_partition_scalar_right_loop:
    add x3, x5, #32

    // Project eight limbs per operand and store each residue row in pairs.
slothy_zone0_begin:
// CFGpreprocessor v1 input=cb1f96e76b76610df3b2c4649da26ca8f536e442f37d1d484ebeee11fc3586eb preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp x<right_limb_19>, x<right_limb_20>, [x11, #0] // @slothy:reads=[partition_right_0,partition_right_8]
    ld2 {v<limbs_low_2>.4s, v<limbs_high_3>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    umulh x<umulh_21>, x<right_limb_19>, x13
    umull v<projection_sum_4>.2d, v<limbs_low_2>.2s, v31.2s
    msub w<msub_22>, w<umulh_21>, w14, w<right_limb_19>
    umulh x<umulh_23>, x<right_limb_20>, x13
    umlal v<projection_sum_4>.2d, v<limbs_high_3>.2s, v24.2s
    msub w<msub_24>, w<umulh_23>, w14, w<right_limb_20>
    umull2 v<projection_sum_5>.2d, v<limbs_low_2>.4s, v31.4s
    orr x<orr_25>, x<msub_22>, x<msub_24>, lsl #32
    dup v<scalar_digits_18>.2d, x<orr_25>
    umlal2 v<projection_sum_5>.2d, v<limbs_high_3>.4s, v24.4s
    ldp x<right_limb_26>, x<right_limb_27>, [x11, #16] // @slothy:reads=[partition_right_16,partition_right_24]
    uzp2 v<uzp2_6>.4s, v<projection_sum_4>.4s, v<projection_sum_5>.4s
    umulh x<umulh_28>, x<right_limb_26>, x13
    mul v<mul_7>.4s, v<limbs_low_2>.4s, v30.4s
    msub w<msub_29>, w<umulh_28>, w14, w<right_limb_26>
    umulh x<umulh_30>, x<right_limb_27>, x13
    mla v<mul_7>.4s, v<limbs_high_3>.4s, v25.4s
    msub w<msub_31>, w<umulh_30>, w14, w<right_limb_27>
    mls v<mul_7>.4s, v<uzp2_6>.4s, v28.4s
    orr x<orr_32>, x<msub_29>, x<msub_31>, lsl #32
    ins v<scalar_digits_18>.d[1], x<orr_32>
    ld2 {v<limbs_low_8>.4s, v<limbs_high_9>.4s}, [x3] // @slothy:reads=[ntt_x3_0,ntt_x3_16]
    ldp x<right_limb_34>, x<right_limb_35>, [x11, #32] // @slothy:reads=[partition_right_32,partition_right_40]
    umull v<projection_sum_10>.2d, v<limbs_low_8>.2s, v31.2s
    umulh x<umulh_36>, x<right_limb_34>, x13
    umlal v<projection_sum_10>.2d, v<limbs_high_9>.2s, v24.2s
    msub w<msub_37>, w<umulh_36>, w14, w<right_limb_34>
    umulh x<umulh_38>, x<right_limb_35>, x13
    umull2 v<projection_sum_11>.2d, v<limbs_low_8>.4s, v31.4s
    msub w<msub_39>, w<umulh_38>, w14, w<right_limb_35>
    umlal2 v<projection_sum_11>.2d, v<limbs_high_9>.4s, v24.4s
    orr x<orr_40>, x<msub_37>, x<msub_39>, lsl #32
    dup v<scalar_digits_33>.2d, x<orr_40>
    uzp2 v<uzp2_12>.4s, v<projection_sum_10>.4s, v<projection_sum_11>.4s
    ldp x<right_limb_41>, x<right_limb_42>, [x11, #48] // @slothy:reads=[partition_right_48,partition_right_56]
    mul v<mul_13>.4s, v<limbs_low_8>.4s, v30.4s
    umulh x<umulh_43>, x<right_limb_41>, x13
    msub w<msub_44>, w<umulh_43>, w14, w<right_limb_41>
    mla v<mul_13>.4s, v<limbs_high_9>.4s, v25.4s
    umulh x<umulh_45>, x<right_limb_42>, x13
    mls v<mul_13>.4s, v<uzp2_12>.4s, v28.4s
    msub w<msub_46>, w<umulh_45>, w14, w<right_limb_42>
    mul v<column_product_14>.4s, v<mul_7>.4s, v<input_1>.s[0]
    orr x<orr_47>, x<msub_44>, x<msub_46>, lsl #32
    ins v<scalar_digits_33>.d[1], x<orr_47>
    sqrdmulh v<column_quotient_15>.4s, v<mul_7>.4s, v<input_1>.s[1]
    mul v<column_product_48>.4s, v<scalar_digits_18>.4s, v<input_1>.s[0]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    sqrdmulh v<column_quotient_49>.4s, v<scalar_digits_18>.4s, v<input_1>.s[1]
    mls v<column_product_48>.4s, v<column_quotient_49>.4s, v28.4s
    mul v<column_product_16>.4s, v<mul_13>.4s, v<input_1>.s[2]
    mul v<column_product_50>.4s, v<scalar_digits_33>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_17>.4s, v<mul_13>.4s, v<input_1>.s[3]
    sqrdmulh v<column_quotient_51>.4s, v<scalar_digits_33>.4s, v<input_1>.s[3]
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
    mls v<column_product_50>.4s, v<column_quotient_51>.4s, v28.4s
    stp q<mul_7>, q<mul_13>, [x6, #0] // @slothy:writes=[ntt_x6_0,ntt_x6_16]
    stp q<column_product_14>, q<column_product_16>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    stp q<scalar_digits_18>, q<scalar_digits_33>, [x10, #0] // @slothy:writes=[partition_right_low,partition_right_low_16]
    stp q<column_product_48>, q<column_product_50>, [x12, #0] // @slothy:writes=[partition_right_high,partition_right_high_16]
slothy_zone0_end:
    add x5, x5, #64
    add x11, x11, #64
    add x6, x6, #32
    add x8, x8, #32
    add x10, x10, #32
    add x12, x12, #32
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_scalar_right_loop
    sub x3, x6, #2048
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
    stp q<add_41>, q<add_45>, [x11, #32] // @slothy:writes=[outer_pair_ntt_x11_32,outer_pair_ntt_x11_48]
    mls v<column_product_47>.4s, v<column_quotient_48>.4s, v28.4s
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
    add v<add_15>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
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
    sub v<sub_46>.4s, v<add_15>.4s, v<add_31>.4s
    sqrdmulh v<column_quotient_48>.4s, v<sub_46>.4s, v23.s[1]
    sub v<sub_44>.4s, v<add_13>.4s, v<add_29>.4s
    mul v<column_product_71>.4s, v<add_55>.4s, v26.s[0]
    add v<add_41>.4s, v<sub_34>.4s, v<column_product_37>.4s
    sub v<sub_42>.4s, v<sub_34>.4s, v<column_product_37>.4s
    sqrdmulh v<column_quotient_72>.4s, v<add_55>.4s, v26.s[1]
    add v<add_69>.4s, v<sub_14>.4s, v<column_product_67>.4s
    mul v<column_product_47>.4s, v<sub_46>.4s, v23.s[0]
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    mul v<column_product_73>.4s, v<sub_56>.4s, v26.s[2]
    sub v<sub_70>.4s, v<sub_14>.4s, v<column_product_67>.4s
    add v<add_45>.4s, v<add_15>.4s, v<add_31>.4s
    sqrdmulh v<column_quotient_74>.4s, v<sub_56>.4s, v26.s[3]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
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
    mul v<column_product_121>.4s, v<sub_52>.4s, v<load_hi_88>.s[2]
    sqrdmulh v<column_quotient_122>.4s, v<sub_52>.4s, v<load_hi_88>.s[3]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    uzp2 v<uzp2_120>.4s, v<quartic_accumulator_113>.4s, v<quartic_accumulator_114>.4s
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
    smlsl2 v<quartic_accumulator_166>.2d, v<mul_171>.4s, v28.4s
    smlsl v<quartic_accumulator_165>.2d, v<mul_171>.2s, v28.2s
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
    sqrdmulh v<column_quotient_190>.4s, v<sub_186>.4s, v25.s[1]
    mul v<column_product_189>.4s, v<sub_186>.4s, v25.s[0]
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
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    mls v<add_8>.4s, v<reduce_quotient_9>.4s, v28.4s
    sub v<sub_10>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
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
    sub v<sub_194>.4s, v<add_189>.4s, v<add_191>.4s
    sub v<sub_192>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    add v<add_193>.4s, v<add_189>.4s, v<add_191>.4s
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
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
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
    sub v<sub_64>.4s, v<sub_20>.4s, v<sub_40>.4s
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
    srshr v<reduce_quotient_74>.4s, v<sub_17>.4s, #28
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
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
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
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_132>.4s, v<sub_50>.s[2]
    smlal2 v<quartic_accumulator_130>.2d, v<quartic_wrapped_133>.4s, v<sub_50>.s[3]
    smlal v<quartic_accumulator_129>.2d, v<quartic_wrapped_133>.2s, v<sub_50>.s[3]
    uzp1 v<uzp1_134>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    mul v<mul_135>.4s, v<uzp1_134>.4s, v29.4s
    smlsl2 v<quartic_accumulator_130>.2d, v<mul_135>.4s, v28.4s
    smlsl v<quartic_accumulator_129>.2d, v<mul_135>.2s, v28.2s
    uzp2 v<uzp2_136>.4s, v<quartic_accumulator_129>.4s, v<quartic_accumulator_130>.4s
    add v<add_137>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    sub v<sub_138>.4s, v<uzp2_106>.4s, v<uzp2_116>.4s
    add v<add_139>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    sub v<sub_140>.4s, v<uzp2_126>.4s, v<uzp2_136>.4s
    sub v<sub_142>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_143>.4s, v<sub_140>.4s, v25.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_140>.4s, v25.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    add v<add_145>.4s, v<sub_138>.4s, v<column_product_143>.4s
    sub v<sub_146>.4s, v<sub_138>.4s, v<column_product_143>.4s
    ldp q<load_lo_147>, q<load_hi_148>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    mul v<column_product_149>.4s, v<add_91>.4s, v<load_lo_147>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<add_91>.4s, v<load_lo_147>.s[1]
    smull2 v<quartic_accumulator_152>.2d, v<add_91>.4s, v<add_85>.s[0]
    smull v<quartic_accumulator_151>.2d, v<add_91>.2s, v<add_85>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    ext v<quartic_wrapped_153>.16b, v<column_product_149>.16b, v<add_91>.16b, #12
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_153>.2s, v<add_85>.s[1]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_153>.4s, v<add_85>.s[1]
    add v<add_141>.4s, v<add_137>.4s, v<add_139>.4s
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
    smull2 v<quartic_accumulator_162>.2d, v<sub_92>.4s, v<sub_86>.s[0]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_163>.4s, v<sub_86>.s[1]
    ext v<quartic_wrapped_165>.16b, v<column_product_159>.16b, v<sub_92>.16b, #4
    ext v<quartic_wrapped_164>.16b, v<column_product_159>.16b, v<sub_92>.16b, #8
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_164>.4s, v<sub_86>.s[2]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_165>.4s, v<sub_86>.s[3]
    sqrdmulh v<column_quotient_170>.4s, v<add_93>.4s, v<load_hi_148>.s[1]
    mul v<column_product_169>.4s, v<add_93>.4s, v<load_hi_148>.s[0]
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    smull2 v<quartic_accumulator_172>.2d, v<add_93>.4s, v<add_87>.s[0]
    smull v<quartic_accumulator_171>.2d, v<add_93>.2s, v<add_87>.s[0]
    ext v<quartic_wrapped_173>.16b, v<column_product_169>.16b, v<add_93>.16b, #12
    smull v<quartic_accumulator_161>.2d, v<sub_92>.2s, v<sub_86>.s[0]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_163>.2s, v<sub_86>.s[1]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_164>.2s, v<sub_86>.s[2]
    smull2 v<quartic_accumulator_182>.2d, v<sub_94>.4s, v<sub_88>.s[0]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_165>.2s, v<sub_86>.s[3]
    uzp1 v<uzp1_166>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    mul v<mul_167>.4s, v<uzp1_166>.4s, v29.4s
    smlsl v<quartic_accumulator_161>.2d, v<mul_167>.2s, v28.2s
    smlsl2 v<quartic_accumulator_162>.2d, v<mul_167>.4s, v28.4s
    uzp2 v<uzp2_168>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_173>.4s, v<add_87>.s[1]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_173>.2s, v<add_87>.s[1]
    ext v<quartic_wrapped_174>.16b, v<column_product_169>.16b, v<add_93>.16b, #8
    mul v<column_product_179>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.4s, v<add_87>.s[2]
    sqrdmulh v<column_quotient_180>.4s, v<sub_94>.4s, v<load_hi_148>.s[3]
    mls v<column_product_179>.4s, v<column_quotient_180>.4s, v28.4s
    smull v<quartic_accumulator_181>.2d, v<sub_94>.2s, v<sub_88>.s[0]
    ext v<quartic_wrapped_183>.16b, v<column_product_179>.16b, v<sub_94>.16b, #12
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_183>.4s, v<sub_88>.s[1]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_183>.2s, v<sub_88>.s[1]
    ext v<quartic_wrapped_184>.16b, v<column_product_179>.16b, v<sub_94>.16b, #8
    ext v<quartic_wrapped_185>.16b, v<column_product_179>.16b, v<sub_94>.16b, #4
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_184>.2s, v<sub_88>.s[2]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.4s, v<sub_88>.s[2]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_174>.2s, v<add_87>.s[2]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.4s, v<sub_88>.s[3]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_185>.2s, v<sub_88>.s[3]
    uzp1 v<uzp1_186>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    add v<add_189>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    sub v<sub_190>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    ext v<quartic_wrapped_175>.16b, v<column_product_169>.16b, v<add_93>.16b, #4
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.4s, v<add_87>.s[3]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_175>.2s, v<add_87>.s[3]
    uzp1 v<uzp1_176>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    mul v<mul_177>.4s, v<uzp1_176>.4s, v29.4s
    smlsl2 v<quartic_accumulator_172>.2d, v<mul_177>.4s, v28.4s
    smlsl v<quartic_accumulator_171>.2d, v<mul_177>.2s, v28.2s
    uzp2 v<uzp2_178>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    mul v<mul_187>.4s, v<uzp1_186>.4s, v29.4s
    smlsl v<quartic_accumulator_181>.2d, v<mul_187>.2s, v28.2s
    smlsl2 v<quartic_accumulator_182>.2d, v<mul_187>.4s, v28.4s
    uzp2 v<uzp2_188>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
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
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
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
    sub v<sub_64>.4s, v<sub_20>.4s, v<sub_40>.4s
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
    srshr v<reduce_quotient_74>.4s, v<sub_17>.4s, #28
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
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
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
    sqrdmulh v<column_quotient_171>.4s, v<add_93>.4s, v<load_hi_148>.s[1]
    mul v<column_product_170>.4s, v<add_93>.4s, v<load_hi_148>.s[0]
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
    sub v<sub_142>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_143>.4s, v<sub_140>.4s, v25.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_140>.4s, v25.s[1]
    mul v<column_product_180>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
    sqrdmulh v<column_quotient_181>.4s, v<sub_94>.4s, v<load_hi_148>.s[3]
    mls v<column_product_180>.4s, v<column_quotient_181>.4s, v28.4s
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    add v<add_145>.4s, v<sub_138>.4s, v<column_product_143>.4s
    sub v<sub_146>.4s, v<sub_138>.4s, v<column_product_143>.4s
    add v<add_141>.4s, v<add_137>.4s, v<add_139>.4s
    smlsl2 v<quartic_accumulator_163>.2d, v<mul_168>.4s, v28.4s
    uzp2 v<uzp2_169>.4s, v<quartic_accumulator_162>.4s, v<quartic_accumulator_163>.4s
    ext v<quartic_wrapped_174>.16b, v<column_product_170>.16b, v<add_93>.16b, #12
    smull2 v<quartic_accumulator_173>.2d, v<add_93>.4s, v<add_87>.s[0]
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.2s, v<add_87>.s[1]
    ext v<quartic_wrapped_175>.16b, v<column_product_170>.16b, v<add_93>.16b, #8
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.2s, v<add_87>.s[2]
    ext v<quartic_wrapped_176>.16b, v<column_product_170>.16b, v<add_93>.16b, #4
    smlal v<quartic_accumulator_172>.2d, v<quartic_wrapped_176>.2s, v<add_87>.s[3]
    smull v<quartic_accumulator_182>.2d, v<sub_94>.2s, v<sub_88>.s[0]
    ext v<quartic_wrapped_184>.16b, v<column_product_180>.16b, v<sub_94>.16b, #12
    smull2 v<quartic_accumulator_183>.2d, v<sub_94>.4s, v<sub_88>.s[0]
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_184>.4s, v<sub_88>.s[1]
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.2s, v<sub_88>.s[1]
    ext v<quartic_wrapped_185>.16b, v<column_product_180>.16b, v<sub_94>.16b, #8
    ext v<quartic_wrapped_186>.16b, v<column_product_180>.16b, v<sub_94>.16b, #4
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.2s, v<sub_88>.s[2]
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_185>.4s, v<sub_88>.s[2]
    smlal v<quartic_accumulator_182>.2d, v<quartic_wrapped_186>.2s, v<sub_88>.s[3]
    add v<add_190>.4s, v<uzp2_158>.4s, v<uzp2_169>.4s
    sub v<sub_191>.4s, v<uzp2_158>.4s, v<uzp2_169>.4s
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_174>.4s, v<add_87>.s[1]
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_175>.4s, v<add_87>.s[2]
    smlal2 v<quartic_accumulator_173>.2d, v<quartic_wrapped_176>.4s, v<add_87>.s[3]
    uzp1 v<uzp1_177>.4s, v<quartic_accumulator_172>.4s, v<quartic_accumulator_173>.4s
    mul v<mul_178>.4s, v<uzp1_177>.4s, v29.4s
    smlsl v<quartic_accumulator_172>.2d, v<mul_178>.2s, v28.2s
    smlsl2 v<quartic_accumulator_173>.2d, v<mul_178>.4s, v28.4s
    uzp2 v<uzp2_179>.4s, v<quartic_accumulator_172>.4s, v<quartic_accumulator_173>.4s
    smlal2 v<quartic_accumulator_183>.2d, v<quartic_wrapped_186>.4s, v<sub_88>.s[3]
    uzp1 v<uzp1_187>.4s, v<quartic_accumulator_182>.4s, v<quartic_accumulator_183>.4s
    mul v<mul_188>.4s, v<uzp1_187>.4s, v29.4s
    smlsl v<quartic_accumulator_182>.2d, v<mul_188>.2s, v28.2s
    smlsl2 v<quartic_accumulator_183>.2d, v<mul_188>.4s, v28.4s
    uzp2 v<uzp2_189>.4s, v<quartic_accumulator_182>.4s, v<quartic_accumulator_183>.4s
    add v<add_192>.4s, v<uzp2_179>.4s, v<uzp2_189>.4s
    add v<add_194>.4s, v<add_190>.4s, v<add_192>.4s
    srshr v<reduce_quotient_200>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_200>.4s, v28.4s
    sub v<sub_202>.4s, v<add_141>.4s, v<add_194>.4s
    sub v<sub_193>.4s, v<uzp2_179>.4s, v<uzp2_189>.4s
    sub v<sub_195>.4s, v<add_190>.4s, v<add_192>.4s
    mul v<column_product_196>.4s, v<sub_193>.4s, v25.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_193>.4s, v25.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    add v<add_198>.4s, v<sub_191>.4s, v<column_product_196>.4s
    sub v<sub_199>.4s, v<sub_191>.4s, v<column_product_196>.4s
    add v<add_201>.4s, v<add_141>.4s, v<add_194>.4s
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
    ldp q<load_lo_44>, q<load_hi_45>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_50>, q<load_hi_51>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_16]
    ldp q<load_lo_46>, q<load_hi_47>, [x13, #0] // @slothy:reads=[ntt_x13_0,ntt_x13_16]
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
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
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
slothy_zone22_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x10, x10, #64
    add x12, x12, #64
    add x13, x13, #64
    add x14, x14, #64
    add x15, x15, #64
    add x7, x7, #96
    subs x16, x16, #64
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
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    sqrdmulh v<column_quotient_17>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_33>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    mul v<column_product_32>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    mul v<column_product_16>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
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
    ldp q<load_lo_53>, q<load_hi_54>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    sub v<sub_27>.4s, v<sub_15>.4s, v<column_product_24>.4s
    stp q<sub_27>, q<sub_43>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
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
slothy_zone23_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x10, x10, #64
    add x7, x7, #96
    subs x16, x16, #64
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
    add v<add_84>.4s, v<column_product_73>.4s, v<column_product_77>.4s
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    stp q<column_product_64>, q<column_product_81>, [x13, #0] // @slothy:writes=[ntt_x13_0,ntt_x13_16]
    add v<add_67>.4s, v<column_product_56>.4s, v<column_product_60>.4s
    mul v<column_product_69>.4s, v<sub_68>.4s, v<load_lo_1>.s[0]
    stp q<add_67>, q<add_84>, [x14, #0] // @slothy:writes=[ntt_x14_0,ntt_x14_16]
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    mls v<column_product_69>.4s, v<column_quotient_70>.4s, v28.4s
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
slothy_zone24_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x10, x10, #64
    add x12, x12, #64
    add x13, x13, #64
    add x14, x14, #64
    add x15, x15, #64
    add x7, x7, #96
    subs x16, x16, #64
    b.ne .Lwntt_pair_dif_010_loop
.Lwntt_pair_dif_010_next:
    mov x5, x10
    mov x12, x15
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_010_group
    ret
.Lwntt_pair_dif_000_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone25_begin:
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
    add v<add_159>.4s, v<add_151>.4s, v<add_155>.4s
    add v<add_143>.4s, v<add_135>.4s, v<add_139>.4s
    mul v<column_product_161>.4s, v<sub_160>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_162>.4s, v<sub_160>.4s, v<load_lo_84>.s[3]
    mul v<column_product_165>.4s, v<sub_164>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_166>.4s, v<sub_164>.4s, v<load_lo_84>.s[3]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_lo_84>.s[1]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_146>.4s, v<sub_144>.4s, v<load_lo_84>.s[1]
    mul v<column_product_145>.4s, v<sub_144>.4s, v<load_lo_84>.s[0]
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    add v<add_147>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    stp q<column_product_149>, q<column_product_165>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    stp q<add_143>, q<add_159>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    stp q<add_147>, q<add_163>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    stp q<column_product_145>, q<column_product_161>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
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
    stp q<column_product_192>, q<column_product_208>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_186>, q<add_202>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<add_190>, q<add_206>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    stp q<column_product_188>, q<column_product_204>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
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
    ldp q<load_lo_259>, q<load_hi_260>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_253>, q<load_hi_254>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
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
    stp q<column_product_271>, q<column_product_287>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<add_273>, q<add_289>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<add_269>, q<add_285>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    stp q<column_product_275>, q<column_product_291>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_295>, q<load_hi_296>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    ldp q<load_lo_297>, q<load_hi_298>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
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
slothy_zone25_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_000_short
    ret
.Lwntt_pair_dif_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone26_begin:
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
    mls v<column_product_56>.4s, v<column_quotient_57>.4s, v28.4s
    mul v<column_product_77>.4s, v<sub_76>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_78>.4s, v<sub_76>.4s, v<input_3>.s[3]
    sqrdmulh v<column_quotient_61>.4s, v<sub_59>.4s, v<input_3>.s[1]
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
slothy_zone26_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_010_short
    ret
.Lwntt_pair_dit_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone27_begin:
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
slothy_zone27_end:
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_010_short
    ret
.Lwntt_pair_dif_100_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone28_begin:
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
slothy_zone28_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_short
    ret
.Lwntt_restore_gprs:
    add sp, sp, #6, lsl #12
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
.size mul32768, .-mul32768

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word 15311810, 15311810, 15311810, 15311810
    .word 245048786, 245048786, 245048786, 245048786
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117438592, 117438592, 117438592, 117438592
    .word 120969775, 120969775, 120969775, 120969775
    .word 1935989047, 1935989047, 1935989047, 1935989047
    .word -24903556, -24903556, -24903556, -24903556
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
.Lwntt_i0_256:
    .word 1, 8
    .word -109553202, -876639636
    .word -11699091, -93615583
    .word 130295133, 1042615605
    .word 70516281, 564268007
    .word 92577793, 740803201
    .word -5258704, -42079905
    .word 30748955, 246051710
    .word 130838261, 1046961690
    .word 27685019, 221534237
    .word -85069259, -680720261
    .word -71471012, -571907720
    .word 57620092, 461073301
    .word -66003795, -528159303
    .word -129001811, -1032266502
    .word -126821849, -1014822548
    .word -88202115, -705789229
    .word 68315815, 546659980
    .word 76573097, 612734367
    .word 62045777, 496487427
    .word 73648196, 589329445
    .word -11695616, -93587776
    .word -18533839, -148306919
    .word -59966873, -479852134
    .word 128108241, 1025116197
    .word 17079898, 136672551
    .word -36955649, -295717388
    .word 105996489, 848178984
    .word 69075086, 552735631
    .word -40758458, -326147289
    .word 57538295, 460418765
    .word -82771912, -662336997
    .word 82776351, 662372518
    .word -103143177, -825346914
    .word -33727019, -269882040
    .word 76642651, 613290935
    .word 25800822, 206456980
    .word 52673254, 421488933
    .word -47877183, -383110996
    .word -57801361, -462523807
    .word 96332896, 770851361
    .word -115957373, -927885515
    .word 89995519, 720139965
    .word 131798756, 1054647526
    .word -112745081, -902180904
    .word -86517113, -692305921
    .word -119480423, -956076798
    .word -70982951, -568002278
    .word 93509205, 748256317
    .word -97617150, -781127902
    .word -19095174, -152798696
    .word 92760331, 742263862
    .word -42982065, -343940489
    .word -78462606, -627854130
    .word -72052889, -576563873
    .word 102065274, 816721584
    .word -105446074, -843774589
    .word -25574347, -204644737
    .word -46529833, -372329563
    .word 112472991, 900003652
    .word 33383981, 267137066
    .word -78852289, -630972356
    .word 3179002, 25438226
    .word -29274521, -234253358
    .word 75074761, 600744752
    .word -88552238, -708590897
    .word 124730815, 998090191
    .word 67307067, 538588025
    .word -131414476, -1051572536
    .word -70582130, -564794927
    .word 92744225, 742134983
    .word -111341228, -890947337
    .word -48587502, -388794935
    .word 47317233, 378630302
    .word 108349160, 867004948
    .word -100099056, -800987999
    .word -133782759, -1070523426
    .word 121675103, 973638525
    .word 72061017, 576628912
    .word -99093252, -792939602
    .word 18186460, 145527209
    .word 76707105, 613806693
    .word -35289455, -282384580
    .word 118939950, 951751958
    .word -105312654, -842706968
    .word -114407843, -915486248
    .word -99790517, -798519084
    .word -109254766, -874251565
    .word 71274504, 570335272
    .word -75324254, -602741183
    .word -94135184, -753265372
    .word -74680748, -597591878
    .word 125976015, 1008054223
    .word 71460019, 571819754
    .word 84893967, 679317582
    .word 124918999, 999596030
    .word 84873119, 679150758
    .word -6323336, -50599041
    .word 39264098, 314189489
    .word 41084242, 328754197
    .word 46265048, 370210766
    .word 95727610, 766007891
    .word -83571649, -668736455
    .word -91114882, -729097055
    .word -87759933, -702250909
    .word -4690923, -37536548
    .word 47713731, 381803060
    .word 33165861, 265391680
    .word 7802111, 62432130
    .word -120670867, -965602675
    .word 102579498, 820836380
    .word -119224607, -954029770
    .word 69574326, 556730526
    .word -128164980, -1025570220
    .word -62061822, -496615818
    .word -115504656, -924262895
    .word 133035932, 1064547351
    .word 34809444, 278543555
    .word 73825164, 590745535
    .word -111284191, -890490930
    .word 90670588, 725541836
    .word -66112528, -529029380
    .word 51997749, 416083573
    .word -122985686, -984125749
    .word 47600907, 380900248
    .word -49823188, -398682837
    .word 102773617, 822389712
    .word -39593842, -316828085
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
.Lwntt_constants1:
    .word 268361729, 268361729, 268361729, 268361729
    .word 872488961, 872488961, 872488961, 872488961
    .word 158480595, 158480595, 158480595, 158480595
    .word 2536386150, 2536386150, 2536386150, 2536386150
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -96135585, -96135585, -96135585, -96135585
    .word 218329499, 218329499, 218329499, 218329499
    .word 3494231691, 3494231691, 3494231691, 3494231691
    .word 26020232, 26020232, 26020232, 26020232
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
.Lwntt_i1_256:
    .word 1, 8
    .word -43095635, -344859797
    .word -86686419, -693681875
    .word 72682071, 581616312
    .word -9337603, -74721347
    .word -92142969, -737346267
    .word -15365303, -122956194
    .word 22317756, 178591099
    .word 104033509, 832496721
    .word -75583593, -604834865
    .word 63128252, 505164762
    .word 76743979, 614120503
    .word -36614586, -292997161
    .word -25222372, -201834411
    .word -88127483, -705213554
    .word -93764011, -750318166
    .word -106306913, -850688950
    .word 96190084, 769732082
    .word -125651229, -1005485993
    .word -103903783, -831458628
    .word -37223889, -297872924
    .word -115627430, -925273571
    .word 56611881, 453019472
    .word 91572514, 732781374
    .word 54558996, 436591880
    .word -68608212, -549016486
    .word -67715314, -541871339
    .word 45944037, 367653274
    .word -120883129, -967330714
    .word -93613712, -749115444
    .word 109901095, 879450305
    .word -92317976, -738746708
    .word -15602674, -124855684
    .word -4454410, -35645070
    .word 42065154, 336613684
    .word 15736747, 125928563
    .word -128591575, -1029015224
    .word 127801520, 1022693047
    .word -63535012, -508419736
    .word 115610341, 925136821
    .word 20110258, 160926263
    .word -64102303, -512959311
    .word 127973226, 1024067073
    .word -36322876, -290662840
    .word -47713217, -381810602
    .word 73947968, 591746270
    .word 74767754, 598306360
    .word -106928693, -855664556
    .word -86881995, -695246913
    .word 107770128, 862397885
    .word 21515166, 172168615
    .word -108437464, -867738040
    .word -5886820, -47107498
    .word -51202908, -409735800
    .word 73891695, 591295962
    .word 10491136, 83952146
    .word -13220339, -105791768
    .word -23951689, -191666154
    .word 110438365, 883749646
    .word -102518035, -820369598
    .word -118232583, -946120520
    .word 39921512, 319459837
    .word -17736730, -141932822
    .word 124377663, 995294666
    .word -101426887, -811638016
    .word 118154191, 945493212
    .word -92708973, -741875543
    .word 83793240, 670530084
    .word 38942633, 311626654
    .word 4004551, 32045209
    .word -70826107, -566764520
    .word -66259732, -530223484
    .word 101151488, 809434219
    .word 79164149, 633487182
    .word -13596686, -108803371
    .word -88821917, -710770552
    .word 85498686, 684177400
    .word 60782569, 486394142
    .word 132164132, 1057603532
    .word 67254375, 538182814
    .word 9414919, 75340044
    .word 89254573, 714232751
    .word 102375674, 819230397
    .word -29921580, -239438403
    .word 111265682, 890370000
    .word -119749577, -958259806
    .word -9520717, -76186661
    .word -123038553, -984578843
    .word -114706887, -917907203
    .word 49156688, 393361543
    .word -51067937, -408655735
    .word -114945544, -919816984
    .word -107506771, -860290451
    .word -4418993, -35361656
    .word -102886818, -823320673
    .word -98985216, -792099282
    .word -73387536, -587261582
    .word 39566197, 316616536
    .word 55918284, 447469171
    .word -108101327, -865048205
    .word 122782605, 982530696
    .word -115853220, -927080387
    .word 92106720, 737056196
    .word 55413909, 443433063
    .word 26199714, 209655295
    .word 19030134, 152282897
    .word -118147258, -945437733
    .word -2724105, -21798827
    .word 49536793, 396403218
    .word -117471452, -940029799
    .word -66429461, -531581689
    .word -55462950, -443825499
    .word 78220446, 625935484
    .word 51494956, 412072826
    .word 97187925, 777717003
    .word 103003154, 824251616
    .word 59013034, 472233973
    .word 87560843, 700679189
    .word -39511673, -316180224
    .word -27021900, -216234590
    .word 4562919, 36513381
    .word -103195544, -825791159
    .word 74587161, 596861219
    .word -95419867, -763568654
    .word -7876743, -63031256
    .word 75049144, 600558098
    .word -57851291, -462937476
    .word -38966950, -311821243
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
.Lwntt_constants2:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word 232349610, 232349610, 232349610, 232349610
    .word 3719864171, 3719864171, 3719864171, 3719864171
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -90976648, -90976648, -90976648, -90976648
    .word 13820053, 13820053, 13820053, 13820053
    .word 221255892, 221255892, 221255892, 221255892
    .word 14230497, 14230497, 14230497, 14230497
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
.Lwntt_i2_256:
    .word 1, 8
    .word -361943, -2897312
    .word 86186153, 689910309
    .word -119422136, -955960556
    .word 83239208, 666320351
    .word 127014424, 1016735955
    .word 115709756, 926243379
    .word 82457196, 660060434
    .word -124043812, -992956545
    .word -75287936, -602671327
    .word -16348744, -130869828
    .word 46393423, 371374051
    .word -117649625, -941771808
    .word -27273418, -218320596
    .word 100312042, 802986437
    .word 102683940, 821973210
    .word 79980526, 640234974
    .word -6146399, -49201222
    .word -130426524, -1044049425
    .word 15747493, 126056883
    .word 3915883, 31346196
    .word -47488058, -380136479
    .word 75947121, 607948028
    .word -77580198, -621020623
    .word -112275059, -898749022
    .word -76320289, -610935195
    .word -65769346, -526476102
    .word -59263600, -474398348
    .word 119765948, 958712732
    .word -45555636, -364667662
    .word 33436694, 267656916
    .word 91849662, 735246052
    .word -123434626, -988080081
    .word -46627160, -373245089
    .word -56710356, -453959921
    .word -81578196, -653024140
    .word -121987043, -976492344
    .word -54692928, -437810641
    .word -40179326, -321630915
    .word -110295535, -882903158
    .word 2313586, 18519992
    .word -110540941, -884867605
    .word 27392217, 219271568
    .word 92951838, 744068845
    .word -128428115, -1028052390
    .word -34121762, -273140807
    .word -19256646, -154147251
    .word 111613518, 893453461
    .word -50099529, -401041007
    .word -109583034, -877199669
    .word -73411920, -587654033
    .word -31745205, -254116740
    .word -118622795, -949561923
    .word -35837229, -286872924
    .word 101493997, 812447852
    .word -72697127, -581932197
    .word -132229216, -1058479769
    .word 50925505, 407652850
    .word 7933004, 63502791
    .word 15849979, 126877271
    .word -68691269, -549865761
    .word -16401425, -131291534
    .word 66627799, 533347920
    .word 6741907, 53968195
    .word 12582931, 100724925
    .word -124824741, -999207792
    .word 86484410, 692297822
    .word 42006164, 336254544
    .word -79666411, -637720519
    .word 61586562, 492993393
    .word 131918181, 1055989969
    .word 120207977, 962251124
    .word 123297366, 986981330
    .word 96674195, 773865887
    .word 118844425, 951336046
    .word 31623622, 253143482
    .word 128193376, 1026173331
    .word -45842950, -366967578
    .word -64659600, -517592712
    .word -121449429, -972188805
    .word 124877012, 999626216
    .word 41677844, 333626380
    .word -90866982, -727379811
    .word -90820089, -727004438
    .word 105970300, 848280146
    .word 121332824, 971255396
    .word -39157366, -313450242
    .word -55003972, -440300512
    .word -134059974, -1073134777
    .word 50074309, 400839123
    .word 116550516, 932973566
    .word -4725806, -37829537
    .word -27428934, -219565483
    .word 51200060, 409850631
    .word -104829071, -839144738
    .word -42890591, -343334281
    .word -124482626, -996469201
    .word -66429598, -531761343
    .word -115684711, -926042896
    .word -26084653, -208804667
    .word -125456302, -1004263366
    .word 108149749, 865726386
    .word 3577397, 28636654
    .word 133292888, 1066994342
    .word -69789806, -558659425
    .word 12839572, 102779307
    .word 76012895, 608474541
    .word -7845167, -62799666
    .word 116485153, 932450343
    .word 45052207, 360637770
    .word 22737910, 182014372
    .word -58964421, -472003454
    .word -52517198, -420394171
    .word 115044796, 920920450
    .word 120434027, 964060628
    .word 128925401, 1032033107
    .word 55190071, 441790214
    .word 113005484, 904595990
    .word -48352741, -387058168
    .word -31070849, -248718597
    .word -69885033, -559421706
    .word -127452960, -1020246385
    .word 60800045, 486697415
    .word -98216542, -786212199
    .word 117892436, 943715483
    .word -131649596, -1053839977
    .word 49928339, 399670650
    .word 99861677, 799381317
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
.Lwntt_constants3:
    .word 268238849, 268238849, 268238849, 268238849
    .word 4026728449, 4026728449, 4026728449, 4026728449
    .word 119915839, 119915839, 119915839, 119915839
    .word 1920059711, 1920059711, 1920059711, 1920059711
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 86423667, 86423667, 86423667, 86423667
    .word 155727554, 155727554, 155727554, 155727554
    .word 2493467125, 2493467125, 2493467125, 2493467125
    .word -112888218, -112888218, -112888218, -112888218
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
.Lwntt_i3_256:
    .word 1, 8
    .word -128511027, -1028841758
    .word 99785705, 798870747
    .word 55876804, 447342073
    .word -95842375, -767300985
    .word -50385481, -403379290
    .word -91301243, -730945302
    .word -51025514, -408503307
    .word 55618382, 445273182
    .word 133598876, 1069574384
    .word 1666775, 13343973
    .word -53025163, -424512224
    .word -106915679, -855952347
    .word -77818794, -623006653
    .word 94259382, 754627759
    .word 31706541, 253838244
    .word -24292400, -194481642
    .word 26605439, 212999517
    .word -17556350, -140553744
    .word -18668997, -149461444
    .word -10858468, -86931414
    .word -70657711, -565675999
    .word 98467925, 788320780
    .word -61413098, -491664888
    .word 78140656, 625583437
    .word 56561842, 452826394
    .word -115469997, -924437050
    .word 34072545, 272780149
    .word -40994991, -328200308
    .word 30203570, 241805663
    .word -11380972, -91114510
    .word 28640274, 229290128
    .word 58259282, 466415867
    .word 6031393, 48286510
    .word 55250148, 442325151
    .word 101852312, 815415721
    .word -57136779, -457429261
    .word 5320944, 42598752
    .word 128837141, 1031452583
    .word 24684128, 197617763
    .word 63557131, 508829724
    .word 34172914, 273583690
    .word -30970940, -247949122
    .word -80515247, -644594088
    .word -50295188, -402656417
    .word 6906737, 55294395
    .word 24936990, 199642142
    .word 35371113, 283176307
    .word -108459410, -868311247
    .word -123690118, -990246218
    .word -131613045, -1053676091
    .word -83180857, -665934599
    .word -94983846, -760427719
    .word -99947178, -800163478
    .word 47827327, 382899058
    .word -30119358, -241131473
    .word -62861847, -503263375
    .word 6726563, 53851946
    .word -6729992, -53879398
    .word -45387332, -363364791
    .word -115262638, -922776963
    .word 36239908, 290131762
    .word 14673942, 117477579
    .word 11321651, 90639594
    .word 25903813, 207382395
    .word 48854145, 391119623
    .word -46464384, -371987522
    .word 87872672, 703496630
    .word 98010531, 784658946
    .word 127572623, 1021329024
    .word 72022934, 576605789
    .word -129033063, -1033021107
    .word -126813619, -1015252541
    .word 41818375, 334792208
    .word 102778035, 822826933
    .word -131619706, -1053729419
    .word -21397169, -171302817
    .word -71697029, -573996638
    .word 20183790, 161588670
    .word 45426582, 363679021
    .word 20769484, 166277657
    .word -2752907, -22039398
    .word 29053634, 232599432
    .word -42922025, -343627879
    .word 69000614, 552409507
    .word 48380745, 387329647
    .word -33713482, -269905540
    .word 5867666, 46975734
    .word 124852217, 999549824
    .word 111305820, 891099217
    .word -44441293, -355790932
    .word 17186069, 137589325
    .word -93316167, -747076508
    .word 88719717, 710277956
    .word 18935704, 151596664
    .word -24210948, -193829548
    .word 31038762, 248492096
    .word 90562610, 725031907
    .word 50219428, 402049893
    .word -8764521, -70167560
    .word -14466423, -115816210
    .word 83472765, 668271574
    .word -98853020, -791403799
    .word 20670559, 165485677
    .word 38583562, 308894736
    .word -82170291, -657844145
    .word -57796382, -462709953
    .word 105590735, 845345026
    .word 17796552, 142476769
    .word 71465614, 572143961
    .word -13820366, -110643966
    .word -76555294, -612891245
    .word -29412250, -235470463
    .word 36733967, 294087131
    .word 120743649, 966657189
    .word -117587162, -941386785
    .word 126188716, 1010249653
    .word -71559708, -572897264
    .word -76918016, -615795148
    .word 4860571, 38913069
    .word 107095923, 857395356
    .word -34404097, -275434509
    .word -2711661, -21709188
    .word 131129081, 1049801542
    .word 129606198, 1037609548
    .word 55467790, 444067563
    .word -30300792, -242584009
    .word 81339244, 651190896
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
.Lwntt_constants4:
    .word 268189697, 268189697, 268189697, 268189697
    .word 245761, 245761, 245761, 245761
    .word 10526340, 10526340, 10526340, 10526340
    .word 168575775, 168575775, 168575775, 168575775
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 42012646, 42012646, 42012646, 42012646
    .word 27786465, 27786465, 27786465, 27786465
    .word 444990840, 444990840, 444990840, 444990840
    .word 97524661, 97524661, 97524661, 97524661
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
.Lwntt_i4_256:
    .word 1, 8
    .word 94698894, 758285380
    .word 32030552, 256479229
    .word -75413849, -603863643
    .word 62017265, 496592762
    .word 110596469, 885582524
    .word -62296898, -498831876
    .word 4259409, 34106497
    .word -5739809, -45960550
    .word -95676496, -766113363
    .word -117746825, -942837790
    .word -31829826, -254871949
    .word 124456624, 996565371
    .word -9042694, -72407843
    .word 68406625, 547754482
    .word -21334361, -170831288
    .word -87781787, -702897816
    .word 11404183, 91317067
    .word 81053394, 649021346
    .word 131783803, 1055236518
    .word 67506203, 540544505
    .word 47965642, 384076767
    .word 18540649, 148461112
    .word 9816546, 78604332
    .word 25407813, 203448766
    .word 31694834, 253791024
    .word 80731427, 646443250
    .word -104937856, -840272137
    .word -14810840, -118595297
    .word -3720967, -29795014
    .word 33291135, 266573134
    .word -52878196, -423413213
    .word -68482754, -548364072
    .word -103521908, -828934173
    .word 14613703, 117016756
    .word 32662659, 261540719
    .word 86195106, 690192736
    .word 85165011, 681944424
    .word -133560109, -1069459988
    .word -71169730, -569879578
    .word 66362299, 531384887
    .word -17833385, -142797815
    .word -49799916, -398764406
    .word 47216325, 378076738
    .word 34745390, 278217835
    .word 73237183, 586434359
    .word -5607439, -44900620
    .word 10484504, 83952893
    .word -44498458, -356313878
    .word -6120222, -49006643
    .word 63199504, 506059341
    .word -25431303, -203636858
    .word 124821721, 999488824
    .word 61891875, 495588723
    .word -84887516, -679722430
    .word 35690094, 285782393
    .word 46258996, 370411088
    .word 77856053, 623419179
    .word 34117767, 273192250
    .word -2821427, -22592100
    .word 114752088, 918857940
    .word 17960386, 143814754
    .word -62925155, -503862538
    .word -36405869, -291513840
    .word -78522975, -628759444
    .word -13586414, -108790913
    .word -31234073, -250101558
    .word 85423795, 684016593
    .word 55082018, 441059945
    .word -15766141, -126244708
    .word 64923676, 519865357
    .word 50224501, 402164199
    .word -121250666, -970894205
    .word 25830357, 206832216
    .word 41989376, 336222828
    .word -62953087, -504086199
    .word -10931566, -87532666
    .word -75072247, -601128323
    .word 84163616, 673925923
    .word -60227130, -482258559
    .word -86218267, -690378194
    .word 117282818, 939122333
    .word 86647139, 693812314
    .word 11829858, 94725588
    .word -24219832, -193936209
    .word -27189077, -217711936
    .word 47684634, 381826643
    .word -5579678, -44678328
    .word -117118853, -937809411
    .word 106810059, 855263486
    .word -81207529, -650255556
    .word -53361571, -427283756
    .word 7493350, 60001733
    .word -12197401, -97668626
    .word 35688747, 285771607
    .word -123045147, -985263208
    .word 111243726, 890765325
    .word -27322793, -218782645
    .word -133081615, -1065628528
    .word -13409820, -107376866
    .word -11493169, -92029607
    .word 99824256, 799325850
    .word -82384359, -659678824
    .word 66662577, 533789313
    .word 91275934, 730876607
    .word -66809971, -534969545
    .word 60911892, 487741675
    .word -101135226, -809823220
    .word 97765752, 782842727
    .word 106010364, 848860063
    .word 20635213, 165232979
    .word 72317259, 579068223
    .word 115318, 923389
    .word 70786149, 566808118
    .word -77501245, -620578114
    .word 13065637, 104620879
    .word -107684629, -862266457
    .word 2571307, 20589306
    .word 43729975, 350160380
    .word 131191855, 1050496594
    .word -11122066, -89058063
    .word 101968852, 816498340
    .word 115993760, 928800419
    .word -107681526, -862241611
    .word -82668523, -661954219
    .word -63844756, -511226088
    .word -16565808, -132647906
    .word -131751217, -1054975591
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
