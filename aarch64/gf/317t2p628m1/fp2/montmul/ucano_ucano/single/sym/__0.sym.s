// @id: gf_sat64_317t2p628m1_fp2_montmul__0
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch
// @parent:
// @note: Fp2 Karatsuba recombination with three sparse Montgomery products.
// @sat64-frame: 480
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 20 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_xp2a1_montmul
.type fe317t2p628m1_xp2a1_montmul, %function
fe317t2p628m1_xp2a1_montmul:
    sub sp, sp, #480

// Form the full product with a three-word Comba column accumulator.
slothy_zone0_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone0_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone1_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
slothy_zone1_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone2_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone2_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone3_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
slothy_zone3_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone4_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    mov x3, x4
    mov x4, x<upper>
slothy_zone4_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone5_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #72] // @slothy:writes=[scratch_word9]
    mov x3, x4
    mov x4, x<upper>
slothy_zone5_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone6_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #80] // @slothy:writes=[scratch_word10]
    mov x3, x4
    mov x4, x<upper>
slothy_zone6_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone7_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #88] // @slothy:writes=[scratch_word11]
    mov x3, x4
    mov x4, x<upper>
slothy_zone7_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone8_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #96] // @slothy:writes=[scratch_word12]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #104] // @slothy:writes=[scratch_word13]
    mov x3, x4
    mov x4, x<upper>
slothy_zone8_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone9_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #112] // @slothy:writes=[scratch_word14]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #120] // @slothy:writes=[scratch_word15]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #128] // @slothy:writes=[scratch_word16]
    mov x3, x4
    mov x4, x<upper>
slothy_zone9_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone10_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #136] // @slothy:writes=[scratch_word17]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #144] // @slothy:writes=[scratch_word18]
    str x4, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone10_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone11_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone11_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone12_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone12_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone13_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone13_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone14_begin:
    ldr x<all_ones>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #5072, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    str x<result_top>, [sp, #232] // @slothy:writes=[scratch_word29]
slothy_zone14_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone15_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone15_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone16_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
slothy_zone16_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone17_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone17_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone18_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
slothy_zone18_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone19_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    mov x3, x4
    mov x4, x<upper>
slothy_zone19_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone20_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #72] // @slothy:writes=[scratch_word9]
    mov x3, x4
    mov x4, x<upper>
slothy_zone20_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone21_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #80] // @slothy:writes=[scratch_word10]
    mov x3, x4
    mov x4, x<upper>
slothy_zone21_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone22_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #88] // @slothy:writes=[scratch_word11]
    mov x3, x4
    mov x4, x<upper>
slothy_zone22_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone23_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #96] // @slothy:writes=[scratch_word12]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #112] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #104] // @slothy:writes=[scratch_word13]
    mov x3, x4
    mov x4, x<upper>
slothy_zone23_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone24_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #112] // @slothy:writes=[scratch_word14]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #128] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #120] // @slothy:writes=[scratch_word15]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #128] // @slothy:writes=[scratch_word16]
    mov x3, x4
    mov x4, x<upper>
slothy_zone24_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone25_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #144] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #136] // @slothy:writes=[scratch_word17]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #144] // @slothy:writes=[scratch_word18]
    str x4, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone25_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone26_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone26_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone27_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone27_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone28_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone28_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone29_begin:
    ldr x<all_ones>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #5072, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #248] // @slothy:writes=[scratch_word31]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #256] // @slothy:writes=[scratch_word32]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #264] // @slothy:writes=[scratch_word33]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #272] // @slothy:writes=[scratch_word34]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #280] // @slothy:writes=[scratch_word35]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #288] // @slothy:writes=[scratch_word36]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #296] // @slothy:writes=[scratch_word37]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #304] // @slothy:writes=[scratch_word38]
    str x<result_top>, [sp, #312] // @slothy:writes=[scratch_word39]
slothy_zone29_end:

// Form the two-coefficient sum of the left operand.
slothy_zone30_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #128] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #136] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #144] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    ldr x<a_word>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #152] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #392] // @slothy:writes=[scratch_word49]
slothy_zone30_end:

// Form the two-coefficient sum of the right operand.
slothy_zone31_begin:
    ldr x<a_word>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #400] // @slothy:writes=[scratch_word50]
    ldr x<a_word>, [x2, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #408] // @slothy:writes=[scratch_word51]
    ldr x<a_word>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #416] // @slothy:writes=[scratch_word52]
    ldr x<a_word>, [x2, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #424] // @slothy:writes=[scratch_word53]
    ldr x<a_word>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #432] // @slothy:writes=[scratch_word54]
    ldr x<a_word>, [x2, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #440] // @slothy:writes=[scratch_word55]
    ldr x<a_word>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #448] // @slothy:writes=[scratch_word56]
    ldr x<a_word>, [x2, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #456] // @slothy:writes=[scratch_word57]
    ldr x<a_word>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #144] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #464] // @slothy:writes=[scratch_word58]
    ldr x<a_word>, [x2, #72] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #152] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #472] // @slothy:writes=[scratch_word59]
slothy_zone31_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone32_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone32_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone33_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
slothy_zone33_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone34_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    mov x3, x4
    mov x4, x<upper>
slothy_zone34_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone35_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #56] // @slothy:writes=[scratch_word7]
    mov x3, x4
    mov x4, x<upper>
slothy_zone35_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone36_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #64] // @slothy:writes=[scratch_word8]
    mov x3, x4
    mov x4, x<upper>
slothy_zone36_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone37_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #400] // @slothy:reads=[scratch_word50]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #72] // @slothy:writes=[scratch_word9]
    mov x3, x4
    mov x4, x<upper>
slothy_zone37_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone38_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #408] // @slothy:reads=[scratch_word51]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #80] // @slothy:writes=[scratch_word10]
    mov x3, x4
    mov x4, x<upper>
slothy_zone38_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone39_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #416] // @slothy:reads=[scratch_word52]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #88] // @slothy:writes=[scratch_word11]
    mov x3, x4
    mov x4, x<upper>
slothy_zone39_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone40_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #424] // @slothy:reads=[scratch_word53]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #96] // @slothy:writes=[scratch_word12]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #432] // @slothy:reads=[scratch_word54]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #104] // @slothy:writes=[scratch_word13]
    mov x3, x4
    mov x4, x<upper>
slothy_zone40_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone41_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #440] // @slothy:reads=[scratch_word55]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #112] // @slothy:writes=[scratch_word14]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #448] // @slothy:reads=[scratch_word56]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #120] // @slothy:writes=[scratch_word15]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #456] // @slothy:reads=[scratch_word57]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #128] // @slothy:writes=[scratch_word16]
    mov x3, x4
    mov x4, x<upper>
slothy_zone41_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone42_begin:
    mov x<upper>, #0
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #464] // @slothy:reads=[scratch_word58]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #136] // @slothy:writes=[scratch_word17]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #472] // @slothy:reads=[scratch_word59]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #144] // @slothy:writes=[scratch_word18]
    str x4, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone42_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone43_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone43_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone44_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone44_end:

// Drop the low Montgomery digit and add its product with the top limb of p+1.
slothy_zone45_begin:
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    movz x<d_const>, #5072, lsl #48
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    mul x<lo>, x<digit>, x<d_const>
    umulh x<hi>, x<digit>, x<d_const>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adds x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
slothy_zone45_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone46_begin:
    ldr x<all_ones>, [sp, #80] // @slothy:reads=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #5072, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #152] // @slothy:reads=[scratch_word19]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    str x<result_top>, [sp, #392] // @slothy:writes=[scratch_word49]
slothy_zone46_end:

// Subtract two canonical coefficients, adding p on borrow.
slothy_zone47_begin:
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #392] // @slothy:writes=[scratch_word49]
    csetm x<mask>, cc
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #5071, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #320] // @slothy:reads=[scratch_word40]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<word>, [sp, #328] // @slothy:reads=[scratch_word41]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<word>, [sp, #336] // @slothy:reads=[scratch_word42]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<word>, [sp, #344] // @slothy:reads=[scratch_word43]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<word>, [sp, #352] // @slothy:reads=[scratch_word44]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<word>, [sp, #360] // @slothy:reads=[scratch_word45]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<word>, [sp, #368] // @slothy:reads=[scratch_word46]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<word>, [sp, #376] // @slothy:reads=[scratch_word47]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<word>, [sp, #384] // @slothy:reads=[scratch_word48]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    ldr x<word>, [sp, #392] // @slothy:reads=[scratch_word49]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #392] // @slothy:writes=[scratch_word49]
slothy_zone47_end:

// Subtract two canonical coefficients, adding p on borrow.
slothy_zone48_begin:
    ldr x<a_word>, [sp, #320] // @slothy:reads=[scratch_word40]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<a_word>, [sp, #328] // @slothy:reads=[scratch_word41]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<a_word>, [sp, #336] // @slothy:reads=[scratch_word42]
    ldr x<b_word>, [sp, #256] // @slothy:reads=[scratch_word32]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<a_word>, [sp, #344] // @slothy:reads=[scratch_word43]
    ldr x<b_word>, [sp, #264] // @slothy:reads=[scratch_word33]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<a_word>, [sp, #352] // @slothy:reads=[scratch_word44]
    ldr x<b_word>, [sp, #272] // @slothy:reads=[scratch_word34]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<a_word>, [sp, #360] // @slothy:reads=[scratch_word45]
    ldr x<b_word>, [sp, #280] // @slothy:reads=[scratch_word35]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<a_word>, [sp, #368] // @slothy:reads=[scratch_word46]
    ldr x<b_word>, [sp, #288] // @slothy:reads=[scratch_word36]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<a_word>, [sp, #376] // @slothy:reads=[scratch_word47]
    ldr x<b_word>, [sp, #296] // @slothy:reads=[scratch_word37]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<a_word>, [sp, #384] // @slothy:reads=[scratch_word48]
    ldr x<b_word>, [sp, #304] // @slothy:reads=[scratch_word38]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    ldr x<a_word>, [sp, #392] // @slothy:reads=[scratch_word49]
    ldr x<b_word>, [sp, #312] // @slothy:reads=[scratch_word39]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #392] // @slothy:writes=[scratch_word49]
    csetm x<mask>, cc
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #5071, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #320] // @slothy:reads=[scratch_word40]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #320] // @slothy:writes=[scratch_word40]
    ldr x<word>, [sp, #328] // @slothy:reads=[scratch_word41]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #328] // @slothy:writes=[scratch_word41]
    ldr x<word>, [sp, #336] // @slothy:reads=[scratch_word42]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #336] // @slothy:writes=[scratch_word42]
    ldr x<word>, [sp, #344] // @slothy:reads=[scratch_word43]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #344] // @slothy:writes=[scratch_word43]
    ldr x<word>, [sp, #352] // @slothy:reads=[scratch_word44]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #352] // @slothy:writes=[scratch_word44]
    ldr x<word>, [sp, #360] // @slothy:reads=[scratch_word45]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #360] // @slothy:writes=[scratch_word45]
    ldr x<word>, [sp, #368] // @slothy:reads=[scratch_word46]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #368] // @slothy:writes=[scratch_word46]
    ldr x<word>, [sp, #376] // @slothy:reads=[scratch_word47]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #376] // @slothy:writes=[scratch_word47]
    ldr x<word>, [sp, #384] // @slothy:reads=[scratch_word48]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #384] // @slothy:writes=[scratch_word48]
    ldr x<word>, [sp, #392] // @slothy:reads=[scratch_word49]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #392] // @slothy:writes=[scratch_word49]
slothy_zone48_end:

// Subtract two canonical coefficients, adding p on borrow.
slothy_zone49_begin:
    ldr x<a_word>, [sp, #160] // @slothy:reads=[scratch_word20]
    ldr x<b_word>, [sp, #240] // @slothy:reads=[scratch_word30]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [sp, #168] // @slothy:reads=[scratch_word21]
    ldr x<b_word>, [sp, #248] // @slothy:reads=[scratch_word31]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [sp, #176] // @slothy:reads=[scratch_word22]
    ldr x<b_word>, [sp, #256] // @slothy:reads=[scratch_word32]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [sp, #184] // @slothy:reads=[scratch_word23]
    ldr x<b_word>, [sp, #264] // @slothy:reads=[scratch_word33]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<a_word>, [sp, #192] // @slothy:reads=[scratch_word24]
    ldr x<b_word>, [sp, #272] // @slothy:reads=[scratch_word34]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [sp, #200] // @slothy:reads=[scratch_word25]
    ldr x<b_word>, [sp, #280] // @slothy:reads=[scratch_word35]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [sp, #208] // @slothy:reads=[scratch_word26]
    ldr x<b_word>, [sp, #288] // @slothy:reads=[scratch_word36]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<a_word>, [sp, #216] // @slothy:reads=[scratch_word27]
    ldr x<b_word>, [sp, #296] // @slothy:reads=[scratch_word37]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<a_word>, [sp, #224] // @slothy:reads=[scratch_word28]
    ldr x<b_word>, [sp, #304] // @slothy:reads=[scratch_word38]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<a_word>, [sp, #232] // @slothy:reads=[scratch_word29]
    ldr x<b_word>, [sp, #312] // @slothy:reads=[scratch_word39]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    csetm x<mask>, cc
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #5071, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    ldr x<word>, [sp, #216] // @slothy:reads=[scratch_word27]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<word>, [sp, #224] // @slothy:reads=[scratch_word28]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<word>, [sp, #232] // @slothy:reads=[scratch_word29]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
slothy_zone49_end:

// Write both coefficients after all caller inputs have been consumed.
slothy_zone50_begin:
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #216] // @slothy:reads=[scratch_word27]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #224] // @slothy:reads=[scratch_word28]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #232] // @slothy:reads=[scratch_word29]
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #320] // @slothy:reads=[scratch_word40]
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #328] // @slothy:reads=[scratch_word41]
    str x<word>, [x0, #88] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #336] // @slothy:reads=[scratch_word42]
    str x<word>, [x0, #96] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #344] // @slothy:reads=[scratch_word43]
    str x<word>, [x0, #104] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #352] // @slothy:reads=[scratch_word44]
    str x<word>, [x0, #112] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #360] // @slothy:reads=[scratch_word45]
    str x<word>, [x0, #120] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #368] // @slothy:reads=[scratch_word46]
    str x<word>, [x0, #128] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #376] // @slothy:reads=[scratch_word47]
    str x<word>, [x0, #136] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #384] // @slothy:reads=[scratch_word48]
    str x<word>, [x0, #144] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #392] // @slothy:reads=[scratch_word49]
    str x<word>, [x0, #152] // @slothy:writes=[field_buffers]
slothy_zone50_end:

    add sp, sp, #480
    ret
.size fe317t2p628m1_xp2a1_montmul, .-fe317t2p628m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
