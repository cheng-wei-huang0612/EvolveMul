// @id: mull_131072bits__19
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_131072bits__16
// @note: Use paired NEON I/O, four vector quartic products, and a three-row vector CRT.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer select-inverse fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis quartic-scalar-point plane-padding compact-points quartic-radix8-overlap quartic-scalar-right scalar-reciprocal-table scalar-right-paired-stores widened-a-projection short-outer16 pair-outer-tiles crt-pipeline crt-scalar-row1 inverse-prefold-lookahead vec-save
// @m4-ntt: nova58 whole-right pair4 carry pinned short odd defer1 planes4x0 vector-middle delayed-top joint2-u00000 paired-io vector-quartic
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16
// @region-live-vectors: v22, v27, v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 2048 unsigned radix-2^64; transform length: 4096.
// @wide-ntt-neon-pool: d8-d15
// Modulus 268369921; root 228368554; fused span-8 magnitude 1846887035; inverse residue magnitude 537603142.
// Modulus 268361729; root 139055444; fused span-8 magnitude 1612646044; inverse residue magnitude 1315627254.
// Modulus 268271617; root 127602392; fused span-8 magnitude 2035002485; inverse residue magnitude 542101611.
// Modulus 268238849; root 119026628; fused span-8 magnitude 2131957786; inverse residue magnitude 531391305.
// Modulus 268189697; root 203161208; fused span-8 magnitude 1883706165; inverse residue magnitude 544241327.
// CRT5 layout derived from __16.sym.s, SHA-256 95a0eb79257dd14cde5849a073ed1ee24d4e156cfb5a280d5b459ae756533d5e.
// The wide recipe gives the parent layout. The M4 pass replaces its mixed outer
// tiles, scalar quartic slot, scalar inverse rotation and scalar middle CRT row.
// All four quartic slots use 64-bit NEON dot products with one signed REDC each.
// Input B projection and the carry recurrence still use scalar registers.
// With S=sum(r_i)-q*p_4, the recovered coefficient is
// S+2^13*(L+2^32*H+2^64*N+2^96*8*S). Carry 8*S into the next upper word.
// A biased half sum yields the quotient for the 2048-limb coefficient bound.
// Arithmetic parent tier04r, raw SHA-256 a2f32aa94a9d09a034273c29241d953da7186c4f71fd2cf12b86ece630c45167.
// Replace the split B projection by floor(X*ceil(2^64/p)/2^64).
// The reciprocal contributes less than one unit of quotient error.
// Allow residues in (-p,p) and replay every bound with magnitude p-1.
// Stack contains 4 residue planes with 0-byte gaps.
// Reuse the lower half of the output for the transform of B.
// Place the last residue in the upper half of the output.
// The CRT consumes each reference quartet before overwriting it.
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
.global mul131072
.type mul131072, %function
mul131072:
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
    sub sp, sp, #16, lsl #12
    add x3, sp, #0
    add x4, x3, #4, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    mov x4, x0
    add x3, sp, #0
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
    adr x7, .Lwntt_f0_1024
    mov x9, #256
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #2048
    mov x12, x4
    adr x7, .Lwntt_f0_layers_256
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f0_layers_64
    mov x9, #2
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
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
    bl .Lwntt_pair_dif_100_short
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
    mov x9, #32
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i0_layers_64
    mov x9, #8
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i0_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_100
    mov x9, #1
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i0_1024
    mov x9, #1
    bl .Lwntt_inverse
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
    adr x7, .Lwntt_f1_1024
    mov x9, #256
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #2048
    mov x12, x4
    adr x7, .Lwntt_f1_layers_256
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f1_layers_64
    mov x9, #2
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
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
    bl .Lwntt_pair_dif_100_short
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
    mov x9, #32
    bl .Lwntt_pair_dit_011_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i1_layers_64
    mov x9, #8
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i1_layers_256
    mov x9, #2
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i1_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #8, lsl #12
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
    adr x7, .Lwntt_f2_1024
    mov x9, #256
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #2048
    mov x12, x4
    adr x7, .Lwntt_f2_layers_256
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f2_layers_64
    mov x9, #2
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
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
    bl .Lwntt_pair_dif_100_short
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
    mov x9, #32
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i2_layers_64
    mov x9, #8
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i2_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_100
    mov x9, #1
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i2_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #12, lsl #12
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
    adr x7, .Lwntt_f3_1024
    mov x9, #256
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #2048
    mov x12, x4
    adr x7, .Lwntt_f3_layers_256
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f3_layers_64
    mov x9, #2
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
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
    bl .Lwntt_pair_dif_100_short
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
    mov x9, #32
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i3_layers_64
    mov x9, #8
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i3_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_100
    mov x9, #1
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i3_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, x0, #4, lsl #12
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
    adr x7, .Lwntt_f4_1024
    mov x9, #256
    bl .Lwntt_quartic_partition_scalar_right
    mov x13, #0x40000000
    mov x5, x3
    mov x6, #2048
    mov x12, x4
    adr x7, .Lwntt_f4_layers_256
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
    mov x5, x3
    mov x6, #512
    mov x12, x4
    adr x7, .Lwntt_f4_layers_64
    mov x9, #2
    bl .Lwntt_pair_dif_000
    mov x9, #1
    bl .Lwntt_pair_dif_010
    mov x9, #1
    bl .Lwntt_pair_dif_000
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
    bl .Lwntt_pair_dif_100_short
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
    mov x9, #32
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i4_layers_64
    mov x9, #8
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i4_layers_256
    mov x9, #1
    bl .Lwntt_pair_dit_100
    mov x9, #1
    bl .Lwntt_pair_dit_000
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i4_1024
    mov x9, #1
    bl .Lwntt_inverse
    mov x4, x3
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, sp, #0
    add x6, sp, #4, lsl #12
    add x10, sp, #8, lsl #12
    add x12, sp, #12, lsl #12
    mov x9, #16384
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_quartic_partition_scalar_right:
    add x8, x6, #2, lsl #12
    add x12, x10, #2, lsl #12
.Lwntt_quartic_partition_scalar_right_loop:
    add x3, x5, #32

    // Project eight limbs per operand and store each residue row in pairs.
slothy_zone0_begin:
// CFGpreprocessor v1 input=7d9dfdd8fcb8b4a0953cc76d034e1e4b3d9d7755f609152ec819d38e498e4086 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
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
    sub x3, x6, #2, lsl #12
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
    ldr q25, [x8, #0] // @slothy:reads=[ntt_x8_0]
    ldr q26, [x6, #0] // @slothy:reads=[ntt_x6_0]
    ldr q28, [x10, #0] // @slothy:reads=[ntt_x10_0]
    ldr q29, [x12, #0] // @slothy:reads=[ntt_x12_0]
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<crt_bias_2>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    add v<add_3>.4s, v25.4s, v28.4s
    add v<add_4>.4s, v29.4s, v<input_1>.4s
    add v<add_5>.4s, v<add_3>.4s, v<add_4>.4s
    shadd v<shadd_6>.4s, v<add_5>.4s, v26.4s
    add v<add_7>.4s, v<shadd_6>.4s, v<crt_bias_2>.4s
    sshr v<whole_halved_crt_quotient_8>.4s, v<add_7>.4s, #27
    add v30.4s, v<add_5>.4s, v26.4s
    mls v30.4s, v<whole_halved_crt_quotient_8>.4s, v31.s[3]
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
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    add v<add_17>.4s, v29.4s, v<input_14>.4s
    add v<add_16>.4s, v25.4s, v28.4s
    add v<add_18>.4s, v<add_16>.4s, v<add_17>.4s
    ldr q26, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<crt_bias_15>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    ext v<previous_correction_3>.16b, v22.16b, v30.16b, #12
    mov v22.16b, v30.16b
    add v30.4s, v<add_18>.4s, v26.4s
    shadd v<shadd_19>.4s, v<add_18>.4s, v26.4s
    add v<add_20>.4s, v<shadd_19>.4s, v<crt_bias_15>.4s
    sshr v<whole_halved_crt_quotient_21>.4s, v<add_20>.4s, #27
    ext v<previous_even_7>.16b, v23.16b, v<delayed_even_6>.16b, #8
    mls v30.4s, v<whole_halved_crt_quotient_21>.4s, v31.s[3]
    mov v23.16b, v<delayed_even_11>.16b
    add v<add_8>.2d, v<low_4>.2d, v<previous_even_7>.2d
    ext v<next_correction_22>.16b, v22.16b, v30.16b, #4
    smlal v<high_5>.2d, v<previous_correction_3>.2s, v27.s[0]
    smlal v<high_5>.2d, v<next_correction_22>.2s, v27.s[1]
    umov x<umov_23>, v<add_8>.d[0]
    add x<add_25>, x<umov_23>, x11, asr #32
    umov x<umov_24>, v<high_5>.d[0]
    ext v<previous_even_12>.16b, v<delayed_even_6>.16b, v<delayed_even_11>.16b, #8
    add x<add_26>, x<umov_24>, x<add_25>, asr #32
    umov x<umov_28>, v<add_8>.d[1]
    bfi x11, x<add_25>, #32, #32
    smlal2 v<high_10>.2d, v<previous_correction_3>.4s, v27.s[0]
    add v<add_13>.2d, v<low_9>.2d, v<previous_even_12>.2d
    umov x<umov_29>, v<high_5>.d[1]
    extr x<extr_27>, x<add_26>, x11, #19
    add x<add_30>, x<umov_28>, x<add_26>, asr #32
    add x<add_31>, x<umov_29>, x<add_30>, asr #32
    bfi x<add_26>, x<add_30>, #32, #32
    smlal2 v<high_10>.2d, v<next_correction_22>.4s, v27.s[1]
    umov x<umov_33>, v<add_13>.d[0]
    add x<add_35>, x<umov_33>, x<add_31>, asr #32
    extr x<extr_32>, x<add_31>, x<add_26>, #19
    stp x<extr_27>, x<extr_32>, [x0, #0] // @slothy:writes=[ntt_x0_0,ntt_x0_8]
    umov x<umov_34>, v<high_10>.d[0]
    add x<add_36>, x<umov_34>, x<add_35>, asr #32
    umov x<umov_38>, v<add_13>.d[1]
    bfi x<add_31>, x<add_35>, #32, #32
    add x<add_40>, x<umov_38>, x<add_36>, asr #32
    umov x<umov_39>, v<high_10>.d[1]
    extr x<extr_37>, x<add_36>, x<add_31>, #19
    bfi x<add_36>, x<add_40>, #32, #32
    add x<add_41>, x<umov_39>, x<add_40>, asr #32
    extr x<extr_42>, x<add_41>, x<add_36>, #19
    mov x11, x<add_41>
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
    mul v<column_product_70>.4s, v<add_61>.4s, v26.s[0]
    sqrdmulh v<column_quotient_71>.4s, v<add_61>.4s, v26.s[1]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    mul v<column_product_72>.4s, v<sub_62>.4s, v26.s[2]
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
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
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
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
    smull2 v<quartic_accumulator_130>.2d, v<sub_60>.4s, v<sub_50>.s[0]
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
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.4s, v<add_87>.s[2]
    mul v<column_product_179>.4s, v<sub_94>.4s, v<load_hi_148>.s[2]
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
    mul v<column_product_70>.4s, v<add_61>.4s, v26.s[0]
    sqrdmulh v<column_quotient_71>.4s, v<add_61>.4s, v26.s[1]
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    mul v<column_product_72>.4s, v<sub_62>.4s, v26.s[2]
    sqrdmulh v<column_quotient_73>.4s, v<sub_62>.4s, v26.s[3]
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
    ext v<quartic_wrapped_112>.16b, v<column_product_107>.16b, v<sub_58>.16b, #8
    ext v<quartic_wrapped_113>.16b, v<column_product_107>.16b, v<sub_58>.16b, #4
    ext v<quartic_wrapped_111>.16b, v<column_product_107>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_110>.2d, v<quartic_wrapped_111>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_111>.2s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_109>.2d, v<quartic_wrapped_112>.2s, v<sub_48>.s[2]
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
    smull2 v<quartic_accumulator_130>.2d, v<sub_60>.4s, v<sub_50>.s[0]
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
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    srshr v<reduce_quotient_66>.4s, v<add_62>.4s, #28
    mls v<add_62>.4s, v<reduce_quotient_66>.4s, v28.4s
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
slothy_zone25_end:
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
    b.ne .Lwntt_pair_dif_100_loop
.Lwntt_pair_dif_100_next:
    mov x5, x10
    mov x12, x15
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_group
    ret
.Lwntt_pair_dit_100:
.Lwntt_pair_dit_100_group:
    add x8, x5, x6
    add x11, x8, x6
    add x10, x11, x6
    mov x16, x6
.Lwntt_pair_dit_100_loop:

    // Read and write one transform plane, retaining the first inverse layer.
slothy_zone26_begin:
    ldp q<load_lo_6>, q<load_hi_7>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x10, #0] // @slothy:reads=[ntt_x10_0,ntt_x10_16]
    mul v<column_product_30>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_35>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    sqrdmulh v<column_quotient_17>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    mul v<column_product_12>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_13>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[1]
    mul v<column_product_34>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_31>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[3]
    mul v<column_product_16>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
    ldp q<load_lo_8>, q<load_hi_9>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_16]
    add v<add_36>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    add v<add_14>.4s, v<load_lo_4>.4s, v<column_product_12>.4s
    add v<add_32>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    sub v<sub_33>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    add v<add_18>.4s, v<load_lo_8>.4s, v<column_product_16>.4s
    sub v<sub_19>.4s, v<load_lo_8>.4s, v<column_product_16>.4s
    srshr v<reduce_quotient_20>.4s, v<add_14>.4s, #28
    sub v<sub_37>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    mul v<column_product_39>.4s, v<add_36>.4s, v<load_hi_2>.s[2]
    sub v<sub_15>.4s, v<load_lo_4>.4s, v<column_product_12>.4s
    sqrdmulh v<column_quotient_22>.4s, v<add_18>.4s, v<load_hi_2>.s[1]
    sqrdmulh v<column_quotient_40>.4s, v<add_36>.4s, v<load_hi_2>.s[3]
    mul v<column_product_21>.4s, v<add_18>.4s, v<load_hi_2>.s[0]
    srshr v<reduce_quotient_38>.4s, v<add_32>.4s, #28
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    mls v<add_32>.4s, v<reduce_quotient_38>.4s, v28.4s
    srshr v<reduce_quotient_43>.4s, v<sub_33>.4s, #28
    mls v<add_14>.4s, v<reduce_quotient_20>.4s, v28.4s
    mul v<column_product_26>.4s, v<sub_19>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_27>.4s, v<sub_19>.4s, v<input_3>.s[1]
    mls v<column_product_39>.4s, v<column_quotient_40>.4s, v28.4s
    sqrdmulh v<column_quotient_45>.4s, v<sub_37>.4s, v<input_3>.s[3]
    mul v<column_product_44>.4s, v<sub_37>.4s, v<input_3>.s[2]
    srshr v<reduce_quotient_25>.4s, v<sub_15>.4s, #28
    mls v<sub_33>.4s, v<reduce_quotient_43>.4s, v28.4s
    add v<add_41>.4s, v<add_32>.4s, v<column_product_39>.4s
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    mls v<column_product_44>.4s, v<column_quotient_45>.4s, v28.4s
    add v<add_23>.4s, v<add_14>.4s, v<column_product_21>.4s
    mls v<sub_15>.4s, v<reduce_quotient_25>.4s, v28.4s
    stp q<add_23>, q<add_41>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    add v<add_46>.4s, v<sub_33>.4s, v<column_product_44>.4s
    sub v<sub_24>.4s, v<add_14>.4s, v<column_product_21>.4s
    sub v<sub_42>.4s, v<add_32>.4s, v<column_product_39>.4s
    sub v<sub_47>.4s, v<sub_33>.4s, v<column_product_44>.4s
    sub v<sub_29>.4s, v<sub_15>.4s, v<column_product_26>.4s
    add v<add_28>.4s, v<sub_15>.4s, v<column_product_26>.4s
    stp q<add_28>, q<add_46>, [x8, #0] // @slothy:writes=[ntt_x8_0,ntt_x8_16]
    stp q<sub_24>, q<sub_42>, [x11, #0] // @slothy:writes=[ntt_x11_0,ntt_x11_16]
    stp q<sub_29>, q<sub_47>, [x10, #0] // @slothy:writes=[ntt_x10_0,ntt_x10_16]
    ldp q<load_lo_57>, q<load_hi_58>, [x10, #32] // @slothy:reads=[ntt_x10_32,ntt_x10_48]
    ldp q<load_lo_48>, q<load_hi_49>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    ldp q<load_lo_53>, q<load_hi_54>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sqrdmulh v<column_quotient_78>.4s, v<load_hi_54>.4s, v<load_lo_48>.s[3]
    sqrdmulh v<column_quotient_82>.4s, v<load_hi_58>.4s, v<load_lo_48>.s[3]
    mul v<column_product_59>.4s, v<load_lo_53>.4s, v<load_lo_48>.s[0]
    sqrdmulh v<column_quotient_60>.4s, v<load_lo_53>.4s, v<load_lo_48>.s[1]
    mul v<column_product_63>.4s, v<load_lo_57>.4s, v<load_lo_48>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<load_lo_57>.4s, v<load_lo_48>.s[1]
    mul v<column_product_77>.4s, v<load_hi_54>.4s, v<load_lo_48>.s[2]
    mul v<column_product_81>.4s, v<load_hi_58>.4s, v<load_lo_48>.s[2]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s
    ldp q<load_lo_55>, q<load_hi_56>, [x11, #32] // @slothy:reads=[ntt_x11_32,ntt_x11_48]
    ldp q<load_lo_51>, q<load_hi_52>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    add v<add_83>.4s, v<load_hi_56>.4s, v<column_product_81>.4s
    add v<add_79>.4s, v<load_hi_52>.4s, v<column_product_77>.4s
    add v<add_65>.4s, v<load_lo_55>.4s, v<column_product_63>.4s
    sub v<sub_66>.4s, v<load_lo_55>.4s, v<column_product_63>.4s
    add v<add_61>.4s, v<load_lo_51>.4s, v<column_product_59>.4s
    sub v<sub_80>.4s, v<load_hi_52>.4s, v<column_product_77>.4s
    srshr v<reduce_quotient_85>.4s, v<add_79>.4s, #28
    sub v<sub_84>.4s, v<load_hi_56>.4s, v<column_product_81>.4s
    mul v<column_product_86>.4s, v<add_83>.4s, v<load_hi_49>.s[2]
    sub v<sub_62>.4s, v<load_lo_51>.4s, v<column_product_59>.4s
    sqrdmulh v<column_quotient_69>.4s, v<add_65>.4s, v<load_hi_49>.s[1]
    mul v<column_product_68>.4s, v<add_65>.4s, v<load_hi_49>.s[0]
    sqrdmulh v<column_quotient_87>.4s, v<add_83>.4s, v<load_hi_49>.s[3]
    ldr q<input_50>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    srshr v<reduce_quotient_67>.4s, v<add_61>.4s, #28
    mls v<column_product_68>.4s, v<column_quotient_69>.4s, v28.4s
    srshr v<reduce_quotient_72>.4s, v<sub_62>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_85>.4s, v28.4s
    mul v<column_product_73>.4s, v<sub_66>.4s, v<input_50>.s[0]
    sqrdmulh v<column_quotient_74>.4s, v<sub_66>.4s, v<input_50>.s[1]
    mls v<add_61>.4s, v<reduce_quotient_67>.4s, v28.4s
    sqrdmulh v<column_quotient_92>.4s, v<sub_84>.4s, v<input_50>.s[3]
    mul v<column_product_91>.4s, v<sub_84>.4s, v<input_50>.s[2]
    srshr v<reduce_quotient_90>.4s, v<sub_80>.4s, #28
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    mls v<column_product_91>.4s, v<column_quotient_92>.4s, v28.4s
    mls v<sub_80>.4s, v<reduce_quotient_90>.4s, v28.4s
    mls v<sub_62>.4s, v<reduce_quotient_72>.4s, v28.4s
    add v<add_88>.4s, v<add_79>.4s, v<column_product_86>.4s
    add v<add_70>.4s, v<add_61>.4s, v<column_product_68>.4s
    add v<add_93>.4s, v<sub_80>.4s, v<column_product_91>.4s
    add v<add_75>.4s, v<sub_62>.4s, v<column_product_73>.4s
    stp q<add_70>, q<add_88>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_71>.4s, v<add_61>.4s, v<column_product_68>.4s
    sub v<sub_89>.4s, v<add_79>.4s, v<column_product_86>.4s
    stp q<add_75>, q<add_93>, [x8, #32] // @slothy:writes=[ntt_x8_32,ntt_x8_48]
    sub v<sub_94>.4s, v<sub_80>.4s, v<column_product_91>.4s
    stp q<sub_71>, q<sub_89>, [x11, #32] // @slothy:writes=[ntt_x11_32,ntt_x11_48]
    sub v<sub_76>.4s, v<sub_62>.4s, v<column_product_73>.4s
    stp q<sub_76>, q<sub_94>, [x10, #32] // @slothy:writes=[ntt_x10_32,ntt_x10_48]
slothy_zone26_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x10, x10, #64
    add x7, x7, #96
    subs x16, x16, #64
    b.ne .Lwntt_pair_dit_100_loop
.Lwntt_pair_dit_100_next:
    mov x5, x10
    sub x7, x7, x6
    sub x7, x7, x6, lsr #1
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_100_group
    ret
.Lwntt_pair_dif_000_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone27_begin:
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
slothy_zone27_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_000_short
    ret
.Lwntt_pair_dif_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone28_begin:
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
    srshr v<reduce_quotient_128>.4s, v<add_124>.4s, #28
    mls v<add_124>.4s, v<reduce_quotient_128>.4s, v28.4s
    srshr v<reduce_quotient_111>.4s, v<add_107>.4s, #28
    mls v<add_107>.4s, v<reduce_quotient_111>.4s, v28.4s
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
slothy_zone28_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_010_short
    ret
.Lwntt_pair_dit_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone29_begin:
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
slothy_zone29_end:
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_010_short
    ret
.Lwntt_pair_dit_011_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone30_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    mul v<column_product_18>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    mul v<column_product_36>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    srshr v<reduce_quotient_35>.4s, v<load_hi_9>.4s, #28
    sqrdmulh v<column_quotient_37>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    srshr v<reduce_quotient_17>.4s, v<load_lo_8>.4s, #28
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    mls v<load_hi_9>.4s, v<reduce_quotient_35>.4s, v28.4s
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    mls v<load_lo_8>.4s, v<reduce_quotient_17>.4s, v28.4s
    srshr v<reduce_quotient_30>.4s, v<load_hi_5>.4s, #28
    mul v<column_product_13>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_14>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[1]
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    srshr v<reduce_quotient_12>.4s, v<load_lo_4>.4s, #28
    mls v<load_lo_4>.4s, v<reduce_quotient_12>.4s, v28.4s
    add v<add_38>.4s, v<load_hi_9>.4s, v<column_product_36>.4s
    sub v<sub_39>.4s, v<load_hi_9>.4s, v<column_product_36>.4s
    sub v<sub_21>.4s, v<load_lo_8>.4s, v<column_product_18>.4s
    add v<add_20>.4s, v<load_lo_8>.4s, v<column_product_18>.4s
    mul v<column_product_31>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_32>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[3]
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    sqrdmulh v<column_quotient_41>.4s, v<add_38>.4s, v<load_hi_2>.s[3]
    mls v<load_hi_5>.4s, v<reduce_quotient_30>.4s, v28.4s
    mul v<column_product_26>.4s, v<sub_21>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_27>.4s, v<sub_21>.4s, v<input_3>.s[1]
    mul v<column_product_40>.4s, v<add_38>.4s, v<load_hi_2>.s[2]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    mul v<column_product_22>.4s, v<add_20>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_23>.4s, v<add_20>.4s, v<load_hi_2>.s[1]
    sqrdmulh v<column_quotient_45>.4s, v<sub_39>.4s, v<input_3>.s[3]
    mul v<column_product_44>.4s, v<sub_39>.4s, v<input_3>.s[2]
    sub v<sub_34>.4s, v<load_hi_5>.4s, v<column_product_31>.4s
    add v<add_33>.4s, v<load_hi_5>.4s, v<column_product_31>.4s
    sub v<sub_16>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    mls v<column_product_44>.4s, v<column_quotient_45>.4s, v28.4s
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    mls v<column_product_40>.4s, v<column_quotient_41>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    sub v<sub_43>.4s, v<add_33>.4s, v<column_product_40>.4s
    sub v<sub_47>.4s, v<sub_34>.4s, v<column_product_44>.4s
    add v<add_42>.4s, v<add_33>.4s, v<column_product_40>.4s
    add v<add_28>.4s, v<sub_16>.4s, v<column_product_26>.4s
    add v<add_24>.4s, v<add_15>.4s, v<column_product_22>.4s
    sub v<sub_29>.4s, v<sub_16>.4s, v<column_product_26>.4s
    add v<add_46>.4s, v<sub_34>.4s, v<column_product_44>.4s
    sub v<sub_25>.4s, v<add_15>.4s, v<column_product_22>.4s
    stp q<add_28>, q<add_46>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<sub_29>, q<sub_47>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<add_24>, q<add_42>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<sub_25>, q<sub_43>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_48>, q<load_hi_49>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    ldp q<load_lo_55>, q<load_hi_56>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    mul v<column_product_65>.4s, v<load_lo_57>.4s, v<load_lo_48>.s[0]
    sqrdmulh v<column_quotient_84>.4s, v<load_hi_58>.4s, v<load_lo_48>.s[3]
    srshr v<reduce_quotient_82>.4s, v<load_hi_56>.4s, #28
    srshr v<reduce_quotient_64>.4s, v<load_lo_55>.4s, #28
    mul v<column_product_83>.4s, v<load_hi_58>.4s, v<load_lo_48>.s[2]
    sqrdmulh v<column_quotient_66>.4s, v<load_lo_57>.4s, v<load_lo_48>.s[1]
    mls v<load_hi_56>.4s, v<reduce_quotient_82>.4s, v28.4s
    ldp q<load_lo_53>, q<load_hi_54>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    mls v<load_lo_55>.4s, v<reduce_quotient_64>.4s, v28.4s
    mls v<column_product_65>.4s, v<column_quotient_66>.4s, v28.4s
    add v<add_85>.4s, v<load_hi_56>.4s, v<column_product_83>.4s
    sub v<sub_68>.4s, v<load_lo_55>.4s, v<column_product_65>.4s
    add v<add_67>.4s, v<load_lo_55>.4s, v<column_product_65>.4s
    srshr v<reduce_quotient_59>.4s, v<load_lo_51>.4s, #28
    sub v<sub_86>.4s, v<load_hi_56>.4s, v<column_product_83>.4s
    mul v<column_product_78>.4s, v<load_hi_54>.4s, v<load_lo_48>.s[2]
    sqrdmulh v<column_quotient_79>.4s, v<load_hi_54>.4s, v<load_lo_48>.s[3]
    mls v<column_product_78>.4s, v<column_quotient_79>.4s, v28.4s
    ldr q<input_50>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<load_lo_51>.4s, v<reduce_quotient_59>.4s, v28.4s
    mul v<column_product_60>.4s, v<load_lo_53>.4s, v<load_lo_48>.s[0]
    sqrdmulh v<column_quotient_61>.4s, v<load_lo_53>.4s, v<load_lo_48>.s[1]
    srshr v<reduce_quotient_77>.4s, v<load_hi_52>.4s, #28
    mls v<load_hi_52>.4s, v<reduce_quotient_77>.4s, v28.4s
    mul v<column_product_87>.4s, v<add_85>.4s, v<load_hi_49>.s[2]
    mls v<column_product_60>.4s, v<column_quotient_61>.4s, v28.4s
    mul v<column_product_73>.4s, v<sub_68>.4s, v<input_50>.s[0]
    sqrdmulh v<column_quotient_74>.4s, v<sub_68>.4s, v<input_50>.s[1]
    sqrdmulh v<column_quotient_88>.4s, v<add_85>.4s, v<load_hi_49>.s[3]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    mul v<column_product_69>.4s, v<add_67>.4s, v<load_hi_49>.s[0]
    sqrdmulh v<column_quotient_70>.4s, v<add_67>.4s, v<load_hi_49>.s[1]
    sqrdmulh v<column_quotient_92>.4s, v<sub_86>.4s, v<input_50>.s[3]
    mul v<column_product_91>.4s, v<sub_86>.4s, v<input_50>.s[2]
    sub v<sub_81>.4s, v<load_hi_52>.4s, v<column_product_78>.4s
    mls v<column_product_69>.4s, v<column_quotient_70>.4s, v28.4s
    add v<add_62>.4s, v<load_lo_51>.4s, v<column_product_60>.4s
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    mls v<column_product_91>.4s, v<column_quotient_92>.4s, v28.4s
    sub v<sub_63>.4s, v<load_lo_51>.4s, v<column_product_60>.4s
    add v<add_80>.4s, v<load_hi_52>.4s, v<column_product_78>.4s
    add v<add_71>.4s, v<add_62>.4s, v<column_product_69>.4s
    add v<add_93>.4s, v<sub_81>.4s, v<column_product_91>.4s
    sub v<sub_94>.4s, v<sub_81>.4s, v<column_product_91>.4s
    add v<add_75>.4s, v<sub_63>.4s, v<column_product_73>.4s
    sub v<sub_90>.4s, v<add_80>.4s, v<column_product_87>.4s
    sub v<sub_72>.4s, v<add_62>.4s, v<column_product_69>.4s
    sub v<sub_76>.4s, v<sub_63>.4s, v<column_product_73>.4s
    add v<add_89>.4s, v<add_80>.4s, v<column_product_87>.4s
    stp q<sub_72>, q<sub_90>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    stp q<sub_76>, q<sub_94>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<add_75>, q<add_93>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    stp q<add_71>, q<add_89>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_95>, q<load_hi_96>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    ldp q<load_lo_104>, q<load_hi_105>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_102>, q<load_hi_103>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    srshr v<reduce_quotient_129>.4s, v<load_hi_103>.4s, #28
    sqrdmulh v<column_quotient_113>.4s, v<load_lo_104>.4s, v<load_lo_95>.s[1]
    mul v<column_product_112>.4s, v<load_lo_104>.4s, v<load_lo_95>.s[0]
    mul v<column_product_130>.4s, v<load_hi_105>.4s, v<load_lo_95>.s[2]
    srshr v<reduce_quotient_111>.4s, v<load_lo_102>.4s, #28
    sqrdmulh v<column_quotient_131>.4s, v<load_hi_105>.4s, v<load_lo_95>.s[3]
    mls v<load_hi_103>.4s, v<reduce_quotient_129>.4s, v28.4s
    mls v<column_product_112>.4s, v<column_quotient_113>.4s, v28.4s
    mls v<load_lo_102>.4s, v<reduce_quotient_111>.4s, v28.4s
    ldp q<load_lo_100>, q<load_hi_101>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_98>, q<load_hi_99>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    mls v<column_product_130>.4s, v<column_quotient_131>.4s, v28.4s
    mul v<column_product_107>.4s, v<load_lo_100>.4s, v<load_lo_95>.s[0]
    sqrdmulh v<column_quotient_108>.4s, v<load_lo_100>.4s, v<load_lo_95>.s[1]
    sub v<sub_115>.4s, v<load_lo_102>.4s, v<column_product_112>.4s
    add v<add_114>.4s, v<load_lo_102>.4s, v<column_product_112>.4s
    add v<add_132>.4s, v<load_hi_103>.4s, v<column_product_130>.4s
    sub v<sub_133>.4s, v<load_hi_103>.4s, v<column_product_130>.4s
    mul v<column_product_125>.4s, v<load_hi_101>.4s, v<load_lo_95>.s[2]
    sqrdmulh v<column_quotient_126>.4s, v<load_hi_101>.4s, v<load_lo_95>.s[3]
    srshr v<reduce_quotient_106>.4s, v<load_lo_98>.4s, #28
    mls v<load_lo_98>.4s, v<reduce_quotient_106>.4s, v28.4s
    ldr q<input_97>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
    srshr v<reduce_quotient_124>.4s, v<load_hi_99>.4s, #28
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    sqrdmulh v<column_quotient_117>.4s, v<add_114>.4s, v<load_hi_96>.s[1]
    mul v<column_product_116>.4s, v<add_114>.4s, v<load_hi_96>.s[0]
    mls v<load_hi_99>.4s, v<reduce_quotient_124>.4s, v28.4s
    sqrdmulh v<column_quotient_139>.4s, v<sub_133>.4s, v<input_97>.s[3]
    mul v<column_product_138>.4s, v<sub_133>.4s, v<input_97>.s[2]
    mls v<column_product_116>.4s, v<column_quotient_117>.4s, v28.4s
    sqrdmulh v<column_quotient_135>.4s, v<add_132>.4s, v<load_hi_96>.s[3]
    mul v<column_product_134>.4s, v<add_132>.4s, v<load_hi_96>.s[2]
    sqrdmulh v<column_quotient_121>.4s, v<sub_115>.4s, v<input_97>.s[1]
    mul v<column_product_120>.4s, v<sub_115>.4s, v<input_97>.s[0]
    add v<add_127>.4s, v<load_hi_99>.4s, v<column_product_125>.4s
    sub v<sub_128>.4s, v<load_hi_99>.4s, v<column_product_125>.4s
    mls v<column_product_134>.4s, v<column_quotient_135>.4s, v28.4s
    sub v<sub_110>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    add v<add_109>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    mls v<column_product_120>.4s, v<column_quotient_121>.4s, v28.4s
    mls v<column_product_138>.4s, v<column_quotient_139>.4s, v28.4s
    add v<add_140>.4s, v<sub_128>.4s, v<column_product_138>.4s
    add v<add_118>.4s, v<add_109>.4s, v<column_product_116>.4s
    add v<add_136>.4s, v<add_127>.4s, v<column_product_134>.4s
    add v<add_122>.4s, v<sub_110>.4s, v<column_product_120>.4s
    sub v<sub_141>.4s, v<sub_128>.4s, v<column_product_138>.4s
    sub v<sub_119>.4s, v<add_109>.4s, v<column_product_116>.4s
    sub v<sub_123>.4s, v<sub_110>.4s, v<column_product_120>.4s
    sub v<sub_137>.4s, v<add_127>.4s, v<column_product_134>.4s
    stp q<add_122>, q<add_140>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<sub_123>, q<sub_141>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_118>, q<add_136>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<sub_119>, q<sub_137>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_151>, q<load_hi_152>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_142>, q<load_hi_143>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    ldp q<load_lo_149>, q<load_hi_150>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    srshr v<reduce_quotient_158>.4s, v<load_lo_149>.4s, #28
    mul v<column_product_159>.4s, v<load_lo_151>.4s, v<load_lo_142>.s[0]
    sqrdmulh v<column_quotient_178>.4s, v<load_hi_152>.4s, v<load_lo_142>.s[3]
    srshr v<reduce_quotient_176>.4s, v<load_hi_150>.4s, #28
    mul v<column_product_177>.4s, v<load_hi_152>.4s, v<load_lo_142>.s[2]
    sqrdmulh v<column_quotient_160>.4s, v<load_lo_151>.4s, v<load_lo_142>.s[1]
    ldp q<load_lo_147>, q<load_hi_148>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    mls v<load_lo_149>.4s, v<reduce_quotient_158>.4s, v28.4s
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    mls v<load_hi_150>.4s, v<reduce_quotient_176>.4s, v28.4s
    sub v<sub_180>.4s, v<load_hi_150>.4s, v<column_product_177>.4s
    srshr v<reduce_quotient_153>.4s, v<load_lo_145>.4s, #28
    add v<add_179>.4s, v<load_hi_150>.4s, v<column_product_177>.4s
    mul v<column_product_172>.4s, v<load_hi_148>.4s, v<load_lo_142>.s[2]
    sqrdmulh v<column_quotient_173>.4s, v<load_hi_148>.4s, v<load_lo_142>.s[3]
    mls v<load_lo_145>.4s, v<reduce_quotient_153>.4s, v28.4s
    ldr q<input_144>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    mls v<column_product_172>.4s, v<column_quotient_173>.4s, v28.4s
    add v<add_161>.4s, v<load_lo_149>.4s, v<column_product_159>.4s
    sub v<sub_162>.4s, v<load_lo_149>.4s, v<column_product_159>.4s
    srshr v<reduce_quotient_171>.4s, v<load_hi_146>.4s, #28
    mls v<load_hi_146>.4s, v<reduce_quotient_171>.4s, v28.4s
    mul v<column_product_154>.4s, v<load_lo_147>.4s, v<load_lo_142>.s[0]
    sqrdmulh v<column_quotient_155>.4s, v<load_lo_147>.4s, v<load_lo_142>.s[1]
    sqrdmulh v<column_quotient_182>.4s, v<add_179>.4s, v<load_hi_143>.s[3]
    mul v<column_product_181>.4s, v<add_179>.4s, v<load_hi_143>.s[2]
    mls v<column_product_154>.4s, v<column_quotient_155>.4s, v28.4s
    mul v<column_product_167>.4s, v<sub_162>.4s, v<input_144>.s[0]
    sqrdmulh v<column_quotient_168>.4s, v<sub_162>.4s, v<input_144>.s[1]
    mls v<column_product_181>.4s, v<column_quotient_182>.4s, v28.4s
    sqrdmulh v<column_quotient_164>.4s, v<add_161>.4s, v<load_hi_143>.s[1]
    mul v<column_product_163>.4s, v<add_161>.4s, v<load_hi_143>.s[0]
    mul v<column_product_185>.4s, v<sub_180>.4s, v<input_144>.s[2]
    sqrdmulh v<column_quotient_186>.4s, v<sub_180>.4s, v<input_144>.s[3]
    sub v<sub_175>.4s, v<load_hi_146>.4s, v<column_product_172>.4s
    mls v<column_product_185>.4s, v<column_quotient_186>.4s, v28.4s
    sub v<sub_157>.4s, v<load_lo_145>.4s, v<column_product_154>.4s
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    add v<add_174>.4s, v<load_hi_146>.4s, v<column_product_172>.4s
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    add v<add_156>.4s, v<load_lo_145>.4s, v<column_product_154>.4s
    sub v<sub_184>.4s, v<add_174>.4s, v<column_product_181>.4s
    add v<add_165>.4s, v<add_156>.4s, v<column_product_163>.4s
    sub v<sub_166>.4s, v<add_156>.4s, v<column_product_163>.4s
    sub v<sub_188>.4s, v<sub_175>.4s, v<column_product_185>.4s
    add v<add_183>.4s, v<add_174>.4s, v<column_product_181>.4s
    add v<add_187>.4s, v<sub_175>.4s, v<column_product_185>.4s
    sub v<sub_170>.4s, v<sub_157>.4s, v<column_product_167>.4s
    add v<add_169>.4s, v<sub_157>.4s, v<column_product_167>.4s
    stp q<add_165>, q<add_183>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<sub_166>, q<sub_184>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<sub_170>, q<sub_188>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    stp q<add_169>, q<add_187>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
slothy_zone30_end:
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_011_short
    ret
.Lwntt_pair_dif_100_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone31_begin:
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
slothy_zone31_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_short
    ret
.Lwntt_restore_gprs:
    add sp, sp, #16, lsl #12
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
.size mul131072, .-mul131072

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word 138012913, 138012913, 138012913, 138012913
    .word 2208745845, 2208745845, 2208745845, 2208745845
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117438592, 117438592, 117438592, 117438592
    .word 97334924, 97334924, 97334924, 97334924
    .word 1557739086, 1557739086, 1557739086, 1557739086
    .word -6225889, -6225889, -6225889, -6225889
.Lwntt_f0_1024:
    .word 1, 8
    .word 28242170, 225992533
    .word 71064168, 568652173
    .word -19223387, -153824650
    .word 39593842, 316828085
    .word -128003797, -1024280441
    .word -64217206, -513863101
    .word -57455860, -459759124
    .word -102773617, -822389712
    .word 87088032, 696874389
    .word -37051834, -296487055
    .word 44144526, 353242448
    .word 49823188, 398682837
    .word -77389872, -619270163
    .word 120936039, 967724569
    .word -42156432, -337333812
    .word -47600907, -380900248
    .word 51974898, 415900721
    .word 2419351, 19359534
    .word -64764693, -518244066
    .word 122985686, 984125749
    .word 118377542, 947251595
    .word -21625356, -173045095
    .word -107197955, -857793059
    .word -51997749, -416083573
    .word 65413984, 523439663
    .word 83853696, 670993382
    .word 97439895, 779709516
    .word 66112528, 529029380
    .word 72621624, 581114864
    .word 87844233, 702925474
    .word 110201077, 881823902
    .word -90670588, -725541836
    .word 98861208, 791082797
    .word -133081916, -1064915313
    .word -10143115, -81164735
    .word 111284191, 890490930
    .word 58711370, 469805657
    .word 53818192, 430650674
    .word -40718170, -325824906
    .word -73825164, -590745535
    .word -8411857, -67311289
    .word 9757140, 78076181
    .word 34971158, 279837583
    .word -34809444, -278543555
    .word 69773246, 558322275
    .word 132703565, 1061887766
    .word -26344019, -210803617
    .word -133035932, -1064547351
    .word 35754446, 286105417
    .word -14542514, -116368522
    .word 101003336, 808224005
    .word 115504656, 924262895
    .word -9842125, -78756227
    .word 104784816, 838483233
    .word 43194148, 345637567
    .word 62061822, 496615818
    .word 75073484, 600734533
    .word 54284329, 434380680
    .word 61574386, 492715378
    .word 128164980, 1025570220
    .word 131304314, 1050691024
    .word 96648403, 773376034
    .word -49675259, -397499116
    .word -69574326, -556730526
    .word 12196542, 97596163
    .word -6576175, -52622247
    .word -48471700, -387868293
    .word 119224607, 954029770
    .word -99392088, -795330874
    .word -47751177, -382102701
    .word 103019692, 824358792
    .word -102579498, -820836380
    .word -100229847, -802034582
    .word 117496916, 940204867
    .word 103234978, 826081501
    .word 120670867, 965602675
    .word 56155754, 449355736
    .word 123954975, 991881955
    .word -130696933, -1045830790
    .word -7802111, -62432130
    .word 67225153, 537932553
    .word 119707826, 957896466
    .word -93469550, -747939000
    .word -33165861, -265391680
    .word 85252512, 682186643
    .word 34119889, 273025768
    .word -67620310, -541094581
    .word -47713731, -381803060
    .word 13458851, 107697101
    .word 78488715, 628063053
    .word 97318594, 778738871
    .word 4690923, 37536548
    .word -40158424, -321345844
    .word 37667151, 301410793
    .word 85678851, 685598188
    .word 87759933, 702250909
    .word 4839268, 38723598
    .word 21713495, 173750379
    .word -55567611, -444649443
    .word 91114882, 729097055
    .word 92160417, 737463378
    .word 63703579, 509753082
    .word 47375162, 379093847
    .word 83571649, 668736455
    .word -34256894, -274122075
    .word 106640438, 853331834
    .word 93740850, 750109930
    .word -95727610, -766007891
    .word -71598752, -572929889
    .word -106338196, -850913307
    .word 102496964, 820175947
    .word -46265048, -370210766
    .word -102915173, -823522436
    .word -123185272, -985722827
    .word -18298478, -146423571
    .word -41084242, -328754197
    .word -58644800, -469272967
    .word 96142103, 769324645
    .word -42585458, -340766858
    .word -39264098, -314189489
    .word 109479656, 876051124
    .word 59208162, 473780963
    .word -109902969, -879438455
    .word 6323336, 50599041
    .word 113309038, 906693661
    .word -9446767, -75592591
    .word 73698550, 589732375
    .word -84873119, -679150758
    .word -89982925, -720039188
    .word 68136911, 545228398
    .word 50222736, 401880002
    .word -124918999, -999596030
    .word 129490303, 1036175393
    .word 39153512, 313304585
    .word -8950678, -71622910
    .word -84893967, -679317582
    .word -79136411, -633245887
    .word -75673633, -605536898
    .word -125267062, -1002381214
    .word -71460019, -571819754
    .word 82155735, 657406377
    .word -58071669, -464686799
    .word 95861179, 767076704
    .word -125976015, -1008054223
    .word 100457939, 803859764
    .word 12328961, 98655774
    .word 58483920, 467985613
    .word 74680748, 597591878
    .word 66242139, 530066521
    .word 2795054, 22365892
    .word 61664240, 493434386
    .word 94135184, 753265372
    .word -62844488, -502878675
    .word 27244461, 218008912
    .word 103731033, 830050910
    .word 75324254, 602741183
    .word 61040039, 488439558
    .word -13250338, -106028589
    .word -60072008, -480693419
    .word -71274504, -570335272
    .word 42355602, 338927561
    .word 7055647, 56458960
    .word -31267878, -250204108
    .word 109254766, 874251565
    .word -79852752, -638978014
    .word -33479018, -267897548
    .word -17231623, -137886647
    .word 99790517, 798519084
    .word 64884498, 519202741
    .word 90597117, 724953924
    .word -43104106, -344917055
    .word 114407843, 915486248
    .word -59284831, -474394465
    .word 19493867, 155989019
    .word 21116414, 168972564
    .word 105312654, 842706968
    .word -78649100, -629346447
    .word 98142515, 785331848
    .word 39269267, 314230851
    .word -118939950, -951751958
    .word -126945619, -1015812949
    .word 41086336, 328770953
    .word -112003761, -896248895
    .word 35289455, 282384580
    .word 44301230, 354496386
    .word 22463657, 179753140
    .word -47879495, -383129496
    .word -76707105, -613806693
    .word 27056737, 216506753
    .word 18399308, 147230408
    .word 25853611, 206879395
    .word -18186460, -145527209
    .word 45686070, 365577811
    .word 18729522, 149872765
    .word 131023241, 1048441891
    .word 99093252, 792939602
    .word -32087335, -256761365
    .word 13860432, 110910533
    .word 16128104, 129056339
    .word -72061017, -576628912
    .word -81506359, -652210101
    .word -18203709, -145665234
    .word -12097645, -96804794
    .word -121675103, -973638525
    .word 10003248, 80045526
    .word -122008382, -976305408
    .word 26067051, 208587332
    .word 133782759, 1070523426
    .word -17861009, -142922965
    .word 86730411, 694012722
    .word 71847431, 574919807
    .word 100099056, 800987999
    .word -95560742, -764672621
    .word 67012048, 536227297
    .word 35918322, 287416745
    .word -108349160, -867004948
    .word -100123291, -801181926
    .word -10130658, -81065055
    .word 91029450, 728413433
    .word -47317233, -378630302
    .word -25944135, -207603764
    .word -84143174, -673309772
    .word 36946189, 295641689
    .word 48587502, 388794935
    .word 24688427, 197555647
    .word -91452641, -731799787
    .word 69584498, 556811922
    .word 111341228, 890947337
    .word -117274103, -938421927
    .word -118518376, -948378542
    .word 74454717, 595783189
    .word -92744225, -742134983
    .word 42719459, 341839128
    .word -34339674, -274784477
    .word -9810331, -78501813
    .word 70582130, 564794927
    .word 50986641, 407992734
    .word -47994339, -384048472
    .word -1613379, -12910184
    .word 131414476, 1051572536
    .word 98085790, 784877938
    .word -97765534, -782315264
    .word -49286409, -394387557
    .word -67307067, -538588025
    .word 68267735, 546275246
    .word -113201512, -905833243
    .word -97007849, -776252304
    .word -124730815, -998090191
    .word 56094099, 448862376
    .word 37011073, 296160888
    .word 83725194, 669965115
    .word 88552238, 708590897
    .word 1698059, 13587789
    .word -28824907, -230655568
    .word -43078133, -344709220
    .word -75074761, -600744752
    .word 110403916, 883447010
    .word -101483624, -812067248
    .word -1562592, -12503789
    .word 29274521, 234253358
    .word -73081523, -584794954
    .word -66148505, -529317266
    .word -92650808, -741387464
    .word -3179002, -25438226
    .word -99693395, -797741918
    .word 130557622, 1044716030
    .word -134100899, -1073069168
    .word 78852289, 630972356
    .word 114486793, 916118002
    .word 42733001, 341947490
    .word -6010959, -48099415
    .word -33383981, -267137066
    .word 66298746, 530519487
    .word 27692847, 221596876
    .word -74093574, -592893339
    .word -112472991, -900003652
    .word 68559335, 548608616
    .word 104174682, 833600969
    .word 30930936, 247507914
    .word 46529833, 372329563
    .word 78049958, 624552140
    .word 91898237, 735365426
    .word 126063290, 1008752594
    .word 25574347, 204644737
    .word 84058929, 672635647
    .word 69161747, 553429088
    .word -53222994, -425887927
    .word 105446074, 843774589
    .word 77981460, 624004022
    .word -29871855, -239033197
    .word 66310724, 530615335
    .word -102065274, -816721584
    .word 131491239, 1052186790
    .word -108810259, -870694641
    .word 113948404, 911809838
    .word 72052889, 576563873
    .word -14568946, -116580029
    .word -59283803, -474386239
    .word 68493159, 548079078
    .word 78462606, 627854130
    .word -65324949, -522727209
    .word 99962405, 799894524
    .word 11500489, 92026379
    .word 42982065, 343940489
    .word 126188511, 1009754606
    .word -40475021, -323879239
    .word -67970382, -543895841
    .word -92760331, -742263862
    .word 61345534, 490884115
    .word 3883583, 31076251
    .word -96828143, -774814305
    .word 19095174, 152798696
    .word 62408001, 499385927
    .word -63350037, -506924055
    .word 42980173, 343925349
    .word 97617150, 781127902
    .word -40550456, -324482866
    .word 72738487, 582049996
    .word -129101436, -1033063697
    .word -93509205, -748256317
    .word -68736878, -550029306
    .word -80159028, -641428820
    .word -101414187, -811511616
    .word 70982951, 568002278
    .word -5829490, -46647308
    .word -15417588, -123370823
    .word 29987725, 239960383
    .word 119480423, 956076798
    .word -87074609, -696766979
    .word -74998629, -600135547
    .word 63483304, 507990451
    .word 86517113, 692305921
    .word -95282463, -762445845
    .word 56700993, 453718713
    .word 58786546, 470407212
    .word 112745081, 902180904
    .word 107527972, 860433840
    .word -39141691, -313209994
    .word 7460524, 59698767
    .word -131798756, -1054647526
    .word -119568150, -956778785
    .word 77337691, 618852613
    .word 61997323, 496099700
    .word -89995519, -720139965
    .word -23606744, -188900069
    .word 81777479, 654379590
    .word -95251863, -762200985
    .word 115957373, 927885515
    .word 20857483, 166900611
    .word -124400208, -995444689
    .word -11100143, -88822829
    .word -96332896, -770851361
    .word -34481514, -275919474
    .word 78607636, 629014654
    .word 34855849, 278914885
    .word 57801361, 462523807
    .word -129576773, -1036867322
    .word 26687688, 213553640
    .word -43575145, -348686287
    .word 47877183, 383110996
    .word -5299132, -42403408
    .word -85021501, -680338104
    .word -123335450, -986924545
    .word -52673254, -421488933
    .word -49057739, -392557750
    .word 15927889, 127454228
    .word -23892097, -191183451
    .word -25800822, -206456980
    .word 99187435, 793693250
    .word 85922744, 687549808
    .word -95434564, -763662950
    .word -76642651, -613290935
    .word -5292226, -42348147
    .word 118841873, 950967150
    .word 65593170, 524873501
    .word 33727019, 269882040
    .word -82934386, -663637106
    .word 32225581, 257867603
    .word 107562680, 860711571
    .word 103143177, 825346914
    .word -85340443, -682890263
    .word 98878775, 791223367
    .word 49504466, 396132439
    .word -82776351, -662372518
    .word 23405380, 187288764
    .word -11101448, -88833271
    .word 82684352, 661636346
    .word 82771912, 662336997
    .word -61644903, -493279652
    .word -108083129, -864876180
    .word -91704337, -733813847
    .word -57538295, -460418765
    .word 131377029, 1051272887
    .word -108965460, -871936552
    .word -81527994, -652383223
    .word 40758458, 326147289
    .word 5905084, 47252208
    .word 71295013, 570499384
    .word 34019410, 272221739
    .word -69075086, -552735631
    .word 14237844, 113930567
    .word 101839787, 814917247
    .word 44547301, 356465434
    .word -105996489, -848178984
    .word 67321994, 538707470
    .word -106542036, -852544426
    .word 21739535, 173958750
    .word 36955649, 295717388
    .word -76925614, -615555192
    .word 25065602, 200573783
    .word 10112777, 80921972
    .word -17079898, -136672551
    .word 80505160, 644198553
    .word -22541719, -180377789
    .word 66505970, 532177684
    .word -128108241, -1025116197
    .word 132750946, 1062266907
    .word 23486645, 187939043
    .word -10720790, -85787264
    .word 59966873, 479852134
    .word 75537498, 604447552
    .word 44942358, 359626662
    .word -50138453, -401205573
    .word 18533839, 148306919
    .word -108115637, -865136308
    .word -94666956, -757520587
    .word -83231671, -666015967
    .word 11695616, 93587776
    .word -123440080, -987761789
    .word -9720223, -77780773
    .word -35924353, -287465005
    .word -73648196, -589329445
    .word 98889920, 791312549
    .word 10571783, 84594917
    .word -32260862, -258149920
    .word -62045777, -496487427
    .word 62117518, 497061495
    .word -133503098, -1068285592
    .word 124590349, 996966188
    .word -76573097, -612734367
    .word -117221766, -938003129
    .word 78777967, 630377634
    .word 21080194, 168682734
    .word -68315815, -546659980
    .word -86901749, -695383761
    .word -50725340, -405901816
    .word 119169851, 953591615
    .word 88202115, 705789229
    .word 126520315, 1012409687
    .word -116401819, -931441951
    .word 57599709, 460910197
    .word 126821849, 1014822548
    .word -56246211, -450079569
    .word 55721255, 445878895
    .word -124400051, -995443432
    .word 129001811, 1032266502
    .word 57574719, 460710228
    .word -100484142, -804069439
    .word 122332647, 978900162
    .word 66003795, 528159303
    .word -94612904, -757088065
    .word -25569479, -204605784
    .word -6574921, -52612213
    .word -57620092, -461073301
    .word -133492414, -1068200099
    .word -52226496, -417913996
    .word -45508694, -364158457
    .word 71471012, 571907720
    .word -119979522, -960070565
    .word 41630462, 333125024
    .word 56943278, 455657467
    .word 85069259, 680720261
    .word 85667364, 685506269
    .word 129187632, 1033753433
    .word 72041134, 576469810
    .word -27685019, -221534237
    .word 16985430, 135916622
    .word 71933862, 575611424
    .word 6292910, 50355574
    .word -130838261, -1046961690
    .word 48631162, 389144300
    .word -81956368, -655811052
    .word -54534442, -436382073
    .word -30748955, -246051710
    .word -60548134, -484503357
    .word 40553702, 324508841
    .word 87202272, 697788532
    .word 5258704, 42079905
    .word -43783325, -350352134
    .word 41155851, 329327209
    .word 16471674, 131805571
    .word -92577793, -740803201
    .word -55609416, -444983965
    .word -13519489, -108182323
    .word 109642647, 877355371
    .word -70516281, -564268007
    .word 132483080, 1060123455
    .word -13919506, -111383241
    .word 61720173, 493881959
    .word -130295133, -1042615605
    .word -57635675, -461197995
    .word -104557084, -836660932
    .word 117507527, 940289775
    .word 11699091, 93615583
    .word 63079505, 504759270
    .word 37936257, 303564167
    .word -13083849, -104696352
    .word 109553202, 876639636
    .word -25345558, -202813978
    .word -128814716, -1030769377
    .word -24153138, -193272289
.Lwntt_f0_8:
    .word 1, 8
    .word -84873119, -679150758
    .word -75074761, -600744752
    .word -82776351, -662372518
.Lwntt_i0_1024:
    .word 1, 8
    .word 24153138, 193272289
    .word 128814716, 1030769377
    .word 25345558, 202813978
    .word -109553202, -876639636
    .word 13083849, 104696352
    .word -37936257, -303564167
    .word -63079505, -504759270
    .word -11699091, -93615583
    .word -117507527, -940289775
    .word 104557084, 836660932
    .word 57635675, 461197995
    .word 130295133, 1042615605
    .word -61720173, -493881959
    .word 13919506, 111383241
    .word -132483080, -1060123455
    .word 70516281, 564268007
    .word -109642647, -877355371
    .word 13519489, 108182323
    .word 55609416, 444983965
    .word 92577793, 740803201
    .word -16471674, -131805571
    .word -41155851, -329327209
    .word 43783325, 350352134
    .word -5258704, -42079905
    .word -87202272, -697788532
    .word -40553702, -324508841
    .word 60548134, 484503357
    .word 30748955, 246051710
    .word 54534442, 436382073
    .word 81956368, 655811052
    .word -48631162, -389144300
    .word 130838261, 1046961690
    .word -6292910, -50355574
    .word -71933862, -575611424
    .word -16985430, -135916622
    .word 27685019, 221534237
    .word -72041134, -576469810
    .word -129187632, -1033753433
    .word -85667364, -685506269
    .word -85069259, -680720261
    .word -56943278, -455657467
    .word -41630462, -333125024
    .word 119979522, 960070565
    .word -71471012, -571907720
    .word 45508694, 364158457
    .word 52226496, 417913996
    .word 133492414, 1068200099
    .word 57620092, 461073301
    .word 6574921, 52612213
    .word 25569479, 204605784
    .word 94612904, 757088065
    .word -66003795, -528159303
    .word -122332647, -978900162
    .word 100484142, 804069439
    .word -57574719, -460710228
    .word -129001811, -1032266502
    .word 124400051, 995443432
    .word -55721255, -445878895
    .word 56246211, 450079569
    .word -126821849, -1014822548
    .word -57599709, -460910197
    .word 116401819, 931441951
    .word -126520315, -1012409687
    .word -88202115, -705789229
    .word -119169851, -953591615
    .word 50725340, 405901816
    .word 86901749, 695383761
    .word 68315815, 546659980
    .word -21080194, -168682734
    .word -78777967, -630377634
    .word 117221766, 938003129
    .word 76573097, 612734367
    .word -124590349, -996966188
    .word 133503098, 1068285592
    .word -62117518, -497061495
    .word 62045777, 496487427
    .word 32260862, 258149920
    .word -10571783, -84594917
    .word -98889920, -791312549
    .word 73648196, 589329445
    .word 35924353, 287465005
    .word 9720223, 77780773
    .word 123440080, 987761789
    .word -11695616, -93587776
    .word 83231671, 666015967
    .word 94666956, 757520587
    .word 108115637, 865136308
    .word -18533839, -148306919
    .word 50138453, 401205573
    .word -44942358, -359626662
    .word -75537498, -604447552
    .word -59966873, -479852134
    .word 10720790, 85787264
    .word -23486645, -187939043
    .word -132750946, -1062266907
    .word 128108241, 1025116197
    .word -66505970, -532177684
    .word 22541719, 180377789
    .word -80505160, -644198553
    .word 17079898, 136672551
    .word -10112777, -80921972
    .word -25065602, -200573783
    .word 76925614, 615555192
    .word -36955649, -295717388
    .word -21739535, -173958750
    .word 106542036, 852544426
    .word -67321994, -538707470
    .word 105996489, 848178984
    .word -44547301, -356465434
    .word -101839787, -814917247
    .word -14237844, -113930567
    .word 69075086, 552735631
    .word -34019410, -272221739
    .word -71295013, -570499384
    .word -5905084, -47252208
    .word -40758458, -326147289
    .word 81527994, 652383223
    .word 108965460, 871936552
    .word -131377029, -1051272887
    .word 57538295, 460418765
    .word 91704337, 733813847
    .word 108083129, 864876180
    .word 61644903, 493279652
    .word -82771912, -662336997
    .word -82684352, -661636346
    .word 11101448, 88833271
    .word -23405380, -187288764
    .word 82776351, 662372518
    .word -49504466, -396132439
    .word -98878775, -791223367
    .word 85340443, 682890263
    .word -103143177, -825346914
    .word -107562680, -860711571
    .word -32225581, -257867603
    .word 82934386, 663637106
    .word -33727019, -269882040
    .word -65593170, -524873501
    .word -118841873, -950967150
    .word 5292226, 42348147
    .word 76642651, 613290935
    .word 95434564, 763662950
    .word -85922744, -687549808
    .word -99187435, -793693250
    .word 25800822, 206456980
    .word 23892097, 191183451
    .word -15927889, -127454228
    .word 49057739, 392557750
    .word 52673254, 421488933
    .word 123335450, 986924545
    .word 85021501, 680338104
    .word 5299132, 42403408
    .word -47877183, -383110996
    .word 43575145, 348686287
    .word -26687688, -213553640
    .word 129576773, 1036867322
    .word -57801361, -462523807
    .word -34855849, -278914885
    .word -78607636, -629014654
    .word 34481514, 275919474
    .word 96332896, 770851361
    .word 11100143, 88822829
    .word 124400208, 995444689
    .word -20857483, -166900611
    .word -115957373, -927885515
    .word 95251863, 762200985
    .word -81777479, -654379590
    .word 23606744, 188900069
    .word 89995519, 720139965
    .word -61997323, -496099700
    .word -77337691, -618852613
    .word 119568150, 956778785
    .word 131798756, 1054647526
    .word -7460524, -59698767
    .word 39141691, 313209994
    .word -107527972, -860433840
    .word -112745081, -902180904
    .word -58786546, -470407212
    .word -56700993, -453718713
    .word 95282463, 762445845
    .word -86517113, -692305921
    .word -63483304, -507990451
    .word 74998629, 600135547
    .word 87074609, 696766979
    .word -119480423, -956076798
    .word -29987725, -239960383
    .word 15417588, 123370823
    .word 5829490, 46647308
    .word -70982951, -568002278
    .word 101414187, 811511616
    .word 80159028, 641428820
    .word 68736878, 550029306
    .word 93509205, 748256317
    .word 129101436, 1033063697
    .word -72738487, -582049996
    .word 40550456, 324482866
    .word -97617150, -781127902
    .word -42980173, -343925349
    .word 63350037, 506924055
    .word -62408001, -499385927
    .word -19095174, -152798696
    .word 96828143, 774814305
    .word -3883583, -31076251
    .word -61345534, -490884115
    .word 92760331, 742263862
    .word 67970382, 543895841
    .word 40475021, 323879239
    .word -126188511, -1009754606
    .word -42982065, -343940489
    .word -11500489, -92026379
    .word -99962405, -799894524
    .word 65324949, 522727209
    .word -78462606, -627854130
    .word -68493159, -548079078
    .word 59283803, 474386239
    .word 14568946, 116580029
    .word -72052889, -576563873
    .word -113948404, -911809838
    .word 108810259, 870694641
    .word -131491239, -1052186790
    .word 102065274, 816721584
    .word -66310724, -530615335
    .word 29871855, 239033197
    .word -77981460, -624004022
    .word -105446074, -843774589
    .word 53222994, 425887927
    .word -69161747, -553429088
    .word -84058929, -672635647
    .word -25574347, -204644737
    .word -126063290, -1008752594
    .word -91898237, -735365426
    .word -78049958, -624552140
    .word -46529833, -372329563
    .word -30930936, -247507914
    .word -104174682, -833600969
    .word -68559335, -548608616
    .word 112472991, 900003652
    .word 74093574, 592893339
    .word -27692847, -221596876
    .word -66298746, -530519487
    .word 33383981, 267137066
    .word 6010959, 48099415
    .word -42733001, -341947490
    .word -114486793, -916118002
    .word -78852289, -630972356
    .word 134100899, 1073069168
    .word -130557622, -1044716030
    .word 99693395, 797741918
    .word 3179002, 25438226
    .word 92650808, 741387464
    .word 66148505, 529317266
    .word 73081523, 584794954
    .word -29274521, -234253358
    .word 1562592, 12503789
    .word 101483624, 812067248
    .word -110403916, -883447010
    .word 75074761, 600744752
    .word 43078133, 344709220
    .word 28824907, 230655568
    .word -1698059, -13587789
    .word -88552238, -708590897
    .word -83725194, -669965115
    .word -37011073, -296160888
    .word -56094099, -448862376
    .word 124730815, 998090191
    .word 97007849, 776252304
    .word 113201512, 905833243
    .word -68267735, -546275246
    .word 67307067, 538588025
    .word 49286409, 394387557
    .word 97765534, 782315264
    .word -98085790, -784877938
    .word -131414476, -1051572536
    .word 1613379, 12910184
    .word 47994339, 384048472
    .word -50986641, -407992734
    .word -70582130, -564794927
    .word 9810331, 78501813
    .word 34339674, 274784477
    .word -42719459, -341839128
    .word 92744225, 742134983
    .word -74454717, -595783189
    .word 118518376, 948378542
    .word 117274103, 938421927
    .word -111341228, -890947337
    .word -69584498, -556811922
    .word 91452641, 731799787
    .word -24688427, -197555647
    .word -48587502, -388794935
    .word -36946189, -295641689
    .word 84143174, 673309772
    .word 25944135, 207603764
    .word 47317233, 378630302
    .word -91029450, -728413433
    .word 10130658, 81065055
    .word 100123291, 801181926
    .word 108349160, 867004948
    .word -35918322, -287416745
    .word -67012048, -536227297
    .word 95560742, 764672621
    .word -100099056, -800987999
    .word -71847431, -574919807
    .word -86730411, -694012722
    .word 17861009, 142922965
    .word -133782759, -1070523426
    .word -26067051, -208587332
    .word 122008382, 976305408
    .word -10003248, -80045526
    .word 121675103, 973638525
    .word 12097645, 96804794
    .word 18203709, 145665234
    .word 81506359, 652210101
    .word 72061017, 576628912
    .word -16128104, -129056339
    .word -13860432, -110910533
    .word 32087335, 256761365
    .word -99093252, -792939602
    .word -131023241, -1048441891
    .word -18729522, -149872765
    .word -45686070, -365577811
    .word 18186460, 145527209
    .word -25853611, -206879395
    .word -18399308, -147230408
    .word -27056737, -216506753
    .word 76707105, 613806693
    .word 47879495, 383129496
    .word -22463657, -179753140
    .word -44301230, -354496386
    .word -35289455, -282384580
    .word 112003761, 896248895
    .word -41086336, -328770953
    .word 126945619, 1015812949
    .word 118939950, 951751958
    .word -39269267, -314230851
    .word -98142515, -785331848
    .word 78649100, 629346447
    .word -105312654, -842706968
    .word -21116414, -168972564
    .word -19493867, -155989019
    .word 59284831, 474394465
    .word -114407843, -915486248
    .word 43104106, 344917055
    .word -90597117, -724953924
    .word -64884498, -519202741
    .word -99790517, -798519084
    .word 17231623, 137886647
    .word 33479018, 267897548
    .word 79852752, 638978014
    .word -109254766, -874251565
    .word 31267878, 250204108
    .word -7055647, -56458960
    .word -42355602, -338927561
    .word 71274504, 570335272
    .word 60072008, 480693419
    .word 13250338, 106028589
    .word -61040039, -488439558
    .word -75324254, -602741183
    .word -103731033, -830050910
    .word -27244461, -218008912
    .word 62844488, 502878675
    .word -94135184, -753265372
    .word -61664240, -493434386
    .word -2795054, -22365892
    .word -66242139, -530066521
    .word -74680748, -597591878
    .word -58483920, -467985613
    .word -12328961, -98655774
    .word -100457939, -803859764
    .word 125976015, 1008054223
    .word -95861179, -767076704
    .word 58071669, 464686799
    .word -82155735, -657406377
    .word 71460019, 571819754
    .word 125267062, 1002381214
    .word 75673633, 605536898
    .word 79136411, 633245887
    .word 84893967, 679317582
    .word 8950678, 71622910
    .word -39153512, -313304585
    .word -129490303, -1036175393
    .word 124918999, 999596030
    .word -50222736, -401880002
    .word -68136911, -545228398
    .word 89982925, 720039188
    .word 84873119, 679150758
    .word -73698550, -589732375
    .word 9446767, 75592591
    .word -113309038, -906693661
    .word -6323336, -50599041
    .word 109902969, 879438455
    .word -59208162, -473780963
    .word -109479656, -876051124
    .word 39264098, 314189489
    .word 42585458, 340766858
    .word -96142103, -769324645
    .word 58644800, 469272967
    .word 41084242, 328754197
    .word 18298478, 146423571
    .word 123185272, 985722827
    .word 102915173, 823522436
    .word 46265048, 370210766
    .word -102496964, -820175947
    .word 106338196, 850913307
    .word 71598752, 572929889
    .word 95727610, 766007891
    .word -93740850, -750109930
    .word -106640438, -853331834
    .word 34256894, 274122075
    .word -83571649, -668736455
    .word -47375162, -379093847
    .word -63703579, -509753082
    .word -92160417, -737463378
    .word -91114882, -729097055
    .word 55567611, 444649443
    .word -21713495, -173750379
    .word -4839268, -38723598
    .word -87759933, -702250909
    .word -85678851, -685598188
    .word -37667151, -301410793
    .word 40158424, 321345844
    .word -4690923, -37536548
    .word -97318594, -778738871
    .word -78488715, -628063053
    .word -13458851, -107697101
    .word 47713731, 381803060
    .word 67620310, 541094581
    .word -34119889, -273025768
    .word -85252512, -682186643
    .word 33165861, 265391680
    .word 93469550, 747939000
    .word -119707826, -957896466
    .word -67225153, -537932553
    .word 7802111, 62432130
    .word 130696933, 1045830790
    .word -123954975, -991881955
    .word -56155754, -449355736
    .word -120670867, -965602675
    .word -103234978, -826081501
    .word -117496916, -940204867
    .word 100229847, 802034582
    .word 102579498, 820836380
    .word -103019692, -824358792
    .word 47751177, 382102701
    .word 99392088, 795330874
    .word -119224607, -954029770
    .word 48471700, 387868293
    .word 6576175, 52622247
    .word -12196542, -97596163
    .word 69574326, 556730526
    .word 49675259, 397499116
    .word -96648403, -773376034
    .word -131304314, -1050691024
    .word -128164980, -1025570220
    .word -61574386, -492715378
    .word -54284329, -434380680
    .word -75073484, -600734533
    .word -62061822, -496615818
    .word -43194148, -345637567
    .word -104784816, -838483233
    .word 9842125, 78756227
    .word -115504656, -924262895
    .word -101003336, -808224005
    .word 14542514, 116368522
    .word -35754446, -286105417
    .word 133035932, 1064547351
    .word 26344019, 210803617
    .word -132703565, -1061887766
    .word -69773246, -558322275
    .word 34809444, 278543555
    .word -34971158, -279837583
    .word -9757140, -78076181
    .word 8411857, 67311289
    .word 73825164, 590745535
    .word 40718170, 325824906
    .word -53818192, -430650674
    .word -58711370, -469805657
    .word -111284191, -890490930
    .word 10143115, 81164735
    .word 133081916, 1064915313
    .word -98861208, -791082797
    .word 90670588, 725541836
    .word -110201077, -881823902
    .word -87844233, -702925474
    .word -72621624, -581114864
    .word -66112528, -529029380
    .word -97439895, -779709516
    .word -83853696, -670993382
    .word -65413984, -523439663
    .word 51997749, 416083573
    .word 107197955, 857793059
    .word 21625356, 173045095
    .word -118377542, -947251595
    .word -122985686, -984125749
    .word 64764693, 518244066
    .word -2419351, -19359534
    .word -51974898, -415900721
    .word 47600907, 380900248
    .word 42156432, 337333812
    .word -120936039, -967724569
    .word 77389872, 619270163
    .word -49823188, -398682837
    .word -44144526, -353242448
    .word 37051834, 296487055
    .word -87088032, -696874389
    .word 102773617, 822389712
    .word 57455860, 459759124
    .word 64217206, 513863101
    .word 128003797, 1024280441
    .word -39593842, -316828085
    .word 19223387, 153824650
    .word -71064168, -568652173
    .word -28242170, -225992533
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
    .word 28242170, 225992533
    .word -28242170, -225992533
    .word 110403916, 883447010
    .word -110403916, -883447010
    .word -89982925, -720039188
    .word 89982925, 720039188
    .word 23405380, 187288764
    .word -23405380, -187288764
    .word 12196542, 97596163
    .word -12196542, -97596163
    .word -68736878, -550029306
    .word 68736878, 550029306
    .word 45686070, 365577811
    .word -45686070, -365577811
    .word 126520315, 1012409687
    .word -126520315, -1012409687
    .word 98861208, 791082797
    .word -98861208, -791082797
    .word 77981460, 624004022
    .word -77981460, -624004022
    .word 42355602, 338927561
    .word -42355602, -338927561
    .word 132750946, 1062266907
    .word -132750946, -1062266907
    .word 4839268, 38723598
    .word -4839268, -38723598
    .word -34481514, -275919474
    .word 34481514, 275919474
    .word 24688427, 197555647
    .word -24688427, -197555647
    .word 48631162, 389144300
    .word -48631162, -389144300
    .word 51974898, 415900721
    .word -51974898, -415900721
    .word 66298746, 530519487
    .word -66298746, -530519487
    .word 100457939, 803859764
    .word -100457939, -803859764
    .word 14237844, 113930567
    .word -14237844, -113930567
    .word 67225153, 537932553
    .word -67225153, -537932553
    .word 107527972, 860433840
    .word -107527972, -860433840
    .word -17861009, -142922965
    .word 17861009, 142922965
    .word -133492414, -1068200099
    .word 133492414, 1068200099
    .word 35754446, 286105417
    .word -35754446, -286105417
    .word 126188511, 1009754606
    .word -126188511, -1009754606
    .word -78649100, -629346447
    .word 78649100, 629346447
    .word 98889920, 791312549
    .word -98889920, -791312549
    .word -102915173, -823522436
    .word 102915173, 823522436
    .word 99187435, 793693250
    .word -99187435, -793693250
    .word 98085790, 784877938
    .word -98085790, -784877938
    .word 132483080, 1060123455
    .word -132483080, -1060123455
    .word 87088032, 696874389
    .word -87088032, -696874389
    .word -99693395, -797741918
    .word 99693395, 797741918
    .word -79136411, -633245887
    .word 79136411, 633245887
    .word 131377029, 1051272887
    .word -131377029, -1051272887
    .word -100229847, -802034582
    .word 100229847, 802034582
    .word -87074609, -696766979
    .word 87074609, 696766979
    .word -81506359, -652210101
    .word 81506359, 652210101
    .word 57574719, 460710228
    .word -57574719, -460710228
    .word -8411857, -67311289
    .word 8411857, 67311289
    .word -14568946, -116580029
    .word 14568946, 116580029
    .word 64884498, 519202741
    .word -64884498, -519202741
    .word -108115637, -865136308
    .word 108115637, 865136308
    .word -34256894, -274122075
    .word 34256894, 274122075
    .word -5299132, -42403408
    .word 5299132, 42403408
    .word 42719459, 341839128
    .word -42719459, -341839128
    .word -43783325, -350352134
    .word 43783325, 350352134
    .word 65413984, 523439663
    .word -65413984, -523439663
    .word 78049958, 624552140
    .word -78049958, -624552140
    .word -62844488, -502878675
    .word 62844488, 502878675
    .word -76925614, -615555192
    .word 76925614, 615555192
    .word 13458851, 107697101
    .word -13458851, -107697101
    .word -23606744, -188900069
    .word 23606744, 188900069
    .word -100123291, -801181926
    .word 100123291, 801181926
    .word 85667364, 685506269
    .word -85667364, -685506269
    .word 75073484, 600734533
    .word -75073484, -600734533
    .word 62408001, 499385927
    .word -62408001, -499385927
    .word 44301230, 354496386
    .word -44301230, -354496386
    .word -117221766, -938003129
    .word 117221766, 938003129
    .word 109479656, 876051124
    .word -109479656, -876051124
    .word -82934386, -663637106
    .word 82934386, 663637106
    .word 56094099, 448862376
    .word -56094099, -448862376
    .word 63079505, 504759270
    .word -63079505, -504759270
    .word -128003797, -1024280441
    .word 128003797, 1024280441
    .word -73081523, -584794954
    .word 73081523, 584794954
    .word 129490303, 1036175393
    .word -129490303, -1036175393
    .word -61644903, -493279652
    .word 61644903, 493279652
    .word -99392088, -795330874
    .word 99392088, 795330874
    .word -5829490, -46647308
    .word 5829490, 46647308
    .word -32087335, -256761365
    .word 32087335, 256761365
    .word -56246211, -450079569
    .word 56246211, 450079569
    .word 58711370, 469805657
    .word -58711370, -469805657
    .word 131491239, 1052186790
    .word -131491239, -1052186790
    .word -79852752, -638978014
    .word 79852752, 638978014
    .word 75537498, 604447552
    .word -75537498, -604447552
    .word 92160417, 737463378
    .word -92160417, -737463378
    .word -129576773, -1036867322
    .word 129576773, 1036867322
    .word -117274103, -938421927
    .word 117274103, 938421927
    .word -60548134, -484503357
    .word 60548134, 484503357
    .word 118377542, 947251595
    .word -118377542, -947251595
    .word 68559335, 548608616
    .word -68559335, -548608616
    .word 66242139, 530066521
    .word -66242139, -530066521
    .word 67321994, 538707470
    .word -67321994, -538707470
    .word 85252512, 682186643
    .word -85252512, -682186643
    .word -119568150, -956778785
    .word 119568150, 956778785
    .word -95560742, -764672621
    .word 95560742, 764672621
    .word -119979522, -960070565
    .word 119979522, 960070565
    .word -9842125, -78756227
    .word 9842125, 78756227
    .word 61345534, 490884115
    .word -61345534, -490884115
    .word -126945619, -1015812949
    .word 126945619, 1015812949
    .word 62117518, 497061495
    .word -62117518, -497061495
    .word -58644800, -469272967
    .word 58644800, 469272967
    .word -5292226, -42348147
    .word 5292226, 42348147
    .word 68267735, 546275246
    .word -68267735, -546275246
    .word -57635675, -461197995
    .word 57635675, 461197995
    .word -77389872, -619270163
    .word 77389872, 619270163
    .word 114486793, 916118002
    .word -114486793, -916118002
    .word 82155735, 657406377
    .word -82155735, -657406377
    .word 5905084, 47252208
    .word -5905084, -47252208
    .word 56155754, 449355736
    .word -56155754, -449355736
    .word -95282463, -762445845
    .word 95282463, 762445845
    .word 10003248, 80045526
    .word -10003248, -80045526
    .word -94612904, -757088065
    .word 94612904, 757088065
    .word 69773246, 558322275
    .word -69773246, -558322275
    .word -65324949, -522727209
    .word 65324949, 522727209
    .word -59284831, -474394465
    .word 59284831, 474394465
    .word -123440080, -987761789
    .word 123440080, 987761789
    .word -71598752, -572929889
    .word 71598752, 572929889
    .word -49057739, -392557750
    .word 49057739, 392557750
    .word 50986641, 407992734
    .word -50986641, -407992734
    .word -55609416, -444983965
    .word 55609416, 444983965
    .word 72621624, 581114864
    .word -72621624, -581114864
    .word 84058929, 672635647
    .word -84058929, -672635647
    .word 61040039, 488439558
    .word -61040039, -488439558
    .word 80505160, 644198553
    .word -80505160, -644198553
    .word -40158424, -321345844
    .word 40158424, 321345844
    .word 20857483, 166900611
    .word -20857483, -166900611
    .word -25944135, -207603764
    .word 25944135, 207603764
    .word 16985430, 135916622
    .word -16985430, -135916622
    .word 131304314, 1050691024
    .word -131304314, -1050691024
    .word -40550456, -324482866
    .word 40550456, 324482866
    .word 27056737, 216506753
    .word -27056737, -216506753
    .word -86901749, -695383761
    .word 86901749, 695383761
    .word 113309038, 906693661
    .word -113309038, -906693661
    .word -85340443, -682890263
    .word 85340443, 682890263
    .word 1698059, 13587789
    .word -1698059, -13587789
    .word -25345558, -202813978
    .word 25345558, 202813978
    .word -19223387, -153824650
    .word 19223387, 153824650
    .word -1562592, -12503789
    .word 1562592, 12503789
    .word 50222736, 401880002
    .word -50222736, -401880002
    .word 82684352, 661636346
    .word -82684352, -661636346
    .word -48471700, -387868293
    .word 48471700, 387868293
    .word -101414187, -811511616
    .word 101414187, 811511616
    .word 131023241, 1048441891
    .word -131023241, -1048441891
    .word 57599709, 460910197
    .word -57599709, -460910197
    .word -10143115, -81164735
    .word 10143115, 81164735
    .word 66310724, 530615335
    .word -66310724, -530615335
    .word -31267878, -250204108
    .word 31267878, 250204108
    .word -10720790, -85787264
    .word 10720790, 85787264
    .word -55567611, -444649443
    .word 55567611, 444649443
    .word 34855849, 278914885
    .word -34855849, -278914885
    .word 69584498, 556811922
    .word -69584498, -556811922
    .word -54534442, -436382073
    .word 54534442, 436382073
    .word -64764693, -518244066
    .word 64764693, 518244066
    .word -74093574, -592893339
    .word 74093574, 592893339
    .word 58483920, 467985613
    .word -58483920, -467985613
    .word 44547301, 356465434
    .word -44547301, -356465434
    .word -93469550, -747939000
    .word 93469550, 747939000
    .word 7460524, 59698767
    .word -7460524, -59698767
    .word 71847431, 574919807
    .word -71847431, -574919807
    .word -45508694, -364158457
    .word 45508694, 364158457
    .word 101003336, 808224005
    .word -101003336, -808224005
    .word -67970382, -543895841
    .word 67970382, 543895841
    .word 39269267, 314230851
    .word -39269267, -314230851
    .word -32260862, -258149920
    .word 32260862, 258149920
    .word -18298478, -146423571
    .word 18298478, 146423571
    .word -95434564, -763662950
    .word 95434564, 763662950
    .word -49286409, -394387557
    .word 49286409, 394387557
    .word 61720173, 493881959
    .word -61720173, -493881959
    .word 44144526, 353242448
    .word -44144526, -353242448
    .word -134100899, -1073069168
    .word 134100899, 1073069168
    .word -125267062, -1002381214
    .word 125267062, 1002381214
    .word -81527994, -652383223
    .word 81527994, 652383223
    .word 103234978, 826081501
    .word -103234978, -826081501
    .word 63483304, 507990451
    .word -63483304, -507990451
    .word -12097645, -96804794
    .word 12097645, 96804794
    .word 122332647, 978900162
    .word -122332647, -978900162
    .word 34971158, 279837583
    .word -34971158, -279837583
    .word 68493159, 548079078
    .word -68493159, -548079078
    .word -43104106, -344917055
    .word 43104106, 344917055
    .word -83231671, -666015967
    .word 83231671, 666015967
    .word 93740850, 750109930
    .word -93740850, -750109930
    .word -123335450, -986924545
    .word 123335450, 986924545
    .word -9810331, -78501813
    .word 9810331, 78501813
    .word 16471674, 131805571
    .word -16471674, -131805571
    .word 97439895, 779709516
    .word -97439895, -779709516
    .word 126063290, 1008752594
    .word -126063290, -1008752594
    .word 103731033, 830050910
    .word -103731033, -830050910
    .word 10112777, 80921972
    .word -10112777, -80921972
    .word 97318594, 778738871
    .word -97318594, -778738871
    .word -95251863, -762200985
    .word 95251863, 762200985
    .word 91029450, 728413433
    .word -91029450, -728413433
    .word 72041134, 576469810
    .word -72041134, -576469810
    .word 61574386, 492715378
    .word -61574386, -492715378
    .word 42980173, 343925349
    .word -42980173, -343925349
    .word -47879495, -383129496
    .word 47879495, 383129496
    .word 21080194, 168682734
    .word -21080194, -168682734
    .word -109902969, -879438455
    .word 109902969, 879438455
    .word 107562680, 860711571
    .word -107562680, -860711571
    .word 83725194, 669965115
    .word -83725194, -669965115
    .word -13083849, -104696352
    .word 13083849, 104696352
    .word -57455860, -459759124
    .word 57455860, 459759124
    .word -92650808, -741387464
    .word 92650808, 741387464
    .word -8950678, -71622910
    .word 8950678, 71622910
    .word -91704337, -733813847
    .word 91704337, 733813847
    .word 103019692, 824358792
    .word -103019692, -824358792
    .word 29987725, 239960383
    .word -29987725, -239960383
    .word 16128104, 129056339
    .word -16128104, -129056339
    .word -124400051, -995443432
    .word 124400051, 995443432
    .word -40718170, -325824906
    .word 40718170, 325824906
    .word 113948404, 911809838
    .word -113948404, -911809838
    .word -17231623, -137886647
    .word 17231623, 137886647
    .word -50138453, -401205573
    .word 50138453, 401205573
    .word 47375162, 379093847
    .word -47375162, -379093847
    .word -43575145, -348686287
    .word 43575145, 348686287
    .word 74454717, 595783189
    .word -74454717, -595783189
    .word 87202272, 697788532
    .word -87202272, -697788532
    .word -107197955, -857793059
    .word 107197955, 857793059
    .word 30930936, 247507914
    .word -30930936, -247507914
    .word 61664240, 493434386
    .word -61664240, -493434386
    .word 21739535, 173958750
    .word -21739535, -173958750
    .word -67620310, -541094581
    .word 67620310, 541094581
    .word 61997323, 496099700
    .word -61997323, -496099700
    .word 35918322, 287416745
    .word -35918322, -287416745
    .word 56943278, 455657467
    .word -56943278, -455657467
    .word 43194148, 345637567
    .word -43194148, -345637567
    .word -96828143, -774814305
    .word 96828143, 774814305
    .word -112003761, -896248895
    .word 112003761, 896248895
    .word 124590349, 996966188
    .word -124590349, -996966188
    .word -42585458, -340766858
    .word 42585458, 340766858
    .word 65593170, 524873501
    .word -65593170, -524873501
    .word -97007849, -776252304
    .word 97007849, 776252304
    .word 117507527, 940289775
    .word -117507527, -940289775
    .word -42156432, -337333812
    .word 42156432, 337333812
    .word -6010959, -48099415
    .word 6010959, 48099415
    .word 95861179, 767076704
    .word -95861179, -767076704
    .word 34019410, 272221739
    .word -34019410, -272221739
    .word -130696933, -1045830790
    .word 130696933, 1045830790
    .word 58786546, 470407212
    .word -58786546, -470407212
    .word 26067051, 208587332
    .word -26067051, -208587332
    .word -6574921, -52612213
    .word 6574921, 52612213
    .word -26344019, -210803617
    .word 26344019, 210803617
    .word 11500489, 92026379
    .word -11500489, -92026379
    .word 21116414, 168972564
    .word -21116414, -168972564
    .word -35924353, -287465005
    .word 35924353, 287465005
    .word 102496964, 820175947
    .word -102496964, -820175947
    .word -23892097, -191183451
    .word 23892097, 191183451
    .word -1613379, -12910184
    .word 1613379, 12910184
    .word 109642647, 877355371
    .word -109642647, -877355371
    .word 110201077, 881823902
    .word -110201077, -881823902
    .word -53222994, -425887927
    .word 53222994, 425887927
    .word -60072008, -480693419
    .word 60072008, 480693419
    .word 66505970, 532177684
    .word -66505970, -532177684
    .word 85678851, 685598188
    .word -85678851, -685598188
    .word -11100143, -88822829
    .word 11100143, 88822829
    .word 36946189, 295641689
    .word -36946189, -295641689
    .word 6292910, 50355574
    .word -6292910, -50355574
    .word -49675259, -397499116
    .word 49675259, 397499116
    .word -129101436, -1033063697
    .word 129101436, 1033063697
    .word 25853611, 206879395
    .word -25853611, -206879395
    .word 119169851, 953591615
    .word -119169851, -953591615
    .word 73698550, 589732375
    .word -73698550, -589732375
    .word 49504466, 396132439
    .word -49504466, -396132439
    .word -43078133, -344709220
    .word 43078133, 344709220
    .word -24153138, -193272289
    .word 24153138, 193272289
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
.Lwntt_f0_layers_256:
    .word 1, 8
    .word 39593842, 316828085
    .word 1, 8
    .word 71064168, 568652173
    .word -75074761, -600744752
    .word -101483624, -812067248
    .word -102773617, -822389712
    .word 49823188, 398682837
    .word 39593842, 316828085
    .word -64217206, -513863101
    .word 29274521, 234253358
    .word -66148505, -529317266
    .word -47600907, -380900248
    .word 122985686, 984125749
    .word -102773617, -822389712
    .word -37051834, -296487055
    .word -3179002, -25438226
    .word 130557622, 1044716030
    .word -51997749, -416083573
    .word 66112528, 529029380
    .word 49823188, 398682837
    .word 120936039, 967724569
    .word 78852289, 630972356
    .word 42733001, 341947490
    .word -90670588, -725541836
    .word 111284191, 890490930
    .word -47600907, -380900248
    .word 2419351, 19359534
    .word -33383981, -267137066
    .word 27692847, 221596876
    .word -73825164, -590745535
    .word -34809444, -278543555
    .word 122985686, 984125749
    .word -21625356, -173045095
    .word -112472991, -900003652
    .word 104174682, 833600969
    .word -133035932, -1064547351
    .word 115504656, 924262895
    .word -51997749, -416083573
    .word 83853696, 670993382
    .word 46529833, 372329563
    .word 91898237, 735365426
    .word 62061822, 496615818
    .word 128164980, 1025570220
    .word 66112528, 529029380
    .word 87844233, 702925474
    .word 25574347, 204644737
    .word 69161747, 553429088
    .word -69574326, -556730526
    .word 119224607, 954029770
    .word -90670588, -725541836
    .word -133081916, -1064915313
    .word 105446074, 843774589
    .word -29871855, -239033197
    .word -102579498, -820836380
    .word 120670867, 965602675
    .word 111284191, 890490930
    .word 53818192, 430650674
    .word -102065274, -816721584
    .word -108810259, -870694641
    .word -7802111, -62432130
    .word -33165861, -265391680
    .word -73825164, -590745535
    .word 9757140, 78076181
    .word 72052889, 576563873
    .word -59283803, -474386239
    .word -47713731, -381803060
    .word 4690923, 37536548
    .word -34809444, -278543555
    .word 132703565, 1061887766
    .word 78462606, 627854130
    .word 99962405, 799894524
    .word 87759933, 702250909
    .word 91114882, 729097055
    .word -133035932, -1064547351
    .word -14542514, -116368522
    .word 42982065, 343940489
    .word -40475021, -323879239
    .word 83571649, 668736455
    .word -95727610, -766007891
    .word 115504656, 924262895
    .word 104784816, 838483233
    .word -92760331, -742263862
    .word 3883583, 31076251
    .word -46265048, -370210766
    .word -41084242, -328754197
    .word 62061822, 496615818
    .word 54284329, 434380680
    .word 19095174, 152798696
    .word -63350037, -506924055
    .word -39264098, -314189489
    .word 6323336, 50599041
    .word 128164980, 1025570220
    .word 96648403, 773376034
    .word 97617150, 781127902
    .word 72738487, 582049996
    .word -84873119, -679150758
    .word -124918999, -999596030
    .word -69574326, -556730526
    .word -6576175, -52622247
    .word -93509205, -748256317
    .word -80159028, -641428820
    .word -84893967, -679317582
    .word -71460019, -571819754
    .word 119224607, 954029770
    .word -47751177, -382102701
    .word 70982951, 568002278
    .word -15417588, -123370823
    .word -125976015, -1008054223
    .word 74680748, 597591878
    .word -102579498, -820836380
    .word 117496916, 940204867
    .word 119480423, 956076798
    .word -74998629, -600135547
    .word 94135184, 753265372
    .word 75324254, 602741183
    .word 120670867, 965602675
    .word 123954975, 991881955
    .word 86517113, 692305921
    .word 56700993, 453718713
    .word -71274504, -570335272
    .word 109254766, 874251565
    .word -7802111, -62432130
    .word 119707826, 957896466
    .word 112745081, 902180904
    .word -39141691, -313209994
    .word 99790517, 798519084
    .word 114407843, 915486248
    .word -33165861, -265391680
    .word 34119889, 273025768
    .word -131798756, -1054647526
    .word 77337691, 618852613
    .word 105312654, 842706968
    .word -118939950, -951751958
    .word -47713731, -381803060
    .word 78488715, 628063053
    .word -89995519, -720139965
    .word 81777479, 654379590
    .word 35289455, 282384580
    .word -76707105, -613806693
    .word 4690923, 37536548
    .word 37667151, 301410793
    .word 115957373, 927885515
    .word -124400208, -995444689
    .word -18186460, -145527209
    .word 99093252, 792939602
    .word 87759933, 702250909
    .word 21713495, 173750379
    .word -96332896, -770851361
    .word 78607636, 629014654
    .word -72061017, -576628912
    .word -121675103, -973638525
    .word 91114882, 729097055
    .word 63703579, 509753082
    .word 57801361, 462523807
    .word 26687688, 213553640
    .word 133782759, 1070523426
    .word 100099056, 800987999
    .word 83571649, 668736455
    .word 106640438, 853331834
    .word 47877183, 383110996
    .word -85021501, -680338104
    .word -108349160, -867004948
    .word -47317233, -378630302
    .word -95727610, -766007891
    .word -106338196, -850913307
    .word -52673254, -421488933
    .word 15927889, 127454228
    .word 48587502, 388794935
    .word 111341228, 890947337
    .word -46265048, -370210766
    .word -123185272, -985722827
    .word -25800822, -206456980
    .word 85922744, 687549808
    .word -92744225, -742134983
    .word 70582130, 564794927
    .word -41084242, -328754197
    .word 96142103, 769324645
    .word -76642651, -613290935
    .word 118841873, 950967150
    .word 131414476, 1051572536
    .word -67307067, -538588025
    .word -39264098, -314189489
    .word 59208162, 473780963
    .word 33727019, 269882040
    .word 32225581, 257867603
    .word -124730815, -998090191
    .word 88552238, 708590897
    .word 6323336, 50599041
    .word -9446767, -75592591
    .word 103143177, 825346914
    .word 98878775, 791223367
    .word -75074761, -600744752
    .word 29274521, 234253358
    .word -84873119, -679150758
    .word 68136911, 545228398
    .word -82776351, -662372518
    .word -11101448, -88833271
    .word -3179002, -25438226
    .word 78852289, 630972356
    .word -124918999, -999596030
    .word 39153512, 313304585
    .word 82771912, 662336997
    .word -108083129, -864876180
    .word -33383981, -267137066
    .word -112472991, -900003652
    .word -84893967, -679317582
    .word -75673633, -605536898
    .word -57538295, -460418765
    .word -108965460, -871936552
    .word 46529833, 372329563
    .word 25574347, 204644737
    .word -71460019, -571819754
    .word -58071669, -464686799
    .word 40758458, 326147289
    .word 71295013, 570499384
    .word 105446074, 843774589
    .word -102065274, -816721584
    .word -125976015, -1008054223
    .word 12328961, 98655774
    .word -69075086, -552735631
    .word 101839787, 814917247
    .word 72052889, 576563873
    .word 78462606, 627854130
    .word 74680748, 597591878
    .word 2795054, 22365892
    .word -105996489, -848178984
    .word -106542036, -852544426
    .word 42982065, 343940489
    .word -92760331, -742263862
    .word 94135184, 753265372
    .word 27244461, 218008912
    .word 36955649, 295717388
    .word 25065602, 200573783
    .word 19095174, 152798696
    .word 97617150, 781127902
    .word 75324254, 602741183
    .word -13250338, -106028589
    .word -17079898, -136672551
    .word -22541719, -180377789
    .word -93509205, -748256317
    .word 70982951, 568002278
    .word -71274504, -570335272
    .word 7055647, 56458960
    .word -128108241, -1025116197
    .word 23486645, 187939043
    .word 119480423, 956076798
    .word 86517113, 692305921
    .word 109254766, 874251565
    .word -33479018, -267897548
    .word 59966873, 479852134
    .word 44942358, 359626662
    .word 112745081, 902180904
    .word -131798756, -1054647526
    .word 99790517, 798519084
    .word 90597117, 724953924
    .word 18533839, 148306919
    .word -94666956, -757520587
    .word -89995519, -720139965
    .word 115957373, 927885515
    .word 114407843, 915486248
    .word 19493867, 155989019
    .word 11695616, 93587776
    .word -9720223, -77780773
    .word -96332896, -770851361
    .word 57801361, 462523807
    .word 105312654, 842706968
    .word 98142515, 785331848
    .word -73648196, -589329445
    .word 10571783, 84594917
    .word 47877183, 383110996
    .word -52673254, -421488933
    .word -118939950, -951751958
    .word 41086336, 328770953
    .word -62045777, -496487427
    .word -133503098, -1068285592
    .word -25800822, -206456980
    .word -76642651, -613290935
    .word 35289455, 282384580
    .word 22463657, 179753140
    .word -76573097, -612734367
    .word 78777967, 630377634
    .word 33727019, 269882040
    .word 103143177, 825346914
    .word -76707105, -613806693
    .word 18399308, 147230408
    .word -68315815, -546659980
    .word -50725340, -405901816
    .word -82776351, -662372518
    .word 82771912, 662336997
    .word -18186460, -145527209
    .word 18729522, 149872765
    .word 88202115, 705789229
    .word -116401819, -931441951
    .word -57538295, -460418765
    .word 40758458, 326147289
    .word 99093252, 792939602
    .word 13860432, 110910533
    .word 126821849, 1014822548
    .word 55721255, 445878895
    .word -69075086, -552735631
    .word -105996489, -848178984
    .word -72061017, -576628912
    .word -18203709, -145665234
    .word 129001811, 1032266502
    .word -100484142, -804069439
    .word 36955649, 295717388
    .word -17079898, -136672551
    .word -121675103, -973638525
    .word -122008382, -976305408
    .word 66003795, 528159303
    .word -25569479, -204605784
    .word -128108241, -1025116197
    .word 59966873, 479852134
    .word 133782759, 1070523426
    .word 86730411, 694012722
    .word -57620092, -461073301
    .word -52226496, -417913996
    .word 18533839, 148306919
    .word 11695616, 93587776
    .word 100099056, 800987999
    .word 67012048, 536227297
    .word 71471012, 571907720
    .word 41630462, 333125024
    .word -73648196, -589329445
    .word -62045777, -496487427
    .word -108349160, -867004948
    .word -10130658, -81065055
    .word 85069259, 680720261
    .word 129187632, 1033753433
    .word -76573097, -612734367
    .word -68315815, -546659980
    .word -47317233, -378630302
    .word -84143174, -673309772
    .word -27685019, -221534237
    .word 71933862, 575611424
    .word 88202115, 705789229
    .word 126821849, 1014822548
    .word 48587502, 388794935
    .word -91452641, -731799787
    .word -130838261, -1046961690
    .word -81956368, -655811052
    .word 129001811, 1032266502
    .word 66003795, 528159303
    .word 111341228, 890947337
    .word -118518376, -948378542
    .word -30748955, -246051710
    .word 40553702, 324508841
    .word -57620092, -461073301
    .word 71471012, 571907720
    .word -92744225, -742134983
    .word -34339674, -274784477
    .word 5258704, 42079905
    .word 41155851, 329327209
    .word 85069259, 680720261
    .word -27685019, -221534237
    .word 70582130, 564794927
    .word -47994339, -384048472
    .word -92577793, -740803201
    .word -13519489, -108182323
    .word -130838261, -1046961690
    .word -30748955, -246051710
    .word 131414476, 1051572536
    .word -97765534, -782315264
    .word -70516281, -564268007
    .word -13919506, -111383241
    .word 5258704, 42079905
    .word -92577793, -740803201
    .word -67307067, -538588025
    .word -113201512, -905833243
    .word -130295133, -1042615605
    .word -104557084, -836660932
    .word -70516281, -564268007
    .word -130295133, -1042615605
    .word -124730815, -998090191
    .word 37011073, 296160888
    .word 11699091, 93615583
    .word 37936257, 303564167
    .word 11699091, 93615583
    .word 109553202, 876639636
    .word 88552238, 708590897
    .word -28824907, -230655568
    .word 109553202, 876639636
    .word -128814716, -1030769377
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
    .word 106710581, 106710581, 106710581, 106710581
    .word 1707838362, 1707838362, 1707838362, 1707838362
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -96135585, -96135585, -96135585, -96135585
    .word 121672807, 121672807, 121672807, 121672807
    .word 1947299747, 1947299747, 1947299747, 1947299747
    .word 6505058, 6505058, 6505058, 6505058
.Lwntt_f1_1024:
    .word 1, 8
    .word -88883151, -711260559
    .word 4134539, 33085399
    .word -59623995, -477123004
    .word 38966950, 311821243
    .word -111680447, -893689032
    .word -52795642, -422481172
    .word 52684402, 421591008
    .word 57851291, 462937476
    .word -11966145, -95755460
    .word 25037710, 200356709
    .word -129908902, -1039556735
    .word -75049144, -600558098
    .word -34173941, -273466637
    .word -95266637, -762342477
    .word 31917217, 255407885
    .word 7876743, 63031256
    .word 123648148, 989456943
    .word -68134589, -545226461
    .word 69885688, 559239102
    .word 95419867, 763568654
    .word 28963532, 231771913
    .word -74507942, -596227292
    .word 66661807, 533440968
    .word -74587161, -596861219
    .word 25955374, 207700038
    .word 61038907, 488445410
    .word -55576850, -444736949
    .word 103195544, 825791159
    .word 76634100, 613241229
    .word 103612677, 829129140
    .word 32601470, 260883413
    .word -4562919, -36513381
    .word 125015397, 1000397940
    .word -5372370, -42990768
    .word -25622486, -205036202
    .word 27021900, 216234590
    .word -33312559, -266573688
    .word 86195465, 689753164
    .word 20884556, 167122349
    .word 39511673, 316180224
    .word -58643356, -469275737
    .word 34062287, 272573159
    .word -30491758, -244001080
    .word -87560843, -700679189
    .word 249684, 1998021
    .word 9228829, 73850915
    .word -59335787, -474816707
    .word -59013034, -472233973
    .word -30541095, -244395884
    .word 109808184, 878706813
    .word -30586919, -244762577
    .word -103003154, -824251616
    .word -28321381, -226633294
    .word -83819223, -670738005
    .word 29106585, 232916652
    .word -97187925, -777717003
    .word 55618658, 445071505
    .word -125111089, -1001163686
    .word -44781064, -358346934
    .word -51494956, -412072826
    .word -126412629, -1011578867
    .word 94157614, 753467855
    .word -129995108, -1040246572
    .word -78220446, -625935484
    .word -71866863, -575092856
    .word -81349204, -650972424
    .word -69212590, -553852838
    .word 55462950, 443825499
    .word 9838560, 78730104
    .word -25791805, -206391126
    .word -92496251, -740173300
    .word 66429461, 531581689
    .word 61521619, 492308167
    .word 117346700, 939031509
    .word 88606739, 709048655
    .word 117471452, 940029799
    .word -92327991, -738826850
    .word 118237642, 946161003
    .word -122909538, -983546439
    .word -49536793, -396403218
    .word 53850811, 430924843
    .word -9552730, -76442835
    .word 91264176, 730313992
    .word 2724105, 21798827
    .word -81320166, -650740057
    .word 44958194, 359764363
    .word -111848160, -895031104
    .word 118147258, 945437733
    .word 83452831, 667806064
    .word 82178728, 657610440
    .word -131226887, -1050103512
    .word -19030134, -152282897
    .word 58711218, 469818782
    .word -124234445, -994148607
    .word -97791158, -782544193
    .word -26199714, -209655295
    .word -61566350, -492666113
    .word -64134454, -513216589
    .word -129439467, -1035800223
    .word -55413909, -443433063
    .word 71117396, 569095473
    .word -93748220, -750191804
    .word -126805089, -1014719409
    .word -92106720, -737056196
    .word 12204215, 97660543
    .word -114464630, -915968615
    .word 88786660, 710488419
    .word 115853220, 927080387
    .word -100649360, -805416091
    .word 1188293, 9508956
    .word -100468713, -803970518
    .word -122782605, -982530696
    .word -59093787, -472880175
    .word -52252226, -418132650
    .word 75371193, 603135198
    .word 108101327, 865048205
    .word 8517750, 68160721
    .word -61449564, -491731568
    .word 128232309, 1026140306
    .word -55918284, -447469171
    .word -121511616, -972359991
    .word -12860286, -102910553
    .word 110321296, 882812836
    .word -39566197, -316616536
    .word -20895531, -167210173
    .word -41814363, -334606805
    .word 35210032, 281757642
    .word 73387536, 587261582
    .word -131550195, -1052690686
    .word -95911404, -767502030
    .word 38948355, 311672442
    .word 98985216, 792099282
    .word 85267876, 682330413
    .word -109792801, -878583715
    .word 44084341, 352771618
    .word 102886818, 823320673
    .word 92796018, 742572095
    .word -7691513, -61549009
    .word 42366272, 339023290
    .word 4418993, 35361656
    .word -63884272, -511214583
    .word -104334551, -834905719
    .word 65718623, 525893423
    .word 107506771, 860290451
    .word -40792703, -326431280
    .word -82981608, -664035244
    .word -115473913, -924045097
    .word 114945544, 919816984
    .word -47548096, -380489271
    .word -50214735, -401828244
    .word 738122, 5906598
    .word 51067937, 408655735
    .word -15386430, -123125257
    .word -69051764, -552565877
    .word -110322862, -882825368
    .word -49156688, -393361543
    .word -13111047, -104917192
    .word 23108841, 184921518
    .word 129020480, 1032447406
    .word 114706887, 917907203
    .word -114248694, -914240652
    .word -20811325, -166536340
    .word 72194341, 577713400
    .word 123038553, 984578843
    .word -113509302, -908323891
    .word 128942751, 1031825403
    .word -59562139, -476628020
    .word 9520717, 76186661
    .word -114363800, -915161753
    .word -59388715, -475240247
    .word -32706276, -261722091
    .word 119749577, 958259806
    .word -45317496, -362639569
    .word -113429154, -907682531
    .word -15747292, -126012946
    .word -111265682, -890370000
    .word -17122240, -137015552
    .word 83304427, 666618506
    .word -86745805, -694157093
    .word 29921580, 239438403
    .word -2604742, -20843661
    .word -134000090, -1072295231
    .word -51199168, -409705872
    .word -102375674, -819230397
    .word 116780293, 934499008
    .word 3878254, 31034556
    .word 10087333, 80720834
    .word -89254573, -714232751
    .word 107028868, 856466176
    .word 115806614, 926707436
    .word -44162698, -353398647
    .word -9414919, -75340044
    .word 118100191, 945061093
    .word 55727567, 445943016
    .word 44085140, 352778012
    .word -67254375, -538182814
    .word -92409798, -739481486
    .word 121124244, 969260164
    .word 46998758, 376093360
    .word -132164132, -1057603532
    .word -114810777, -918738552
    .word 126072923, 1008860472
    .word 130682744, 1045749172
    .word -60782569, -486394142
    .word 105569641, 844789153
    .word -24205183, -193694663
    .word 33287327, 266371776
    .word -85498686, -684177400
    .word 49139977, 393227818
    .word -42722607, -341874753
    .word 121936012, 975756092
    .word 88821917, 710770552
    .word 22507946, 180113037
    .word -49626684, -397122543
    .word -84580165, -676827214
    .word 13596686, 108803371
    .word 31347133, 250845960
    .word -118091437, -944991042
    .word 110182679, 881703596
    .word -79164149, -633487182
    .word 82365050, 659101425
    .word 121332539, 970926981
    .word -129978535, -1040113952
    .word -101151488, -809434219
    .word 17607089, 140895410
    .word -121932161, -975725275
    .word 51729786, 413951982
    .word 66259732, 530223484
    .word -113099766, -905046703
    .word 132098104, 1057075162
    .word 88853504, 711023318
    .word 70826107, 566764520
    .word 124256415, 994324416
    .word -65096108, -520911935
    .word -112604587, -901084183
    .word -4004551, -32045209
    .word 94110444, 753090392
    .word -127054605, -1016716086
    .word -5448093, -43596718
    .word -38942633, -311626654
    .word 125462946, 1003979315
    .word -43267870, -346238056
    .word 29050970, 232471609
    .word -83793240, -670530084
    .word 99233926, 794089508
    .word -14152688, -113252609
    .word 97618090, 781159269
    .word 92708973, 741875543
    .word -42459788, -339771624
    .word 24497606, 196034690
    .word 127586637, 1020973511
    .word -118154191, -945493212
    .word -15096732, -120807036
    .word -32232612, -257931738
    .word -41040167, -328411536
    .word 101426887, 811638016
    .word -1760332, -14086525
    .word 111022075, 888420609
    .word 77145261, 617331641
    .word -124377663, -995294666
    .word 99075374, 792820744
    .word 107729687, 862074269
    .word -102467220, -819962967
    .word 17736730, 141932822
    .word -106591150, -852963470
    .word -129234257, -1034158092
    .word -25195676, -201620784
    .word -39921512, -319459837
    .word -117451873, -939873124
    .word -93434602, -747682170
    .word 55021010, 440289007
    .word 118232583, 946120520
    .word 31055296, 248510623
    .word -33954732, -271712483
    .word 53058120, 424581573
    .word 102518035, 820369598
    .word -87155725, -697437354
    .word 75956628, 607819964
    .word -128512987, -1028386347
    .word -110438365, -883749646
    .word 43490370, 348018545
    .word 119108456, 953129429
    .word 74713728, 597874033
    .word 23951689, 191666154
    .word -70212844, -561857069
    .word -42778835, -342324701
    .word -125090456, -1000998577
    .word 13220339, 105791768
    .word -82581591, -660834229
    .word 90226001, 722006310
    .word 87496880, 700167344
    .word -10491136, -83952146
    .word -130443821, -1043837263
    .word 100397153, 803397881
    .word -108632593, -869299501
    .word -73891695, -591295962
    .word 62205055, 497777157
    .word -3587154, -28705116
    .word -67603627, -540977598
    .word 51202908, 409735800
    .word -88788564, -710503655
    .word 49777014, 398325514
    .word 10977245, 87842086
    .word 5886820, 47107498
    .word -24766883, -198189498
    .word -48497404, -388085822
    .word -53652220, -429335679
    .word 108437464, 867738040
    .word 72441362, 579690110
    .word 133053517, 1064720566
    .word 88070172, 704754940
    .word -21515166, -172168615
    .word -3101961, -24822506
    .word -88798199, -710580756
    .word 96659660, 773489722
    .word -107770128, -862397885
    .word -79383144, -635239623
    .word -33271262, -266243221
    .word 130437880, 1043789722
    .word 86881995, 695246913
    .word -33746267, -270044305
    .word 62563710, 500647185
    .word 31317122, 250605806
    .word 106928693, 855664556
    .word 11651548, 93237992
    .word 128902553, 1031503731
    .word -102718147, -821970934
    .word -74767754, -598306360
    .word -87614489, -701108475
    .word -25432642, -203517033
    .word -125462211, -1003973434
    .word -73947968, -591746270
    .word 57856176, 462976567
    .word 3118742, 24956790
    .word 95131050, 761257483
    .word 47713217, 381810602
    .word 10035745, 80308017
    .word -13762479, -110130080
    .word -106356238, -851083658
    .word 36322876, 290662840
    .word 26532641, 212319442
    .word -96474984, -772011909
    .word -131869663, -1055247132
    .word -127973226, -1024067073
    .word 62473241, 499923234
    .word 10257185, 82080024
    .word -112791601, -902580706
    .word 64102303, 512959311
    .word 27575147, 220661782
    .word -35093625, -280826130
    .word -7884398, -63092513
    .word -20110258, -160926263
    .word 84922566, 679567174
    .word -131504992, -1052328963
    .word 30820531, 246631987
    .word -115610341, -925136821
    .word 72383578, 579227711
    .word -18080430, -144683178
    .word 19807406, 158502781
    .word 63535012, 508419736
    .word -114434451, -915727117
    .word -40346014, -322856786
    .word 103901716, 831442087
    .word -127801520, -1022693047
    .word 23675865, 189458956
    .word 118637514, 949360858
    .word 89484279, 716070904
    .word 128591575, 1029015224
    .word -119550011, -956662840
    .word -104393257, -835375496
    .word 14522553, 116212342
    .word -15736747, -125928563
    .word 3426420, 27418891
    .word 106991417, 856166486
    .word 119808199, 958728911
    .word -42065154, -336613684
    .word -69125183, -553153390
    .word 117938043, 943763553
    .word -85760030, -686268727
    .word 4454410, 35645070
    .word 112999660, 904245635
    .word 71490907, 572084382
    .word 101133209, 809287947
    .word 15602674, 124855684
    .word -43660371, -349378926
    .word -1706650, -13656951
    .word -111110016, -889124330
    .word 92317976, 738746708
    .word -109335470, -874924062
    .word 43207719, 345756716
    .word 78999693, 632171173
    .word -109901095, -879450305
    .word -42457037, -339749610
    .word -15515676, -124159509
    .word -37850921, -302890558
    .word 93613712, 749115444
    .word 106652847, 853457182
    .word 9037396, 72319031
    .word -98155920, -785463091
    .word 120883129, 967330714
    .word 8635912, 69106276
    .word -67711882, -541843876
    .word -13078882, -104659801
    .word -45944037, -367653274
    .word 9049831, 72418538
    .word 21823146, 174633132
    .word 8423626, 67407522
    .word 67715314, 541871339
    .word 93390523, 747329441
    .word 12510248, 100109480
    .word 121398556, 971455263
    .word 68608212, 549016486
    .word -75168718, -601514953
    .word -118191583, -945792430
    .word 112033524, 896514424
    .word -54558996, -436591880
    .word -129863659, -1039194691
    .word -14940772, -119559013
    .word -23351077, -186859938
    .word -91572514, -732781374
    .word -122923463, -983657870
    .word -35953266, -287705148
    .word -90194758, -721756298
    .word -56611881, -453019472
    .word 103901464, 831440071
    .word -3270975, -26174989
    .word 55218953, 441872986
    .word 115627430, 925273571
    .word -69164877, -553471029
    .word 94082674, 752868171
    .word 35227052, 281893839
    .word 37223889, 297872924
    .word -72469413, -579914580
    .word 47752774, 382127145
    .word -133756733, -1070347840
    .word 103903783, 831458628
    .word -21490272, -171969408
    .word -17807350, -142497938
    .word 53873460, 431106085
    .word 125651229, 1005485993
    .word 76194566, 609723991
    .word -24918322, -199401342
    .word 107765432, 862360307
    .word -96190084, -769732082
    .word -60479394, -483968076
    .word -37440707, -299607945
    .word -52980017, -423956578
    .word 106306913, 850688950
    .word -100466474, -803952601
    .word -7754776, -62055252
    .word 73840248, 590884273
    .word 93764011, 750318166
    .word 104810318, 838712900
    .word -99649807, -797417470
    .word -121763928, -974379042
    .word 88127483, 705213554
    .word 38557751, 308546752
    .word -11944039, -95578563
    .word 118681442, 949712379
    .word 25222372, 201834411
    .word 69730234, 557995128
    .word -71927331, -575576733
    .word 24678781, 197484488
    .word 36614586, 292997161
    .word -40636505, -325181353
    .word -27713420, -221768270
    .word 12928835, 103459096
    .word -76743979, -614120503
    .word 68094284, 544903932
    .word 4794946, 38370107
    .word -85380553, -683232077
    .word -63128252, -505164762
    .word -35573700, -284667785
    .word -17525989, -140246431
    .word -105572999, -844816025
    .word 75583593, 604834865
    .word 37740619, 302007900
    .word 105024062, 840423322
    .word 60365675, 483058074
    .word -104033509, -832496721
    .word 47088684, 376812965
    .word 115697307, 925832740
    .word 6748672, 54004208
    .word -22317756, -178591099
    .word 5171162, 41380661
    .word 132686605, 1061784464
    .word -7985112, -63898446
    .word 15365303, 122956194
    .word -91996601, -736175002
    .word -22520666, -180214825
    .word 35343127, 282822695
    .word 92142969, 737346267
    .word 13373560, 107017873
    .word -26837670, -214760345
    .word -13616049, -108958318
    .word 9337603, 74721347
    .word 32808022, 262536283
    .word -102925652, -823631430
    .word -73068482, -584708449
    .word -72682071, -581616312
    .word -29142254, -233202082
    .word 44834538, 358774843
    .word 68460701, 547836074
    .word 86686419, 693681875
    .word -21963995, -175760233
    .word 19853723, 158873419
    .word -68446995, -547726396
    .word 43095635, 344859797
    .word 65630710, 525189926
    .word -64864388, -519057666
    .word 109622985, 877224814
.Lwntt_f1_8:
    .word 1, 8
    .word 73387536, 587261582
    .word 101426887, 811638016
    .word 15602674, 124855684
.Lwntt_i1_1024:
    .word 1, 8
    .word -109622985, -877224814
    .word 64864388, 519057666
    .word -65630710, -525189926
    .word -43095635, -344859797
    .word 68446995, 547726396
    .word -19853723, -158873419
    .word 21963995, 175760233
    .word -86686419, -693681875
    .word -68460701, -547836074
    .word -44834538, -358774843
    .word 29142254, 233202082
    .word 72682071, 581616312
    .word 73068482, 584708449
    .word 102925652, 823631430
    .word -32808022, -262536283
    .word -9337603, -74721347
    .word 13616049, 108958318
    .word 26837670, 214760345
    .word -13373560, -107017873
    .word -92142969, -737346267
    .word -35343127, -282822695
    .word 22520666, 180214825
    .word 91996601, 736175002
    .word -15365303, -122956194
    .word 7985112, 63898446
    .word -132686605, -1061784464
    .word -5171162, -41380661
    .word 22317756, 178591099
    .word -6748672, -54004208
    .word -115697307, -925832740
    .word -47088684, -376812965
    .word 104033509, 832496721
    .word -60365675, -483058074
    .word -105024062, -840423322
    .word -37740619, -302007900
    .word -75583593, -604834865
    .word 105572999, 844816025
    .word 17525989, 140246431
    .word 35573700, 284667785
    .word 63128252, 505164762
    .word 85380553, 683232077
    .word -4794946, -38370107
    .word -68094284, -544903932
    .word 76743979, 614120503
    .word -12928835, -103459096
    .word 27713420, 221768270
    .word 40636505, 325181353
    .word -36614586, -292997161
    .word -24678781, -197484488
    .word 71927331, 575576733
    .word -69730234, -557995128
    .word -25222372, -201834411
    .word -118681442, -949712379
    .word 11944039, 95578563
    .word -38557751, -308546752
    .word -88127483, -705213554
    .word 121763928, 974379042
    .word 99649807, 797417470
    .word -104810318, -838712900
    .word -93764011, -750318166
    .word -73840248, -590884273
    .word 7754776, 62055252
    .word 100466474, 803952601
    .word -106306913, -850688950
    .word 52980017, 423956578
    .word 37440707, 299607945
    .word 60479394, 483968076
    .word 96190084, 769732082
    .word -107765432, -862360307
    .word 24918322, 199401342
    .word -76194566, -609723991
    .word -125651229, -1005485993
    .word -53873460, -431106085
    .word 17807350, 142497938
    .word 21490272, 171969408
    .word -103903783, -831458628
    .word 133756733, 1070347840
    .word -47752774, -382127145
    .word 72469413, 579914580
    .word -37223889, -297872924
    .word -35227052, -281893839
    .word -94082674, -752868171
    .word 69164877, 553471029
    .word -115627430, -925273571
    .word -55218953, -441872986
    .word 3270975, 26174989
    .word -103901464, -831440071
    .word 56611881, 453019472
    .word 90194758, 721756298
    .word 35953266, 287705148
    .word 122923463, 983657870
    .word 91572514, 732781374
    .word 23351077, 186859938
    .word 14940772, 119559013
    .word 129863659, 1039194691
    .word 54558996, 436591880
    .word -112033524, -896514424
    .word 118191583, 945792430
    .word 75168718, 601514953
    .word -68608212, -549016486
    .word -121398556, -971455263
    .word -12510248, -100109480
    .word -93390523, -747329441
    .word -67715314, -541871339
    .word -8423626, -67407522
    .word -21823146, -174633132
    .word -9049831, -72418538
    .word 45944037, 367653274
    .word 13078882, 104659801
    .word 67711882, 541843876
    .word -8635912, -69106276
    .word -120883129, -967330714
    .word 98155920, 785463091
    .word -9037396, -72319031
    .word -106652847, -853457182
    .word -93613712, -749115444
    .word 37850921, 302890558
    .word 15515676, 124159509
    .word 42457037, 339749610
    .word 109901095, 879450305
    .word -78999693, -632171173
    .word -43207719, -345756716
    .word 109335470, 874924062
    .word -92317976, -738746708
    .word 111110016, 889124330
    .word 1706650, 13656951
    .word 43660371, 349378926
    .word -15602674, -124855684
    .word -101133209, -809287947
    .word -71490907, -572084382
    .word -112999660, -904245635
    .word -4454410, -35645070
    .word 85760030, 686268727
    .word -117938043, -943763553
    .word 69125183, 553153390
    .word 42065154, 336613684
    .word -119808199, -958728911
    .word -106991417, -856166486
    .word -3426420, -27418891
    .word 15736747, 125928563
    .word -14522553, -116212342
    .word 104393257, 835375496
    .word 119550011, 956662840
    .word -128591575, -1029015224
    .word -89484279, -716070904
    .word -118637514, -949360858
    .word -23675865, -189458956
    .word 127801520, 1022693047
    .word -103901716, -831442087
    .word 40346014, 322856786
    .word 114434451, 915727117
    .word -63535012, -508419736
    .word -19807406, -158502781
    .word 18080430, 144683178
    .word -72383578, -579227711
    .word 115610341, 925136821
    .word -30820531, -246631987
    .word 131504992, 1052328963
    .word -84922566, -679567174
    .word 20110258, 160926263
    .word 7884398, 63092513
    .word 35093625, 280826130
    .word -27575147, -220661782
    .word -64102303, -512959311
    .word 112791601, 902580706
    .word -10257185, -82080024
    .word -62473241, -499923234
    .word 127973226, 1024067073
    .word 131869663, 1055247132
    .word 96474984, 772011909
    .word -26532641, -212319442
    .word -36322876, -290662840
    .word 106356238, 851083658
    .word 13762479, 110130080
    .word -10035745, -80308017
    .word -47713217, -381810602
    .word -95131050, -761257483
    .word -3118742, -24956790
    .word -57856176, -462976567
    .word 73947968, 591746270
    .word 125462211, 1003973434
    .word 25432642, 203517033
    .word 87614489, 701108475
    .word 74767754, 598306360
    .word 102718147, 821970934
    .word -128902553, -1031503731
    .word -11651548, -93237992
    .word -106928693, -855664556
    .word -31317122, -250605806
    .word -62563710, -500647185
    .word 33746267, 270044305
    .word -86881995, -695246913
    .word -130437880, -1043789722
    .word 33271262, 266243221
    .word 79383144, 635239623
    .word 107770128, 862397885
    .word -96659660, -773489722
    .word 88798199, 710580756
    .word 3101961, 24822506
    .word 21515166, 172168615
    .word -88070172, -704754940
    .word -133053517, -1064720566
    .word -72441362, -579690110
    .word -108437464, -867738040
    .word 53652220, 429335679
    .word 48497404, 388085822
    .word 24766883, 198189498
    .word -5886820, -47107498
    .word -10977245, -87842086
    .word -49777014, -398325514
    .word 88788564, 710503655
    .word -51202908, -409735800
    .word 67603627, 540977598
    .word 3587154, 28705116
    .word -62205055, -497777157
    .word 73891695, 591295962
    .word 108632593, 869299501
    .word -100397153, -803397881
    .word 130443821, 1043837263
    .word 10491136, 83952146
    .word -87496880, -700167344
    .word -90226001, -722006310
    .word 82581591, 660834229
    .word -13220339, -105791768
    .word 125090456, 1000998577
    .word 42778835, 342324701
    .word 70212844, 561857069
    .word -23951689, -191666154
    .word -74713728, -597874033
    .word -119108456, -953129429
    .word -43490370, -348018545
    .word 110438365, 883749646
    .word 128512987, 1028386347
    .word -75956628, -607819964
    .word 87155725, 697437354
    .word -102518035, -820369598
    .word -53058120, -424581573
    .word 33954732, 271712483
    .word -31055296, -248510623
    .word -118232583, -946120520
    .word -55021010, -440289007
    .word 93434602, 747682170
    .word 117451873, 939873124
    .word 39921512, 319459837
    .word 25195676, 201620784
    .word 129234257, 1034158092
    .word 106591150, 852963470
    .word -17736730, -141932822
    .word 102467220, 819962967
    .word -107729687, -862074269
    .word -99075374, -792820744
    .word 124377663, 995294666
    .word -77145261, -617331641
    .word -111022075, -888420609
    .word 1760332, 14086525
    .word -101426887, -811638016
    .word 41040167, 328411536
    .word 32232612, 257931738
    .word 15096732, 120807036
    .word 118154191, 945493212
    .word -127586637, -1020973511
    .word -24497606, -196034690
    .word 42459788, 339771624
    .word -92708973, -741875543
    .word -97618090, -781159269
    .word 14152688, 113252609
    .word -99233926, -794089508
    .word 83793240, 670530084
    .word -29050970, -232471609
    .word 43267870, 346238056
    .word -125462946, -1003979315
    .word 38942633, 311626654
    .word 5448093, 43596718
    .word 127054605, 1016716086
    .word -94110444, -753090392
    .word 4004551, 32045209
    .word 112604587, 901084183
    .word 65096108, 520911935
    .word -124256415, -994324416
    .word -70826107, -566764520
    .word -88853504, -711023318
    .word -132098104, -1057075162
    .word 113099766, 905046703
    .word -66259732, -530223484
    .word -51729786, -413951982
    .word 121932161, 975725275
    .word -17607089, -140895410
    .word 101151488, 809434219
    .word 129978535, 1040113952
    .word -121332539, -970926981
    .word -82365050, -659101425
    .word 79164149, 633487182
    .word -110182679, -881703596
    .word 118091437, 944991042
    .word -31347133, -250845960
    .word -13596686, -108803371
    .word 84580165, 676827214
    .word 49626684, 397122543
    .word -22507946, -180113037
    .word -88821917, -710770552
    .word -121936012, -975756092
    .word 42722607, 341874753
    .word -49139977, -393227818
    .word 85498686, 684177400
    .word -33287327, -266371776
    .word 24205183, 193694663
    .word -105569641, -844789153
    .word 60782569, 486394142
    .word -130682744, -1045749172
    .word -126072923, -1008860472
    .word 114810777, 918738552
    .word 132164132, 1057603532
    .word -46998758, -376093360
    .word -121124244, -969260164
    .word 92409798, 739481486
    .word 67254375, 538182814
    .word -44085140, -352778012
    .word -55727567, -445943016
    .word -118100191, -945061093
    .word 9414919, 75340044
    .word 44162698, 353398647
    .word -115806614, -926707436
    .word -107028868, -856466176
    .word 89254573, 714232751
    .word -10087333, -80720834
    .word -3878254, -31034556
    .word -116780293, -934499008
    .word 102375674, 819230397
    .word 51199168, 409705872
    .word 134000090, 1072295231
    .word 2604742, 20843661
    .word -29921580, -239438403
    .word 86745805, 694157093
    .word -83304427, -666618506
    .word 17122240, 137015552
    .word 111265682, 890370000
    .word 15747292, 126012946
    .word 113429154, 907682531
    .word 45317496, 362639569
    .word -119749577, -958259806
    .word 32706276, 261722091
    .word 59388715, 475240247
    .word 114363800, 915161753
    .word -9520717, -76186661
    .word 59562139, 476628020
    .word -128942751, -1031825403
    .word 113509302, 908323891
    .word -123038553, -984578843
    .word -72194341, -577713400
    .word 20811325, 166536340
    .word 114248694, 914240652
    .word -114706887, -917907203
    .word -129020480, -1032447406
    .word -23108841, -184921518
    .word 13111047, 104917192
    .word 49156688, 393361543
    .word 110322862, 882825368
    .word 69051764, 552565877
    .word 15386430, 123125257
    .word -51067937, -408655735
    .word -738122, -5906598
    .word 50214735, 401828244
    .word 47548096, 380489271
    .word -114945544, -919816984
    .word 115473913, 924045097
    .word 82981608, 664035244
    .word 40792703, 326431280
    .word -107506771, -860290451
    .word -65718623, -525893423
    .word 104334551, 834905719
    .word 63884272, 511214583
    .word -4418993, -35361656
    .word -42366272, -339023290
    .word 7691513, 61549009
    .word -92796018, -742572095
    .word -102886818, -823320673
    .word -44084341, -352771618
    .word 109792801, 878583715
    .word -85267876, -682330413
    .word -98985216, -792099282
    .word -38948355, -311672442
    .word 95911404, 767502030
    .word 131550195, 1052690686
    .word -73387536, -587261582
    .word -35210032, -281757642
    .word 41814363, 334606805
    .word 20895531, 167210173
    .word 39566197, 316616536
    .word -110321296, -882812836
    .word 12860286, 102910553
    .word 121511616, 972359991
    .word 55918284, 447469171
    .word -128232309, -1026140306
    .word 61449564, 491731568
    .word -8517750, -68160721
    .word -108101327, -865048205
    .word -75371193, -603135198
    .word 52252226, 418132650
    .word 59093787, 472880175
    .word 122782605, 982530696
    .word 100468713, 803970518
    .word -1188293, -9508956
    .word 100649360, 805416091
    .word -115853220, -927080387
    .word -88786660, -710488419
    .word 114464630, 915968615
    .word -12204215, -97660543
    .word 92106720, 737056196
    .word 126805089, 1014719409
    .word 93748220, 750191804
    .word -71117396, -569095473
    .word 55413909, 443433063
    .word 129439467, 1035800223
    .word 64134454, 513216589
    .word 61566350, 492666113
    .word 26199714, 209655295
    .word 97791158, 782544193
    .word 124234445, 994148607
    .word -58711218, -469818782
    .word 19030134, 152282897
    .word 131226887, 1050103512
    .word -82178728, -657610440
    .word -83452831, -667806064
    .word -118147258, -945437733
    .word 111848160, 895031104
    .word -44958194, -359764363
    .word 81320166, 650740057
    .word -2724105, -21798827
    .word -91264176, -730313992
    .word 9552730, 76442835
    .word -53850811, -430924843
    .word 49536793, 396403218
    .word 122909538, 983546439
    .word -118237642, -946161003
    .word 92327991, 738826850
    .word -117471452, -940029799
    .word -88606739, -709048655
    .word -117346700, -939031509
    .word -61521619, -492308167
    .word -66429461, -531581689
    .word 92496251, 740173300
    .word 25791805, 206391126
    .word -9838560, -78730104
    .word -55462950, -443825499
    .word 69212590, 553852838
    .word 81349204, 650972424
    .word 71866863, 575092856
    .word 78220446, 625935484
    .word 129995108, 1040246572
    .word -94157614, -753467855
    .word 126412629, 1011578867
    .word 51494956, 412072826
    .word 44781064, 358346934
    .word 125111089, 1001163686
    .word -55618658, -445071505
    .word 97187925, 777717003
    .word -29106585, -232916652
    .word 83819223, 670738005
    .word 28321381, 226633294
    .word 103003154, 824251616
    .word 30586919, 244762577
    .word -109808184, -878706813
    .word 30541095, 244395884
    .word 59013034, 472233973
    .word 59335787, 474816707
    .word -9228829, -73850915
    .word -249684, -1998021
    .word 87560843, 700679189
    .word 30491758, 244001080
    .word -34062287, -272573159
    .word 58643356, 469275737
    .word -39511673, -316180224
    .word -20884556, -167122349
    .word -86195465, -689753164
    .word 33312559, 266573688
    .word -27021900, -216234590
    .word 25622486, 205036202
    .word 5372370, 42990768
    .word -125015397, -1000397940
    .word 4562919, 36513381
    .word -32601470, -260883413
    .word -103612677, -829129140
    .word -76634100, -613241229
    .word -103195544, -825791159
    .word 55576850, 444736949
    .word -61038907, -488445410
    .word -25955374, -207700038
    .word 74587161, 596861219
    .word -66661807, -533440968
    .word 74507942, 596227292
    .word -28963532, -231771913
    .word -95419867, -763568654
    .word -69885688, -559239102
    .word 68134589, 545226461
    .word -123648148, -989456943
    .word -7876743, -63031256
    .word -31917217, -255407885
    .word 95266637, 762342477
    .word 34173941, 273466637
    .word 75049144, 600558098
    .word 129908902, 1039556735
    .word -25037710, -200356709
    .word 11966145, 95755460
    .word -57851291, -462937476
    .word -52684402, -421591008
    .word 52795642, 422481172
    .word 111680447, 893689032
    .word -38966950, -311821243
    .word 59623995, 477123004
    .word -4134539, -33085399
    .word 88883151, 711260559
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
    .word -88883151, -711260559
    .word 88883151, 711260559
    .word -1760332, -14086525
    .word 1760332, 14086525
    .word -131550195, -1052690686
    .word 131550195, 1052690686
    .word -43660371, -349378926
    .word 43660371, 349378926
    .word -71866863, -575092856
    .word 71866863, 575092856
    .word -33746267, -270044305
    .word 33746267, 270044305
    .word 118100191, 945061093
    .word -118100191, -945061093
    .word -100466474, -803952601
    .word 100466474, 803952601
    .word 125015397, 1000397940
    .word -125015397, -1000397940
    .word -82581591, -660834229
    .word 82581591, 660834229
    .word -114248694, -914240652
    .word 114248694, 914240652
    .word -129863659, -1039194691
    .word 129863659, 1039194691
    .word -61566350, -492666113
    .word 61566350, 492666113
    .word 84922566, 679567174
    .word -84922566, -679567174
    .word 17607089, 140895410
    .word -17607089, -140895410
    .word 47088684, 376812965
    .word -47088684, -376812965
    .word 123648148, 989456943
    .word -123648148, -989456943
    .word 31055296, 248510623
    .word -31055296, -248510623
    .word -40792703, -326431280
    .word 40792703, 326431280
    .word 8635912, 69106276
    .word -8635912, -69106276
    .word 53850811, 430924843
    .word -53850811, -430924843
    .word 10035745, 80308017
    .word -10035745, -80308017
    .word 49139977, 393227818
    .word -49139977, -393227818
    .word -40636505, -325181353
    .word 40636505, 325181353
    .word -30541095, -244395884
    .word 30541095, 244395884
    .word -24766883, -198189498
    .word 24766883, 198189498
    .word -17122240, -137015552
    .word 17122240, 137015552
    .word -72469413, -579914580
    .word 72469413, 579914580
    .word -59093787, -472880175
    .word 59093787, 472880175
    .word -119550011, -956662840
    .word 119550011, 956662840
    .word 125462946, 1003979315
    .word -125462946, -1003979315
    .word 32808022, 262536283
    .word -32808022, -262536283
    .word -11966145, -95755460
    .word 11966145, 95755460
    .word -106591150, -852963470
    .word 106591150, 852963470
    .word 92796018, 742572095
    .word -92796018, -742572095
    .word -42457037, -339749610
    .word 42457037, 339749610
    .word 61521619, 492308167
    .word -61521619, -492308167
    .word -87614489, -701108475
    .word 87614489, 701108475
    .word -114810777, -918738552
    .word 114810777, 918738552
    .word 38557751, 308546752
    .word -38557751, -308546752
    .word -58643356, -469275737
    .word 58643356, 469275737
    .word 62205055, 497777157
    .word -62205055, -497777157
    .word -114363800, -915161753
    .word 114363800, 915161753
    .word 103901464, 831440071
    .word -103901464, -831440071
    .word 12204215, 97660543
    .word -12204215, -97660543
    .word -114434451, -915727117
    .word 114434451, 915727117
    .word 124256415, 994324416
    .word -124256415, -994324416
    .word -91996601, -736175002
    .word 91996601, 736175002
    .word 25955374, 207700038
    .word -25955374, -207700038
    .word 43490370, 348018545
    .word -43490370, -348018545
    .word -15386430, -123125257
    .word 15386430, 123125257
    .word 93390523, 747329441
    .word -93390523, -747329441
    .word 83452831, 667806064
    .word -83452831, -667806064
    .word 62473241, 499923234
    .word -62473241, -499923234
    .word 31347133, 250845960
    .word -31347133, -250845960
    .word -35573700, -284667785
    .word 35573700, 284667785
    .word 55618658, 445071505
    .word -55618658, -445071505
    .word -3101961, -24822506
    .word 3101961, 24822506
    .word 116780293, 934499008
    .word -116780293, -934499008
    .word 76194566, 609723991
    .word -76194566, -609723991
    .word -121511616, -972359991
    .word 121511616, 972359991
    .word -69125183, -553153390
    .word 69125183, 553153390
    .word -42459788, -339771624
    .word 42459788, 339771624
    .word -21963995, -175760233
    .word 21963995, 175760233
    .word -111680447, -893689032
    .word 111680447, 893689032
    .word 99075374, 792820744
    .word -99075374, -792820744
    .word 85267876, 682330413
    .word -85267876, -682330413
    .word -109335470, -874924062
    .word 109335470, 874924062
    .word 9838560, 78730104
    .word -9838560, -78730104
    .word 11651548, 93237992
    .word -11651548, -93237992
    .word -92409798, -739481486
    .word 92409798, 739481486
    .word 104810318, 838712900
    .word -104810318, -838712900
    .word -33312559, -266573688
    .word 33312559, 266573688
    .word -130443821, -1043837263
    .word 130443821, 1043837263
    .word -113509302, -908323891
    .word 113509302, 908323891
    .word -122923463, -983657870
    .word 122923463, 983657870
    .word 71117396, 569095473
    .word -71117396, -569095473
    .word 72383578, 579227711
    .word -72383578, -579227711
    .word -113099766, -905046703
    .word 113099766, 905046703
    .word 5171162, 41380661
    .word -5171162, -41380661
    .word 28963532, 231771913
    .word -28963532, -231771913
    .word -87155725, -697437354
    .word 87155725, 697437354
    .word -47548096, -380489271
    .word 47548096, 380489271
    .word 9049831, 72418538
    .word -9049831, -72418538
    .word -81320166, -650740057
    .word 81320166, 650740057
    .word 26532641, 212319442
    .word -26532641, -212319442
    .word 22507946, 180113037
    .word -22507946, -180113037
    .word 68094284, 544903932
    .word -68094284, -544903932
    .word -28321381, -226633294
    .word 28321381, 226633294
    .word 72441362, 579690110
    .word -72441362, -579690110
    .word -2604742, -20843661
    .word 2604742, 20843661
    .word -21490272, -171969408
    .word 21490272, 171969408
    .word 8517750, 68160721
    .word -8517750, -68160721
    .word 3426420, 27418891
    .word -3426420, -27418891
    .word 99233926, 794089508
    .word -99233926, -794089508
    .word -29142254, -233202082
    .word 29142254, 233202082
    .word -34173941, -273466637
    .word 34173941, 273466637
    .word -117451873, -939873124
    .word 117451873, 939873124
    .word -63884272, -511214583
    .word 63884272, 511214583
    .word 106652847, 853457182
    .word -106652847, -853457182
    .word -92327991, -738826850
    .word 92327991, 738826850
    .word 57856176, 462976567
    .word -57856176, -462976567
    .word 105569641, 844789153
    .word -105569641, -844789153
    .word 69730234, 557995128
    .word -69730234, -557995128
    .word 249684, 1998021
    .word -249684, -1998021
    .word -88788564, -710503655
    .word 88788564, 710503655
    .word -45317496, -362639569
    .word 45317496, 362639569
    .word -69164877, -553471029
    .word 69164877, 553471029
    .word -100649360, -805416091
    .word 100649360, 805416091
    .word 23675865, 189458956
    .word -23675865, -189458956
    .word 94110444, 753090392
    .word -94110444, -753090392
    .word 13373560, 107017873
    .word -13373560, -107017873
    .word 76634100, 613241229
    .word -76634100, -613241229
    .word -70212844, -561857069
    .word 70212844, 561857069
    .word -13111047, -104917192
    .word 13111047, 104917192
    .word -75168718, -601514953
    .word 75168718, 601514953
    .word 58711218, 469818782
    .word -58711218, -469818782
    .word 27575147, 220661782
    .word -27575147, -220661782
    .word 82365050, 659101425
    .word -82365050, -659101425
    .word 37740619, 302007900
    .word -37740619, -302007900
    .word -126412629, -1011578867
    .word 126412629, 1011578867
    .word -79383144, -635239623
    .word 79383144, 635239623
    .word 107028868, 856466176
    .word -107028868, -856466176
    .word -60479394, -483968076
    .word 60479394, 483968076
    .word -20895531, -167210173
    .word 20895531, 167210173
    .word 112999660, 904245635
    .word -112999660, -904245635
    .word -15096732, -120807036
    .word 15096732, 120807036
    .word 65630710, 525189926
    .word -65630710, -525189926
    .word -59623995, -477123004
    .word 59623995, 477123004
    .word 77145261, 617331641
    .word -77145261, -617331641
    .word 38948355, 311672442
    .word -38948355, -311672442
    .word -111110016, -889124330
    .word 111110016, 889124330
    .word -69212590, -553852838
    .word 69212590, 553852838
    .word 31317122, 250605806
    .word -31317122, -250605806
    .word 44085140, 352778012
    .word -44085140, -352778012
    .word 73840248, 590884273
    .word -73840248, -590884273
    .word -25622486, -205036202
    .word 25622486, 205036202
    .word 87496880, 700167344
    .word -87496880, -700167344
    .word 72194341, 577713400
    .word -72194341, -577713400
    .word -23351077, -186859938
    .word 23351077, 186859938
    .word -129439467, -1035800223
    .word 129439467, 1035800223
    .word 30820531, 246631987
    .word -30820531, -246631987
    .word 51729786, 413951982
    .word -51729786, -413951982
    .word 6748672, 54004208
    .word -6748672, -54004208
    .word 69885688, 559239102
    .word -69885688, -559239102
    .word 53058120, 424581573
    .word -53058120, -424581573
    .word -115473913, -924045097
    .word 115473913, 924045097
    .word -13078882, -104659801
    .word 13078882, 104659801
    .word 91264176, 730313992
    .word -91264176, -730313992
    .word -106356238, -851083658
    .word 106356238, 851083658
    .word 121936012, 975756092
    .word -121936012, -975756092
    .word 12928835, 103459096
    .word -12928835, -103459096
    .word -30586919, -244762577
    .word 30586919, 244762577
    .word -53652220, -429335679
    .word 53652220, 429335679
    .word -86745805, -694157093
    .word 86745805, 694157093
    .word -133756733, -1070347840
    .word 133756733, 1070347840
    .word 75371193, 603135198
    .word -75371193, -603135198
    .word 14522553, 116212342
    .word -14522553, -116212342
    .word 29050970, 232471609
    .word -29050970, -232471609
    .word -73068482, -584708449
    .word 73068482, 584708449
    .word -129908902, -1039556735
    .word 129908902, 1039556735
    .word -25195676, -201620784
    .word 25195676, 201620784
    .word 42366272, 339023290
    .word -42366272, -339023290
    .word -37850921, -302890558
    .word 37850921, 302890558
    .word 88606739, 709048655
    .word -88606739, -709048655
    .word -125462211, -1003973434
    .word 125462211, 1003973434
    .word 130682744, 1045749172
    .word -130682744, -1045749172
    .word 118681442, 949712379
    .word -118681442, -949712379
    .word -30491758, -244001080
    .word 30491758, 244001080
    .word -67603627, -540977598
    .word 67603627, 540977598
    .word -32706276, -261722091
    .word 32706276, 261722091
    .word 55218953, 441872986
    .word -55218953, -441872986
    .word 88786660, 710488419
    .word -88786660, -710488419
    .word 103901716, 831442087
    .word -103901716, -831442087
    .word -112604587, -901084183
    .word 112604587, 901084183
    .word 35343127, 282822695
    .word -35343127, -282822695
    .word -55576850, -444736949
    .word 55576850, 444736949
    .word 74713728, 597874033
    .word -74713728, -597874033
    .word -110322862, -882825368
    .word 110322862, 882825368
    .word 121398556, 971455263
    .word -121398556, -971455263
    .word -131226887, -1050103512
    .word 131226887, 1050103512
    .word -112791601, -902580706
    .word 112791601, 902580706
    .word 110182679, 881703596
    .word -110182679, -881703596
    .word -105572999, -844816025
    .word 105572999, 844816025
    .word -44781064, -358346934
    .word 44781064, 358346934
    .word 96659660, 773489722
    .word -96659660, -773489722
    .word 10087333, 80720834
    .word -10087333, -80720834
    .word 107765432, 862360307
    .word -107765432, -862360307
    .word 110321296, 882812836
    .word -110321296, -882812836
    .word -85760030, -686268727
    .word 85760030, 686268727
    .word 127586637, 1020973511
    .word -127586637, -1020973511
    .word -68446995, -547726396
    .word 68446995, 547726396
    .word 52684402, 421591008
    .word -52684402, -421591008
    .word -102467220, -819962967
    .word 102467220, 819962967
    .word 44084341, 352771618
    .word -44084341, -352771618
    .word 78999693, 632171173
    .word -78999693, -632171173
    .word -92496251, -740173300
    .word 92496251, 740173300
    .word -102718147, -821970934
    .word 102718147, 821970934
    .word 46998758, 376093360
    .word -46998758, -376093360
    .word -121763928, -974379042
    .word 121763928, 974379042
    .word 20884556, 167122349
    .word -20884556, -167122349
    .word -108632593, -869299501
    .word 108632593, 869299501
    .word -59562139, -476628020
    .word 59562139, 476628020
    .word -90194758, -721756298
    .word 90194758, 721756298
    .word -126805089, -1014719409
    .word 126805089, 1014719409
    .word 19807406, 158502781
    .word -19807406, -158502781
    .word 88853504, 711023318
    .word -88853504, -711023318
    .word -7985112, -63898446
    .word 7985112, 63898446
    .word 66661807, 533440968
    .word -66661807, -533440968
    .word -128512987, -1028386347
    .word 128512987, 1028386347
    .word 738122, 5906598
    .word -738122, -5906598
    .word 8423626, 67407522
    .word -8423626, -67407522
    .word -111848160, -895031104
    .word 111848160, 895031104
    .word -131869663, -1055247132
    .word 131869663, 1055247132
    .word -84580165, -676827214
    .word 84580165, 676827214
    .word -85380553, -683232077
    .word 85380553, 683232077
    .word 29106585, 232916652
    .word -29106585, -232916652
    .word 88070172, 704754940
    .word -88070172, -704754940
    .word -51199168, -409705872
    .word 51199168, 409705872
    .word 53873460, 431106085
    .word -53873460, -431106085
    .word 128232309, 1026140306
    .word -128232309, -1026140306
    .word 119808199, 958728911
    .word -119808199, -958728911
    .word 97618090, 781159269
    .word -97618090, -781159269
    .word 68460701, 547836074
    .word -68460701, -547836074
    .word 31917217, 255407885
    .word -31917217, -255407885
    .word 55021010, 440289007
    .word -55021010, -440289007
    .word 65718623, 525893423
    .word -65718623, -525893423
    .word -98155920, -785463091
    .word 98155920, 785463091
    .word -122909538, -983546439
    .word 122909538, 983546439
    .word 95131050, 761257483
    .word -95131050, -761257483
    .word 33287327, 266371776
    .word -33287327, -266371776
    .word 24678781, 197484488
    .word -24678781, -197484488
    .word -59335787, -474816707
    .word 59335787, 474816707
    .word 10977245, 87842086
    .word -10977245, -87842086
    .word -15747292, -126012946
    .word 15747292, 126012946
    .word 35227052, 281893839
    .word -35227052, -281893839
    .word -100468713, -803970518
    .word 100468713, 803970518
    .word 89484279, 716070904
    .word -89484279, -716070904
    .word -5448093, -43596718
    .word 5448093, 43596718
    .word -13616049, -108958318
    .word 13616049, 108958318
    .word 32601470, 260883413
    .word -32601470, -260883413
    .word -125090456, -1000998577
    .word 125090456, 1000998577
    .word 129020480, 1032447406
    .word -129020480, -1032447406
    .word 112033524, 896514424
    .word -112033524, -896514424
    .word -97791158, -782544193
    .word 97791158, 782544193
    .word -7884398, -63092513
    .word 7884398, 63092513
    .word -129978535, -1040113952
    .word 129978535, 1040113952
    .word 60365675, 483058074
    .word -60365675, -483058074
    .word -129995108, -1040246572
    .word 129995108, 1040246572
    .word 130437880, 1043789722
    .word -130437880, -1043789722
    .word -44162698, -353398647
    .word 44162698, 353398647
    .word -52980017, -423956578
    .word 52980017, 423956578
    .word 35210032, 281757642
    .word -35210032, -281757642
    .word 101133209, 809287947
    .word -101133209, -809287947
    .word -41040167, -328411536
    .word 41040167, 328411536
    .word 109622985, 877224814
    .word -109622985, -877224814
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
.Lwntt_f1_layers_256:
    .word 1, 8
    .word 38966950, 311821243
    .word 1, 8
    .word 4134539, 33085399
    .word 101426887, 811638016
    .word 111022075, 888420609
    .word 57851291, 462937476
    .word -75049144, -600558098
    .word 38966950, 311821243
    .word -52795642, -422481172
    .word -124377663, -995294666
    .word 107729687, 862074269
    .word 7876743, 63031256
    .word 95419867, 763568654
    .word 57851291, 462937476
    .word 25037710, 200356709
    .word 17736730, 141932822
    .word -129234257, -1034158092
    .word -74587161, -596861219
    .word 103195544, 825791159
    .word -75049144, -600558098
    .word -95266637, -762342477
    .word -39921512, -319459837
    .word -93434602, -747682170
    .word -4562919, -36513381
    .word 27021900, 216234590
    .word 7876743, 63031256
    .word -68134589, -545226461
    .word 118232583, 946120520
    .word -33954732, -271712483
    .word 39511673, 316180224
    .word -87560843, -700679189
    .word 95419867, 763568654
    .word -74507942, -596227292
    .word 102518035, 820369598
    .word 75956628, 607819964
    .word -59013034, -472233973
    .word -103003154, -824251616
    .word -74587161, -596861219
    .word 61038907, 488445410
    .word -110438365, -883749646
    .word 119108456, 953129429
    .word -97187925, -777717003
    .word -51494956, -412072826
    .word 103195544, 825791159
    .word 103612677, 829129140
    .word 23951689, 191666154
    .word -42778835, -342324701
    .word -78220446, -625935484
    .word 55462950, 443825499
    .word -4562919, -36513381
    .word -5372370, -42990768
    .word 13220339, 105791768
    .word 90226001, 722006310
    .word 66429461, 531581689
    .word 117471452, 940029799
    .word 27021900, 216234590
    .word 86195465, 689753164
    .word -10491136, -83952146
    .word 100397153, 803397881
    .word -49536793, -396403218
    .word 2724105, 21798827
    .word 39511673, 316180224
    .word 34062287, 272573159
    .word -73891695, -591295962
    .word -3587154, -28705116
    .word 118147258, 945437733
    .word -19030134, -152282897
    .word -87560843, -700679189
    .word 9228829, 73850915
    .word 51202908, 409735800
    .word 49777014, 398325514
    .word -26199714, -209655295
    .word -55413909, -443433063
    .word -59013034, -472233973
    .word 109808184, 878706813
    .word 5886820, 47107498
    .word -48497404, -388085822
    .word -92106720, -737056196
    .word 115853220, 927080387
    .word -103003154, -824251616
    .word -83819223, -670738005
    .word 108437464, 867738040
    .word 133053517, 1064720566
    .word -122782605, -982530696
    .word 108101327, 865048205
    .word -97187925, -777717003
    .word -125111089, -1001163686
    .word -21515166, -172168615
    .word -88798199, -710580756
    .word -55918284, -447469171
    .word -39566197, -316616536
    .word -51494956, -412072826
    .word 94157614, 753467855
    .word -107770128, -862397885
    .word -33271262, -266243221
    .word 73387536, 587261582
    .word 98985216, 792099282
    .word -78220446, -625935484
    .word -81349204, -650972424
    .word 86881995, 695246913
    .word 62563710, 500647185
    .word 102886818, 823320673
    .word 4418993, 35361656
    .word 55462950, 443825499
    .word -25791805, -206391126
    .word 106928693, 855664556
    .word 128902553, 1031503731
    .word 107506771, 860290451
    .word 114945544, 919816984
    .word 66429461, 531581689
    .word 117346700, 939031509
    .word -74767754, -598306360
    .word -25432642, -203517033
    .word 51067937, 408655735
    .word -49156688, -393361543
    .word 117471452, 940029799
    .word 118237642, 946161003
    .word -73947968, -591746270
    .word 3118742, 24956790
    .word 114706887, 917907203
    .word 123038553, 984578843
    .word -49536793, -396403218
    .word -9552730, -76442835
    .word 47713217, 381810602
    .word -13762479, -110130080
    .word 9520717, 76186661
    .word 119749577, 958259806
    .word 2724105, 21798827
    .word 44958194, 359764363
    .word 36322876, 290662840
    .word -96474984, -772011909
    .word -111265682, -890370000
    .word 29921580, 239438403
    .word 118147258, 945437733
    .word 82178728, 657610440
    .word -127973226, -1024067073
    .word 10257185, 82080024
    .word -102375674, -819230397
    .word -89254573, -714232751
    .word -19030134, -152282897
    .word -124234445, -994148607
    .word 64102303, 512959311
    .word -35093625, -280826130
    .word -9414919, -75340044
    .word -67254375, -538182814
    .word -26199714, -209655295
    .word -64134454, -513216589
    .word -20110258, -160926263
    .word -131504992, -1052328963
    .word -132164132, -1057603532
    .word -60782569, -486394142
    .word -55413909, -443433063
    .word -93748220, -750191804
    .word -115610341, -925136821
    .word -18080430, -144683178
    .word -85498686, -684177400
    .word 88821917, 710770552
    .word -92106720, -737056196
    .word -114464630, -915968615
    .word 63535012, 508419736
    .word -40346014, -322856786
    .word 13596686, 108803371
    .word -79164149, -633487182
    .word 115853220, 927080387
    .word 1188293, 9508956
    .word -127801520, -1022693047
    .word 118637514, 949360858
    .word -101151488, -809434219
    .word 66259732, 530223484
    .word -122782605, -982530696
    .word -52252226, -418132650
    .word 128591575, 1029015224
    .word -104393257, -835375496
    .word 70826107, 566764520
    .word -4004551, -32045209
    .word 108101327, 865048205
    .word -61449564, -491731568
    .word -15736747, -125928563
    .word 106991417, 856166486
    .word -38942633, -311626654
    .word -83793240, -670530084
    .word -55918284, -447469171
    .word -12860286, -102910553
    .word -42065154, -336613684
    .word 117938043, 943763553
    .word 92708973, 741875543
    .word -118154191, -945493212
    .word -39566197, -316616536
    .word -41814363, -334606805
    .word 4454410, 35645070
    .word 71490907, 572084382
    .word 101426887, 811638016
    .word -124377663, -995294666
    .word 73387536, 587261582
    .word -95911404, -767502030
    .word 15602674, 124855684
    .word -1706650, -13656951
    .word 17736730, 141932822
    .word -39921512, -319459837
    .word 98985216, 792099282
    .word -109792801, -878583715
    .word 92317976, 738746708
    .word 43207719, 345756716
    .word 118232583, 946120520
    .word 102518035, 820369598
    .word 102886818, 823320673
    .word -7691513, -61549009
    .word -109901095, -879450305
    .word -15515676, -124159509
    .word -110438365, -883749646
    .word 23951689, 191666154
    .word 4418993, 35361656
    .word -104334551, -834905719
    .word 93613712, 749115444
    .word 9037396, 72319031
    .word 13220339, 105791768
    .word -10491136, -83952146
    .word 107506771, 860290451
    .word -82981608, -664035244
    .word 120883129, 967330714
    .word -67711882, -541843876
    .word -73891695, -591295962
    .word 51202908, 409735800
    .word 114945544, 919816984
    .word -50214735, -401828244
    .word -45944037, -367653274
    .word 21823146, 174633132
    .word 5886820, 47107498
    .word 108437464, 867738040
    .word 51067937, 408655735
    .word -69051764, -552565877
    .word 67715314, 541871339
    .word 12510248, 100109480
    .word -21515166, -172168615
    .word -107770128, -862397885
    .word -49156688, -393361543
    .word 23108841, 184921518
    .word 68608212, 549016486
    .word -118191583, -945792430
    .word 86881995, 695246913
    .word 106928693, 855664556
    .word 114706887, 917907203
    .word -20811325, -166536340
    .word -54558996, -436591880
    .word -14940772, -119559013
    .word -74767754, -598306360
    .word -73947968, -591746270
    .word 123038553, 984578843
    .word 128942751, 1031825403
    .word -91572514, -732781374
    .word -35953266, -287705148
    .word 47713217, 381810602
    .word 36322876, 290662840
    .word 9520717, 76186661
    .word -59388715, -475240247
    .word -56611881, -453019472
    .word -3270975, -26174989
    .word -127973226, -1024067073
    .word 64102303, 512959311
    .word 119749577, 958259806
    .word -113429154, -907682531
    .word 115627430, 925273571
    .word 94082674, 752868171
    .word -20110258, -160926263
    .word -115610341, -925136821
    .word -111265682, -890370000
    .word 83304427, 666618506
    .word 37223889, 297872924
    .word 47752774, 382127145
    .word 63535012, 508419736
    .word -127801520, -1022693047
    .word 29921580, 239438403
    .word -134000090, -1072295231
    .word 103903783, 831458628
    .word -17807350, -142497938
    .word 128591575, 1029015224
    .word -15736747, -125928563
    .word -102375674, -819230397
    .word 3878254, 31034556
    .word 125651229, 1005485993
    .word -24918322, -199401342
    .word -42065154, -336613684
    .word 4454410, 35645070
    .word -89254573, -714232751
    .word 115806614, 926707436
    .word -96190084, -769732082
    .word -37440707, -299607945
    .word 15602674, 124855684
    .word 92317976, 738746708
    .word -9414919, -75340044
    .word 55727567, 445943016
    .word 106306913, 850688950
    .word -7754776, -62055252
    .word -109901095, -879450305
    .word 93613712, 749115444
    .word -67254375, -538182814
    .word 121124244, 969260164
    .word 93764011, 750318166
    .word -99649807, -797417470
    .word 120883129, 967330714
    .word -45944037, -367653274
    .word -132164132, -1057603532
    .word 126072923, 1008860472
    .word 88127483, 705213554
    .word -11944039, -95578563
    .word 67715314, 541871339
    .word 68608212, 549016486
    .word -60782569, -486394142
    .word -24205183, -193694663
    .word 25222372, 201834411
    .word -71927331, -575576733
    .word -54558996, -436591880
    .word -91572514, -732781374
    .word -85498686, -684177400
    .word -42722607, -341874753
    .word 36614586, 292997161
    .word -27713420, -221768270
    .word -56611881, -453019472
    .word 115627430, 925273571
    .word 88821917, 710770552
    .word -49626684, -397122543
    .word -76743979, -614120503
    .word 4794946, 38370107
    .word 37223889, 297872924
    .word 103903783, 831458628
    .word 13596686, 108803371
    .word -118091437, -944991042
    .word -63128252, -505164762
    .word -17525989, -140246431
    .word 125651229, 1005485993
    .word -96190084, -769732082
    .word -79164149, -633487182
    .word 121332539, 970926981
    .word 75583593, 604834865
    .word 105024062, 840423322
    .word 106306913, 850688950
    .word 93764011, 750318166
    .word -101151488, -809434219
    .word -121932161, -975725275
    .word -104033509, -832496721
    .word 115697307, 925832740
    .word 88127483, 705213554
    .word 25222372, 201834411
    .word 66259732, 530223484
    .word 132098104, 1057075162
    .word -22317756, -178591099
    .word 132686605, 1061784464
    .word 36614586, 292997161
    .word -76743979, -614120503
    .word 70826107, 566764520
    .word -65096108, -520911935
    .word 15365303, 122956194
    .word -22520666, -180214825
    .word -63128252, -505164762
    .word 75583593, 604834865
    .word -4004551, -32045209
    .word -127054605, -1016716086
    .word 92142969, 737346267
    .word -26837670, -214760345
    .word -104033509, -832496721
    .word -22317756, -178591099
    .word -38942633, -311626654
    .word -43267870, -346238056
    .word 9337603, 74721347
    .word -102925652, -823631430
    .word 15365303, 122956194
    .word 92142969, 737346267
    .word -83793240, -670530084
    .word -14152688, -113252609
    .word -72682071, -581616312
    .word 44834538, 358774843
    .word 9337603, 74721347
    .word -72682071, -581616312
    .word 92708973, 741875543
    .word 24497606, 196034690
    .word 86686419, 693681875
    .word 19853723, 158873419
    .word 86686419, 693681875
    .word 43095635, 344859797
    .word -118154191, -945493212
    .word -32232612, -257931738
    .word 43095635, 344859797
    .word -64864388, -519057666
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
    .word 192223211, 192223211, 192223211, 192223211
    .word 3077449691, 3077449691, 3077449691, 3077449691
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -90976648, -90976648, -90976648, -90976648
    .word 204658726, 204658726, 204658726, 204658726
    .word 3276539445, 3276539445, 3276539445, 3276539445
    .word -63510280, -63510280, -63510280, -63510280
.Lwntt_f2_1024:
    .word 1, 8
    .word -132302883, -1059069465
    .word -16639045, -133193654
    .word -73504928, -588398552
    .word -99861677, -799381317
    .word -106818942, -855073428
    .word -98069413, -785034448
    .word -6380775, -51077375
    .word -49928339, -399670650
    .word -99697577, -798067715
    .word -56227049, -450091104
    .word -96836087, -775161814
    .word 131649596, 1053839977
    .word 20600406, 164903897
    .word 47646620, 381405750
    .word 99131864, 793539247
    .word -117892436, -943715483
    .word -93597124, -749234286
    .word -75494166, -604322175
    .word 122900818, 983807008
    .word 98216542, 786212199
    .word -64234229, -514187665
    .word -57618341, -461228238
    .word -41429631, -331639463
    .word -60800045, -486697415
    .word 88857280, 711292376
    .word 2605472, 20856506
    .word 133014119, 1064762828
    .word 127452960, 1020246385
    .word 51536029, 412540025
    .word -88018073, -704574620
    .word 65988537, 528230700
    .word 69885033, 559421706
    .word 129776307, 1038844513
    .word -104286389, -834800631
    .word 113251246, 906563287
    .word 31070849, 248718597
    .word 108816479, 871063484
    .word -70590718, -565070634
    .word -126206409, -1010267887
    .word 48352741, 387058168
    .word 89902633, 719660307
    .word -73248749, -586347868
    .word 115966046, 928294951
    .word -113005484, -904595990
    .word 4320939, 34588623
    .word -89535838, -716724155
    .word -41650489, -333407406
    .word -55190071, -441790214
    .word -97823393, -783065086
    .word -34637442, -277268766
    .word -31175436, -249555804
    .word -128925401, -1032033107
    .word 20410654, 163384954
    .word -73617224, -589297468
    .word 102538231, 820806826
    .word -120434027, -964060628
    .word 30213419, 241854968
    .word 38637400, 309287973
    .word 61171572, 489671446
    .word -115044796, -920920450
    .word -74206656, -594015804
    .word 47396574, 379404161
    .word -8635873, -69129177
    .word 52517198, 420394171
    .word -37122723, -297163157
    .word 20097467, 160877927
    .word 113340396, 907276923
    .word 58964421, 472003454
    .word 11725122, 93858262
    .word 35866541, 287107563
    .word 67170803, 537694605
    .word -22737910, -182014372
    .word -94539904, -756781132
    .word 84759658, 678491380
    .word -101058157, -808959002
    .word -45052207, -360637770
    .word 18066234, 144618139
    .word -46056828, -368679647
    .word -95139222, -761578604
    .word -116485153, -932450343
    .word 53837646, 430964206
    .word -100840673, -807218068
    .word -64705627, -517961152
    .word 7845167, 62799666
    .word 113839050, 911268591
    .word 53197579, 425840543
    .word -10049732, -80446957
    .word -76012895, -608474541
    .word -48236032, -386123926
    .word -117615011, -941494727
    .word -103090310, -825226155
    .word -12839572, -102779307
    .word -119598178, -957369753
    .word 114090790, 913283741
    .word 46681709, 373681748
    .word 69789806, 558659425
    .word 96466577, 772203929
    .word -30118176, -241092558
    .word 23999138, 192110358
    .word -133292888, -1066994342
    .word 101304524, 810931142
    .word -17858354, -142954084
    .word 128913628, 1031938866
    .word -3577397, -28636654
    .word 126813599, 1015128373
    .word 95014288, 760578521
    .word -42539963, -340527544
    .word -108149749, -865726386
    .word -108477719, -868351749
    .word -56360257, -451157419
    .word -130004621, -1040672140
    .word 125456302, 1004263366
    .word 87572164, 701005169
    .word -94484126, -756334635
    .word 110192120, 882075333
    .word 26084653, 208804667
    .word -7803580, -62466766
    .word 57030299, 456521029
    .word 119609866, 957463314
    .word 115684711, 926042896
    .word -26917344, -215470264
    .word 78600981, 629191874
    .word -29941786, -239680577
    .word 66429598, 531761343
    .word 65321159, 522888416
    .word -133967403, -1072393757
    .word 95307836, 762928340
    .word 124482626, 996469201
    .word -45200690, -361826360
    .word 21344664, 170861597
    .word 55940954, 447800946
    .word 42890591, 343334281
    .word 4357631, 34882338
    .word 96262358, 770569179
    .word 24710663, 197806034
    .word 104829071, 839144738
    .word 99540726, 796812141
    .word 13067064, 104600355
    .word -66878411, -535354040
    .word -51200060, -409850631
    .word 76668559, 613723057
    .word -25343096, -202868588
    .word 28391053, 227267136
    .word 27428934, 219565483
    .word 18454149, 147723355
    .word -80682354, -645853027
    .word -15175377, -121477159
    .word 4725806, 37829537
    .word 96355757, 771316828
    .word -73308017, -586822302
    .word 132142397, 1057784793
    .word -116550516, -932973566
    .word 31605180, 252995855
    .word -96077656, -769090661
    .word -38485616, -308072960
    .word -50074309, -400839123
    .word 83240954, 666334328
    .word 82222900, 658184922
    .word -105817842, -847059737
    .word 134059974, 1073134777
    .word -101359128, -811368241
    .word -1892507, -15149302
    .word 61804390, 494737082
    .word 55003972, 440300512
    .word 99581784, 797140805
    .word -115002134, -920578945
    .word 55020478, 440432641
    .word 39157366, 313450242
    .word -48943096, -391783892
    .word -93069016, -745006841
    .word -16868348, -135029199
    .word -121332824, -971255396
    .word -75863016, -607274777
    .word 92804983, 742893287
    .word -108088934, -865239569
    .word -105970300, -848280146
    .word -39342608, -314933083
    .word -122246870, -978572229
    .word -97836424, -783169398
    .word 90820089, 727004438
    .word 28753423, 230167866
    .word -15881323, -127128176
    .word -67690426, -541854127
    .word 90866982, 727379811
    .word -924354, -7399348
    .word 131515345, 1052765313
    .word 87727703, 702250241
    .word -41677844, -333626380
    .word 106061064, 849006701
    .word 74590150, 597085630
    .word -3101417, -24826489
    .word -124877012, -999626216
    .word -111219355, -890298232
    .word -6966731, -55767886
    .word 95931851, 767923508
    .word 121449429, 972188805
    .word 125798003, 1006998643
    .word 119958553, 960254513
    .word 75851027, 607178806
    .word 64659600, 517592712
    .word -483609, -3871235
    .word 84290247, 674733798
    .word -15238510, -121982532
    .word 45842950, 366967578
    .word 17531570, 140338215
    .word -49119459, -393195658
    .word 48125321, 385237697
    .word -128193376, -1026173331
    .word 7207366, 57694141
    .word 65693302, 525867378
    .word -104159279, -833783130
    .word -31623622, -253143482
    .word 95489327, 764381154
    .word -6976342, -55844821
    .word 51475784, 412057771
    .word -118844425, -951336046
    .word -45778167, -366448997
    .word 14690574, 117596367
    .word 37224330, 297976509
    .word -96674195, -773865887
    .word -109055377, -872975835
    .word 7633563, 61105800
    .word -88041887, -704765248
    .word -123297366, -986981330
    .word 74924354, 599760895
    .word 103830774, 831153485
    .word 42076601, 336818384
    .word -120207977, -962251124
    .word -116625571, -933574373
    .word -49414510, -395557508
    .word -56932316, -455736686
    .word -131918181, -1055989969
    .word 95657180, 765724798
    .word 81658719, 653668717
    .word 113659986, 909835204
    .word -61586562, -492993393
    .word 19325746, 154700389
    .word 68341243, 547063843
    .word -61536839, -492595367
    .word 79666411, 637720519
    .word 74773536, 598553614
    .word -14561775, -116565345
    .word 96859993, 775353179
    .word -42006164, -336254544
    .word 53197835, 425842592
    .word -77364038, -619290286
    .word -43262543, -346311715
    .word -86484410, -692297822
    .word 71870909, 575318416
    .word -85034528, -680691683
    .word 98922698, 791864897
    .word 124824741, 999207792
    .word -58797995, -470671233
    .word 9905612, 79293292
    .word -105939037, -848029889
    .word -12582931, -100724925
    .word -130045342, -1040998107
    .word -67729266, -542165037
    .word -7980933, -63886457
    .word -6741907, -53968195
    .word 116370751, 931534568
    .word 44223797, 354006443
    .word -14527469, -116290730
    .word -66627799, -533347920
    .word 20917042, 167438532
    .word -121933950, -976067341
    .word -103506110, -828554586
    .word 16401425, 131291534
    .word -61417991, -491644002
    .word 82643231, 661549623
    .word -12357717, -98922113
    .word 68691269, 549865761
    .word 72607977, 581218561
    .word -110165306, -881860690
    .word 28273793, 226328483
    .word -15849979, -126877271
    .word -26599592, -212926695
    .word 76663950, 613686162
    .word -22740790, -182037426
    .word -7933004, -63502791
    .word -15410185, -123356771
    .word -73171330, -585728138
    .word -30595871, -244916452
    .word -50925505, -407652850
    .word -96160089, -769750528
    .word 39022822, 312373232
    .word -116455545, -932213334
    .word 132229216, 1058479769
    .word 65275396, 522522088
    .word 89014870, 712553866
    .word -75196492, -601939328
    .word 72697127, 581932197
    .word -82271734, -658575832
    .word -68817564, -550876738
    .word 90607280, 725300926
    .word -101493997, -812447852
    .word 5573299, 44613622
    .word 61088290, 489004783
    .word -118196214, -946147191
    .word 35837229, 286872924
    .word -5218053, -41769918
    .word -16850576, -134886936
    .word -7446495, -59608342
    .word 118622795, 949561923
    .word -22272260, -178286897
    .word 35205494, 281815958
    .word 66025985, 528530467
    .word 31745205, 254116740
    .word -42486179, -340097009
    .word 18231904, 145944309
    .word -68759687, -550413440
    .word 73411920, 587654033
    .word -24396432, -195290651
    .word 12157829, 97322032
    .word 10525209, 84253096
    .word 109583034, 877199669
    .word -104978103, -840337722
    .word 104683881, 837982509
    .word 102531445, 820752505
    .word 50099529, 401041007
    .word 422032, 3378318
    .word 126142805, 1009758744
    .word 68407152, 547591437
    .word -111613518, -893453461
    .word 111219802, 890301810
    .word -112666230, -901880301
    .word -21979690, -175944908
    .word 19256646, 154147251
    .word 37392417, 299322027
    .word -115677801, -925987583
    .word 83666550, 669741175
    .word 34121762, 273140807
    .word -50939713, -407766583
    .word -116018744, -928716792
    .word 99279605, 794721897
    .word 128428115, 1028052390
    .word 78353719, 627212570
    .word -132005654, -1056690181
    .word 56456076, 451924439
    .word -92951838, -744068845
    .word -123889326, -991719902
    .word -53235478, -426143920
    .word -107780798, -862772976
    .word -27392217, -219271568
    .word 79031376, 632637137
    .word -661002, -5291246
    .word -52798979, -422649795
    .word 110540941, 884867605
    .word -36408631, -291446932
    .word 314270, 2515695
    .word 54335186, 434946957
    .word -2313586, -18519992
    .word -61325924, -490907016
    .word -42387662, -339308392
    .word -88380662, -707477103
    .word 110295535, 882903158
    .word 44177825, 353638442
    .word -40490817, -324124365
    .word 21168874, 169454418
    .word 40179326, 321630915
    .word 55170990, 441637472
    .word 133217946, 1066394440
    .word -109339441, -875249735
    .word 54692928, 437810641
    .word 56288687, 450584509
    .word 132347299, 1059425010
    .word -126713515, -1014327212
    .word 121987043, 976492344
    .word -97713098, -782182187
    .word -14782829, -118334857
    .word 11488186, 91961617
    .word 81578196, 653024140
    .word -63746509, -510283522
    .word 15778675, 126306491
    .word -20042781, -160440172
    .word 56710356, 453959921
    .word -4454427, -35657179
    .word 79691398, 637920537
    .word 133772306, 1070832028
    .word 46627160, 373245089
    .word 16714039, 133793973
    .word -91419646, -731803823
    .word 2611614, 20905672
    .word 123434626, 988080081
    .word -126346970, -1011393062
    .word 85399664, 683614555
    .word 98749872, 790481445
    .word -91849662, -735246052
    .word -2669448, -21368626
    .word 106712339, 854220083
    .word -129686296, -1038123985
    .word -33436694, -267656916
    .word -49893030, -399388006
    .word 99745014, 798447443
    .word -49425724, -395647274
    .word 45555636, 364667662
    .word 9558634, 76515773
    .word -18759269, -150165805
    .word -103496378, -828476683
    .word -119765948, -958712732
    .word 43452737, 347834196
    .word -55185143, -441750766
    .word 81870110, 655360878
    .word 59263600, 474398348
    .word -96777670, -774694193
    .word 31147538, 249332484
    .word -34422968, -275551927
    .word 65769346, 526476102
    .word 45858220, 367089812
    .word 106055787, 848964460
    .word -74115310, -593284590
    .word 76320289, 610935195
    .word 108141479, 865660186
    .word -26605614, -212974901
    .word 37922886, 303568370
    .word 112275059, 898749022
    .word -9424638, -75443151
    .word -113356605, -907406674
    .word -124840172, -999331316
    .word 77580198, 621020623
    .word 11260314, 90137527
    .word 108086329, 865218716
    .word 25952670, 207748159
    .word -75947121, -607948028
    .word 56649772, 453474953
    .word 14036519, 112360731
    .word -25143008, -201266907
    .word 47488058, 380136479
    .word 4959944, 39703785
    .word 19279276, 154328402
    .word -65604153, -525153750
    .word -3915883, -31346196
    .word -48828690, -390868085
    .word 84472860, 676195595
    .word 31943614, 255704981
    .word -15747493, -126056883
    .word 32471301, 259929055
    .word -58104268, -465118028
    .word 86485179, 692303978
    .word 130426524, 1044049425
    .word -101625078, -813497140
    .word -18901143, -151301491
    .word 75499725, 604366674
    .word 6146399, 49201222
    .word -40959832, -327878776
    .word 28012168, 224234205
    .word -19468529, -155843351
    .word -79980526, -640234974
    .word 20858922, 166973288
    .word 120539556, 964905376
    .word 106881622, 855575174
    .word -102683940, -821973210
    .word 111087071, 889239313
    .word 57791657, 462615612
    .word 83151061, 665614745
    .word -100312042, -802986437
    .word 13589568, 108782939
    .word -85645649, -685583636
    .word 127794996, 1022984344
    .word 27273418, 218320596
    .word -126330655, -1011262462
    .word 77293901, 618728848
    .word 123607101, 989460723
    .word 117649625, 941771808
    .word -32399662, -259355593
    .word 48097641, 385016122
    .word 108036014, 864815951
    .word -46393423, -371374051
    .word 110157014, 881794313
    .word 64590130, 517036612
    .word 95199981, 762064973
    .word 16348744, 130869828
    .word 90151672, 721653836
    .word -67471480, -540101490
    .word 68234473, 546209162
    .word 75287936, 602671327
    .word -132418330, -1059993605
    .word -90219239, -722194702
    .word 29545467, 236508088
    .word 124043812, 992956545
    .word -80263281, -642498396
    .word -81362595, -651298278
    .word -53910415, -431546714
    .word -82457196, -660060434
    .word -106707906, -854184598
    .word 72760719, 582441244
    .word 47244884, 378189899
    .word -115709756, -926243379
    .word 129880512, 1039678662
    .word 20459843, 163778706
    .word 81027692, 648617418
    .word -127014424, -1016735955
    .word 10516507, 84183437
    .word -12509264, -100135229
    .word 89589924, 717157107
    .word -83239208, -666320351
    .word -101194381, -810049460
    .word 27379908, 219173036
    .word 28440281, 227661201
    .word 119422136, 955960556
    .word -55206410, -441921006
    .word -133707842, -1070316001
    .word 71570792, 572916014
    .word -86186153, -689910309
    .word -116959492, -936247373
    .word -40036210, -320485288
    .word -103846558, -831279834
    .word 361943, 2897312
    .word 112981214, 904401712
    .word 43665598, 349538124
    .word -97897214, -783656015
.Lwntt_f2_8:
    .word 1, 8
    .word 124482626, 996469201
    .word -12582931, -100724925
    .word 123434626, 988080081
.Lwntt_i2_1024:
    .word 1, 8
    .word 97897214, 783656015
    .word -43665598, -349538124
    .word -112981214, -904401712
    .word -361943, -2897312
    .word 103846558, 831279834
    .word 40036210, 320485288
    .word 116959492, 936247373
    .word 86186153, 689910309
    .word -71570792, -572916014
    .word 133707842, 1070316001
    .word 55206410, 441921006
    .word -119422136, -955960556
    .word -28440281, -227661201
    .word -27379908, -219173036
    .word 101194381, 810049460
    .word 83239208, 666320351
    .word -89589924, -717157107
    .word 12509264, 100135229
    .word -10516507, -84183437
    .word 127014424, 1016735955
    .word -81027692, -648617418
    .word -20459843, -163778706
    .word -129880512, -1039678662
    .word 115709756, 926243379
    .word -47244884, -378189899
    .word -72760719, -582441244
    .word 106707906, 854184598
    .word 82457196, 660060434
    .word 53910415, 431546714
    .word 81362595, 651298278
    .word 80263281, 642498396
    .word -124043812, -992956545
    .word -29545467, -236508088
    .word 90219239, 722194702
    .word 132418330, 1059993605
    .word -75287936, -602671327
    .word -68234473, -546209162
    .word 67471480, 540101490
    .word -90151672, -721653836
    .word -16348744, -130869828
    .word -95199981, -762064973
    .word -64590130, -517036612
    .word -110157014, -881794313
    .word 46393423, 371374051
    .word -108036014, -864815951
    .word -48097641, -385016122
    .word 32399662, 259355593
    .word -117649625, -941771808
    .word -123607101, -989460723
    .word -77293901, -618728848
    .word 126330655, 1011262462
    .word -27273418, -218320596
    .word -127794996, -1022984344
    .word 85645649, 685583636
    .word -13589568, -108782939
    .word 100312042, 802986437
    .word -83151061, -665614745
    .word -57791657, -462615612
    .word -111087071, -889239313
    .word 102683940, 821973210
    .word -106881622, -855575174
    .word -120539556, -964905376
    .word -20858922, -166973288
    .word 79980526, 640234974
    .word 19468529, 155843351
    .word -28012168, -224234205
    .word 40959832, 327878776
    .word -6146399, -49201222
    .word -75499725, -604366674
    .word 18901143, 151301491
    .word 101625078, 813497140
    .word -130426524, -1044049425
    .word -86485179, -692303978
    .word 58104268, 465118028
    .word -32471301, -259929055
    .word 15747493, 126056883
    .word -31943614, -255704981
    .word -84472860, -676195595
    .word 48828690, 390868085
    .word 3915883, 31346196
    .word 65604153, 525153750
    .word -19279276, -154328402
    .word -4959944, -39703785
    .word -47488058, -380136479
    .word 25143008, 201266907
    .word -14036519, -112360731
    .word -56649772, -453474953
    .word 75947121, 607948028
    .word -25952670, -207748159
    .word -108086329, -865218716
    .word -11260314, -90137527
    .word -77580198, -621020623
    .word 124840172, 999331316
    .word 113356605, 907406674
    .word 9424638, 75443151
    .word -112275059, -898749022
    .word -37922886, -303568370
    .word 26605614, 212974901
    .word -108141479, -865660186
    .word -76320289, -610935195
    .word 74115310, 593284590
    .word -106055787, -848964460
    .word -45858220, -367089812
    .word -65769346, -526476102
    .word 34422968, 275551927
    .word -31147538, -249332484
    .word 96777670, 774694193
    .word -59263600, -474398348
    .word -81870110, -655360878
    .word 55185143, 441750766
    .word -43452737, -347834196
    .word 119765948, 958712732
    .word 103496378, 828476683
    .word 18759269, 150165805
    .word -9558634, -76515773
    .word -45555636, -364667662
    .word 49425724, 395647274
    .word -99745014, -798447443
    .word 49893030, 399388006
    .word 33436694, 267656916
    .word 129686296, 1038123985
    .word -106712339, -854220083
    .word 2669448, 21368626
    .word 91849662, 735246052
    .word -98749872, -790481445
    .word -85399664, -683614555
    .word 126346970, 1011393062
    .word -123434626, -988080081
    .word -2611614, -20905672
    .word 91419646, 731803823
    .word -16714039, -133793973
    .word -46627160, -373245089
    .word -133772306, -1070832028
    .word -79691398, -637920537
    .word 4454427, 35657179
    .word -56710356, -453959921
    .word 20042781, 160440172
    .word -15778675, -126306491
    .word 63746509, 510283522
    .word -81578196, -653024140
    .word -11488186, -91961617
    .word 14782829, 118334857
    .word 97713098, 782182187
    .word -121987043, -976492344
    .word 126713515, 1014327212
    .word -132347299, -1059425010
    .word -56288687, -450584509
    .word -54692928, -437810641
    .word 109339441, 875249735
    .word -133217946, -1066394440
    .word -55170990, -441637472
    .word -40179326, -321630915
    .word -21168874, -169454418
    .word 40490817, 324124365
    .word -44177825, -353638442
    .word -110295535, -882903158
    .word 88380662, 707477103
    .word 42387662, 339308392
    .word 61325924, 490907016
    .word 2313586, 18519992
    .word -54335186, -434946957
    .word -314270, -2515695
    .word 36408631, 291446932
    .word -110540941, -884867605
    .word 52798979, 422649795
    .word 661002, 5291246
    .word -79031376, -632637137
    .word 27392217, 219271568
    .word 107780798, 862772976
    .word 53235478, 426143920
    .word 123889326, 991719902
    .word 92951838, 744068845
    .word -56456076, -451924439
    .word 132005654, 1056690181
    .word -78353719, -627212570
    .word -128428115, -1028052390
    .word -99279605, -794721897
    .word 116018744, 928716792
    .word 50939713, 407766583
    .word -34121762, -273140807
    .word -83666550, -669741175
    .word 115677801, 925987583
    .word -37392417, -299322027
    .word -19256646, -154147251
    .word 21979690, 175944908
    .word 112666230, 901880301
    .word -111219802, -890301810
    .word 111613518, 893453461
    .word -68407152, -547591437
    .word -126142805, -1009758744
    .word -422032, -3378318
    .word -50099529, -401041007
    .word -102531445, -820752505
    .word -104683881, -837982509
    .word 104978103, 840337722
    .word -109583034, -877199669
    .word -10525209, -84253096
    .word -12157829, -97322032
    .word 24396432, 195290651
    .word -73411920, -587654033
    .word 68759687, 550413440
    .word -18231904, -145944309
    .word 42486179, 340097009
    .word -31745205, -254116740
    .word -66025985, -528530467
    .word -35205494, -281815958
    .word 22272260, 178286897
    .word -118622795, -949561923
    .word 7446495, 59608342
    .word 16850576, 134886936
    .word 5218053, 41769918
    .word -35837229, -286872924
    .word 118196214, 946147191
    .word -61088290, -489004783
    .word -5573299, -44613622
    .word 101493997, 812447852
    .word -90607280, -725300926
    .word 68817564, 550876738
    .word 82271734, 658575832
    .word -72697127, -581932197
    .word 75196492, 601939328
    .word -89014870, -712553866
    .word -65275396, -522522088
    .word -132229216, -1058479769
    .word 116455545, 932213334
    .word -39022822, -312373232
    .word 96160089, 769750528
    .word 50925505, 407652850
    .word 30595871, 244916452
    .word 73171330, 585728138
    .word 15410185, 123356771
    .word 7933004, 63502791
    .word 22740790, 182037426
    .word -76663950, -613686162
    .word 26599592, 212926695
    .word 15849979, 126877271
    .word -28273793, -226328483
    .word 110165306, 881860690
    .word -72607977, -581218561
    .word -68691269, -549865761
    .word 12357717, 98922113
    .word -82643231, -661549623
    .word 61417991, 491644002
    .word -16401425, -131291534
    .word 103506110, 828554586
    .word 121933950, 976067341
    .word -20917042, -167438532
    .word 66627799, 533347920
    .word 14527469, 116290730
    .word -44223797, -354006443
    .word -116370751, -931534568
    .word 6741907, 53968195
    .word 7980933, 63886457
    .word 67729266, 542165037
    .word 130045342, 1040998107
    .word 12582931, 100724925
    .word 105939037, 848029889
    .word -9905612, -79293292
    .word 58797995, 470671233
    .word -124824741, -999207792
    .word -98922698, -791864897
    .word 85034528, 680691683
    .word -71870909, -575318416
    .word 86484410, 692297822
    .word 43262543, 346311715
    .word 77364038, 619290286
    .word -53197835, -425842592
    .word 42006164, 336254544
    .word -96859993, -775353179
    .word 14561775, 116565345
    .word -74773536, -598553614
    .word -79666411, -637720519
    .word 61536839, 492595367
    .word -68341243, -547063843
    .word -19325746, -154700389
    .word 61586562, 492993393
    .word -113659986, -909835204
    .word -81658719, -653668717
    .word -95657180, -765724798
    .word 131918181, 1055989969
    .word 56932316, 455736686
    .word 49414510, 395557508
    .word 116625571, 933574373
    .word 120207977, 962251124
    .word -42076601, -336818384
    .word -103830774, -831153485
    .word -74924354, -599760895
    .word 123297366, 986981330
    .word 88041887, 704765248
    .word -7633563, -61105800
    .word 109055377, 872975835
    .word 96674195, 773865887
    .word -37224330, -297976509
    .word -14690574, -117596367
    .word 45778167, 366448997
    .word 118844425, 951336046
    .word -51475784, -412057771
    .word 6976342, 55844821
    .word -95489327, -764381154
    .word 31623622, 253143482
    .word 104159279, 833783130
    .word -65693302, -525867378
    .word -7207366, -57694141
    .word 128193376, 1026173331
    .word -48125321, -385237697
    .word 49119459, 393195658
    .word -17531570, -140338215
    .word -45842950, -366967578
    .word 15238510, 121982532
    .word -84290247, -674733798
    .word 483609, 3871235
    .word -64659600, -517592712
    .word -75851027, -607178806
    .word -119958553, -960254513
    .word -125798003, -1006998643
    .word -121449429, -972188805
    .word -95931851, -767923508
    .word 6966731, 55767886
    .word 111219355, 890298232
    .word 124877012, 999626216
    .word 3101417, 24826489
    .word -74590150, -597085630
    .word -106061064, -849006701
    .word 41677844, 333626380
    .word -87727703, -702250241
    .word -131515345, -1052765313
    .word 924354, 7399348
    .word -90866982, -727379811
    .word 67690426, 541854127
    .word 15881323, 127128176
    .word -28753423, -230167866
    .word -90820089, -727004438
    .word 97836424, 783169398
    .word 122246870, 978572229
    .word 39342608, 314933083
    .word 105970300, 848280146
    .word 108088934, 865239569
    .word -92804983, -742893287
    .word 75863016, 607274777
    .word 121332824, 971255396
    .word 16868348, 135029199
    .word 93069016, 745006841
    .word 48943096, 391783892
    .word -39157366, -313450242
    .word -55020478, -440432641
    .word 115002134, 920578945
    .word -99581784, -797140805
    .word -55003972, -440300512
    .word -61804390, -494737082
    .word 1892507, 15149302
    .word 101359128, 811368241
    .word -134059974, -1073134777
    .word 105817842, 847059737
    .word -82222900, -658184922
    .word -83240954, -666334328
    .word 50074309, 400839123
    .word 38485616, 308072960
    .word 96077656, 769090661
    .word -31605180, -252995855
    .word 116550516, 932973566
    .word -132142397, -1057784793
    .word 73308017, 586822302
    .word -96355757, -771316828
    .word -4725806, -37829537
    .word 15175377, 121477159
    .word 80682354, 645853027
    .word -18454149, -147723355
    .word -27428934, -219565483
    .word -28391053, -227267136
    .word 25343096, 202868588
    .word -76668559, -613723057
    .word 51200060, 409850631
    .word 66878411, 535354040
    .word -13067064, -104600355
    .word -99540726, -796812141
    .word -104829071, -839144738
    .word -24710663, -197806034
    .word -96262358, -770569179
    .word -4357631, -34882338
    .word -42890591, -343334281
    .word -55940954, -447800946
    .word -21344664, -170861597
    .word 45200690, 361826360
    .word -124482626, -996469201
    .word -95307836, -762928340
    .word 133967403, 1072393757
    .word -65321159, -522888416
    .word -66429598, -531761343
    .word 29941786, 239680577
    .word -78600981, -629191874
    .word 26917344, 215470264
    .word -115684711, -926042896
    .word -119609866, -957463314
    .word -57030299, -456521029
    .word 7803580, 62466766
    .word -26084653, -208804667
    .word -110192120, -882075333
    .word 94484126, 756334635
    .word -87572164, -701005169
    .word -125456302, -1004263366
    .word 130004621, 1040672140
    .word 56360257, 451157419
    .word 108477719, 868351749
    .word 108149749, 865726386
    .word 42539963, 340527544
    .word -95014288, -760578521
    .word -126813599, -1015128373
    .word 3577397, 28636654
    .word -128913628, -1031938866
    .word 17858354, 142954084
    .word -101304524, -810931142
    .word 133292888, 1066994342
    .word -23999138, -192110358
    .word 30118176, 241092558
    .word -96466577, -772203929
    .word -69789806, -558659425
    .word -46681709, -373681748
    .word -114090790, -913283741
    .word 119598178, 957369753
    .word 12839572, 102779307
    .word 103090310, 825226155
    .word 117615011, 941494727
    .word 48236032, 386123926
    .word 76012895, 608474541
    .word 10049732, 80446957
    .word -53197579, -425840543
    .word -113839050, -911268591
    .word -7845167, -62799666
    .word 64705627, 517961152
    .word 100840673, 807218068
    .word -53837646, -430964206
    .word 116485153, 932450343
    .word 95139222, 761578604
    .word 46056828, 368679647
    .word -18066234, -144618139
    .word 45052207, 360637770
    .word 101058157, 808959002
    .word -84759658, -678491380
    .word 94539904, 756781132
    .word 22737910, 182014372
    .word -67170803, -537694605
    .word -35866541, -287107563
    .word -11725122, -93858262
    .word -58964421, -472003454
    .word -113340396, -907276923
    .word -20097467, -160877927
    .word 37122723, 297163157
    .word -52517198, -420394171
    .word 8635873, 69129177
    .word -47396574, -379404161
    .word 74206656, 594015804
    .word 115044796, 920920450
    .word -61171572, -489671446
    .word -38637400, -309287973
    .word -30213419, -241854968
    .word 120434027, 964060628
    .word -102538231, -820806826
    .word 73617224, 589297468
    .word -20410654, -163384954
    .word 128925401, 1032033107
    .word 31175436, 249555804
    .word 34637442, 277268766
    .word 97823393, 783065086
    .word 55190071, 441790214
    .word 41650489, 333407406
    .word 89535838, 716724155
    .word -4320939, -34588623
    .word 113005484, 904595990
    .word -115966046, -928294951
    .word 73248749, 586347868
    .word -89902633, -719660307
    .word -48352741, -387058168
    .word 126206409, 1010267887
    .word 70590718, 565070634
    .word -108816479, -871063484
    .word -31070849, -248718597
    .word -113251246, -906563287
    .word 104286389, 834800631
    .word -129776307, -1038844513
    .word -69885033, -559421706
    .word -65988537, -528230700
    .word 88018073, 704574620
    .word -51536029, -412540025
    .word -127452960, -1020246385
    .word -133014119, -1064762828
    .word -2605472, -20856506
    .word -88857280, -711292376
    .word 60800045, 486697415
    .word 41429631, 331639463
    .word 57618341, 461228238
    .word 64234229, 514187665
    .word -98216542, -786212199
    .word -122900818, -983807008
    .word 75494166, 604322175
    .word 93597124, 749234286
    .word 117892436, 943715483
    .word -99131864, -793539247
    .word -47646620, -381405750
    .word -20600406, -164903897
    .word -131649596, -1053839977
    .word 96836087, 775161814
    .word 56227049, 450091104
    .word 99697577, 798067715
    .word 49928339, 399670650
    .word 6380775, 51077375
    .word 98069413, 785034448
    .word 106818942, 855073428
    .word 99861677, 799381317
    .word 73504928, 588398552
    .word 16639045, 133193654
    .word 132302883, 1059069465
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
    .word -132302883, -1059069465
    .word 132302883, 1059069465
    .word -130045342, -1040998107
    .word 130045342, 1040998107
    .word -45200690, -361826360
    .word 45200690, 361826360
    .word -126346970, -1011393062
    .word 126346970, 1011393062
    .word -37122723, -297163157
    .word 37122723, 297163157
    .word 422032, 3378318
    .word -422032, -3378318
    .word -111219355, -890298232
    .word 111219355, 890298232
    .word 20858922, 166973288
    .word -20858922, -166973288
    .word 129776307, 1038844513
    .word -129776307, -1038844513
    .word 65275396, 522522088
    .word -65275396, -522522088
    .word -101359128, -811368241
    .word 101359128, 811368241
    .word -9424638, -75443151
    .word 9424638, 75443151
    .word 96466577, 772203929
    .word -96466577, -772203929
    .word -61325924, -490907016
    .word 61325924, 490907016
    .word 74924354, 599760895
    .word -74924354, -599760895
    .word -80263281, -642498396
    .word 80263281, 642498396
    .word -93597124, -749234286
    .word 93597124, 749234286
    .word 72607977, 581218561
    .word -72607977, -581218561
    .word 18454149, 147723355
    .word -18454149, -147723355
    .word 43452737, 347834196
    .word -43452737, -347834196
    .word 53837646, 430964206
    .word -53837646, -430964206
    .word 78353719, 627212570
    .word -78353719, -627212570
    .word 7207366, 57694141
    .word -7207366, -57694141
    .word -32399662, -259355593
    .word 32399662, 259355593
    .word -97823393, -783065086
    .word 97823393, 783065086
    .word -22272260, -178286897
    .word 22272260, 178286897
    .word -39342608, -314933083
    .word 39342608, 314933083
    .word -48828690, -390868085
    .word 48828690, 390868085
    .word 87572164, 701005169
    .word -87572164, -701005169
    .word -97713098, -782182187
    .word 97713098, 782182187
    .word 74773536, 598553614
    .word -74773536, -598553614
    .word -101194381, -810049460
    .word 101194381, 810049460
    .word -99697577, -798067715
    .word 99697577, 798067715
    .word 20917042, 167438532
    .word -20917042, -167438532
    .word 99540726, 796812141
    .word -99540726, -796812141
    .word -49893030, -399388006
    .word 49893030, 399388006
    .word -94539904, -756781132
    .word 94539904, 756781132
    .word 37392417, 299322027
    .word -37392417, -299322027
    .word -483609, -3871235
    .word 483609, 3871235
    .word 13589568, 108782939
    .word -13589568, -108782939
    .word 89902633, 719660307
    .word -89902633, -719660307
    .word 5573299, 44613622
    .word -5573299, -44613622
    .word -48943096, -391783892
    .word 48943096, 391783892
    .word 56649772, 453474953
    .word -56649772, -453474953
    .word 126813599, 1015128373
    .word -126813599, -1015128373
    .word 55170990, 441637472
    .word -55170990, -441637472
    .word 95657180, 765724798
    .word -95657180, -765724798
    .word 129880512, 1039678662
    .word -129880512, -1039678662
    .word 88857280, 711292376
    .word -88857280, -711292376
    .word -15410185, -123356771
    .word 15410185, 123356771
    .word 31605180, 252995855
    .word -31605180, -252995855
    .word 45858220, 367089812
    .word -45858220, -367089812
    .word -48236032, -386123926
    .word 48236032, 386123926
    .word 79031376, 632637137
    .word -79031376, -632637137
    .word -45778167, -366448997
    .word 45778167, 366448997
    .word 90151672, 721653836
    .word -90151672, -721653836
    .word 30213419, 241854968
    .word -30213419, -241854968
    .word -24396432, -195290651
    .word 24396432, 195290651
    .word -924354, -7399348
    .word 924354, 7399348
    .word -101625078, -813497140
    .word 101625078, 813497140
    .word -26917344, -215470264
    .word 26917344, 215470264
    .word -4454427, -35657179
    .word 4454427, 35657179
    .word 71870909, 575318416
    .word -71870909, -575318416
    .word -116959492, -936247373
    .word 116959492, 936247373
    .word -106818942, -855073428
    .word 106818942, 855073428
    .word 116370751, 931534568
    .word -116370751, -931534568
    .word 4357631, 34882338
    .word -4357631, -34882338
    .word -2669448, -21368626
    .word 2669448, 21368626
    .word 11725122, 93858262
    .word -11725122, -93858262
    .word 111219802, 890301810
    .word -111219802, -890301810
    .word 125798003, 1006998643
    .word -125798003, -1006998643
    .word 111087071, 889239313
    .word -111087071, -889239313
    .word 108816479, 871063484
    .word -108816479, -871063484
    .word -82271734, -658575832
    .word 82271734, 658575832
    .word 99581784, 797140805
    .word -99581784, -797140805
    .word 11260314, 90137527
    .word -11260314, -90137527
    .word 101304524, 810931142
    .word -101304524, -810931142
    .word 44177825, 353638442
    .word -44177825, -353638442
    .word -116625571, -933574373
    .word 116625571, 933574373
    .word -106707906, -854184598
    .word 106707906, 854184598
    .word -64234229, -514187665
    .word 64234229, 514187665
    .word -26599592, -212926695
    .word 26599592, 212926695
    .word 96355757, 771316828
    .word -96355757, -771316828
    .word -96777670, -774694193
    .word 96777670, 774694193
    .word 113839050, 911268591
    .word -113839050, -911268591
    .word -123889326, -991719902
    .word 123889326, 991719902
    .word 95489327, 764381154
    .word -95489327, -764381154
    .word 110157014, 881794313
    .word -110157014, -881794313
    .word 20410654, 163384954
    .word -20410654, -163384954
    .word -42486179, -340097009
    .word 42486179, 340097009
    .word 28753423, 230167866
    .word -28753423, -230167866
    .word 32471301, 259929055
    .word -32471301, -259929055
    .word -7803580, -62466766
    .word 7803580, 62466766
    .word -63746509, -510283522
    .word 63746509, 510283522
    .word 53197835, 425842592
    .word -53197835, -425842592
    .word -55206410, -441921006
    .word 55206410, 441921006
    .word 20600406, 164903897
    .word -20600406, -164903897
    .word -61417991, -491644002
    .word 61417991, 491644002
    .word 76668559, 613723057
    .word -76668559, -613723057
    .word 9558634, 76515773
    .word -9558634, -76515773
    .word 18066234, 144618139
    .word -18066234, -144618139
    .word -50939713, -407766583
    .word 50939713, 407766583
    .word 17531570, 140338215
    .word -17531570, -140338215
    .word -126330655, -1011262462
    .word 126330655, 1011262462
    .word 4320939, 34588623
    .word -4320939, -34588623
    .word -5218053, -41769918
    .word 5218053, 41769918
    .word -75863016, -607274777
    .word 75863016, 607274777
    .word 4959944, 39703785
    .word -4959944, -39703785
    .word -108477719, -868351749
    .word 108477719, 868351749
    .word 56288687, 450584509
    .word -56288687, -450584509
    .word 19325746, 154700389
    .word -19325746, -154700389
    .word 10516507, 84183437
    .word -10516507, -84183437
    .word 51536029, 412540025
    .word -51536029, -412540025
    .word -96160089, -769750528
    .word 96160089, 769750528
    .word 83240954, 666334328
    .word -83240954, -666334328
    .word 108141479, 865660186
    .word -108141479, -865660186
    .word -119598178, -957369753
    .word 119598178, 957369753
    .word -36408631, -291446932
    .word 36408631, 291446932
    .word -109055377, -872975835
    .word 109055377, 872975835
    .word -132418330, -1059993605
    .word 132418330, 1059993605
    .word -74206656, -594015804
    .word 74206656, 594015804
    .word -104978103, -840337722
    .word 104978103, 840337722
    .word 106061064, 849006701
    .word -106061064, -849006701
    .word -40959832, -327878776
    .word 40959832, 327878776
    .word 65321159, 522888416
    .word -65321159, -522888416
    .word 16714039, 133793973
    .word -16714039, -133793973
    .word -58797995, -470671233
    .word 58797995, 470671233
    .word 112981214, 904401712
    .word -112981214, -904401712
    .word -73504928, -588398552
    .word 73504928, 588398552
    .word -7980933, -63886457
    .word 7980933, 63886457
    .word 55940954, 447800946
    .word -55940954, -447800946
    .word 98749872, 790481445
    .word -98749872, -790481445
    .word 113340396, 907276923
    .word -113340396, -907276923
    .word 68407152, 547591437
    .word -68407152, -547591437
    .word 95931851, 767923508
    .word -95931851, -767923508
    .word 106881622, 855575174
    .word -106881622, -855575174
    .word 113251246, 906563287
    .word -113251246, -906563287
    .word -75196492, -601939328
    .word 75196492, 601939328
    .word 61804390, 494737082
    .word -61804390, -494737082
    .word -124840172, -999331316
    .word 124840172, 999331316
    .word 23999138, 192110358
    .word -23999138, -192110358
    .word -88380662, -707477103
    .word 88380662, 707477103
    .word 42076601, 336818384
    .word -42076601, -336818384
    .word -53910415, -431546714
    .word 53910415, 431546714
    .word 122900818, 983807008
    .word -122900818, -983807008
    .word 28273793, 226328483
    .word -28273793, -226328483
    .word -15175377, -121477159
    .word 15175377, 121477159
    .word 81870110, 655360878
    .word -81870110, -655360878
    .word -64705627, -517961152
    .word 64705627, 517961152
    .word 56456076, 451924439
    .word -56456076, -451924439
    .word -104159279, -833783130
    .word 104159279, 833783130
    .word 108036014, 864815951
    .word -108036014, -864815951
    .word -31175436, -249555804
    .word 31175436, 249555804
    .word 66025985, 528530467
    .word -66025985, -528530467
    .word -97836424, -783169398
    .word 97836424, 783169398
    .word 31943614, 255704981
    .word -31943614, -255704981
    .word 110192120, 882075333
    .word -110192120, -882075333
    .word 11488186, 91961617
    .word -11488186, -91961617
    .word 96859993, 775353179
    .word -96859993, -775353179
    .word 28440281, 227661201
    .word -28440281, -227661201
    .word -96836087, -775161814
    .word 96836087, 775161814
    .word -103506110, -828554586
    .word 103506110, 828554586
    .word -66878411, -535354040
    .word 66878411, 535354040
    .word -49425724, -395647274
    .word 49425724, 395647274
    .word -101058157, -808959002
    .word 101058157, 808959002
    .word 83666550, 669741175
    .word -83666550, -669741175
    .word -15238510, -121982532
    .word 15238510, 121982532
    .word 127794996, 1022984344
    .word -127794996, -1022984344
    .word 115966046, 928294951
    .word -115966046, -928294951
    .word -118196214, -946147191
    .word 118196214, 946147191
    .word -16868348, -135029199
    .word 16868348, 135029199
    .word -25143008, -201266907
    .word 25143008, 201266907
    .word -42539963, -340527544
    .word 42539963, 340527544
    .word -109339441, -875249735
    .word 109339441, 875249735
    .word 113659986, 909835204
    .word -113659986, -909835204
    .word 81027692, 648617418
    .word -81027692, -648617418
    .word 133014119, 1064762828
    .word -133014119, -1064762828
    .word -30595871, -244916452
    .word 30595871, 244916452
    .word -38485616, -308072960
    .word 38485616, 308072960
    .word -74115310, -593284590
    .word 74115310, 593284590
    .word -103090310, -825226155
    .word 103090310, 825226155
    .word -52798979, -422649795
    .word 52798979, 422649795
    .word 37224330, 297976509
    .word -37224330, -297976509
    .word 68234473, 546209162
    .word -68234473, -546209162
    .word 61171572, 489671446
    .word -61171572, -489671446
    .word 10525209, 84253096
    .word -10525209, -84253096
    .word 87727703, 702250241
    .word -87727703, -702250241
    .word 75499725, 604366674
    .word -75499725, -604366674
    .word -29941786, -239680577
    .word 29941786, 239680577
    .word 133772306, 1070832028
    .word -133772306, -1070832028
    .word 98922698, 791864897
    .word -98922698, -791864897
    .word -103846558, -831279834
    .word 103846558, 831279834
    .word -6380775, -51077375
    .word 6380775, 51077375
    .word -14527469, -116290730
    .word 14527469, 116290730
    .word 24710663, 197806034
    .word -24710663, -197806034
    .word -129686296, -1038123985
    .word 129686296, 1038123985
    .word 67170803, 537694605
    .word -67170803, -537694605
    .word -21979690, -175944908
    .word 21979690, 175944908
    .word 75851027, 607178806
    .word -75851027, -607178806
    .word 83151061, 665614745
    .word -83151061, -665614745
    .word -126206409, -1010267887
    .word 126206409, 1010267887
    .word 90607280, 725300926
    .word -90607280, -725300926
    .word 55020478, 440432641
    .word -55020478, -440432641
    .word 25952670, 207748159
    .word -25952670, -207748159
    .word 128913628, 1031938866
    .word -128913628, -1031938866
    .word 21168874, 169454418
    .word -21168874, -169454418
    .word -56932316, -455736686
    .word 56932316, 455736686
    .word 47244884, 378189899
    .word -47244884, -378189899
    .word -41429631, -331639463
    .word 41429631, 331639463
    .word -22740790, -182037426
    .word 22740790, 182037426
    .word 132142397, 1057784793
    .word -132142397, -1057784793
    .word -34422968, -275551927
    .word 34422968, 275551927
    .word -10049732, -80446957
    .word 10049732, 80446957
    .word -107780798, -862772976
    .word 107780798, 862772976
    .word 51475784, 412057771
    .word -51475784, -412057771
    .word 95199981, 762064973
    .word -95199981, -762064973
    .word 102538231, 820806826
    .word -102538231, -820806826
    .word -68759687, -550413440
    .word 68759687, 550413440
    .word -67690426, -541854127
    .word 67690426, 541854127
    .word 86485179, 692303978
    .word -86485179, -692303978
    .word 119609866, 957463314
    .word -119609866, -957463314
    .word -20042781, -160440172
    .word 20042781, 160440172
    .word -43262543, -346311715
    .word 43262543, 346311715
    .word 71570792, 572916014
    .word -71570792, -572916014
    .word 99131864, 793539247
    .word -99131864, -793539247
    .word -12357717, -98922113
    .word 12357717, 98922113
    .word 28391053, 227267136
    .word -28391053, -227267136
    .word -103496378, -828476683
    .word 103496378, 828476683
    .word -95139222, -761578604
    .word 95139222, 761578604
    .word 99279605, 794721897
    .word -99279605, -794721897
    .word 48125321, 385237697
    .word -48125321, -385237697
    .word 123607101, 989460723
    .word -123607101, -989460723
    .word -41650489, -333407406
    .word 41650489, 333407406
    .word -7446495, -59608342
    .word 7446495, 59608342
    .word -108088934, -865239569
    .word 108088934, 865239569
    .word -65604153, -525153750
    .word 65604153, 525153750
    .word -130004621, -1040672140
    .word 130004621, 1040672140
    .word -126713515, -1014327212
    .word 126713515, 1014327212
    .word -61536839, -492595367
    .word 61536839, 492595367
    .word 89589924, 717157107
    .word -89589924, -717157107
    .word 65988537, 528230700
    .word -65988537, -528230700
    .word -116455545, -932213334
    .word 116455545, 932213334
    .word -105817842, -847059737
    .word 105817842, 847059737
    .word 37922886, 303568370
    .word -37922886, -303568370
    .word 46681709, 373681748
    .word -46681709, -373681748
    .word 54335186, 434946957
    .word -54335186, -434946957
    .word -88041887, -704765248
    .word 88041887, 704765248
    .word 29545467, 236508088
    .word -29545467, -236508088
    .word -8635873, -69129177
    .word 8635873, 69129177
    .word 102531445, 820752505
    .word -102531445, -820752505
    .word -3101417, -24826489
    .word 3101417, 24826489
    .word -19468529, -155843351
    .word 19468529, 155843351
    .word 95307836, 762928340
    .word -95307836, -762928340
    .word 2611614, 20905672
    .word -2611614, -20905672
    .word -105939037, -848029889
    .word 105939037, 848029889
    .word -97897214, -783656015
    .word 97897214, 783656015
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
.Lwntt_f2_layers_256:
    .word 1, 8
    .word -99861677, -799381317
    .word 1, 8
    .word -16639045, -133193654
    .word -12582931, -100724925
    .word -67729266, -542165037
    .word -49928339, -399670650
    .word 131649596, 1053839977
    .word -99861677, -799381317
    .word -98069413, -785034448
    .word -6741907, -53968195
    .word 44223797, 354006443
    .word -117892436, -943715483
    .word 98216542, 786212199
    .word -49928339, -399670650
    .word -56227049, -450091104
    .word -66627799, -533347920
    .word -121933950, -976067341
    .word -60800045, -486697415
    .word 127452960, 1020246385
    .word 131649596, 1053839977
    .word 47646620, 381405750
    .word 16401425, 131291534
    .word 82643231, 661549623
    .word 69885033, 559421706
    .word 31070849, 248718597
    .word -117892436, -943715483
    .word -75494166, -604322175
    .word 68691269, 549865761
    .word -110165306, -881860690
    .word 48352741, 387058168
    .word -113005484, -904595990
    .word 98216542, 786212199
    .word -57618341, -461228238
    .word -15849979, -126877271
    .word 76663950, 613686162
    .word -55190071, -441790214
    .word -128925401, -1032033107
    .word -60800045, -486697415
    .word 2605472, 20856506
    .word -7933004, -63502791
    .word -73171330, -585728138
    .word -120434027, -964060628
    .word -115044796, -920920450
    .word 127452960, 1020246385
    .word -88018073, -704574620
    .word -50925505, -407652850
    .word 39022822, 312373232
    .word 52517198, 420394171
    .word 58964421, 472003454
    .word 69885033, 559421706
    .word -104286389, -834800631
    .word 132229216, 1058479769
    .word 89014870, 712553866
    .word -22737910, -182014372
    .word -45052207, -360637770
    .word 31070849, 248718597
    .word -70590718, -565070634
    .word 72697127, 581932197
    .word -68817564, -550876738
    .word -116485153, -932450343
    .word 7845167, 62799666
    .word 48352741, 387058168
    .word -73248749, -586347868
    .word -101493997, -812447852
    .word 61088290, 489004783
    .word -76012895, -608474541
    .word -12839572, -102779307
    .word -113005484, -904595990
    .word -89535838, -716724155
    .word 35837229, 286872924
    .word -16850576, -134886936
    .word 69789806, 558659425
    .word -133292888, -1066994342
    .word -55190071, -441790214
    .word -34637442, -277268766
    .word 118622795, 949561923
    .word 35205494, 281815958
    .word -3577397, -28636654
    .word -108149749, -865726386
    .word -128925401, -1032033107
    .word -73617224, -589297468
    .word 31745205, 254116740
    .word 18231904, 145944309
    .word 125456302, 1004263366
    .word 26084653, 208804667
    .word -120434027, -964060628
    .word 38637400, 309287973
    .word 73411920, 587654033
    .word 12157829, 97322032
    .word 115684711, 926042896
    .word 66429598, 531761343
    .word -115044796, -920920450
    .word 47396574, 379404161
    .word 109583034, 877199669
    .word 104683881, 837982509
    .word 124482626, 996469201
    .word 42890591, 343334281
    .word 52517198, 420394171
    .word 20097467, 160877927
    .word 50099529, 401041007
    .word 126142805, 1009758744
    .word 104829071, 839144738
    .word -51200060, -409850631
    .word 58964421, 472003454
    .word 35866541, 287107563
    .word -111613518, -893453461
    .word -112666230, -901880301
    .word 27428934, 219565483
    .word 4725806, 37829537
    .word -22737910, -182014372
    .word 84759658, 678491380
    .word 19256646, 154147251
    .word -115677801, -925987583
    .word -116550516, -932973566
    .word -50074309, -400839123
    .word -45052207, -360637770
    .word -46056828, -368679647
    .word 34121762, 273140807
    .word -116018744, -928716792
    .word 134059974, 1073134777
    .word 55003972, 440300512
    .word -116485153, -932450343
    .word -100840673, -807218068
    .word 128428115, 1028052390
    .word -132005654, -1056690181
    .word 39157366, 313450242
    .word -121332824, -971255396
    .word 7845167, 62799666
    .word 53197579, 425840543
    .word -92951838, -744068845
    .word -53235478, -426143920
    .word -105970300, -848280146
    .word 90820089, 727004438
    .word -76012895, -608474541
    .word -117615011, -941494727
    .word -27392217, -219271568
    .word -661002, -5291246
    .word 90866982, 727379811
    .word -41677844, -333626380
    .word -12839572, -102779307
    .word 114090790, 913283741
    .word 110540941, 884867605
    .word 314270, 2515695
    .word -124877012, -999626216
    .word 121449429, 972188805
    .word 69789806, 558659425
    .word -30118176, -241092558
    .word -2313586, -18519992
    .word -42387662, -339308392
    .word 64659600, 517592712
    .word 45842950, 366967578
    .word -133292888, -1066994342
    .word -17858354, -142954084
    .word 110295535, 882903158
    .word -40490817, -324124365
    .word -128193376, -1026173331
    .word -31623622, -253143482
    .word -3577397, -28636654
    .word 95014288, 760578521
    .word 40179326, 321630915
    .word 133217946, 1066394440
    .word -118844425, -951336046
    .word -96674195, -773865887
    .word -108149749, -865726386
    .word -56360257, -451157419
    .word 54692928, 437810641
    .word 132347299, 1059425010
    .word -123297366, -986981330
    .word -120207977, -962251124
    .word 125456302, 1004263366
    .word -94484126, -756334635
    .word 121987043, 976492344
    .word -14782829, -118334857
    .word -131918181, -1055989969
    .word -61586562, -492993393
    .word 26084653, 208804667
    .word 57030299, 456521029
    .word 81578196, 653024140
    .word 15778675, 126306491
    .word 79666411, 637720519
    .word -42006164, -336254544
    .word 115684711, 926042896
    .word 78600981, 629191874
    .word 56710356, 453959921
    .word 79691398, 637920537
    .word -86484410, -692297822
    .word 124824741, 999207792
    .word 66429598, 531761343
    .word -133967403, -1072393757
    .word 46627160, 373245089
    .word -91419646, -731803823
    .word -12582931, -100724925
    .word -6741907, -53968195
    .word 124482626, 996469201
    .word 21344664, 170861597
    .word 123434626, 988080081
    .word 85399664, 683614555
    .word -66627799, -533347920
    .word 16401425, 131291534
    .word 42890591, 343334281
    .word 96262358, 770569179
    .word -91849662, -735246052
    .word 106712339, 854220083
    .word 68691269, 549865761
    .word -15849979, -126877271
    .word 104829071, 839144738
    .word 13067064, 104600355
    .word -33436694, -267656916
    .word 99745014, 798447443
    .word -7933004, -63502791
    .word -50925505, -407652850
    .word -51200060, -409850631
    .word -25343096, -202868588
    .word 45555636, 364667662
    .word -18759269, -150165805
    .word 132229216, 1058479769
    .word 72697127, 581932197
    .word 27428934, 219565483
    .word -80682354, -645853027
    .word -119765948, -958712732
    .word -55185143, -441750766
    .word -101493997, -812447852
    .word 35837229, 286872924
    .word 4725806, 37829537
    .word -73308017, -586822302
    .word 59263600, 474398348
    .word 31147538, 249332484
    .word 118622795, 949561923
    .word 31745205, 254116740
    .word -116550516, -932973566
    .word -96077656, -769090661
    .word 65769346, 526476102
    .word 106055787, 848964460
    .word 73411920, 587654033
    .word 109583034, 877199669
    .word -50074309, -400839123
    .word 82222900, 658184922
    .word 76320289, 610935195
    .word -26605614, -212974901
    .word 50099529, 401041007
    .word -111613518, -893453461
    .word 134059974, 1073134777
    .word -1892507, -15149302
    .word 112275059, 898749022
    .word -113356605, -907406674
    .word 19256646, 154147251
    .word 34121762, 273140807
    .word 55003972, 440300512
    .word -115002134, -920578945
    .word 77580198, 621020623
    .word 108086329, 865218716
    .word 128428115, 1028052390
    .word -92951838, -744068845
    .word 39157366, 313450242
    .word -93069016, -745006841
    .word -75947121, -607948028
    .word 14036519, 112360731
    .word -27392217, -219271568
    .word 110540941, 884867605
    .word -121332824, -971255396
    .word 92804983, 742893287
    .word 47488058, 380136479
    .word 19279276, 154328402
    .word -2313586, -18519992
    .word 110295535, 882903158
    .word -105970300, -848280146
    .word -122246870, -978572229
    .word -3915883, -31346196
    .word 84472860, 676195595
    .word 40179326, 321630915
    .word 54692928, 437810641
    .word 90820089, 727004438
    .word -15881323, -127128176
    .word -15747493, -126056883
    .word -58104268, -465118028
    .word 121987043, 976492344
    .word 81578196, 653024140
    .word 90866982, 727379811
    .word 131515345, 1052765313
    .word 130426524, 1044049425
    .word -18901143, -151301491
    .word 56710356, 453959921
    .word 46627160, 373245089
    .word -41677844, -333626380
    .word 74590150, 597085630
    .word 6146399, 49201222
    .word 28012168, 224234205
    .word 123434626, 988080081
    .word -91849662, -735246052
    .word -124877012, -999626216
    .word -6966731, -55767886
    .word -79980526, -640234974
    .word 120539556, 964905376
    .word -33436694, -267656916
    .word 45555636, 364667662
    .word 121449429, 972188805
    .word 119958553, 960254513
    .word -102683940, -821973210
    .word 57791657, 462615612
    .word -119765948, -958712732
    .word 59263600, 474398348
    .word 64659600, 517592712
    .word 84290247, 674733798
    .word -100312042, -802986437
    .word -85645649, -685583636
    .word 65769346, 526476102
    .word 76320289, 610935195
    .word 45842950, 366967578
    .word -49119459, -393195658
    .word 27273418, 218320596
    .word 77293901, 618728848
    .word 112275059, 898749022
    .word 77580198, 621020623
    .word -128193376, -1026173331
    .word 65693302, 525867378
    .word 117649625, 941771808
    .word 48097641, 385016122
    .word -75947121, -607948028
    .word 47488058, 380136479
    .word -31623622, -253143482
    .word -6976342, -55844821
    .word -46393423, -371374051
    .word 64590130, 517036612
    .word -3915883, -31346196
    .word -15747493, -126056883
    .word -118844425, -951336046
    .word 14690574, 117596367
    .word 16348744, 130869828
    .word -67471480, -540101490
    .word 130426524, 1044049425
    .word 6146399, 49201222
    .word -96674195, -773865887
    .word 7633563, 61105800
    .word 75287936, 602671327
    .word -90219239, -722194702
    .word -79980526, -640234974
    .word -102683940, -821973210
    .word -123297366, -986981330
    .word 103830774, 831153485
    .word 124043812, 992956545
    .word -81362595, -651298278
    .word -100312042, -802986437
    .word 27273418, 218320596
    .word -120207977, -962251124
    .word -49414510, -395557508
    .word -82457196, -660060434
    .word 72760719, 582441244
    .word 117649625, 941771808
    .word -46393423, -371374051
    .word -131918181, -1055989969
    .word 81658719, 653668717
    .word -115709756, -926243379
    .word 20459843, 163778706
    .word 16348744, 130869828
    .word 75287936, 602671327
    .word -61586562, -492993393
    .word 68341243, 547063843
    .word -127014424, -1016735955
    .word -12509264, -100135229
    .word 124043812, 992956545
    .word -82457196, -660060434
    .word 79666411, 637720519
    .word -14561775, -116565345
    .word -83239208, -666320351
    .word 27379908, 219173036
    .word -115709756, -926243379
    .word -127014424, -1016735955
    .word -42006164, -336254544
    .word -77364038, -619290286
    .word 119422136, 955960556
    .word -133707842, -1070316001
    .word -83239208, -666320351
    .word 119422136, 955960556
    .word -86484410, -692297822
    .word -85034528, -680691683
    .word -86186153, -689910309
    .word -40036210, -320485288
    .word -86186153, -689910309
    .word 361943, 2897312
    .word 124824741, 999207792
    .word 9905612, 79293292
    .word 361943, 2897312
    .word 43665598, 349538124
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
    .word 97038672, 97038672, 97038672, 97038672
    .word 1553756752, 1553756752, 1553756752, 1553756752
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 86423667, 86423667, 86423667, 86423667
    .word 173051313, 173051313, 173051313, 173051313
    .word 2770850429, 2770850429, 2770850429, 2770850429
    .word 105897370, 105897370, 105897370, 105897370
.Lwntt_f3_1024:
    .word 1, 8
    .word 133442585, 1068323139
    .word -107305044, -859069550
    .word -58426802, -467757010
    .word -81339244, -651190896
    .word 3631729, 29075127
    .word -90947684, -728114756
    .word -75536896, -604738089
    .word 30300792, 242584009
    .word -35228891, -282037698
    .word -116914738, -936003450
    .word -93555241, -748990502
    .word -55467790, -444067563
    .word 81943665, 656029808
    .word 98724991, 790378816
    .word -127990979, -1024678325
    .word -129606198, -1037609548
    .word -93014947, -744664982
    .word 130001433, 1040773746
    .word -117631807, -941744207
    .word -131129081, -1049801542
    .word -53423951, -427704867
    .word -95398307, -763745837
    .word 93754267, 750583877
    .word 2711661, 21709188
    .word 65048873, 520772407
    .word -129076844, -1033371612
    .word -13609366, -108954728
    .word 34404097, 275434509
    .word -103210317, -826287724
    .word 46505174, 372314082
    .word -50981668, -408152282
    .word -107095923, -857395356
    .word -103787034, -830904842
    .word -30293624, -242526623
    .word 11942637, 95611123
    .word -4860571, -38913069
    .word 11081794, 88719332
    .word -101214325, -810308084
    .word -68878546, -551432247
    .word 76918016, 615795148
    .word -14482267, -115943055
    .word 52215564, 418030685
    .word -14918832, -119438135
    .word 71559708, 572897264
    .word 110786819, 886944166
    .word 67984579, 544275269
    .word -17464639, -139819518
    .word -126188716, -1010249653
    .word 112010690, 896742310
    .word -108804838, -871076696
    .word 45589645, 364984481
    .word 117587162, 941386785
    .word -96480803, -772412153
    .word -58729809, -470182842
    .word -62832928, -503031854
    .word -120743649, -966657189
    .word -124988070, -1000637445
    .word -37154006, -297449906
    .word -93249713, -746544487
    .word -36733967, -294087131
    .word 75062911, 600943430
    .word 101925636, 816002743
    .word -19888508, -159224683
    .word 29412250, 235470463
    .word -26405340, -211397551
    .word -40908242, -327505807
    .word -104649168, -837806969
    .word 76555294, 612891245
    .word 51548017, 412686395
    .word -41082266, -328899020
    .word -75186731, -601934716
    .word 13820366, 110643966
    .word 123767920, 990869091
    .word -24546140, -196513050
    .word -112465983, -900387324
    .word -71465614, -572143961
    .word 43523330, 348441845
    .word -50279506, -402530869
    .word -38832494, -310887652
    .word -17796552, -142476769
    .word -124395790, -995895732
    .word 101426189, 812004239
    .word -89499916, -716524123
    .word -105590735, -845345026
    .word -103331858, -827260765
    .word 95047625, 760938325
    .word -129706093, -1038409294
    .word 57796382, 462709953
    .word 6488075, 51942644
    .word 86877441, 695528946
    .word 29675240, 237575925
    .word 82170291, 657844145
    .word -126320757, -1011306755
    .word 24918968, 199497860
    .word -87733063, -702378939
    .word -38583562, -308894736
    .word -50809794, -406776282
    .word -22547680, -180513651
    .word -20617646, -165062062
    .word -20670559, -165485677
    .word -16948437, -135686876
    .word 3127952, 25041957
    .word 87767453, 702654261
    .word 98853020, 791403799
    .word -7807673, -62507165
    .word 102044759, 816956426
    .word -41266142, -330371106
    .word -83472765, -668271574
    .word -8924983, -71452197
    .word -91967676, -736280673
    .word 116779911, 934924043
    .word 14466423, 115816210
    .word -57924486, -463735536
    .word 58211006, 466029376
    .word -49576719, -396904452
    .word 8764521, 70167560
    .word 62253680, 498394473
    .word 13473107, 107863857
    .word 51024702, 408496806
    .word -50219428, -402049893
    .word 70309073, 562884851
    .word -105971967, -848397117
    .word -116228332, -930508177
    .word -90562610, -725031907
    .word 19330709, 154759020
    .word -35195957, -281774032
    .word 124116485, 993659654
    .word -31038762, -248492096
    .word 61737868, 494264953
    .word -111572117, -893231155
    .word 71561223, 572909393
    .word 24210948, 193829548
    .word 53585413, 428997510
    .word -15249499, -122085410
    .word 34727164, 278020940
    .word -18935704, -151596664
    .word -19777712, -158337665
    .word -123058121, -985186537
    .word -113794986, -911027141
    .word -88719717, -710277956
    .word 121321310, 971281864
    .word 99328078, 795207048
    .word 72553087, 580850121
    .word 93316167, 747076508
    .word 122168466, 978064080
    .word -62895071, -503529362
    .word -39286469, -314522114
    .word -17186069, -137589325
    .word -101457384, -812253982
    .word -121480377, -972555333
    .word 133841644, 1071517951
    .word 44441293, 355790932
    .word 11396264, 91236936
    .word 34714216, 277917280
    .word -107099875, -857426995
    .word -111305820, -891099217
    .word -46380005, -371311996
    .word -38984848, -312107377
    .word 97690615, 782097743
    .word -124852217, -999549824
    .word -116024817, -928878864
    .word -96904491, -775804141
    .word -37285314, -298501140
    .word -5867666, -46975734
    .word -76276687, -610660755
    .word 82259678, 658559765
    .word 129126155, 1033766389
    .word 33713482, 269905540
    .word -73893407, -591580540
    .word -95584845, -765239235
    .word 9543039, 76400269
    .word -48380745, -387329647
    .word 71166630, 569750335
    .word 68565592, 548926780
    .word 102259006, 818671658
    .word -69000614, -552409507
    .word 79796610, 638840779
    .word 126393206, 1011886772
    .word -107673961, -862023049
    .word 42922025, 343627879
    .word -115757316, -926737287
    .word 43194919, 345812631
    .word -4628868, -37058086
    .word -29053634, -232599432
    .word 57089553, 457051177
    .word 12287829, 98374683
    .word -8403776, -67279485
    .word 2752907, 22039398
    .word 44967152, 360000887
    .word -91913168, -735844290
    .word -27665242, -221484155
    .word -20769484, -166277657
    .word 13806275, 110531155
    .word -129604674, -1037597347
    .word -51562949, -412805939
    .word -45426582, -363679021
    .word -104780187, -838855889
    .word 102450150, 820201931
    .word 116554065, 933115951
    .word -20183790, -161588670
    .word 49990984, 400221001
    .word 44036641, 352551343
    .word 23988789, 192050974
    .word 71697029, 573996638
    .word 111271018, 890820597
    .word -3270428, -26182601
    .word 47870358, 383243559
    .word 21397169, 171302817
    .word -99590441, -797307490
    .word 65090038, 521101969
    .word 39784859, 318512156
    .word 131619706, 1053729419
    .word -75380099, -603482794
    .word -7637510, -61144864
    .word -130648283, -1045952338
    .word -102778035, -822826933
    .word 109556694, 877095953
    .word -82332204, -659140398
    .word -128373945, -1027744299
    .word -41818375, -334792208
    .word -101201243, -810203352
    .word -71410868, -571705672
    .word 6229225, 49870326
    .word 126813619, 1015252541
    .word 75739539, 606360421
    .word 17083673, 136769557
    .word -66747065, -534367901
    .word 129033063, 1033021107
    .word 5926701, 47448360
    .word -47474119, -380071323
    .word -106874234, -855620544
    .word -72022934, -576605789
    .word 115891776, 927813756
    .word -118064278, -945206510
    .word 67861489, 543289827
    .word -127572623, -1021329024
    .word -29247516, -234151625
    .word 115288331, 922982657
    .word -76299803, -610845819
    .word -98010531, -784658946
    .word -80352293, -643289501
    .word 45063799, 360774630
    .word 77978256, 624283284
    .word -87872672, -703496630
    .word -99892079, -799722363
    .word 95839050, 767274366
    .word 9693497, 77604815
    .word 46464384, 371987522
    .word -71299910, -570817357
    .word 12349704, 98870046
    .word 91532030, 732792951
    .word -48854145, -391119623
    .word -58438625, -467851663
    .word 7888119, 63151205
    .word -98588829, -789288721
    .word -25903813, -207382395
    .word -37928749, -303652393
    .word 10584665, 84739385
    .word -130306600, -1043216871
    .word -11321651, -90639594
    .word 27283207, 218425635
    .word -119221994, -954475027
    .word 130102142, 1041580008
    .word -14673942, -117477579
    .word 91943235, 736085002
    .word -70834905, -567094590
    .word 56887308, 455432031
    .word -36239908, -290131762
    .word 36141659, 289345194
    .word 73547249, 588809247
    .word -51761540, -414395831
    .word 115262638, 922776963
    .word 12331710, 98725989
    .word -68405061, -547641591
    .word 14872489, 119067119
    .word 45387332, 363364791
    .word 115084511, 921350902
    .word 2358701, 18883439
    .word -38495666, -308191053
    .word 6729992, 53879398
    .word 107713434, 862339065
    .word -70042133, -560747766
    .word -44818786, -358813089
    .word -6726563, -53851946
    .word 119672986, 958085607
    .word -123491764, -988658223
    .word 73734931, 590311803
    .word 62861847, 503263375
    .word -5461299, -43722415
    .word -42574134, -340842711
    .word 28976819, 231984462
    .word 30119358, 241131473
    .word -86923890, -695900810
    .word -109222062, -874416935
    .word -16234804, -129973627
    .word -47827327, -382899058
    .word -42562577, -340750188
    .word 119788763, 959012502
    .word -26075223, -208754680
    .word 99947178, 800163478
    .word 30300775, 242583873
    .word 110396805, 883821767
    .word 97837916, 783277014
    .word 94983846, 760427719
    .word -13894887, -111240571
    .word 20204272, 161752647
    .word 35402525, 283427788
    .word 83180857, 665934599
    .word -108241964, -866570404
    .word -30601498, -244991420
    .word -28358813, -227036790
    .word 131613045, 1053676091
    .word 7106802, 56896088
    .word -105272011, -842793365
    .word 103948789, 832199830
    .word 123690118, 990246218
    .word 60106235, 481202321
    .word 36869878, 295175216
    .word 75048436, 600827545
    .word 108459410, 868311247
    .word 117687682, 942191534
    .word 280303, 2244068
    .word 58843299, 471091428
    .word -35371113, -283176307
    .word 115044689, 921032093
    .word 131576370, 1053382476
    .word 18101932, 144921599
    .word -24936990, -199642142
    .word -53252522, -426332430
    .word -112014760, -896774894
    .word -87085736, -697196527
    .word -6906737, -55294395
    .word 19876764, 159130662
    .word -127774632, -1022946280
    .word 30729474, 246015979
    .word 50295188, 402656417
    .word -114049434, -913064217
    .word -77603679, -621284472
    .word -89043839, -712872833
    .word 80515247, 644594088
    .word -92600743, -741348921
    .word 89970380, 720290594
    .word 76485970, 612336246
    .word 30970940, 247949122
    .word -25972478, -207932117
    .word -102184783, -818077439
    .word 126726593, 1014555823
    .word -34172914, -273583690
    .word -121446269, -972282269
    .word 116740992, 934612463
    .word -65143703, -521531603
    .word -63557131, -508829724
    .word 110195071, 882206712
    .word 105803468, 847048137
    .word 27376993, 219176473
    .word -24684128, -197617763
    .word -63856509, -511226504
    .word -47518942, -380430170
    .word 54232162, 434175294
    .word -128837141, -1031452583
    .word -103683814, -830078477
    .word 116672775, 934066327
    .word 103853865, 831439882
    .word -5320944, -42598752
    .word 50289814, 402613393
    .word 36181002, 289660168
    .word -133822573, -1071365271
    .word 57136779, 457429261
    .word -31711367, -253876880
    .word -28076412, -224775926
    .word 111641318, 893785168
    .word -101852312, -815415721
    .word 15496075, 124059463
    .word -82539638, -660801087
    .word -17767129, -142241212
    .word -55250148, -442325151
    .word 36369307, 291167713
    .word -38511921, -308321188
    .word -123156169, -985971495
    .word -6031393, -48286510
    .word 92098917, 737331371
    .word -24694287, -197699094
    .word -27934678, -223641223
    .word -58259282, -466415867
    .word -459157, -3675948
    .word 20887735, 167224358
    .word 18542437, 148448222
    .word -28640274, -229290128
    .word 51833340, 414970652
    .word 107131780, 857682422
    .word 109968917, 880396154
    .word 11380972, 91114510
    .word -76371261, -611417902
    .word -15406360, -123341217
    .word 115983194, 928545636
    .word -30203570, -241805663
    .word -49942973, -399836632
    .word 51242278, 410238690
    .word -51122379, -409278795
    .word 40994991, 328200308
    .word -312111, -2498718
    .word 10959597, 87741039
    .word 123095989, 985489703
    .word -34072545, -272780149
    .word -56601823, -453146477
    .word 74805955, 598886275
    .word -67116803, -537327973
    .word 115469997, 924437050
    .word 86607281, 693366082
    .word -54260458, -434401828
    .word -32509495, -260266584
    .word -56561842, -452826394
    .word -27909770, -223441813
    .word -17930061, -143545623
    .word -22603673, -180961924
    .word -78140656, -625583437
    .word 28679382, 229603222
    .word 33973545, 271987569
    .word 4000073, 32024039
    .word 61413098, 491664888
    .word 17974967, 143905135
    .word -60560977, -484842924
    .word 80518228, 644617954
    .word -98467925, -788320780
    .word -45657776, -365529929
    .word -6797791, -54422188
    .word 46604072, 373105845
    .word 70657711, 565675999
    .word -27754448, -222198326
    .word 3633928, 29092732
    .word -104004075, -832642442
    .word 10858468, 86931414
    .word 36171865, 289587019
    .word 15085836, 120775146
    .word 90330712, 723175363
    .word 18668997, 149461444
    .word -121254563, -970747497
    .word -78088128, -625162905
    .word -116817806, -935227426
    .word 17556350, 140553744
    .word -118383974, -947765953
    .word -18008862, -144176493
    .word 67614240, 541310386
    .word -26605439, -212999517
    .word 67499548, 540392177
    .word 80443134, 644016762
    .word 30975027, 247981842
    .word 24292400, 194481642
    .word -87381496, -699564342
    .word 68962429, 552103803
    .word -119729231, -958535897
    .word -31706541, -253838244
    .word -75637651, -605544720
    .word -41522456, -332423121
    .word 117670384, 942053049
    .word -94259382, -754627759
    .word 8659331, 69325423
    .word -92533149, -740807773
    .word -59714453, -478065768
    .word 77818794, 623006653
    .word 10290379, 82383371
    .word 20856539, 166974607
    .word -57641592, -461470726
    .word 106915679, 855952347
    .word 51369577, 411257829
    .word 26676064, 213564931
    .word 11345311, 90829013
    .word 53025163, 424512224
    .word -105652110, -845836386
    .word -5209716, -41708276
    .word -126336372, -1011431767
    .word -1666775, -13343973
    .word 60678143, 485780939
    .word 15604219, 124925250
    .word -49464749, -396008035
    .word -133598876, -1069574384
    .word 71001408, 568427591
    .word 41741428, 334176181
    .word 9514119, 76168739
    .word -55618382, -445273182
    .word 77795029, 622816394
    .word -133069268, -1065334414
    .word -21510244, -172208080
    .word 51025514, 408503307
    .word -63335404, -507054608
    .word 116239270, 930595745
    .word -70258918, -562483317
    .word 91301243, 730945302
    .word -92226001, -738348788
    .word -64505224, -516420027
    .word 55540912, 444652968
    .word 50385481, 403379290
    .word 64658589, 517647847
    .word 83523158, 668675014
    .word 101405307, 811837060
    .word 95842375, 767300985
    .word 39232376, 314089053
    .word 14862254, 118985179
    .word 132748965, 1062770112
    .word -55876804, -447342073
    .word 96282750, 770826567
    .word 123518227, 988870082
    .word 121183688, 970180082
    .word -99785705, -798870747
    .word -14274391, -114278828
    .word -89315462, -715047410
    .word 47959766, 383959347
    .word 128511027, 1028841758
    .word 69947790, 559992469
    .word -75077752, -601062245
    .word -115907454, -927939272
.Lwntt_f3_8:
    .word 1, 8
    .word -31038762, -248492096
    .word -25903813, -207382395
    .word -58259282, -466415867
.Lwntt_i3_1024:
    .word 1, 8
    .word 115907454, 927939272
    .word 75077752, 601062245
    .word -69947790, -559992469
    .word -128511027, -1028841758
    .word -47959766, -383959347
    .word 89315462, 715047410
    .word 14274391, 114278828
    .word 99785705, 798870747
    .word -121183688, -970180082
    .word -123518227, -988870082
    .word -96282750, -770826567
    .word 55876804, 447342073
    .word -132748965, -1062770112
    .word -14862254, -118985179
    .word -39232376, -314089053
    .word -95842375, -767300985
    .word -101405307, -811837060
    .word -83523158, -668675014
    .word -64658589, -517647847
    .word -50385481, -403379290
    .word -55540912, -444652968
    .word 64505224, 516420027
    .word 92226001, 738348788
    .word -91301243, -730945302
    .word 70258918, 562483317
    .word -116239270, -930595745
    .word 63335404, 507054608
    .word -51025514, -408503307
    .word 21510244, 172208080
    .word 133069268, 1065334414
    .word -77795029, -622816394
    .word 55618382, 445273182
    .word -9514119, -76168739
    .word -41741428, -334176181
    .word -71001408, -568427591
    .word 133598876, 1069574384
    .word 49464749, 396008035
    .word -15604219, -124925250
    .word -60678143, -485780939
    .word 1666775, 13343973
    .word 126336372, 1011431767
    .word 5209716, 41708276
    .word 105652110, 845836386
    .word -53025163, -424512224
    .word -11345311, -90829013
    .word -26676064, -213564931
    .word -51369577, -411257829
    .word -106915679, -855952347
    .word 57641592, 461470726
    .word -20856539, -166974607
    .word -10290379, -82383371
    .word -77818794, -623006653
    .word 59714453, 478065768
    .word 92533149, 740807773
    .word -8659331, -69325423
    .word 94259382, 754627759
    .word -117670384, -942053049
    .word 41522456, 332423121
    .word 75637651, 605544720
    .word 31706541, 253838244
    .word 119729231, 958535897
    .word -68962429, -552103803
    .word 87381496, 699564342
    .word -24292400, -194481642
    .word -30975027, -247981842
    .word -80443134, -644016762
    .word -67499548, -540392177
    .word 26605439, 212999517
    .word -67614240, -541310386
    .word 18008862, 144176493
    .word 118383974, 947765953
    .word -17556350, -140553744
    .word 116817806, 935227426
    .word 78088128, 625162905
    .word 121254563, 970747497
    .word -18668997, -149461444
    .word -90330712, -723175363
    .word -15085836, -120775146
    .word -36171865, -289587019
    .word -10858468, -86931414
    .word 104004075, 832642442
    .word -3633928, -29092732
    .word 27754448, 222198326
    .word -70657711, -565675999
    .word -46604072, -373105845
    .word 6797791, 54422188
    .word 45657776, 365529929
    .word 98467925, 788320780
    .word -80518228, -644617954
    .word 60560977, 484842924
    .word -17974967, -143905135
    .word -61413098, -491664888
    .word -4000073, -32024039
    .word -33973545, -271987569
    .word -28679382, -229603222
    .word 78140656, 625583437
    .word 22603673, 180961924
    .word 17930061, 143545623
    .word 27909770, 223441813
    .word 56561842, 452826394
    .word 32509495, 260266584
    .word 54260458, 434401828
    .word -86607281, -693366082
    .word -115469997, -924437050
    .word 67116803, 537327973
    .word -74805955, -598886275
    .word 56601823, 453146477
    .word 34072545, 272780149
    .word -123095989, -985489703
    .word -10959597, -87741039
    .word 312111, 2498718
    .word -40994991, -328200308
    .word 51122379, 409278795
    .word -51242278, -410238690
    .word 49942973, 399836632
    .word 30203570, 241805663
    .word -115983194, -928545636
    .word 15406360, 123341217
    .word 76371261, 611417902
    .word -11380972, -91114510
    .word -109968917, -880396154
    .word -107131780, -857682422
    .word -51833340, -414970652
    .word 28640274, 229290128
    .word -18542437, -148448222
    .word -20887735, -167224358
    .word 459157, 3675948
    .word 58259282, 466415867
    .word 27934678, 223641223
    .word 24694287, 197699094
    .word -92098917, -737331371
    .word 6031393, 48286510
    .word 123156169, 985971495
    .word 38511921, 308321188
    .word -36369307, -291167713
    .word 55250148, 442325151
    .word 17767129, 142241212
    .word 82539638, 660801087
    .word -15496075, -124059463
    .word 101852312, 815415721
    .word -111641318, -893785168
    .word 28076412, 224775926
    .word 31711367, 253876880
    .word -57136779, -457429261
    .word 133822573, 1071365271
    .word -36181002, -289660168
    .word -50289814, -402613393
    .word 5320944, 42598752
    .word -103853865, -831439882
    .word -116672775, -934066327
    .word 103683814, 830078477
    .word 128837141, 1031452583
    .word -54232162, -434175294
    .word 47518942, 380430170
    .word 63856509, 511226504
    .word 24684128, 197617763
    .word -27376993, -219176473
    .word -105803468, -847048137
    .word -110195071, -882206712
    .word 63557131, 508829724
    .word 65143703, 521531603
    .word -116740992, -934612463
    .word 121446269, 972282269
    .word 34172914, 273583690
    .word -126726593, -1014555823
    .word 102184783, 818077439
    .word 25972478, 207932117
    .word -30970940, -247949122
    .word -76485970, -612336246
    .word -89970380, -720290594
    .word 92600743, 741348921
    .word -80515247, -644594088
    .word 89043839, 712872833
    .word 77603679, 621284472
    .word 114049434, 913064217
    .word -50295188, -402656417
    .word -30729474, -246015979
    .word 127774632, 1022946280
    .word -19876764, -159130662
    .word 6906737, 55294395
    .word 87085736, 697196527
    .word 112014760, 896774894
    .word 53252522, 426332430
    .word 24936990, 199642142
    .word -18101932, -144921599
    .word -131576370, -1053382476
    .word -115044689, -921032093
    .word 35371113, 283176307
    .word -58843299, -471091428
    .word -280303, -2244068
    .word -117687682, -942191534
    .word -108459410, -868311247
    .word -75048436, -600827545
    .word -36869878, -295175216
    .word -60106235, -481202321
    .word -123690118, -990246218
    .word -103948789, -832199830
    .word 105272011, 842793365
    .word -7106802, -56896088
    .word -131613045, -1053676091
    .word 28358813, 227036790
    .word 30601498, 244991420
    .word 108241964, 866570404
    .word -83180857, -665934599
    .word -35402525, -283427788
    .word -20204272, -161752647
    .word 13894887, 111240571
    .word -94983846, -760427719
    .word -97837916, -783277014
    .word -110396805, -883821767
    .word -30300775, -242583873
    .word -99947178, -800163478
    .word 26075223, 208754680
    .word -119788763, -959012502
    .word 42562577, 340750188
    .word 47827327, 382899058
    .word 16234804, 129973627
    .word 109222062, 874416935
    .word 86923890, 695900810
    .word -30119358, -241131473
    .word -28976819, -231984462
    .word 42574134, 340842711
    .word 5461299, 43722415
    .word -62861847, -503263375
    .word -73734931, -590311803
    .word 123491764, 988658223
    .word -119672986, -958085607
    .word 6726563, 53851946
    .word 44818786, 358813089
    .word 70042133, 560747766
    .word -107713434, -862339065
    .word -6729992, -53879398
    .word 38495666, 308191053
    .word -2358701, -18883439
    .word -115084511, -921350902
    .word -45387332, -363364791
    .word -14872489, -119067119
    .word 68405061, 547641591
    .word -12331710, -98725989
    .word -115262638, -922776963
    .word 51761540, 414395831
    .word -73547249, -588809247
    .word -36141659, -289345194
    .word 36239908, 290131762
    .word -56887308, -455432031
    .word 70834905, 567094590
    .word -91943235, -736085002
    .word 14673942, 117477579
    .word -130102142, -1041580008
    .word 119221994, 954475027
    .word -27283207, -218425635
    .word 11321651, 90639594
    .word 130306600, 1043216871
    .word -10584665, -84739385
    .word 37928749, 303652393
    .word 25903813, 207382395
    .word 98588829, 789288721
    .word -7888119, -63151205
    .word 58438625, 467851663
    .word 48854145, 391119623
    .word -91532030, -732792951
    .word -12349704, -98870046
    .word 71299910, 570817357
    .word -46464384, -371987522
    .word -9693497, -77604815
    .word -95839050, -767274366
    .word 99892079, 799722363
    .word 87872672, 703496630
    .word -77978256, -624283284
    .word -45063799, -360774630
    .word 80352293, 643289501
    .word 98010531, 784658946
    .word 76299803, 610845819
    .word -115288331, -922982657
    .word 29247516, 234151625
    .word 127572623, 1021329024
    .word -67861489, -543289827
    .word 118064278, 945206510
    .word -115891776, -927813756
    .word 72022934, 576605789
    .word 106874234, 855620544
    .word 47474119, 380071323
    .word -5926701, -47448360
    .word -129033063, -1033021107
    .word 66747065, 534367901
    .word -17083673, -136769557
    .word -75739539, -606360421
    .word -126813619, -1015252541
    .word -6229225, -49870326
    .word 71410868, 571705672
    .word 101201243, 810203352
    .word 41818375, 334792208
    .word 128373945, 1027744299
    .word 82332204, 659140398
    .word -109556694, -877095953
    .word 102778035, 822826933
    .word 130648283, 1045952338
    .word 7637510, 61144864
    .word 75380099, 603482794
    .word -131619706, -1053729419
    .word -39784859, -318512156
    .word -65090038, -521101969
    .word 99590441, 797307490
    .word -21397169, -171302817
    .word -47870358, -383243559
    .word 3270428, 26182601
    .word -111271018, -890820597
    .word -71697029, -573996638
    .word -23988789, -192050974
    .word -44036641, -352551343
    .word -49990984, -400221001
    .word 20183790, 161588670
    .word -116554065, -933115951
    .word -102450150, -820201931
    .word 104780187, 838855889
    .word 45426582, 363679021
    .word 51562949, 412805939
    .word 129604674, 1037597347
    .word -13806275, -110531155
    .word 20769484, 166277657
    .word 27665242, 221484155
    .word 91913168, 735844290
    .word -44967152, -360000887
    .word -2752907, -22039398
    .word 8403776, 67279485
    .word -12287829, -98374683
    .word -57089553, -457051177
    .word 29053634, 232599432
    .word 4628868, 37058086
    .word -43194919, -345812631
    .word 115757316, 926737287
    .word -42922025, -343627879
    .word 107673961, 862023049
    .word -126393206, -1011886772
    .word -79796610, -638840779
    .word 69000614, 552409507
    .word -102259006, -818671658
    .word -68565592, -548926780
    .word -71166630, -569750335
    .word 48380745, 387329647
    .word -9543039, -76400269
    .word 95584845, 765239235
    .word 73893407, 591580540
    .word -33713482, -269905540
    .word -129126155, -1033766389
    .word -82259678, -658559765
    .word 76276687, 610660755
    .word 5867666, 46975734
    .word 37285314, 298501140
    .word 96904491, 775804141
    .word 116024817, 928878864
    .word 124852217, 999549824
    .word -97690615, -782097743
    .word 38984848, 312107377
    .word 46380005, 371311996
    .word 111305820, 891099217
    .word 107099875, 857426995
    .word -34714216, -277917280
    .word -11396264, -91236936
    .word -44441293, -355790932
    .word -133841644, -1071517951
    .word 121480377, 972555333
    .word 101457384, 812253982
    .word 17186069, 137589325
    .word 39286469, 314522114
    .word 62895071, 503529362
    .word -122168466, -978064080
    .word -93316167, -747076508
    .word -72553087, -580850121
    .word -99328078, -795207048
    .word -121321310, -971281864
    .word 88719717, 710277956
    .word 113794986, 911027141
    .word 123058121, 985186537
    .word 19777712, 158337665
    .word 18935704, 151596664
    .word -34727164, -278020940
    .word 15249499, 122085410
    .word -53585413, -428997510
    .word -24210948, -193829548
    .word -71561223, -572909393
    .word 111572117, 893231155
    .word -61737868, -494264953
    .word 31038762, 248492096
    .word -124116485, -993659654
    .word 35195957, 281774032
    .word -19330709, -154759020
    .word 90562610, 725031907
    .word 116228332, 930508177
    .word 105971967, 848397117
    .word -70309073, -562884851
    .word 50219428, 402049893
    .word -51024702, -408496806
    .word -13473107, -107863857
    .word -62253680, -498394473
    .word -8764521, -70167560
    .word 49576719, 396904452
    .word -58211006, -466029376
    .word 57924486, 463735536
    .word -14466423, -115816210
    .word -116779911, -934924043
    .word 91967676, 736280673
    .word 8924983, 71452197
    .word 83472765, 668271574
    .word 41266142, 330371106
    .word -102044759, -816956426
    .word 7807673, 62507165
    .word -98853020, -791403799
    .word -87767453, -702654261
    .word -3127952, -25041957
    .word 16948437, 135686876
    .word 20670559, 165485677
    .word 20617646, 165062062
    .word 22547680, 180513651
    .word 50809794, 406776282
    .word 38583562, 308894736
    .word 87733063, 702378939
    .word -24918968, -199497860
    .word 126320757, 1011306755
    .word -82170291, -657844145
    .word -29675240, -237575925
    .word -86877441, -695528946
    .word -6488075, -51942644
    .word -57796382, -462709953
    .word 129706093, 1038409294
    .word -95047625, -760938325
    .word 103331858, 827260765
    .word 105590735, 845345026
    .word 89499916, 716524123
    .word -101426189, -812004239
    .word 124395790, 995895732
    .word 17796552, 142476769
    .word 38832494, 310887652
    .word 50279506, 402530869
    .word -43523330, -348441845
    .word 71465614, 572143961
    .word 112465983, 900387324
    .word 24546140, 196513050
    .word -123767920, -990869091
    .word -13820366, -110643966
    .word 75186731, 601934716
    .word 41082266, 328899020
    .word -51548017, -412686395
    .word -76555294, -612891245
    .word 104649168, 837806969
    .word 40908242, 327505807
    .word 26405340, 211397551
    .word -29412250, -235470463
    .word 19888508, 159224683
    .word -101925636, -816002743
    .word -75062911, -600943430
    .word 36733967, 294087131
    .word 93249713, 746544487
    .word 37154006, 297449906
    .word 124988070, 1000637445
    .word 120743649, 966657189
    .word 62832928, 503031854
    .word 58729809, 470182842
    .word 96480803, 772412153
    .word -117587162, -941386785
    .word -45589645, -364984481
    .word 108804838, 871076696
    .word -112010690, -896742310
    .word 126188716, 1010249653
    .word 17464639, 139819518
    .word -67984579, -544275269
    .word -110786819, -886944166
    .word -71559708, -572897264
    .word 14918832, 119438135
    .word -52215564, -418030685
    .word 14482267, 115943055
    .word -76918016, -615795148
    .word 68878546, 551432247
    .word 101214325, 810308084
    .word -11081794, -88719332
    .word 4860571, 38913069
    .word -11942637, -95611123
    .word 30293624, 242526623
    .word 103787034, 830904842
    .word 107095923, 857395356
    .word 50981668, 408152282
    .word -46505174, -372314082
    .word 103210317, 826287724
    .word -34404097, -275434509
    .word 13609366, 108954728
    .word 129076844, 1033371612
    .word -65048873, -520772407
    .word -2711661, -21709188
    .word -93754267, -750583877
    .word 95398307, 763745837
    .word 53423951, 427704867
    .word 131129081, 1049801542
    .word 117631807, 941744207
    .word -130001433, -1040773746
    .word 93014947, 744664982
    .word 129606198, 1037609548
    .word 127990979, 1024678325
    .word -98724991, -790378816
    .word -81943665, -656029808
    .word 55467790, 444067563
    .word 93555241, 748990502
    .word 116914738, 936003450
    .word 35228891, 282037698
    .word -30300792, -242584009
    .word 75536896, 604738089
    .word 90947684, 728114756
    .word -3631729, -29075127
    .word 81339244, 651190896
    .word 58426802, 467757010
    .word 107305044, 859069550
    .word -133442585, -1068323139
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
    .word 133442585, 1068323139
    .word -133442585, -1068323139
    .word -37928749, -303652393
    .word 37928749, 303652393
    .word 61737868, 494264953
    .word -61737868, -494264953
    .word -459157, -3675948
    .word 459157, 3675948
    .word -26405340, -211397551
    .word 26405340, 211397551
    .word 117687682, 942191534
    .word -117687682, -942191534
    .word 13806275, 110531155
    .word -13806275, -110531155
    .word -87381496, -699564342
    .word 87381496, 699564342
    .word -103787034, -830904842
    .word 103787034, 830904842
    .word -5461299, -43722415
    .word 5461299, 43722415
    .word -116024817, -928878864
    .word 116024817, 928878864
    .word 28679382, 229603222
    .word -28679382, -229603222
    .word -50809794, -406776282
    .word 50809794, 406776282
    .word 110195071, 882206712
    .word -110195071, -882206712
    .word 75739539, 606360421
    .word -75739539, -606360421
    .word 77795029, 622816394
    .word -77795029, -622816394
    .word -93014947, -744664982
    .word 93014947, 744664982
    .word 12331710, 98725989
    .word -12331710, -98725989
    .word 122168466, 978064080
    .word -122168466, -978064080
    .word -312111, -2498718
    .word 312111, 2498718
    .word -124395790, -995895732
    .word 124395790, 995895732
    .word -114049434, -913064217
    .word 114049434, 913064217
    .word -99590441, -797307490
    .word 99590441, 797307490
    .word 51369577, 411257829
    .word -51369577, -411257829
    .word 112010690, 896742310
    .word -112010690, -896742310
    .word -13894887, -111240571
    .word 13894887, 111240571
    .word 79796610, 638840779
    .word -79796610, -638840779
    .word 36171865, 289587019
    .word -36171865, -289587019
    .word -57924486, -463735536
    .word 57924486, 463735536
    .word -31711367, -253876880
    .word 31711367, 253876880
    .word -80352293, -643289501
    .word 80352293, 643289501
    .word 39232376, 314089053
    .word -39232376, -314089053
    .word -35228891, -282037698
    .word 35228891, 282037698
    .word 91943235, 736085002
    .word -91943235, -736085002
    .word -19777712, -158337665
    .word 19777712, 158337665
    .word -76371261, -611417902
    .word 76371261, 611417902
    .word 123767920, 990869091
    .word -123767920, -990869091
    .word -53252522, -426332430
    .word 53252522, 426332430
    .word 49990984, 400221001
    .word -49990984, -400221001
    .word 8659331, 69325423
    .word -8659331, -69325423
    .word -14482267, -115943055
    .word 14482267, 115943055
    .word -42562577, -340750188
    .word 42562577, 340750188
    .word -73893407, -591580540
    .word 73893407, 591580540
    .word -45657776, -365529929
    .word 45657776, 365529929
    .word -7807673, -62507165
    .word 7807673, 62507165
    .word -103683814, -830078477
    .word 103683814, 830078477
    .word 115891776, 927813756
    .word -115891776, -927813756
    .word -92226001, -738348788
    .word 92226001, 738348788
    .word 65048873, 520772407
    .word -65048873, -520772407
    .word 107713434, 862339065
    .word -107713434, -862339065
    .word 11396264, 91236936
    .word -11396264, -91236936
    .word 86607281, 693366082
    .word -86607281, -693366082
    .word 6488075, 51942644
    .word -6488075, -51942644
    .word -25972478, -207932117
    .word 25972478, 207932117
    .word 109556694, 877095953
    .word -109556694, -877095953
    .word 60678143, 485780939
    .word -60678143, -485780939
    .word -124988070, -1000637445
    .word 124988070, 1000637445
    .word 7106802, 56896088
    .word -7106802, -56896088
    .word 57089553, 457051177
    .word -57089553, -457051177
    .word -118383974, -947765953
    .word 118383974, 947765953
    .word 70309073, 562884851
    .word -70309073, -562884851
    .word 36369307, 291167713
    .word -36369307, -291167713
    .word -71299910, -570817357
    .word 71299910, 570817357
    .word -14274391, -114278828
    .word 14274391, 114278828
    .word 3631729, 29075127
    .word -3631729, -29075127
    .word 27283207, 218425635
    .word -27283207, -218425635
    .word 53585413, 428997510
    .word -53585413, -428997510
    .word 51833340, 414970652
    .word -51833340, -414970652
    .word 51548017, 412686395
    .word -51548017, -412686395
    .word 115044689, 921032093
    .word -115044689, -921032093
    .word -104780187, -838855889
    .word 104780187, 838855889
    .word -75637651, -605544720
    .word 75637651, 605544720
    .word 11081794, 88719332
    .word -11081794, -88719332
    .word -86923890, -695900810
    .word 86923890, 695900810
    .word -76276687, -610660755
    .word 76276687, 610660755
    .word 17974967, 143905135
    .word -17974967, -143905135
    .word -16948437, -135686876
    .word 16948437, 135686876
    .word -63856509, -511226504
    .word 63856509, 511226504
    .word 5926701, 47448360
    .word -5926701, -47448360
    .word -63335404, -507054608
    .word 63335404, 507054608
    .word -53423951, -427704867
    .word 53423951, 427704867
    .word 115084511, 921350902
    .word -115084511, -921350902
    .word -101457384, -812253982
    .word 101457384, 812253982
    .word -56601823, -453146477
    .word 56601823, 453146477
    .word -103331858, -827260765
    .word 103331858, 827260765
    .word -92600743, -741348921
    .word 92600743, 741348921
    .word -75380099, -603482794
    .word 75380099, 603482794
    .word -105652110, -845836386
    .word 105652110, 845836386
    .word -96480803, -772412153
    .word 96480803, 772412153
    .word -108241964, -866570404
    .word 108241964, 866570404
    .word -115757316, -926737287
    .word 115757316, 926737287
    .word -121254563, -970747497
    .word 121254563, 970747497
    .word 62253680, 498394473
    .word -62253680, -498394473
    .word 15496075, 124059463
    .word -15496075, -124059463
    .word -99892079, -799722363
    .word 99892079, 799722363
    .word 96282750, 770826567
    .word -96282750, -770826567
    .word 81943665, 656029808
    .word -81943665, -656029808
    .word 36141659, 289345194
    .word -36141659, -289345194
    .word 121321310, 971281864
    .word -121321310, -971281864
    .word -49942973, -399836632
    .word 49942973, 399836632
    .word 43523330, 348441845
    .word -43523330, -348441845
    .word 19876764, 159130662
    .word -19876764, -159130662
    .word 111271018, 890820597
    .word -111271018, -890820597
    .word 10290379, 82383371
    .word -10290379, -82383371
    .word 110786819, 886944166
    .word -110786819, -886944166
    .word 30300775, 242583873
    .word -30300775, -242583873
    .word 71166630, 569750335
    .word -71166630, -569750335
    .word -27754448, -222198326
    .word 27754448, 222198326
    .word -8924983, -71452197
    .word 8924983, 71452197
    .word 50289814, 402613393
    .word -50289814, -402613393
    .word -29247516, -234151625
    .word 29247516, 234151625
    .word 64658589, 517647847
    .word -64658589, -517647847
    .word -103210317, -826287724
    .word 103210317, 826287724
    .word 119672986, 958085607
    .word -119672986, -958085607
    .word -46380005, -371311996
    .word 46380005, 371311996
    .word -27909770, -223441813
    .word 27909770, 223441813
    .word -126320757, -1011306755
    .word 126320757, 1011306755
    .word -121446269, -972282269
    .word 121446269, 972282269
    .word -101201243, -810203352
    .word 101201243, 810203352
    .word 71001408, 568427591
    .word -71001408, -568427591
    .word 75062911, 600943430
    .word -75062911, -600943430
    .word 60106235, 481202321
    .word -60106235, -481202321
    .word 44967152, 360000887
    .word -44967152, -360000887
    .word 67499548, 540392177
    .word -67499548, -540392177
    .word 19330709, 154759020
    .word -19330709, -154759020
    .word 92098917, 737331371
    .word -92098917, -737331371
    .word -58438625, -467851663
    .word 58438625, 467851663
    .word 69947790, 559992469
    .word -69947790, -559992469
    .word -58426802, -467757010
    .word 58426802, 467757010
    .word -130306600, -1043216871
    .word 130306600, 1043216871
    .word 71561223, 572909393
    .word -71561223, -572909393
    .word 18542437, 148448222
    .word -18542437, -148448222
    .word -104649168, -837806969
    .word 104649168, 837806969
    .word 58843299, 471091428
    .word -58843299, -471091428
    .word -51562949, -412805939
    .word 51562949, 412805939
    .word -119729231, -958535897
    .word 119729231, 958535897
    .word 11942637, 95611123
    .word -11942637, -95611123
    .word 28976819, 231984462
    .word -28976819, -231984462
    .word -37285314, -298501140
    .word 37285314, 298501140
    .word 4000073, 32024039
    .word -4000073, -32024039
    .word -20617646, -165062062
    .word 20617646, 165062062
    .word 27376993, 219176473
    .word -27376993, -219176473
    .word -66747065, -534367901
    .word 66747065, 534367901
    .word -21510244, -172208080
    .word 21510244, 172208080
    .word -117631807, -941744207
    .word 117631807, 941744207
    .word 14872489, 119067119
    .word -14872489, -119067119
    .word -39286469, -314522114
    .word 39286469, 314522114
    .word 123095989, 985489703
    .word -123095989, -985489703
    .word -89499916, -716524123
    .word 89499916, 716524123
    .word -89043839, -712872833
    .word 89043839, 712872833
    .word 39784859, 318512156
    .word -39784859, -318512156
    .word 11345311, 90829013
    .word -11345311, -90829013
    .word 45589645, 364984481
    .word -45589645, -364984481
    .word 35402525, 283427788
    .word -35402525, -283427788
    .word -107673961, -862023049
    .word 107673961, 862023049
    .word 90330712, 723175363
    .word -90330712, -723175363
    .word -49576719, -396904452
    .word 49576719, 396904452
    .word 111641318, 893785168
    .word -111641318, -893785168
    .word 77978256, 624283284
    .word -77978256, -624283284
    .word 132748965, 1062770112
    .word -132748965, -1062770112
    .word -93555241, -748990502
    .word 93555241, 748990502
    .word 56887308, 455432031
    .word -56887308, -455432031
    .word -113794986, -911027141
    .word 113794986, 911027141
    .word 115983194, 928545636
    .word -115983194, -928545636
    .word -112465983, -900387324
    .word 112465983, 900387324
    .word -87085736, -697196527
    .word 87085736, 697196527
    .word 23988789, 192050974
    .word -23988789, -192050974
    .word -59714453, -478065768
    .word 59714453, 478065768
    .word -14918832, -119438135
    .word 14918832, 119438135
    .word -26075223, -208754680
    .word 26075223, 208754680
    .word 9543039, 76400269
    .word -9543039, -76400269
    .word 46604072, 373105845
    .word -46604072, -373105845
    .word -41266142, -330371106
    .word 41266142, 330371106
    .word 103853865, 831439882
    .word -103853865, -831439882
    .word 67861489, 543289827
    .word -67861489, -543289827
    .word 55540912, 444652968
    .word -55540912, -444652968
    .word -13609366, -108954728
    .word 13609366, 108954728
    .word -44818786, -358813089
    .word 44818786, 358813089
    .word -107099875, -857426995
    .word 107099875, 857426995
    .word -32509495, -260266584
    .word 32509495, 260266584
    .word 29675240, 237575925
    .word -29675240, -237575925
    .word 126726593, 1014555823
    .word -126726593, -1014555823
    .word -128373945, -1027744299
    .word 128373945, 1027744299
    .word -49464749, -396008035
    .word 49464749, 396008035
    .word -93249713, -746544487
    .word 93249713, 746544487
    .word 103948789, 832199830
    .word -103948789, -832199830
    .word -8403776, -67279485
    .word 8403776, 67279485
    .word 67614240, 541310386
    .word -67614240, -541310386
    .word -116228332, -930508177
    .word 116228332, 930508177
    .word -123156169, -985971495
    .word 123156169, 985971495
    .word 91532030, 732792951
    .word -91532030, -732792951
    .word 47959766, 383959347
    .word -47959766, -383959347
    .word -75536896, -604738089
    .word 75536896, 604738089
    .word 130102142, 1041580008
    .word -130102142, -1041580008
    .word 34727164, 278020940
    .word -34727164, -278020940
    .word 109968917, 880396154
    .word -109968917, -880396154
    .word -75186731, -601934716
    .word 75186731, 601934716
    .word 18101932, 144921599
    .word -18101932, -144921599
    .word 116554065, 933115951
    .word -116554065, -933115951
    .word 117670384, 942053049
    .word -117670384, -942053049
    .word -68878546, -551432247
    .word 68878546, 551432247
    .word -16234804, -129973627
    .word 16234804, 129973627
    .word 129126155, 1033766389
    .word -129126155, -1033766389
    .word 80518228, 644617954
    .word -80518228, -644617954
    .word 87767453, 702654261
    .word -87767453, -702654261
    .word 54232162, 434175294
    .word -54232162, -434175294
    .word -106874234, -855620544
    .word 106874234, 855620544
    .word -70258918, -562483317
    .word 70258918, 562483317
    .word 93754267, 750583877
    .word -93754267, -750583877
    .word -38495666, -308191053
    .word 38495666, 308191053
    .word 133841644, 1071517951
    .word -133841644, -1071517951
    .word -67116803, -537327973
    .word 67116803, 537327973
    .word -129706093, -1038409294
    .word 129706093, 1038409294
    .word 76485970, 612336246
    .word -76485970, -612336246
    .word -130648283, -1045952338
    .word 130648283, 1045952338
    .word -126336372, -1011431767
    .word 126336372, 1011431767
    .word -62832928, -503031854
    .word 62832928, 503031854
    .word -28358813, -227036790
    .word 28358813, 227036790
    .word -4628868, -37058086
    .word 4628868, 37058086
    .word -116817806, -935227426
    .word 116817806, 935227426
    .word 51024702, 408496806
    .word -51024702, -408496806
    .word -17767129, -142241212
    .word 17767129, 142241212
    .word 9693497, 77604815
    .word -9693497, -77604815
    .word 121183688, 970180082
    .word -121183688, -970180082
    .word -127990979, -1024678325
    .word 127990979, 1024678325
    .word -51761540, -414395831
    .word 51761540, 414395831
    .word 72553087, 580850121
    .word -72553087, -580850121
    .word -51122379, -409278795
    .word 51122379, 409278795
    .word -38832494, -310887652
    .word 38832494, 310887652
    .word 30729474, 246015979
    .word -30729474, -246015979
    .word 47870358, 383243559
    .word -47870358, -383243559
    .word -57641592, -461470726
    .word 57641592, 461470726
    .word -17464639, -139819518
    .word 17464639, 139819518
    .word 97837916, 783277014
    .word -97837916, -783277014
    .word 102259006, 818671658
    .word -102259006, -818671658
    .word -104004075, -832642442
    .word 104004075, 832642442
    .word 116779911, 934924043
    .word -116779911, -934924043
    .word -133822573, -1071365271
    .word 133822573, 1071365271
    .word -76299803, -610845819
    .word 76299803, 610845819
    .word 101405307, 811837060
    .word -101405307, -811837060
    .word -50981668, -408152282
    .word 50981668, 408152282
    .word 73734931, 590311803
    .word -73734931, -590311803
    .word 97690615, 782097743
    .word -97690615, -782097743
    .word -22603673, -180961924
    .word 22603673, 180961924
    .word -87733063, -702378939
    .word 87733063, 702378939
    .word -65143703, -521531603
    .word 65143703, 521531603
    .word 6229225, 49870326
    .word -6229225, -49870326
    .word 9514119, 76168739
    .word -9514119, -76168739
    .word -19888508, -159224683
    .word 19888508, 159224683
    .word 75048436, 600827545
    .word -75048436, -600827545
    .word -27665242, -221484155
    .word 27665242, 221484155
    .word 30975027, 247981842
    .word -30975027, -247981842
    .word 124116485, 993659654
    .word -124116485, -993659654
    .word -27934678, -223641223
    .word 27934678, 223641223
    .word -98588829, -789288721
    .word 98588829, 789288721
    .word -115907454, -927939272
    .word 115907454, 927939272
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
.Lwntt_f3_layers_256:
    .word 1, 8
    .word -81339244, -651190896
    .word 1, 8
    .word -107305044, -859069550
    .word -25903813, -207382395
    .word 10584665, 84739385
    .word 30300792, 242584009
    .word -55467790, -444067563
    .word -81339244, -651190896
    .word -90947684, -728114756
    .word -11321651, -90639594
    .word -119221994, -954475027
    .word -129606198, -1037609548
    .word -131129081, -1049801542
    .word 30300792, 242584009
    .word -116914738, -936003450
    .word -14673942, -117477579
    .word -70834905, -567094590
    .word 2711661, 21709188
    .word 34404097, 275434509
    .word -55467790, -444067563
    .word 98724991, 790378816
    .word -36239908, -290131762
    .word 73547249, 588809247
    .word -107095923, -857395356
    .word -4860571, -38913069
    .word -129606198, -1037609548
    .word 130001433, 1040773746
    .word 115262638, 922776963
    .word -68405061, -547641591
    .word 76918016, 615795148
    .word 71559708, 572897264
    .word -131129081, -1049801542
    .word -95398307, -763745837
    .word 45387332, 363364791
    .word 2358701, 18883439
    .word -126188716, -1010249653
    .word 117587162, 941386785
    .word 2711661, 21709188
    .word -129076844, -1033371612
    .word 6729992, 53879398
    .word -70042133, -560747766
    .word -120743649, -966657189
    .word -36733967, -294087131
    .word 34404097, 275434509
    .word 46505174, 372314082
    .word -6726563, -53851946
    .word -123491764, -988658223
    .word 29412250, 235470463
    .word 76555294, 612891245
    .word -107095923, -857395356
    .word -30293624, -242526623
    .word 62861847, 503263375
    .word -42574134, -340842711
    .word 13820366, 110643966
    .word -71465614, -572143961
    .word -4860571, -38913069
    .word -101214325, -810308084
    .word 30119358, 241131473
    .word -109222062, -874416935
    .word -17796552, -142476769
    .word -105590735, -845345026
    .word 76918016, 615795148
    .word 52215564, 418030685
    .word -47827327, -382899058
    .word 119788763, 959012502
    .word 57796382, 462709953
    .word 82170291, 657844145
    .word 71559708, 572897264
    .word 67984579, 544275269
    .word 99947178, 800163478
    .word 110396805, 883821767
    .word -38583562, -308894736
    .word -20670559, -165485677
    .word -126188716, -1010249653
    .word -108804838, -871076696
    .word 94983846, 760427719
    .word 20204272, 161752647
    .word 98853020, 791403799
    .word -83472765, -668271574
    .word 117587162, 941386785
    .word -58729809, -470182842
    .word 83180857, 665934599
    .word -30601498, -244991420
    .word 14466423, 115816210
    .word 8764521, 70167560
    .word -120743649, -966657189
    .word -37154006, -297449906
    .word 131613045, 1053676091
    .word -105272011, -842793365
    .word -50219428, -402049893
    .word -90562610, -725031907
    .word -36733967, -294087131
    .word 101925636, 816002743
    .word 123690118, 990246218
    .word 36869878, 295175216
    .word -31038762, -248492096
    .word 24210948, 193829548
    .word 29412250, 235470463
    .word -40908242, -327505807
    .word 108459410, 868311247
    .word 280303, 2244068
    .word -18935704, -151596664
    .word -88719717, -710277956
    .word 76555294, 612891245
    .word -41082266, -328899020
    .word -35371113, -283176307
    .word 131576370, 1053382476
    .word 93316167, 747076508
    .word -17186069, -137589325
    .word 13820366, 110643966
    .word -24546140, -196513050
    .word -24936990, -199642142
    .word -112014760, -896774894
    .word 44441293, 355790932
    .word -111305820, -891099217
    .word -71465614, -572143961
    .word -50279506, -402530869
    .word -6906737, -55294395
    .word -127774632, -1022946280
    .word -124852217, -999549824
    .word -5867666, -46975734
    .word -17796552, -142476769
    .word 101426189, 812004239
    .word 50295188, 402656417
    .word -77603679, -621284472
    .word 33713482, 269905540
    .word -48380745, -387329647
    .word -105590735, -845345026
    .word 95047625, 760938325
    .word 80515247, 644594088
    .word 89970380, 720290594
    .word -69000614, -552409507
    .word 42922025, 343627879
    .word 57796382, 462709953
    .word 86877441, 695528946
    .word 30970940, 247949122
    .word -102184783, -818077439
    .word -29053634, -232599432
    .word 2752907, 22039398
    .word 82170291, 657844145
    .word 24918968, 199497860
    .word -34172914, -273583690
    .word 116740992, 934612463
    .word -20769484, -166277657
    .word -45426582, -363679021
    .word -38583562, -308894736
    .word -22547680, -180513651
    .word -63557131, -508829724
    .word 105803468, 847048137
    .word -20183790, -161588670
    .word 71697029, 573996638
    .word -20670559, -165485677
    .word 3127952, 25041957
    .word -24684128, -197617763
    .word -47518942, -380430170
    .word 21397169, 171302817
    .word 131619706, 1053729419
    .word 98853020, 791403799
    .word 102044759, 816956426
    .word -128837141, -1031452583
    .word 116672775, 934066327
    .word -102778035, -822826933
    .word -41818375, -334792208
    .word -83472765, -668271574
    .word -91967676, -736280673
    .word -5320944, -42598752
    .word 36181002, 289660168
    .word 126813619, 1015252541
    .word 129033063, 1033021107
    .word 14466423, 115816210
    .word 58211006, 466029376
    .word 57136779, 457429261
    .word -28076412, -224775926
    .word -72022934, -576605789
    .word -127572623, -1021329024
    .word 8764521, 70167560
    .word 13473107, 107863857
    .word -101852312, -815415721
    .word -82539638, -660801087
    .word -98010531, -784658946
    .word -87872672, -703496630
    .word -50219428, -402049893
    .word -105971967, -848397117
    .word -55250148, -442325151
    .word -38511921, -308321188
    .word 46464384, 371987522
    .word -48854145, -391119623
    .word -90562610, -725031907
    .word -35195957, -281774032
    .word -6031393, -48286510
    .word -24694287, -197699094
    .word -25903813, -207382395
    .word -11321651, -90639594
    .word -31038762, -248492096
    .word -111572117, -893231155
    .word -58259282, -466415867
    .word 20887735, 167224358
    .word -14673942, -117477579
    .word -36239908, -290131762
    .word 24210948, 193829548
    .word -15249499, -122085410
    .word -28640274, -229290128
    .word 107131780, 857682422
    .word 115262638, 922776963
    .word 45387332, 363364791
    .word -18935704, -151596664
    .word -123058121, -985186537
    .word 11380972, 91114510
    .word -15406360, -123341217
    .word 6729992, 53879398
    .word -6726563, -53851946
    .word -88719717, -710277956
    .word 99328078, 795207048
    .word -30203570, -241805663
    .word 51242278, 410238690
    .word 62861847, 503263375
    .word 30119358, 241131473
    .word 93316167, 747076508
    .word -62895071, -503529362
    .word 40994991, 328200308
    .word 10959597, 87741039
    .word -47827327, -382899058
    .word 99947178, 800163478
    .word -17186069, -137589325
    .word -121480377, -972555333
    .word -34072545, -272780149
    .word 74805955, 598886275
    .word 94983846, 760427719
    .word 83180857, 665934599
    .word 44441293, 355790932
    .word 34714216, 277917280
    .word 115469997, 924437050
    .word -54260458, -434401828
    .word 131613045, 1053676091
    .word 123690118, 990246218
    .word -111305820, -891099217
    .word -38984848, -312107377
    .word -56561842, -452826394
    .word -17930061, -143545623
    .word 108459410, 868311247
    .word -35371113, -283176307
    .word -124852217, -999549824
    .word -96904491, -775804141
    .word -78140656, -625583437
    .word 33973545, 271987569
    .word -24936990, -199642142
    .word -6906737, -55294395
    .word -5867666, -46975734
    .word 82259678, 658559765
    .word 61413098, 491664888
    .word -60560977, -484842924
    .word 50295188, 402656417
    .word 80515247, 644594088
    .word 33713482, 269905540
    .word -95584845, -765239235
    .word -98467925, -788320780
    .word -6797791, -54422188
    .word 30970940, 247949122
    .word -34172914, -273583690
    .word -48380745, -387329647
    .word 68565592, 548926780
    .word 70657711, 565675999
    .word 3633928, 29092732
    .word -63557131, -508829724
    .word -24684128, -197617763
    .word -69000614, -552409507
    .word 126393206, 1011886772
    .word 10858468, 86931414
    .word 15085836, 120775146
    .word -128837141, -1031452583
    .word -5320944, -42598752
    .word 42922025, 343627879
    .word 43194919, 345812631
    .word 18668997, 149461444
    .word -78088128, -625162905
    .word 57136779, 457429261
    .word -101852312, -815415721
    .word -29053634, -232599432
    .word 12287829, 98374683
    .word 17556350, 140553744
    .word -18008862, -144176493
    .word -55250148, -442325151
    .word -6031393, -48286510
    .word 2752907, 22039398
    .word -91913168, -735844290
    .word -26605439, -212999517
    .word 80443134, 644016762
    .word -58259282, -466415867
    .word -28640274, -229290128
    .word -20769484, -166277657
    .word -129604674, -1037597347
    .word 24292400, 194481642
    .word 68962429, 552103803
    .word 11380972, 91114510
    .word -30203570, -241805663
    .word -45426582, -363679021
    .word 102450150, 820201931
    .word -31706541, -253838244
    .word -41522456, -332423121
    .word 40994991, 328200308
    .word -34072545, -272780149
    .word -20183790, -161588670
    .word 44036641, 352551343
    .word -94259382, -754627759
    .word -92533149, -740807773
    .word 115469997, 924437050
    .word -56561842, -452826394
    .word 71697029, 573996638
    .word -3270428, -26182601
    .word 77818794, 623006653
    .word 20856539, 166974607
    .word -78140656, -625583437
    .word 61413098, 491664888
    .word 21397169, 171302817
    .word 65090038, 521101969
    .word 106915679, 855952347
    .word 26676064, 213564931
    .word -98467925, -788320780
    .word 70657711, 565675999
    .word 131619706, 1053729419
    .word -7637510, -61144864
    .word 53025163, 424512224
    .word -5209716, -41708276
    .word 10858468, 86931414
    .word 18668997, 149461444
    .word -102778035, -822826933
    .word -82332204, -659140398
    .word -1666775, -13343973
    .word 15604219, 124925250
    .word 17556350, 140553744
    .word -26605439, -212999517
    .word -41818375, -334792208
    .word -71410868, -571705672
    .word -133598876, -1069574384
    .word 41741428, 334176181
    .word 24292400, 194481642
    .word -31706541, -253838244
    .word 126813619, 1015252541
    .word 17083673, 136769557
    .word -55618382, -445273182
    .word -133069268, -1065334414
    .word -94259382, -754627759
    .word 77818794, 623006653
    .word 129033063, 1033021107
    .word -47474119, -380071323
    .word 51025514, 408503307
    .word 116239270, 930595745
    .word 106915679, 855952347
    .word 53025163, 424512224
    .word -72022934, -576605789
    .word -118064278, -945206510
    .word 91301243, 730945302
    .word -64505224, -516420027
    .word -1666775, -13343973
    .word -133598876, -1069574384
    .word -127572623, -1021329024
    .word 115288331, 922982657
    .word 50385481, 403379290
    .word 83523158, 668675014
    .word -55618382, -445273182
    .word 51025514, 408503307
    .word -98010531, -784658946
    .word 45063799, 360774630
    .word 95842375, 767300985
    .word 14862254, 118985179
    .word 91301243, 730945302
    .word 50385481, 403379290
    .word -87872672, -703496630
    .word 95839050, 767274366
    .word -55876804, -447342073
    .word 123518227, 988870082
    .word 95842375, 767300985
    .word -55876804, -447342073
    .word 46464384, 371987522
    .word 12349704, 98870046
    .word -99785705, -798870747
    .word -89315462, -715047410
    .word -99785705, -798870747
    .word 128511027, 1028841758
    .word -48854145, -391119623
    .word 7888119, 63151205
    .word 128511027, 1028841758
    .word -75077752, -601062245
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
    .word 2631585, 2631585, 2631585, 2631585
    .word 42143944, 42143944, 42143944, 42143944
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 42012646, 42012646, 42012646, 42012646
    .word 208088889, 208088889, 208088889, 208088889
    .word 3332473182, 3332473182, 3332473182, 3332473182
    .word -42666259, -42666259, -42666259, -42666259
.Lwntt_f4_1024:
    .word 1, 8
    .word -85593204, -685373107
    .word -115507027, -924902987
    .word -71412591, -571824247
    .word 131751217, 1054975591
    .word 8656448, 69315044
    .word -79883552, -639654034
    .word 78687427, 630076266
    .word 16565808, 132647906
    .word -46391650, -371473293
    .word 13307025, 106553752
    .word 10113020, 80978298
    .word 63844756, 511226088
    .word 24544084, 196532602
    .word 78238903, 626484786
    .word 72240245, 578451546
    .word 82668523, 661954219
    .word 110570302, 885372996
    .word -118524314, -949063402
    .word 21405473, 171400705
    .word 107681526, 862241611
    .word 106476961, 852596260
    .word 105328238, 843398055
    .word 85261681, 682718493
    .word -115993760, -928800419
    .word 109828264, 879431252
    .word 70962504, 568220251
    .word -120557731, -965345645
    .word -101968852, -816498340
    .word -40077087, -320910497
    .word 103400061, 827958504
    .word 88641232, 709779676
    .word 11122066, 89058063
    .word 125553555, 1005348861
    .word -123172019, -986279114
    .word 37679162, 301709518
    .word -131191855, -1050496594
    .word -101534159, -813017609
    .word -45469558, -364089797
    .word -53994704, -432353462
    .word -43729975, -350160380
    .word -30521509, -244395822
    .word 53265412, 426513779
    .word -10263692, -82184778
    .word -2571307, -20589306
    .word 16220639, 129884024
    .word 29028609, 232441678
    .word 109763871, 878915636
    .word 107684629, 862266457
    .word 18564979, 148655930
    .word -11541351, -92415416
    .word 16681530, 133574531
    .word -13065637, -104620879
    .word -116372989, -931837031
    .word -419324, -3357666
    .word -6096020, -48812849
    .word 77501245, 620578114
    .word 24500252, 196181625
    .word 93885298, 751770648
    .word 91147743, 729850139
    .word -70786149, -566808118
    .word 119972259, 960657577
    .word -59531795, -476690782
    .word -7427295, -59472809
    .word -115318, -923389
    .word -16509516, -132197158
    .word 129848384, 1039738978
    .word 124332856, 995574320
    .word -72317259, -579068223
    .word -42218230, -338055338
    .word -36452717, -291888967
    .word 121691209, 974421778
    .word -20635213, -165232979
    .word -55781056, -446657373
    .word 41937284, 335805710
    .word -124437804, -996414673
    .word -106010364, -848860063
    .word 99383426, 795795978
    .word 83970320, 672378138
    .word -92204696, -738313511
    .word -97765752, -782842727
    .word 64868132, 519420598
    .word -32876056, -263249459
    .word -18364226, -147048434
    .word 101135226, 809823220
    .word 86898850, 695827847
    .word 69627446, 557530000
    .word -104047841, -833145492
    .word -60911892, -487741675
    .word 82692873, 662149197
    .word 18188289, 145639649
    .word 58910372, 471714842
    .word 66809971, 534969545
    .word -103529735, -828996846
    .word 93883919, 751759606
    .word 120709379, 966559940
    .word -91275934, -730876607
    .word -95873248, -767688821
    .word 88154528, 705882476
    .word 123867278, 991846283
    .word -66662577, -533789313
    .word 90355936, 723509878
    .word 81723397, 654386282
    .word 1080623, 8652906
    .word 82384359, 659678824
    .word -42208566, -337977955
    .word -112150625, -898027165
    .word 67301195, 538902938
    .word -99824256, -799325850
    .word 91488373, 732577676
    .word 22665292, 181488493
    .word -946669, -7580292
    .word 11493169, 92029607
    .word 82102829, 657424520
    .word -99951593, -800345479
    .word 44020041, 352483035
    .word 13409820, 107376866
    .word -43902681, -351543294
    .word 81459572, 652273748
    .word 55638523, 445516064
    .word 133081615, 1065628528
    .word 58397759, 467610180
    .word -114916571, -920175010
    .word -84822450, -679201425
    .word 27322793, 218782645
    .word -127253920, -1018964246
    .word -32327996, -258860961
    .word -97087408, -777411002
    .word -111243726, -890765325
    .word -34292915, -274594718
    .word -20593511, -164899057
    .word -126896891, -1016105396
    .word 123045147, 985263208
    .word 74277499, 594764513
    .word 49108228, 393225832
    .word 107245760, 858752288
    .word -35688747, -285771607
    .word 29933263, 239685542
    .word -127100008, -1017731822
    .word -107435707, -860273256
    .word 12197401, 97668626
    .word 120592130, 965621089
    .word -32161878, -257530800
    .word -55783631, -446677992
    .word -7493350, -60001733
    .word -116217252, -930589993
    .word 71469016, 572276060
    .word 99966356, 800463691
    .word 53361571, 427283756
    .word -93555895, -749133009
    .word 33520655, 268410977
    .word 50074355, 400961930
    .word 81207529, 650255556
    .word 44327615, 354945881
    .word 74509335, 596620901
    .word 86936411, 696128610
    .word -106810059, -855263486
    .word 109429078, 876234838
    .word 44106951, 353178952
    .word -114324131, -915431147
    .word 117118853, 937809411
    .word 59143736, 473583465
    .word -73395119, -587699004
    .word -75312487, -603052004
    .word 5579678, 44678328
    .word 40280196, 322536858
    .word 7257334, 58111875
    .word 92925991, 744089159
    .word -47684634, -381826643
    .word 32603135, 261064090
    .word 74015319, 592665151
    .word 102436473, 820242736
    .word 27189077, 217711936
    .word 58292669, 466768690
    .word 60644106, 485597424
    .word 14769063, 118260775
    .word 24219832, 193936209
    .word -33161431, -265534551
    .word -38996092, -312254612
    .word -8503222, -68088112
    .word -11829858, -94725588
    .word -115732408, -926707687
    .word 125592923, 1005664093
    .word 47115714, 377271113
    .word -86647139, -693812314
    .word -69480692, -556354892
    .word -108363283, -867700664
    .word -127529581, -1021171555
    .word -117282818, -939122333
    .word 131895811, 1056133403
    .word -105135269, -841852888
    .word 78624782, 629574646
    .word 86218267, 690378194
    .word 133289705, 1067294774
    .word -17265437, -138250067
    .word -6950770, -55657115
    .word 60227130, 482258559
    .word -90086896, -721355586
    .word 31005348, 248270081
    .word -66864222, -535403951
    .word -84163616, -673925923
    .word 25567453, 204727056
    .word 83591797, 669347179
    .word -20382786, -163211712
    .word 75072247, 601128323
    .word -2888799, -23131569
    .word 48127391, 385371945
    .word 58687416, 469929560
    .word 10931566, 87532666
    .word -34472348, -276031497
    .word 73591419, 589270843
    .word -54305360, -434840987
    .word 62953087, 504086199
    .word -56431306, -451864140
    .word -116790429, -935179611
    .word -82103783, -657432159
    .word -41989376, -336222828
    .word -76281750, -610813214
    .word -5981044, -47892198
    .word -133980141, -1072823323
    .word -25830357, -206832216
    .word -12603863, -100923302
    .word -107771813, -862964568
    .word -38986468, -312177550
    .word 121250666, 970894205
    .word -5163641, -41346982
    .word -20314781, -162667174
    .word 98417915, 788064812
    .word -50224501, -402164199
    .word 13909712, 111379667
    .word 118802125, 951287927
    .word 16292891, 130462570
    .word -64923676, -519865357
    .word 23040313, 184491410
    .word 106740280, 854704742
    .word -85799352, -687023803
    .word 15766141, 126244708
    .word -19248437, -154128604
    .word -42476736, -340125281
    .word 133958613, 1072650941
    .word -55082018, -441059945
    .word -6989465, -55966959
    .word -53502040, -428408538
    .word 73022364, 584714232
    .word -85423795, -684016593
    .word 105933933, 848248055
    .word -76487423, -612460106
    .word -34835529, -278939608
    .word 31234073, 250101558
    .word -60947516, -488026928
    .word -61862721, -495355277
    .word 5997066, 48020492
    .word 13586414, 108790913
    .word -118846937, -951646751
    .word -62681737, -501913410
    .word 104665500, 838091292
    .word 78522975, 628759444
    .word 53902971, 431618925
    .word -24646562, -197353177
    .word -70109473, -561389750
    .word 36405869, 291513840
    .word 44569936, 356886226
    .word 30319740, 242780191
    .word -73625851, -589546552
    .word 62925155, 503862538
    .word 89983764, 720529774
    .word -96567175, -773245324
    .word 87611440, 701533791
    .word -17960386, -143814754
    .word 38919408, 311640578
    .word -36885620, -295355365
    .word 51565507, 412902078
    .word -114752088, -918857940
    .word -93651967, -749902289
    .word -88674071, -710042629
    .word -112110167, -897703204
    .word 2821427, 22592100
    .word -77652397, -621788438
    .word 88487476, 708548501
    .word -125014894, -1001035624
    .word -34117767, -273192250
    .word 36784900, 294548866
    .word -61868692, -495403089
    .word -86544332, -692989104
    .word -77856053, -623419179
    .word 132305391, 1059413046
    .word 119372554, 955855540
    .word -90563684, -725173385
    .word -46258996, -370411088
    .word 79625498, 637587711
    .word 22912063, 183464470
    .word -105524324, -844968180
    .word -35690094, -285782393
    .word 2409341, 19292391
    .word -89158899, -713924807
    .word 73412844, 587840934
    .word 84887516, 679722430
    .word -7486355, -59945722
    .word 26914169, 215510657
    .word -112817485, -903366934
    .word -61891875, -495588723
    .word -114864103, -919754881
    .word 115616040, 925775890
    .word -112786734, -903120700
    .word -124821721, -999488824
    .word 101085385, 809424127
    .word 44269235, 354478413
    .word 95324351, 763293621
    .word 25431303, 203636858
    .word -48587344, -389054941
    .word -114299119, -915230867
    .word -49938141, -399871220
    .word -63199504, -506059341
    .word -101739191, -814659368
    .word 39320078, 314848876
    .word 91571575, 733243902
    .word 6120222, 49006643
    .word -107004825, -856823042
    .word 83833822, 671285153
    .word 61184485, 489924417
    .word 44498458, 356313878
    .word 117987288, 944763257
    .word -82172090, -657979115
    .word 37601652, 301088870
    .word -10484504, -83952893
    .word -128526340, -1029152934
    .word -22697531, -181746641
    .word 36457992, 291931206
    .word 5607439, 44900620
    .word 48059372, 384827294
    .word -107301881, -859201667
    .word 66227464, 530305219
    .word -73237183, -586434359
    .word 46287551, 370639737
    .word 87332740, 699302148
    .word -129174342, -1034341700
    .word -34745390, -278217835
    .word 26622013, 213171267
    .word -88437335, -708147005
    .word -32295476, -258600563
    .word -47216325, -378076738
    .word 133324113, 1067570290
    .word -117165912, -938186228
    .word -69615943, -557437892
    .word 49799916, 398764406
    .word -4660751, -37320176
    .word -76685235, -614044052
    .word -23916885, -191510412
    .word 17833385, 142797815
    .word 118782992, 951134722
    .word 104775141, 838969224
    .word 47920635, 383716381
    .word -66362299, -531384887
    .word 25667522, 205528342
    .word 31613810, 253142238
    .word 14683354, 117574474
    .word 71169730, 569879578
    .word 4140654, 33155587
    .word 37500993, 300282860
    .word 121820807, 975459512
    .word 133560109, 1069459988
    .word 8851247, 70874864
    .word 71222639, 570303238
    .word 4533760, 36303317
    .word -85165011, -681944424
    .word 9494924, 76028998
    .word -96093759, -769454526
    .word -55143997, -441556231
    .word -86195106, -690192736
    .word -99247325, -794706172
    .word -48759335, -390432130
    .word -54207982, -434061249
    .word -32662659, -261540719
    .word -23814332, -190689236
    .word 26766383, 214327286
    .word -70819843, -567077917
    .word -14613703, -117016756
    .word 133542776, 1069321197
    .word -29547625, -236597611
    .word 118433525, 948336424
    .word 103521908, 828934173
    .word -93739317, -750601730
    .word -114677637, -918261786
    .word 130297143, 1043332339
    .word 68482754, 548364072
    .word 9820317, 78634528
    .word -25489481, -204102709
    .word -56284240, -450686534
    .word 52878196, 423413213
    .word -103128585, -825784705
    .word -97562862, -781218120
    .word -121031284, -969137540
    .word -33291135, -266573134
    .word 29428209, 235641407
    .word 102072972, 817332063
    .word 19307917, 154604880
    .word 3720967, 29795014
    .word -8266827, -66195219
    .word 22590424, 180889000
    .word 66430285, 531929274
    .word 14810840, 118595297
    .word -29833575, -238887307
    .word -33010289, -264324307
    .word -100620871, -805704610
    .word 104937856, 840272137
    .word 108886682, 871891693
    .word -58294844, -466786106
    .word -19075124, -152740830
    .word -80731427, -646443250
    .word 16331030, 130767961
    .word -99139148, -793839963
    .word -15499518, -124109769
    .word -31694834, -253791024
    .word -28297181, -226584892
    .word 22519406, 180320336
    .word -63080245, -505104395
    .word -25407813, -203448766
    .word 82383793, 659674291
    .word 129399438, 1036144118
    .word 94730286, 758536746
    .word -9816546, -78604332
    .word -114277312, -915056252
    .word 19353351, 154968685
    .word -87303069, -699064562
    .word -18540649, -148461112
    .word 21885236, 175242326
    .word 57186423, 457910612
    .word -122416227, -980227237
    .word -47965642, -384076767
    .word 82887019, 663703788
    .word 10010019, 80153534
    .word 49540479, 396687008
    .word -67506203, -540544505
    .word 7704875, 61695484
    .word -36193772, -289815509
    .word -77579097, -621201501
    .word -131783803, -1055236518
    .word -41359704, -331180836
    .word -50532021, -404626613
    .word -109997970, -880790144
    .word -81053394, -649021346
    .word 102938366, 824261559
    .word 22919365, 183522940
    .word 43083775, 344986043
    .word -11404183, -91317067
    .word -91559173, -733144595
    .word -38215504, -306004186
    .word -9972352, -79851922
    .word 87781787, 702897816
    .word 105774625, 846972423
    .word 36890838, 295397147
    .word 127131223, 1017981770
    .word 21334361, 170831288
    .word -21758738, -174229415
    .word -71858731, -575396637
    .word -42602962, -341136014
    .word -68406625, -547754482
    .word 70220376, 562277787
    .word -5183766, -41508130
    .word -39508112, -316354526
    .word 9042694, 72407843
    .word -100416849, -804070938
    .word 112201826, 898437148
    .word -37100522, -297076156
    .word -124456624, -996565371
    .word 10768734, 86228817
    .word -4052316, -32448235
    .word -97828424, -783344562
    .word 31829826, 254871949
    .word 47218664, 378095467
    .word 1875390, 15016868
    .word 13254638, 106134272
    .word 117746825, 942837790
    .word -33665206, -269568444
    .word -130324349, -1043550187
    .word -110913781, -888123346
    .word 95676496, 766113363
    .word 110275159, 883009688
    .word -12025057, -96288610
    .word -89648518, -717845348
    .word 5739809, 45960550
    .word 17585354, 140811748
    .word -9650204, -77272377
    .word 63806953, 510923386
    .word -4259409, -34106497
    .word -74265970, -594672196
    .word 84927816, 680045125
    .word 42275259, 338511988
    .word 62296898, 498831876
    .word -96596278, -773478362
    .word -107467981, -860531685
    .word 93384197, 747758166
    .word -110596469, -885582524
    .word -84455962, -676266834
    .word -46915154, -375665162
    .word 67968172, 544243644
    .word -62017265, -496592762
    .word 1690911, 13539684
    .word -42854915, -343153485
    .word -5604680, -44878527
    .word 75413849, 603863643
    .word 32774424, 262435658
    .word 25861262, 207079682
    .word -90384246, -723736566
    .word -32030552, -256479229
    .word -34121774, -273224335
    .word -5869135, -46996106
    .word -120628525, -965912516
    .word -94698894, -758285380
    .word 60530821, 484690313
    .word 42389168, 339424095
    .word -5732800, -45904427
.Lwntt_f4_8:
    .word 1, 8
    .word -111243726, -890765325
    .word 78522975, 628759444
    .word 68482754, 548364072
.Lwntt_i4_1024:
    .word 1, 8
    .word 5732800, 45904427
    .word -42389168, -339424095
    .word -60530821, -484690313
    .word 94698894, 758285380
    .word 120628525, 965912516
    .word 5869135, 46996106
    .word 34121774, 273224335
    .word 32030552, 256479229
    .word 90384246, 723736566
    .word -25861262, -207079682
    .word -32774424, -262435658
    .word -75413849, -603863643
    .word 5604680, 44878527
    .word 42854915, 343153485
    .word -1690911, -13539684
    .word 62017265, 496592762
    .word -67968172, -544243644
    .word 46915154, 375665162
    .word 84455962, 676266834
    .word 110596469, 885582524
    .word -93384197, -747758166
    .word 107467981, 860531685
    .word 96596278, 773478362
    .word -62296898, -498831876
    .word -42275259, -338511988
    .word -84927816, -680045125
    .word 74265970, 594672196
    .word 4259409, 34106497
    .word -63806953, -510923386
    .word 9650204, 77272377
    .word -17585354, -140811748
    .word -5739809, -45960550
    .word 89648518, 717845348
    .word 12025057, 96288610
    .word -110275159, -883009688
    .word -95676496, -766113363
    .word 110913781, 888123346
    .word 130324349, 1043550187
    .word 33665206, 269568444
    .word -117746825, -942837790
    .word -13254638, -106134272
    .word -1875390, -15016868
    .word -47218664, -378095467
    .word -31829826, -254871949
    .word 97828424, 783344562
    .word 4052316, 32448235
    .word -10768734, -86228817
    .word 124456624, 996565371
    .word 37100522, 297076156
    .word -112201826, -898437148
    .word 100416849, 804070938
    .word -9042694, -72407843
    .word 39508112, 316354526
    .word 5183766, 41508130
    .word -70220376, -562277787
    .word 68406625, 547754482
    .word 42602962, 341136014
    .word 71858731, 575396637
    .word 21758738, 174229415
    .word -21334361, -170831288
    .word -127131223, -1017981770
    .word -36890838, -295397147
    .word -105774625, -846972423
    .word -87781787, -702897816
    .word 9972352, 79851922
    .word 38215504, 306004186
    .word 91559173, 733144595
    .word 11404183, 91317067
    .word -43083775, -344986043
    .word -22919365, -183522940
    .word -102938366, -824261559
    .word 81053394, 649021346
    .word 109997970, 880790144
    .word 50532021, 404626613
    .word 41359704, 331180836
    .word 131783803, 1055236518
    .word 77579097, 621201501
    .word 36193772, 289815509
    .word -7704875, -61695484
    .word 67506203, 540544505
    .word -49540479, -396687008
    .word -10010019, -80153534
    .word -82887019, -663703788
    .word 47965642, 384076767
    .word 122416227, 980227237
    .word -57186423, -457910612
    .word -21885236, -175242326
    .word 18540649, 148461112
    .word 87303069, 699064562
    .word -19353351, -154968685
    .word 114277312, 915056252
    .word 9816546, 78604332
    .word -94730286, -758536746
    .word -129399438, -1036144118
    .word -82383793, -659674291
    .word 25407813, 203448766
    .word 63080245, 505104395
    .word -22519406, -180320336
    .word 28297181, 226584892
    .word 31694834, 253791024
    .word 15499518, 124109769
    .word 99139148, 793839963
    .word -16331030, -130767961
    .word 80731427, 646443250
    .word 19075124, 152740830
    .word 58294844, 466786106
    .word -108886682, -871891693
    .word -104937856, -840272137
    .word 100620871, 805704610
    .word 33010289, 264324307
    .word 29833575, 238887307
    .word -14810840, -118595297
    .word -66430285, -531929274
    .word -22590424, -180889000
    .word 8266827, 66195219
    .word -3720967, -29795014
    .word -19307917, -154604880
    .word -102072972, -817332063
    .word -29428209, -235641407
    .word 33291135, 266573134
    .word 121031284, 969137540
    .word 97562862, 781218120
    .word 103128585, 825784705
    .word -52878196, -423413213
    .word 56284240, 450686534
    .word 25489481, 204102709
    .word -9820317, -78634528
    .word -68482754, -548364072
    .word -130297143, -1043332339
    .word 114677637, 918261786
    .word 93739317, 750601730
    .word -103521908, -828934173
    .word -118433525, -948336424
    .word 29547625, 236597611
    .word -133542776, -1069321197
    .word 14613703, 117016756
    .word 70819843, 567077917
    .word -26766383, -214327286
    .word 23814332, 190689236
    .word 32662659, 261540719
    .word 54207982, 434061249
    .word 48759335, 390432130
    .word 99247325, 794706172
    .word 86195106, 690192736
    .word 55143997, 441556231
    .word 96093759, 769454526
    .word -9494924, -76028998
    .word 85165011, 681944424
    .word -4533760, -36303317
    .word -71222639, -570303238
    .word -8851247, -70874864
    .word -133560109, -1069459988
    .word -121820807, -975459512
    .word -37500993, -300282860
    .word -4140654, -33155587
    .word -71169730, -569879578
    .word -14683354, -117574474
    .word -31613810, -253142238
    .word -25667522, -205528342
    .word 66362299, 531384887
    .word -47920635, -383716381
    .word -104775141, -838969224
    .word -118782992, -951134722
    .word -17833385, -142797815
    .word 23916885, 191510412
    .word 76685235, 614044052
    .word 4660751, 37320176
    .word -49799916, -398764406
    .word 69615943, 557437892
    .word 117165912, 938186228
    .word -133324113, -1067570290
    .word 47216325, 378076738
    .word 32295476, 258600563
    .word 88437335, 708147005
    .word -26622013, -213171267
    .word 34745390, 278217835
    .word 129174342, 1034341700
    .word -87332740, -699302148
    .word -46287551, -370639737
    .word 73237183, 586434359
    .word -66227464, -530305219
    .word 107301881, 859201667
    .word -48059372, -384827294
    .word -5607439, -44900620
    .word -36457992, -291931206
    .word 22697531, 181746641
    .word 128526340, 1029152934
    .word 10484504, 83952893
    .word -37601652, -301088870
    .word 82172090, 657979115
    .word -117987288, -944763257
    .word -44498458, -356313878
    .word -61184485, -489924417
    .word -83833822, -671285153
    .word 107004825, 856823042
    .word -6120222, -49006643
    .word -91571575, -733243902
    .word -39320078, -314848876
    .word 101739191, 814659368
    .word 63199504, 506059341
    .word 49938141, 399871220
    .word 114299119, 915230867
    .word 48587344, 389054941
    .word -25431303, -203636858
    .word -95324351, -763293621
    .word -44269235, -354478413
    .word -101085385, -809424127
    .word 124821721, 999488824
    .word 112786734, 903120700
    .word -115616040, -925775890
    .word 114864103, 919754881
    .word 61891875, 495588723
    .word 112817485, 903366934
    .word -26914169, -215510657
    .word 7486355, 59945722
    .word -84887516, -679722430
    .word -73412844, -587840934
    .word 89158899, 713924807
    .word -2409341, -19292391
    .word 35690094, 285782393
    .word 105524324, 844968180
    .word -22912063, -183464470
    .word -79625498, -637587711
    .word 46258996, 370411088
    .word 90563684, 725173385
    .word -119372554, -955855540
    .word -132305391, -1059413046
    .word 77856053, 623419179
    .word 86544332, 692989104
    .word 61868692, 495403089
    .word -36784900, -294548866
    .word 34117767, 273192250
    .word 125014894, 1001035624
    .word -88487476, -708548501
    .word 77652397, 621788438
    .word -2821427, -22592100
    .word 112110167, 897703204
    .word 88674071, 710042629
    .word 93651967, 749902289
    .word 114752088, 918857940
    .word -51565507, -412902078
    .word 36885620, 295355365
    .word -38919408, -311640578
    .word 17960386, 143814754
    .word -87611440, -701533791
    .word 96567175, 773245324
    .word -89983764, -720529774
    .word -62925155, -503862538
    .word 73625851, 589546552
    .word -30319740, -242780191
    .word -44569936, -356886226
    .word -36405869, -291513840
    .word 70109473, 561389750
    .word 24646562, 197353177
    .word -53902971, -431618925
    .word -78522975, -628759444
    .word -104665500, -838091292
    .word 62681737, 501913410
    .word 118846937, 951646751
    .word -13586414, -108790913
    .word -5997066, -48020492
    .word 61862721, 495355277
    .word 60947516, 488026928
    .word -31234073, -250101558
    .word 34835529, 278939608
    .word 76487423, 612460106
    .word -105933933, -848248055
    .word 85423795, 684016593
    .word -73022364, -584714232
    .word 53502040, 428408538
    .word 6989465, 55966959
    .word 55082018, 441059945
    .word -133958613, -1072650941
    .word 42476736, 340125281
    .word 19248437, 154128604
    .word -15766141, -126244708
    .word 85799352, 687023803
    .word -106740280, -854704742
    .word -23040313, -184491410
    .word 64923676, 519865357
    .word -16292891, -130462570
    .word -118802125, -951287927
    .word -13909712, -111379667
    .word 50224501, 402164199
    .word -98417915, -788064812
    .word 20314781, 162667174
    .word 5163641, 41346982
    .word -121250666, -970894205
    .word 38986468, 312177550
    .word 107771813, 862964568
    .word 12603863, 100923302
    .word 25830357, 206832216
    .word 133980141, 1072823323
    .word 5981044, 47892198
    .word 76281750, 610813214
    .word 41989376, 336222828
    .word 82103783, 657432159
    .word 116790429, 935179611
    .word 56431306, 451864140
    .word -62953087, -504086199
    .word 54305360, 434840987
    .word -73591419, -589270843
    .word 34472348, 276031497
    .word -10931566, -87532666
    .word -58687416, -469929560
    .word -48127391, -385371945
    .word 2888799, 23131569
    .word -75072247, -601128323
    .word 20382786, 163211712
    .word -83591797, -669347179
    .word -25567453, -204727056
    .word 84163616, 673925923
    .word 66864222, 535403951
    .word -31005348, -248270081
    .word 90086896, 721355586
    .word -60227130, -482258559
    .word 6950770, 55657115
    .word 17265437, 138250067
    .word -133289705, -1067294774
    .word -86218267, -690378194
    .word -78624782, -629574646
    .word 105135269, 841852888
    .word -131895811, -1056133403
    .word 117282818, 939122333
    .word 127529581, 1021171555
    .word 108363283, 867700664
    .word 69480692, 556354892
    .word 86647139, 693812314
    .word -47115714, -377271113
    .word -125592923, -1005664093
    .word 115732408, 926707687
    .word 11829858, 94725588
    .word 8503222, 68088112
    .word 38996092, 312254612
    .word 33161431, 265534551
    .word -24219832, -193936209
    .word -14769063, -118260775
    .word -60644106, -485597424
    .word -58292669, -466768690
    .word -27189077, -217711936
    .word -102436473, -820242736
    .word -74015319, -592665151
    .word -32603135, -261064090
    .word 47684634, 381826643
    .word -92925991, -744089159
    .word -7257334, -58111875
    .word -40280196, -322536858
    .word -5579678, -44678328
    .word 75312487, 603052004
    .word 73395119, 587699004
    .word -59143736, -473583465
    .word -117118853, -937809411
    .word 114324131, 915431147
    .word -44106951, -353178952
    .word -109429078, -876234838
    .word 106810059, 855263486
    .word -86936411, -696128610
    .word -74509335, -596620901
    .word -44327615, -354945881
    .word -81207529, -650255556
    .word -50074355, -400961930
    .word -33520655, -268410977
    .word 93555895, 749133009
    .word -53361571, -427283756
    .word -99966356, -800463691
    .word -71469016, -572276060
    .word 116217252, 930589993
    .word 7493350, 60001733
    .word 55783631, 446677992
    .word 32161878, 257530800
    .word -120592130, -965621089
    .word -12197401, -97668626
    .word 107435707, 860273256
    .word 127100008, 1017731822
    .word -29933263, -239685542
    .word 35688747, 285771607
    .word -107245760, -858752288
    .word -49108228, -393225832
    .word -74277499, -594764513
    .word -123045147, -985263208
    .word 126896891, 1016105396
    .word 20593511, 164899057
    .word 34292915, 274594718
    .word 111243726, 890765325
    .word 97087408, 777411002
    .word 32327996, 258860961
    .word 127253920, 1018964246
    .word -27322793, -218782645
    .word 84822450, 679201425
    .word 114916571, 920175010
    .word -58397759, -467610180
    .word -133081615, -1065628528
    .word -55638523, -445516064
    .word -81459572, -652273748
    .word 43902681, 351543294
    .word -13409820, -107376866
    .word -44020041, -352483035
    .word 99951593, 800345479
    .word -82102829, -657424520
    .word -11493169, -92029607
    .word 946669, 7580292
    .word -22665292, -181488493
    .word -91488373, -732577676
    .word 99824256, 799325850
    .word -67301195, -538902938
    .word 112150625, 898027165
    .word 42208566, 337977955
    .word -82384359, -659678824
    .word -1080623, -8652906
    .word -81723397, -654386282
    .word -90355936, -723509878
    .word 66662577, 533789313
    .word -123867278, -991846283
    .word -88154528, -705882476
    .word 95873248, 767688821
    .word 91275934, 730876607
    .word -120709379, -966559940
    .word -93883919, -751759606
    .word 103529735, 828996846
    .word -66809971, -534969545
    .word -58910372, -471714842
    .word -18188289, -145639649
    .word -82692873, -662149197
    .word 60911892, 487741675
    .word 104047841, 833145492
    .word -69627446, -557530000
    .word -86898850, -695827847
    .word -101135226, -809823220
    .word 18364226, 147048434
    .word 32876056, 263249459
    .word -64868132, -519420598
    .word 97765752, 782842727
    .word 92204696, 738313511
    .word -83970320, -672378138
    .word -99383426, -795795978
    .word 106010364, 848860063
    .word 124437804, 996414673
    .word -41937284, -335805710
    .word 55781056, 446657373
    .word 20635213, 165232979
    .word -121691209, -974421778
    .word 36452717, 291888967
    .word 42218230, 338055338
    .word 72317259, 579068223
    .word -124332856, -995574320
    .word -129848384, -1039738978
    .word 16509516, 132197158
    .word 115318, 923389
    .word 7427295, 59472809
    .word 59531795, 476690782
    .word -119972259, -960657577
    .word 70786149, 566808118
    .word -91147743, -729850139
    .word -93885298, -751770648
    .word -24500252, -196181625
    .word -77501245, -620578114
    .word 6096020, 48812849
    .word 419324, 3357666
    .word 116372989, 931837031
    .word 13065637, 104620879
    .word -16681530, -133574531
    .word 11541351, 92415416
    .word -18564979, -148655930
    .word -107684629, -862266457
    .word -109763871, -878915636
    .word -29028609, -232441678
    .word -16220639, -129884024
    .word 2571307, 20589306
    .word 10263692, 82184778
    .word -53265412, -426513779
    .word 30521509, 244395822
    .word 43729975, 350160380
    .word 53994704, 432353462
    .word 45469558, 364089797
    .word 101534159, 813017609
    .word 131191855, 1050496594
    .word -37679162, -301709518
    .word 123172019, 986279114
    .word -125553555, -1005348861
    .word -11122066, -89058063
    .word -88641232, -709779676
    .word -103400061, -827958504
    .word 40077087, 320910497
    .word 101968852, 816498340
    .word 120557731, 965345645
    .word -70962504, -568220251
    .word -109828264, -879431252
    .word 115993760, 928800419
    .word -85261681, -682718493
    .word -105328238, -843398055
    .word -106476961, -852596260
    .word -107681526, -862241611
    .word -21405473, -171400705
    .word 118524314, 949063402
    .word -110570302, -885372996
    .word -82668523, -661954219
    .word -72240245, -578451546
    .word -78238903, -626484786
    .word -24544084, -196532602
    .word -63844756, -511226088
    .word -10113020, -80978298
    .word -13307025, -106553752
    .word 46391650, 371473293
    .word -16565808, -132647906
    .word -78687427, -630076266
    .word 79883552, 639654034
    .word -8656448, -69315044
    .word -131751217, -1054975591
    .word 71412591, 571824247
    .word 115507027, 924902987
    .word 85593204, 685373107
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
    .word -85593204, -685373107
    .word 85593204, 685373107
    .word 53902971, 431618925
    .word -53902971, -431618925
    .word -34292915, -274594718
    .word 34292915, 274594718
    .word 9820317, 78634528
    .word -9820317, -78634528
    .word -16509516, -132197158
    .word 16509516, 132197158
    .word 117987288, 944763257
    .word -117987288, -944763257
    .word 133289705, 1067294774
    .word -133289705, -1067294774
    .word 105774625, 846972423
    .word -105774625, -846972423
    .word 125553555, 1005348861
    .word -125553555, -1005348861
    .word 79625498, 637587711
    .word -79625498, -637587711
    .word 59143736, 473583465
    .word -59143736, -473583465
    .word 82383793, 659674291
    .word -82383793, -659674291
    .word -95873248, -767688821
    .word 95873248, 767688821
    .word 25667522, 205528342
    .word -25667522, -205528342
    .word -5163641, -41346982
    .word 5163641, 41346982
    .word 17585354, 140811748
    .word -17585354, -140811748
    .word 110570302, 885372996
    .word -110570302, -885372996
    .word -93651967, -749902289
    .word 93651967, 749902289
    .word -116217252, -930589993
    .word 116217252, 930589993
    .word -29833575, -238887307
    .word 29833575, 238887307
    .word 64868132, 519420598
    .word -64868132, -519420598
    .word 26622013, 213171267
    .word -26622013, -213171267
    .word -34472348, -276031497
    .word 34472348, 276031497
    .word 10768734, 86228817
    .word -10768734, -86228817
    .word 18564979, 148655930
    .word -18564979, -148655930
    .word 101085385, 809424127
    .word -101085385, -809424127
    .word -33161431, -265534551
    .word 33161431, 265534551
    .word 7704875, 61695484
    .word -7704875, -61695484
    .word 82102829, 657424520
    .word -82102829, -657424520
    .word -99247325, -794706172
    .word 99247325, 794706172
    .word -6989465, -55966959
    .word 6989465, 55966959
    .word 1690911, 13539684
    .word -1690911, -13539684
    .word -46391650, -371473293
    .word 46391650, 371473293
    .word 89983764, 720529774
    .word -89983764, -720529774
    .word 29933263, 239685542
    .word -29933263, -239685542
    .word 29428209, 235641407
    .word -29428209, -235641407
    .word -55781056, -446657373
    .word 55781056, 446657373
    .word 48059372, 384827294
    .word -48059372, -384827294
    .word 25567453, 204727056
    .word -25567453, -204727056
    .word 70220376, 562277787
    .word -70220376, -562277787
    .word -30521509, -244395822
    .word 30521509, 244395822
    .word -7486355, -59945722
    .word 7486355, 59945722
    .word 32603135, 261064090
    .word -32603135, -261064090
    .word 21885236, 175242326
    .word -21885236, -175242326
    .word -42208566, -337977955
    .word 42208566, 337977955
    .word 8851247, 70874864
    .word -8851247, -70874864
    .word 23040313, 184491410
    .word -23040313, -184491410
    .word -96596278, -773478362
    .word 96596278, 773478362
    .word 109828264, 879431252
    .word -109828264, -879431252
    .word 36784900, 294548866
    .word -36784900, -294548866
    .word 44327615, 354945881
    .word -44327615, -354945881
    .word 16331030, 130767961
    .word -16331030, -130767961
    .word 82692873, 662149197
    .word -82692873, -662149197
    .word -4660751, -37320176
    .word 4660751, 37320176
    .word -76281750, -610813214
    .word 76281750, 610813214
    .word -33665206, -269568444
    .word 33665206, 269568444
    .word 24500252, 196181625
    .word -24500252, -196181625
    .word -101739191, -814659368
    .word 101739191, 814659368
    .word -69480692, -556354892
    .word 69480692, 556354892
    .word 102938366, 824261559
    .word -102938366, -824261559
    .word 58397759, 467610180
    .word -58397759, -467610180
    .word 133542776, 1069321197
    .word -133542776, -1069321197
    .word -60947516, -488026928
    .word 60947516, 488026928
    .word -34121774, -273224335
    .word 34121774, 273224335
    .word 8656448, 69315044
    .word -8656448, -69315044
    .word 44569936, 356886226
    .word -44569936, -356886226
    .word 74277499, 594764513
    .word -74277499, -594764513
    .word -103128585, -825784705
    .word 103128585, 825784705
    .word -42218230, -338055338
    .word 42218230, 338055338
    .word -128526340, -1029152934
    .word 128526340, 1029152934
    .word -90086896, -721355586
    .word 90086896, 721355586
    .word -21758738, -174229415
    .word 21758738, 174229415
    .word -101534159, -813017609
    .word 101534159, 813017609
    .word 2409341, 19292391
    .word -2409341, -19292391
    .word 40280196, 322536858
    .word -40280196, -322536858
    .word -114277312, -915056252
    .word 114277312, 915056252
    .word 90355936, 723509878
    .word -90355936, -723509878
    .word 4140654, 33155587
    .word -4140654, -33155587
    .word 13909712, 111379667
    .word -13909712, -111379667
    .word -74265970, -594672196
    .word 74265970, 594672196
    .word 106476961, 852596260
    .word -106476961, -852596260
    .word -77652397, -621788438
    .word 77652397, 621788438
    .word -93555895, -749133009
    .word 93555895, 749133009
    .word 108886682, 871891693
    .word -108886682, -871891693
    .word 86898850, 695827847
    .word -86898850, -695827847
    .word 133324113, 1067570290
    .word -133324113, -1067570290
    .word -56431306, -451864140
    .word 56431306, 451864140
    .word 47218664, 378095467
    .word -47218664, -378095467
    .word -116372989, -931837031
    .word 116372989, 931837031
    .word -48587344, -389054941
    .word 48587344, 389054941
    .word -115732408, -926707687
    .word 115732408, 926707687
    .word -41359704, -331180836
    .word 41359704, 331180836
    .word -43902681, -351543294
    .word 43902681, 351543294
    .word -23814332, -190689236
    .word 23814332, 190689236
    .word 105933933, 848248055
    .word -105933933, -848248055
    .word 32774424, 262435658
    .word -32774424, -262435658
    .word 24544084, 196532602
    .word -24544084, -196532602
    .word 38919408, 311640578
    .word -38919408, -311640578
    .word 120592130, 965621089
    .word -120592130, -965621089
    .word -8266827, -66195219
    .word 8266827, 66195219
    .word 99383426, 795795978
    .word -99383426, -795795978
    .word 46287551, 370639737
    .word -46287551, -370639737
    .word -2888799, -23131569
    .word 2888799, 23131569
    .word -100416849, -804070938
    .word 100416849, 804070938
    .word 16220639, 129884024
    .word -16220639, -129884024
    .word -114864103, -919754881
    .word 114864103, 919754881
    .word 58292669, 466768690
    .word -58292669, -466768690
    .word 82887019, 663703788
    .word -82887019, -663703788
    .word 91488373, 732577676
    .word -91488373, -732577676
    .word 9494924, 76028998
    .word -9494924, -76028998
    .word -19248437, -154128604
    .word 19248437, 154128604
    .word -84455962, -676266834
    .word 84455962, 676266834
    .word -40077087, -320910497
    .word 40077087, 320910497
    .word 132305391, 1059413046
    .word -132305391, -1059413046
    .word 109429078, 876234838
    .word -109429078, -876234838
    .word -28297181, -226584892
    .word 28297181, 226584892
    .word -103529735, -828996846
    .word 103529735, 828996846
    .word 118782992, 951134722
    .word -118782992, -951134722
    .word -12603863, -100923302
    .word 12603863, 100923302
    .word 110275159, 883009688
    .word -110275159, -883009688
    .word 119972259, 960657577
    .word -119972259, -960657577
    .word -107004825, -856823042
    .word 107004825, 856823042
    .word 131895811, 1056133403
    .word -131895811, -1056133403
    .word -91559173, -733144595
    .word 91559173, 733144595
    .word -127253920, -1018964246
    .word 127253920, 1018964246
    .word -93739317, -750601730
    .word 93739317, 750601730
    .word -118846937, -951646751
    .word 118846937, 951646751
    .word 60530821, 484690313
    .word -60530821, -484690313
    .word -71412591, -571824247
    .word 71412591, 571824247
    .word -70109473, -561389750
    .word 70109473, 561389750
    .word -126896891, -1016105396
    .word 126896891, 1016105396
    .word -56284240, -450686534
    .word 56284240, 450686534
    .word 124332856, 995574320
    .word -124332856, -995574320
    .word 37601652, 301088870
    .word -37601652, -301088870
    .word -6950770, -55657115
    .word 6950770, 55657115
    .word 127131223, 1017981770
    .word -127131223, -1017981770
    .word 37679162, 301709518
    .word -37679162, -301709518
    .word -105524324, -844968180
    .word 105524324, 844968180
    .word -75312487, -603052004
    .word 75312487, 603052004
    .word 94730286, 758536746
    .word -94730286, -758536746
    .word 123867278, 991846283
    .word -123867278, -991846283
    .word 14683354, 117574474
    .word -14683354, -117574474
    .word 98417915, 788064812
    .word -98417915, -788064812
    .word 63806953, 510923386
    .word -63806953, -510923386
    .word 21405473, 171400705
    .word -21405473, -171400705
    .word -112110167, -897703204
    .word 112110167, 897703204
    .word 99966356, 800463691
    .word -99966356, -800463691
    .word -100620871, -805704610
    .word 100620871, 805704610
    .word -18364226, -147048434
    .word 18364226, 147048434
    .word -32295476, -258600563
    .word 32295476, 258600563
    .word -54305360, -434840987
    .word 54305360, 434840987
    .word -97828424, -783344562
    .word 97828424, 783344562
    .word 16681530, 133574531
    .word -16681530, -133574531
    .word 95324351, 763293621
    .word -95324351, -763293621
    .word -8503222, -68088112
    .word 8503222, 68088112
    .word -77579097, -621201501
    .word 77579097, 621201501
    .word 44020041, 352483035
    .word -44020041, -352483035
    .word -54207982, -434061249
    .word 54207982, 434061249
    .word 73022364, 584714232
    .word -73022364, -584714232
    .word -5604680, -44878527
    .word 5604680, 44878527
    .word 10113020, 80978298
    .word -10113020, -80978298
    .word 87611440, 701533791
    .word -87611440, -701533791
    .word -107435707, -860273256
    .word 107435707, 860273256
    .word 19307917, 154604880
    .word -19307917, -154604880
    .word -124437804, -996414673
    .word 124437804, 996414673
    .word 66227464, 530305219
    .word -66227464, -530305219
    .word -20382786, -163211712
    .word 20382786, 163211712
    .word -39508112, -316354526
    .word 39508112, 316354526
    .word -10263692, -82184778
    .word 10263692, 82184778
    .word -112817485, -903366934
    .word 112817485, 903366934
    .word 102436473, 820242736
    .word -102436473, -820242736
    .word -122416227, -980227237
    .word 122416227, 980227237
    .word 67301195, 538902938
    .word -67301195, -538902938
    .word 4533760, 36303317
    .word -4533760, -36303317
    .word -85799352, -687023803
    .word 85799352, 687023803
    .word 93384197, 747758166
    .word -93384197, -747758166
    .word -120557731, -965345645
    .word 120557731, 965345645
    .word -86544332, -692989104
    .word 86544332, 692989104
    .word 86936411, 696128610
    .word -86936411, -696128610
    .word -15499518, -124109769
    .word 15499518, 124109769
    .word 58910372, 471714842
    .word -58910372, -471714842
    .word -23916885, -191510412
    .word 23916885, 191510412
    .word -133980141, -1072823323
    .word 133980141, 1072823323
    .word -110913781, -888123346
    .word 110913781, 888123346
    .word 91147743, 729850139
    .word -91147743, -729850139
    .word 91571575, 733243902
    .word -91571575, -733243902
    .word -127529581, -1021171555
    .word 127529581, 1021171555
    .word 43083775, 344986043
    .word -43083775, -344986043
    .word -84822450, -679201425
    .word 84822450, 679201425
    .word 118433525, 948336424
    .word -118433525, -948336424
    .word 5997066, 48020492
    .word -5997066, -48020492
    .word -120628525, -965912516
    .word 120628525, 965912516
    .word 78687427, 630076266
    .word -78687427, -630076266
    .word -73625851, -589546552
    .word 73625851, 589546552
    .word 107245760, 858752288
    .word -107245760, -858752288
    .word -121031284, -969137540
    .word 121031284, 969137540
    .word 121691209, 974421778
    .word -121691209, -974421778
    .word 36457992, 291931206
    .word -36457992, -291931206
    .word -66864222, -535403951
    .word 66864222, 535403951
    .word -42602962, -341136014
    .word 42602962, 341136014
    .word -53994704, -432353462
    .word 53994704, 432353462
    .word 73412844, 587840934
    .word -73412844, -587840934
    .word 92925991, 744089159
    .word -92925991, -744089159
    .word -87303069, -699064562
    .word 87303069, 699064562
    .word 1080623, 8652906
    .word -1080623, -8652906
    .word 121820807, 975459512
    .word -121820807, -975459512
    .word 16292891, 130462570
    .word -16292891, -130462570
    .word 42275259, 338511988
    .word -42275259, -338511988
    .word 85261681, 682718493
    .word -85261681, -682718493
    .word -125014894, -1001035624
    .word 125014894, 1001035624
    .word 50074355, 400961930
    .word -50074355, -400961930
    .word -19075124, -152740830
    .word 19075124, 152740830
    .word -104047841, -833145492
    .word 104047841, 833145492
    .word -69615943, -557437892
    .word 69615943, 557437892
    .word -82103783, -657432159
    .word 82103783, 657432159
    .word 13254638, 106134272
    .word -13254638, -106134272
    .word -6096020, -48812849
    .word 6096020, 48812849
    .word -49938141, -399871220
    .word 49938141, 399871220
    .word 47115714, 377271113
    .word -47115714, -377271113
    .word -109997970, -880790144
    .word 109997970, 880790144
    .word 55638523, 445516064
    .word -55638523, -445516064
    .word -70819843, -567077917
    .word 70819843, 567077917
    .word -34835529, -278939608
    .word 34835529, 278939608
    .word -90384246, -723736566
    .word 90384246, 723736566
    .word 72240245, 578451546
    .word -72240245, -578451546
    .word 51565507, 412902078
    .word -51565507, -412902078
    .word -55783631, -446677992
    .word 55783631, 446677992
    .word 66430285, 531929274
    .word -66430285, -531929274
    .word -92204696, -738313511
    .word 92204696, 738313511
    .word -129174342, -1034341700
    .word 129174342, 1034341700
    .word 58687416, 469929560
    .word -58687416, -469929560
    .word -37100522, -297076156
    .word 37100522, 297076156
    .word 109763871, 878915636
    .word -109763871, -878915636
    .word -112786734, -903120700
    .word 112786734, 903120700
    .word 14769063, 118260775
    .word -14769063, -118260775
    .word 49540479, 396687008
    .word -49540479, -396687008
    .word -946669, -7580292
    .word 946669, 7580292
    .word -55143997, -441556231
    .word 55143997, 441556231
    .word 133958613, 1072650941
    .word -133958613, -1072650941
    .word 67968172, 544243644
    .word -67968172, -544243644
    .word 88641232, 709779676
    .word -88641232, -709779676
    .word -90563684, -725173385
    .word 90563684, 725173385
    .word -114324131, -915431147
    .word 114324131, 915431147
    .word -63080245, -505104395
    .word 63080245, 505104395
    .word 120709379, 966559940
    .word -120709379, -966559940
    .word 47920635, 383716381
    .word -47920635, -383716381
    .word -38986468, -312177550
    .word 38986468, 312177550
    .word -89648518, -717845348
    .word 89648518, 717845348
    .word -7427295, -59472809
    .word 7427295, 59472809
    .word 61184485, 489924417
    .word -61184485, -489924417
    .word 78624782, 629574646
    .word -78624782, -629574646
    .word -9972352, -79851922
    .word 9972352, 79851922
    .word -97087408, -777411002
    .word 97087408, 777411002
    .word 130297143, 1043332339
    .word -130297143, -1043332339
    .word 104665500, 838091292
    .word -104665500, -838091292
    .word -5732800, -45904427
    .word 5732800, 45904427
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
.Lwntt_f4_layers_256:
    .word 1, 8
    .word 131751217, 1054975591
    .word 1, 8
    .word -115507027, -924902987
    .word 78522975, 628759444
    .word -24646562, -197353177
    .word 16565808, 132647906
    .word 63844756, 511226088
    .word 131751217, 1054975591
    .word -79883552, -639654034
    .word 36405869, 291513840
    .word 30319740, 242780191
    .word 82668523, 661954219
    .word 107681526, 862241611
    .word 16565808, 132647906
    .word 13307025, 106553752
    .word 62925155, 503862538
    .word -96567175, -773245324
    .word -115993760, -928800419
    .word -101968852, -816498340
    .word 63844756, 511226088
    .word 78238903, 626484786
    .word -17960386, -143814754
    .word -36885620, -295355365
    .word 11122066, 89058063
    .word -131191855, -1050496594
    .word 82668523, 661954219
    .word -118524314, -949063402
    .word -114752088, -918857940
    .word -88674071, -710042629
    .word -43729975, -350160380
    .word -2571307, -20589306
    .word 107681526, 862241611
    .word 105328238, 843398055
    .word 2821427, 22592100
    .word 88487476, 708548501
    .word 107684629, 862266457
    .word -13065637, -104620879
    .word -115993760, -928800419
    .word 70962504, 568220251
    .word -34117767, -273192250
    .word -61868692, -495403089
    .word 77501245, 620578114
    .word -70786149, -566808118
    .word -101968852, -816498340
    .word 103400061, 827958504
    .word -77856053, -623419179
    .word 119372554, 955855540
    .word -115318, -923389
    .word -72317259, -579068223
    .word 11122066, 89058063
    .word -123172019, -986279114
    .word -46258996, -370411088
    .word 22912063, 183464470
    .word -20635213, -165232979
    .word -106010364, -848860063
    .word -131191855, -1050496594
    .word -45469558, -364089797
    .word -35690094, -285782393
    .word -89158899, -713924807
    .word -97765752, -782842727
    .word 101135226, 809823220
    .word -43729975, -350160380
    .word 53265412, 426513779
    .word 84887516, 679722430
    .word 26914169, 215510657
    .word -60911892, -487741675
    .word 66809971, 534969545
    .word -2571307, -20589306
    .word 29028609, 232441678
    .word -61891875, -495588723
    .word 115616040, 925775890
    .word -91275934, -730876607
    .word -66662577, -533789313
    .word 107684629, 862266457
    .word -11541351, -92415416
    .word -124821721, -999488824
    .word 44269235, 354478413
    .word 82384359, 659678824
    .word -99824256, -799325850
    .word -13065637, -104620879
    .word -419324, -3357666
    .word 25431303, 203636858
    .word -114299119, -915230867
    .word 11493169, 92029607
    .word 13409820, 107376866
    .word 77501245, 620578114
    .word 93885298, 751770648
    .word -63199504, -506059341
    .word 39320078, 314848876
    .word 133081615, 1065628528
    .word 27322793, 218782645
    .word -70786149, -566808118
    .word -59531795, -476690782
    .word 6120222, 49006643
    .word 83833822, 671285153
    .word -111243726, -890765325
    .word 123045147, 985263208
    .word -115318, -923389
    .word 129848384, 1039738978
    .word 44498458, 356313878
    .word -82172090, -657979115
    .word -35688747, -285771607
    .word 12197401, 97668626
    .word -72317259, -579068223
    .word -36452717, -291888967
    .word -10484504, -83952893
    .word -22697531, -181746641
    .word -7493350, -60001733
    .word 53361571, 427283756
    .word -20635213, -165232979
    .word 41937284, 335805710
    .word 5607439, 44900620
    .word -107301881, -859201667
    .word 81207529, 650255556
    .word -106810059, -855263486
    .word -106010364, -848860063
    .word 83970320, 672378138
    .word -73237183, -586434359
    .word 87332740, 699302148
    .word 117118853, 937809411
    .word 5579678, 44678328
    .word -97765752, -782842727
    .word -32876056, -263249459
    .word -34745390, -278217835
    .word -88437335, -708147005
    .word -47684634, -381826643
    .word 27189077, 217711936
    .word 101135226, 809823220
    .word 69627446, 557530000
    .word -47216325, -378076738
    .word -117165912, -938186228
    .word 24219832, 193936209
    .word -11829858, -94725588
    .word -60911892, -487741675
    .word 18188289, 145639649
    .word 49799916, 398764406
    .word -76685235, -614044052
    .word -86647139, -693812314
    .word -117282818, -939122333
    .word 66809971, 534969545
    .word 93883919, 751759606
    .word 17833385, 142797815
    .word 104775141, 838969224
    .word 86218267, 690378194
    .word 60227130, 482258559
    .word -91275934, -730876607
    .word 88154528, 705882476
    .word -66362299, -531384887
    .word 31613810, 253142238
    .word -84163616, -673925923
    .word 75072247, 601128323
    .word -66662577, -533789313
    .word 81723397, 654386282
    .word 71169730, 569879578
    .word 37500993, 300282860
    .word 10931566, 87532666
    .word 62953087, 504086199
    .word 82384359, 659678824
    .word -112150625, -898027165
    .word 133560109, 1069459988
    .word 71222639, 570303238
    .word -41989376, -336222828
    .word -25830357, -206832216
    .word -99824256, -799325850
    .word 22665292, 181488493
    .word -85165011, -681944424
    .word -96093759, -769454526
    .word 121250666, 970894205
    .word -50224501, -402164199
    .word 11493169, 92029607
    .word -99951593, -800345479
    .word -86195106, -690192736
    .word -48759335, -390432130
    .word -64923676, -519865357
    .word 15766141, 126244708
    .word 13409820, 107376866
    .word 81459572, 652273748
    .word -32662659, -261540719
    .word 26766383, 214327286
    .word -55082018, -441059945
    .word -85423795, -684016593
    .word 133081615, 1065628528
    .word -114916571, -920175010
    .word -14613703, -117016756
    .word -29547625, -236597611
    .word 31234073, 250101558
    .word 13586414, 108790913
    .word 27322793, 218782645
    .word -32327996, -258860961
    .word 103521908, 828934173
    .word -114677637, -918261786
    .word 78522975, 628759444
    .word 36405869, 291513840
    .word -111243726, -890765325
    .word -20593511, -164899057
    .word 68482754, 548364072
    .word -25489481, -204102709
    .word 62925155, 503862538
    .word -17960386, -143814754
    .word 123045147, 985263208
    .word 49108228, 393225832
    .word 52878196, 423413213
    .word -97562862, -781218120
    .word -114752088, -918857940
    .word 2821427, 22592100
    .word -35688747, -285771607
    .word -127100008, -1017731822
    .word -33291135, -266573134
    .word 102072972, 817332063
    .word -34117767, -273192250
    .word -77856053, -623419179
    .word 12197401, 97668626
    .word -32161878, -257530800
    .word 3720967, 29795014
    .word 22590424, 180889000
    .word -46258996, -370411088
    .word -35690094, -285782393
    .word -7493350, -60001733
    .word 71469016, 572276060
    .word 14810840, 118595297
    .word -33010289, -264324307
    .word 84887516, 679722430
    .word -61891875, -495588723
    .word 53361571, 427283756
    .word 33520655, 268410977
    .word 104937856, 840272137
    .word -58294844, -466786106
    .word -124821721, -999488824
    .word 25431303, 203636858
    .word 81207529, 650255556
    .word 74509335, 596620901
    .word -80731427, -646443250
    .word -99139148, -793839963
    .word -63199504, -506059341
    .word 6120222, 49006643
    .word -106810059, -855263486
    .word 44106951, 353178952
    .word -31694834, -253791024
    .word 22519406, 180320336
    .word 44498458, 356313878
    .word -10484504, -83952893
    .word 117118853, 937809411
    .word -73395119, -587699004
    .word -25407813, -203448766
    .word 129399438, 1036144118
    .word 5607439, 44900620
    .word -73237183, -586434359
    .word 5579678, 44678328
    .word 7257334, 58111875
    .word -9816546, -78604332
    .word 19353351, 154968685
    .word -34745390, -278217835
    .word -47216325, -378076738
    .word -47684634, -381826643
    .word 74015319, 592665151
    .word -18540649, -148461112
    .word 57186423, 457910612
    .word 49799916, 398764406
    .word 17833385, 142797815
    .word 27189077, 217711936
    .word 60644106, 485597424
    .word -47965642, -384076767
    .word 10010019, 80153534
    .word -66362299, -531384887
    .word 71169730, 569879578
    .word 24219832, 193936209
    .word -38996092, -312254612
    .word -67506203, -540544505
    .word -36193772, -289815509
    .word 133560109, 1069459988
    .word -85165011, -681944424
    .word -11829858, -94725588
    .word 125592923, 1005664093
    .word -131783803, -1055236518
    .word -50532021, -404626613
    .word -86195106, -690192736
    .word -32662659, -261540719
    .word -86647139, -693812314
    .word -108363283, -867700664
    .word -81053394, -649021346
    .word 22919365, 183522940
    .word -14613703, -117016756
    .word 103521908, 828934173
    .word -117282818, -939122333
    .word -105135269, -841852888
    .word -11404183, -91317067
    .word -38215504, -306004186
    .word 68482754, 548364072
    .word 52878196, 423413213
    .word 86218267, 690378194
    .word -17265437, -138250067
    .word 87781787, 702897816
    .word 36890838, 295397147
    .word -33291135, -266573134
    .word 3720967, 29795014
    .word 60227130, 482258559
    .word 31005348, 248270081
    .word 21334361, 170831288
    .word -71858731, -575396637
    .word 14810840, 118595297
    .word 104937856, 840272137
    .word -84163616, -673925923
    .word 83591797, 669347179
    .word -68406625, -547754482
    .word -5183766, -41508130
    .word -80731427, -646443250
    .word -31694834, -253791024
    .word 75072247, 601128323
    .word 48127391, 385371945
    .word 9042694, 72407843
    .word 112201826, 898437148
    .word -25407813, -203448766
    .word -9816546, -78604332
    .word 10931566, 87532666
    .word 73591419, 589270843
    .word -124456624, -996565371
    .word -4052316, -32448235
    .word -18540649, -148461112
    .word -47965642, -384076767
    .word 62953087, 504086199
    .word -116790429, -935179611
    .word 31829826, 254871949
    .word 1875390, 15016868
    .word -67506203, -540544505
    .word -131783803, -1055236518
    .word -41989376, -336222828
    .word -5981044, -47892198
    .word 117746825, 942837790
    .word -130324349, -1043550187
    .word -81053394, -649021346
    .word -11404183, -91317067
    .word -25830357, -206832216
    .word -107771813, -862964568
    .word 95676496, 766113363
    .word -12025057, -96288610
    .word 87781787, 702897816
    .word 21334361, 170831288
    .word 121250666, 970894205
    .word -20314781, -162667174
    .word 5739809, 45960550
    .word -9650204, -77272377
    .word -68406625, -547754482
    .word 9042694, 72407843
    .word -50224501, -402164199
    .word 118802125, 951287927
    .word -4259409, -34106497
    .word 84927816, 680045125
    .word -124456624, -996565371
    .word 31829826, 254871949
    .word -64923676, -519865357
    .word 106740280, 854704742
    .word 62296898, 498831876
    .word -107467981, -860531685
    .word 117746825, 942837790
    .word 95676496, 766113363
    .word 15766141, 126244708
    .word -42476736, -340125281
    .word -110596469, -885582524
    .word -46915154, -375665162
    .word 5739809, 45960550
    .word -4259409, -34106497
    .word -55082018, -441059945
    .word -53502040, -428408538
    .word -62017265, -496592762
    .word -42854915, -343153485
    .word 62296898, 498831876
    .word -110596469, -885582524
    .word -85423795, -684016593
    .word -76487423, -612460106
    .word 75413849, 603863643
    .word 25861262, 207079682
    .word -62017265, -496592762
    .word 75413849, 603863643
    .word 31234073, 250101558
    .word -61862721, -495355277
    .word -32030552, -256479229
    .word -5869135, -46996106
    .word -32030552, -256479229
    .word -94698894, -758285380
    .word 13586414, 108790913
    .word -62681737, -501913410
    .word -94698894, -758285380
    .word 42389168, 339424095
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
    .word 33554432, 33554432, 33554432, 33554432
    .word 8, 524288, 0, 0, 0
    .zero 12
.Lwntt_partition_reciprocals:
    .quad 68736257793
    .quad 68738356034
    .quad 68761445136
    .quad 68769845019
    .quad 68782448693
.section .note.GNU-stack,"",%progbits
