// @id: gf_fp2_3t2p324m1_xp2a1_modmul__7
// @tags: fp2, karatsuba, neon, canonical, fmov-pack, gauss-cached
// @parent: gf_fp2_3t2p324m1_xp2a1_modmul__5
// @note: Keep all four input digit planes and convert their register slots in place to the two Gauss vectors.

// p = 3 * 2^324 - 1. Each coefficient is six canonical little-endian uint64_t limbs.
// x0 = out, x1 = a, x2 = b. The constant coefficient comes first.
// The memory tag orders the input loads before the output stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul
.type fe3t2p324m1_xp2a1_mul, %function
fe3t2p324m1_xp2a1_mul:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
slothy_zone0_begin:
    mov x<digit_shift>, #0xfffffffc00000000
    dup v<digit_shift>.2d, x<digit_shift>
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #4
    movz x<index>, #256
    movk x<index>, #770, lsl #16
    movk x<index>, #1027, lsl #32
    movk x<index>, #1541, lsl #48
    fmov d<table_index>, x<index>
    movz x<index>, #2055
    movk x<index>, #2569, lsl #16
    movk x<index>, #2826, lsl #32
    movk x<index>, #3340, lsl #48
    ins v<table_index>.d[1], x<index>
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v8.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block1>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v9.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block2>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v10.16b, v<digit>.16b, v<radix_mask>.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v11.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block1>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v12.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block2>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v13.16b, v<digit>.16b, v<radix_mask>.16b
    ldp q<block0>, q<block16>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v14.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block1>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v15.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block2>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v16.16b, v<digit>.16b, v<radix_mask>.16b
    ldp q<block0>, q<block16>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v17.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block1>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v18.16b, v<digit>.16b, v<radix_mask>.16b
    tbl v<digit>.16b, {v<block2>.16b}, v<table_index>.16b
    ushl v<digit>.4s, v<digit>.4s, v<digit_shift>.4s
    and v19.16b, v<digit>.16b, v<radix_mask>.16b
    movi v<uzero>.16b, #0
    ext v<ufirst>.16b, v<uzero>.16b, v11.16b, #12
    ext v<ushift0>.16b, v11.16b, v12.16b, #4
    ext v<ushift1>.16b, v12.16b, v13.16b, #4
    ext v<ushift2>.16b, v13.16b, v<uzero>.16b, #4
    sub v<bd0>.4s, v14.4s, v17.4s
    sub v<bd1>.4s, v15.4s, v18.4s
    sub v<bd2>.4s, v16.4s, v19.4s
    smull v20.2d, v11.2s, v<bd0>.s[0]
    smlal v20.2d, v<ufirst>.2s, v<bd0>.s[1]
    smull2 v21.2d, v11.4s, v<bd0>.s[0]
    smlal v21.2d, v<ushift0>.2s, v<bd0>.s[1]
    smlal v21.2d, v11.2s, v<bd0>.s[2]
    smlal v21.2d, v<ufirst>.2s, v<bd0>.s[3]
    smull v22.2d, v12.2s, v<bd0>.s[0]
    smlal2 v22.2d, v<ushift0>.4s, v<bd0>.s[1]
    smlal2 v22.2d, v11.4s, v<bd0>.s[2]
    smlal v22.2d, v<ushift0>.2s, v<bd0>.s[3]
    smlal v22.2d, v11.2s, v<bd1>.s[0]
    smlal v22.2d, v<ufirst>.2s, v<bd1>.s[1]
    smull2 v23.2d, v12.4s, v<bd0>.s[0]
    smlal v23.2d, v<ushift1>.2s, v<bd0>.s[1]
    smlal v23.2d, v12.2s, v<bd0>.s[2]
    smlal2 v23.2d, v<ushift0>.4s, v<bd0>.s[3]
    smlal2 v23.2d, v11.4s, v<bd1>.s[0]
    smlal v23.2d, v<ushift0>.2s, v<bd1>.s[1]
    smlal v23.2d, v11.2s, v<bd1>.s[2]
    smlal v23.2d, v<ufirst>.2s, v<bd1>.s[3]
    smull v24.2d, v13.2s, v<bd0>.s[0]
    smlal2 v24.2d, v<ushift1>.4s, v<bd0>.s[1]
    smlal2 v24.2d, v12.4s, v<bd0>.s[2]
    smlal v24.2d, v<ushift1>.2s, v<bd0>.s[3]
    smlal v24.2d, v12.2s, v<bd1>.s[0]
    smlal2 v24.2d, v<ushift0>.4s, v<bd1>.s[1]
    smlal2 v24.2d, v11.4s, v<bd1>.s[2]
    smlal v24.2d, v<ushift0>.2s, v<bd1>.s[3]
    smlal v24.2d, v11.2s, v<bd2>.s[0]
    smlal v24.2d, v<ufirst>.2s, v<bd2>.s[1]
    smull2 v25.2d, v13.4s, v<bd0>.s[0]
    smlal v25.2d, v<ushift2>.2s, v<bd0>.s[1]
    smlal v25.2d, v13.2s, v<bd0>.s[2]
    smlal2 v25.2d, v<ushift1>.4s, v<bd0>.s[3]
    smlal2 v25.2d, v12.4s, v<bd1>.s[0]
    smlal v25.2d, v<ushift1>.2s, v<bd1>.s[1]
    smlal v25.2d, v12.2s, v<bd1>.s[2]
    smlal2 v25.2d, v<ushift0>.4s, v<bd1>.s[3]
    smlal2 v25.2d, v11.4s, v<bd2>.s[0]
    smlal v25.2d, v<ushift0>.2s, v<bd2>.s[1]
    smlal v25.2d, v11.2s, v<bd2>.s[2]
    smlal v25.2d, v<ufirst>.2s, v<bd2>.s[3]
    smull2 v26.2d, v<ushift2>.4s, v<bd0>.s[1]
    smlal2 v26.2d, v13.4s, v<bd0>.s[2]
    smlal v26.2d, v<ushift2>.2s, v<bd0>.s[3]
    smlal v26.2d, v13.2s, v<bd1>.s[0]
    smlal2 v26.2d, v<ushift1>.4s, v<bd1>.s[1]
    smlal2 v26.2d, v12.4s, v<bd1>.s[2]
    smlal v26.2d, v<ushift1>.2s, v<bd1>.s[3]
    smlal v26.2d, v12.2s, v<bd2>.s[0]
    smlal2 v26.2d, v<ushift0>.4s, v<bd2>.s[1]
    smlal2 v26.2d, v11.4s, v<bd2>.s[2]
    smlal v26.2d, v<ushift0>.2s, v<bd2>.s[3]
    smull2 v27.2d, v<ushift2>.4s, v<bd0>.s[3]
    smlal2 v27.2d, v13.4s, v<bd1>.s[0]
    smlal v27.2d, v<ushift2>.2s, v<bd1>.s[1]
    smlal v27.2d, v13.2s, v<bd1>.s[2]
    smlal2 v27.2d, v<ushift1>.4s, v<bd1>.s[3]
    smlal2 v27.2d, v12.4s, v<bd2>.s[0]
    smlal v27.2d, v<ushift1>.2s, v<bd2>.s[1]
    smlal v27.2d, v12.2s, v<bd2>.s[2]
    smlal2 v27.2d, v<ushift0>.4s, v<bd2>.s[3]
    smull2 v28.2d, v<ushift2>.4s, v<bd1>.s[1]
    smlal2 v28.2d, v13.4s, v<bd1>.s[2]
    smlal v28.2d, v<ushift2>.2s, v<bd1>.s[3]
    smlal v28.2d, v13.2s, v<bd2>.s[0]
    smlal2 v28.2d, v<ushift1>.4s, v<bd2>.s[1]
    smlal2 v28.2d, v12.4s, v<bd2>.s[2]
    smlal v28.2d, v<ushift1>.2s, v<bd2>.s[3]
    smull2 v29.2d, v<ushift2>.4s, v<bd1>.s[3]
    smlal2 v29.2d, v13.4s, v<bd2>.s[0]
    smlal v29.2d, v<ushift2>.2s, v<bd2>.s[1]
    smlal v29.2d, v13.2s, v<bd2>.s[2]
    smlal2 v29.2d, v<ushift1>.4s, v<bd2>.s[3]
    smull2 v30.2d, v<ushift2>.4s, v<bd2>.s[1]
    smlal2 v30.2d, v13.4s, v<bd2>.s[2]
    smlal v30.2d, v<ushift2>.2s, v<bd2>.s[3]
    smull2 v31.2d, v<ushift2>.4s, v<bd2>.s[3]
slothy_zone0_end:

slothy_zone1_begin:
    sub v<ad>.4s, v8.4s, v11.4s
    add v<as>.4s, v8.4s, v11.4s
    zip1 v8.4s, v<ad>.4s, v<as>.4s
    zip2 v11.4s, v<ad>.4s, v<as>.4s
    zip1 v<low_b>.4s, v14.4s, v17.4s
    zip2 v17.4s, v14.4s, v17.4s
    orr v14.16b, v<low_b>.16b, v<low_b>.16b
    sub v<ad>.4s, v9.4s, v12.4s
    add v<as>.4s, v9.4s, v12.4s
    zip1 v9.4s, v<ad>.4s, v<as>.4s
    zip2 v12.4s, v<ad>.4s, v<as>.4s
    zip1 v<low_b>.4s, v15.4s, v18.4s
    zip2 v18.4s, v15.4s, v18.4s
    orr v15.16b, v<low_b>.16b, v<low_b>.16b
    sub v<ad>.4s, v10.4s, v13.4s
    add v<as>.4s, v10.4s, v13.4s
    zip1 v10.4s, v<ad>.4s, v<as>.4s
    zip2 v13.4s, v<ad>.4s, v<as>.4s
    zip1 v<low_b>.4s, v16.4s, v19.4s
    zip2 v19.4s, v16.4s, v19.4s
    orr v16.16b, v<low_b>.16b, v<low_b>.16b
    ext v<gs1>.16b, v17.16b, v17.16b, #8
    ext v<gs2>.16b, v15.16b, v15.16b, #8
    ext v<gs3>.16b, v18.16b, v18.16b, #8
    ext v<gs4>.16b, v16.16b, v16.16b, #8
    smull v<column>.2d, v8.2s, v14.2s
    zip1 v<shared_digit>.2d, v20.2d, v20.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    orr v<packed_word>.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v8.4s, v<swapped>.4s
    smlal v<column>.2d, v8.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v20.2d, v20.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #28
    smull v<column>.2d, v11.2s, v14.2s
    smlal2 v<column>.2d, v8.4s, v14.4s
    smlal v<column>.2d, v8.2s, v17.2s
    zip1 v<shared_digit>.2d, v21.2d, v21.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #56
    orr v20.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #8
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v11.4s, v<swapped>.4s
    smlal v<column>.2d, v11.2s, v<swapped>.2s
    smlal2 v<column>.2d, v8.4s, v<gs1>.4s
    smlal v<column>.2d, v8.2s, v<gs1>.2s
    zip2 v<shared_digit>.2d, v21.2d, v21.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #20
    smull v<column>.2d, v9.2s, v14.2s
    smlal2 v<column>.2d, v11.4s, v14.4s
    smlal v<column>.2d, v11.2s, v17.2s
    smlal2 v<column>.2d, v8.4s, v17.4s
    smlal v<column>.2d, v8.2s, v15.2s
    zip1 v<shared_digit>.2d, v22.2d, v22.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #48
    orr v21.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #16
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v9.4s, v<swapped>.4s
    smlal v<column>.2d, v9.2s, v<swapped>.2s
    smlal2 v<column>.2d, v11.4s, v<gs1>.4s
    smlal v<column>.2d, v11.2s, v<gs1>.2s
    smlal2 v<column>.2d, v8.4s, v<gs2>.4s
    smlal v<column>.2d, v8.2s, v<gs2>.2s
    zip2 v<shared_digit>.2d, v22.2d, v22.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #12
    smull v<column>.2d, v12.2s, v14.2s
    smlal2 v<column>.2d, v9.4s, v14.4s
    smlal v<column>.2d, v9.2s, v17.2s
    smlal2 v<column>.2d, v11.4s, v17.4s
    smlal v<column>.2d, v11.2s, v15.2s
    smlal2 v<column>.2d, v8.4s, v15.4s
    smlal v<column>.2d, v8.2s, v18.2s
    zip1 v<shared_digit>.2d, v23.2d, v23.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #40
    orr v22.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #24
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v12.4s, v<swapped>.4s
    smlal v<column>.2d, v12.2s, v<swapped>.2s
    smlal2 v<column>.2d, v9.4s, v<gs1>.4s
    smlal v<column>.2d, v9.2s, v<gs1>.2s
    smlal2 v<column>.2d, v11.4s, v<gs2>.4s
    smlal v<column>.2d, v11.2s, v<gs2>.2s
    smlal2 v<column>.2d, v8.4s, v<gs3>.4s
    smlal v<column>.2d, v8.2s, v<gs3>.2s
    zip2 v<shared_digit>.2d, v23.2d, v23.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #4
    smull v<column>.2d, v10.2s, v14.2s
    smlal2 v<column>.2d, v12.4s, v14.4s
    smlal v<column>.2d, v12.2s, v17.2s
    smlal2 v<column>.2d, v9.4s, v17.4s
    smlal v<column>.2d, v9.2s, v15.2s
    smlal2 v<column>.2d, v11.4s, v15.4s
    smlal v<column>.2d, v11.2s, v18.2s
    smlal2 v<column>.2d, v8.4s, v18.4s
    smlal v<column>.2d, v8.2s, v16.2s
    zip1 v<shared_digit>.2d, v24.2d, v24.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #32
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v10.4s, v<swapped>.4s
    smlal v<column>.2d, v10.2s, v<swapped>.2s
    smlal2 v<column>.2d, v12.4s, v<gs1>.4s
    smlal v<column>.2d, v12.2s, v<gs1>.2s
    smlal2 v<column>.2d, v9.4s, v<gs2>.4s
    smlal v<column>.2d, v9.2s, v<gs2>.2s
    smlal2 v<column>.2d, v11.4s, v<gs3>.4s
    smlal v<column>.2d, v11.2s, v<gs3>.2s
    smlal2 v<column>.2d, v8.4s, v<gs4>.4s
    smlal v<column>.2d, v8.2s, v<gs4>.2s
    zip2 v<shared_digit>.2d, v24.2d, v24.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #60
    orr v23.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #4
    smull v<column>.2d, v13.2s, v14.2s
    smlal2 v<column>.2d, v10.4s, v14.4s
    smlal v<column>.2d, v10.2s, v17.2s
    smlal2 v<column>.2d, v12.4s, v17.4s
    smlal v<column>.2d, v12.2s, v15.2s
    smlal2 v<column>.2d, v9.4s, v15.4s
    smlal v<column>.2d, v9.2s, v18.2s
    smlal2 v<column>.2d, v11.4s, v18.4s
    smlal v<column>.2d, v11.2s, v16.2s
    smlal2 v<column>.2d, v8.4s, v16.4s
    smlal v<column>.2d, v8.2s, v19.2s
    zip1 v<shared_digit>.2d, v25.2d, v25.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #24
    ext v<swapped>.16b, v14.16b, v14.16b, #8
    smull2 v<column>.2d, v13.4s, v<swapped>.4s
    smlal v<column>.2d, v13.2s, v<swapped>.2s
    smlal2 v<column>.2d, v10.4s, v<gs1>.4s
    smlal v<column>.2d, v10.2s, v<gs1>.2s
    smlal2 v<column>.2d, v12.4s, v<gs2>.4s
    smlal v<column>.2d, v12.2s, v<gs2>.2s
    smlal2 v<column>.2d, v9.4s, v<gs3>.4s
    smlal v<column>.2d, v9.2s, v<gs3>.2s
    smlal2 v<column>.2d, v11.4s, v<gs4>.4s
    smlal v<column>.2d, v11.2s, v<gs4>.2s
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smlal2 v<column>.2d, v8.4s, v<swapped>.4s
    smlal v<column>.2d, v8.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v25.2d, v25.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #52
    orr v24.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #12
    smull2 v<column>.2d, v13.4s, v14.4s
    smlal v<column>.2d, v13.2s, v17.2s
    smlal2 v<column>.2d, v10.4s, v17.4s
    smlal v<column>.2d, v10.2s, v15.2s
    smlal2 v<column>.2d, v12.4s, v15.4s
    smlal v<column>.2d, v12.2s, v18.2s
    smlal2 v<column>.2d, v9.4s, v18.4s
    smlal v<column>.2d, v9.2s, v16.2s
    smlal2 v<column>.2d, v11.4s, v16.4s
    smlal v<column>.2d, v11.2s, v19.2s
    smlal2 v<column>.2d, v8.4s, v19.4s
    zip1 v<shared_digit>.2d, v26.2d, v26.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #16
    smull2 v<column>.2d, v13.4s, v<gs1>.4s
    smlal v<column>.2d, v13.2s, v<gs1>.2s
    smlal2 v<column>.2d, v10.4s, v<gs2>.4s
    smlal v<column>.2d, v10.2s, v<gs2>.2s
    smlal2 v<column>.2d, v12.4s, v<gs3>.4s
    smlal v<column>.2d, v12.2s, v<gs3>.2s
    smlal2 v<column>.2d, v9.4s, v<gs4>.4s
    smlal v<column>.2d, v9.2s, v<gs4>.2s
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smlal2 v<column>.2d, v11.4s, v<swapped>.4s
    smlal v<column>.2d, v11.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v26.2d, v26.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #44
    orr v25.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #20
    smull2 v<column>.2d, v13.4s, v17.4s
    smlal v<column>.2d, v13.2s, v15.2s
    smlal2 v<column>.2d, v10.4s, v15.4s
    smlal v<column>.2d, v10.2s, v18.2s
    smlal2 v<column>.2d, v12.4s, v18.4s
    smlal v<column>.2d, v12.2s, v16.2s
    smlal2 v<column>.2d, v9.4s, v16.4s
    smlal v<column>.2d, v9.2s, v19.2s
    smlal2 v<column>.2d, v11.4s, v19.4s
    zip1 v<shared_digit>.2d, v27.2d, v27.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #8
    smull2 v<column>.2d, v13.4s, v<gs2>.4s
    smlal v<column>.2d, v13.2s, v<gs2>.2s
    smlal2 v<column>.2d, v10.4s, v<gs3>.4s
    smlal v<column>.2d, v10.2s, v<gs3>.2s
    smlal2 v<column>.2d, v12.4s, v<gs4>.4s
    smlal v<column>.2d, v12.2s, v<gs4>.2s
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smlal2 v<column>.2d, v9.4s, v<swapped>.4s
    smlal v<column>.2d, v9.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v27.2d, v27.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #36
    orr v26.16b, v<packed_word>.16b, v<packed_word>.16b
    smull2 v<column>.2d, v13.4s, v15.4s
    smlal v<column>.2d, v13.2s, v18.2s
    smlal2 v<column>.2d, v10.4s, v18.4s
    smlal v<column>.2d, v10.2s, v16.2s
    smlal2 v<column>.2d, v12.4s, v16.4s
    smlal v<column>.2d, v12.2s, v19.2s
    smlal2 v<column>.2d, v9.4s, v19.4s
    zip1 v<shared_digit>.2d, v28.2d, v28.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    orr v<packed_word>.16b, v<column>.16b, v<column>.16b
    smull2 v<column>.2d, v13.4s, v<gs3>.4s
    smlal v<column>.2d, v13.2s, v<gs3>.2s
    smlal2 v<column>.2d, v10.4s, v<gs4>.4s
    smlal v<column>.2d, v10.2s, v<gs4>.2s
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smlal2 v<column>.2d, v12.4s, v<swapped>.4s
    smlal v<column>.2d, v12.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v28.2d, v28.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #28
    smull2 v<column>.2d, v13.4s, v18.4s
    smlal v<column>.2d, v13.2s, v16.2s
    smlal2 v<column>.2d, v10.4s, v16.4s
    smlal v<column>.2d, v10.2s, v19.2s
    smlal2 v<column>.2d, v12.4s, v19.4s
    zip1 v<shared_digit>.2d, v29.2d, v29.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #56
    orr v27.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #8
    smull2 v<column>.2d, v13.4s, v<gs4>.4s
    smlal v<column>.2d, v13.2s, v<gs4>.2s
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smlal2 v<column>.2d, v10.4s, v<swapped>.4s
    smlal v<column>.2d, v10.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v29.2d, v29.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #20
    smull2 v<column>.2d, v13.4s, v16.4s
    smlal v<column>.2d, v13.2s, v19.2s
    smlal2 v<column>.2d, v10.4s, v19.4s
    zip1 v<shared_digit>.2d, v30.2d, v30.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #48
    orr v28.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #16
    ext v<swapped>.16b, v19.16b, v19.16b, #8
    smull2 v<column>.2d, v13.4s, v<swapped>.4s
    smlal v<column>.2d, v13.2s, v<swapped>.2s
    zip2 v<shared_digit>.2d, v30.2d, v30.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v<packed_word>.2d, v<column>.2d, #12
    smull2 v<column>.2d, v13.4s, v19.4s
    zip1 v<shared_digit>.2d, v31.2d, v31.2d
    add v<column>.2d, v<column>.2d, v<shared_digit>.2d
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v<packed_word>.2d, v<column>.2d, #40
    orr v29.16b, v<packed_word>.16b, v<packed_word>.16b
    sshr v<packed_word>.2d, v<column>.2d, #24
    orr v30.16b, v<packed_word>.16b, v<packed_word>.16b
slothy_zone1_end:

slothy_zone2_begin:
    umov x<product0>, v20.d[0]
    umov x<product1>, v21.d[0]
    umov x<product2>, v22.d[0]
    umov x<product3>, v23.d[0]
    umov x<product4>, v24.d[0]
    umov x<product5>, v25.d[0]
    umov x<product6>, v26.d[0]
    umov x<product7>, v27.d[0]
    umov x<product8>, v28.d[0]
    umov x<product9>, v29.d[0]
    umov x<product10>, v30.d[0]
    // Add p(p+1) = 2304*2^640 - 48*2^320 to the signed real dividend.
    subs x<product5>, x<product5>, #48
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    add x<product10>, x<product10>, #2304

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

slothy_zone3_begin:
    umov x<product0>, v20.d[1]
    umov x<product1>, v21.d[1]
    umov x<product2>, v22.d[1]
    umov x<product3>, v23.d[1]
    umov x<product4>, v24.d[1]
    umov x<product5>, v25.d[1]
    umov x<product6>, v26.d[1]
    umov x<product7>, v27.d[1]
    umov x<product8>, v28.d[1]
    umov x<product9>, v29.d[1]
    umov x<product10>, v30.d[1]

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    stp x<product0>, x<product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size fe3t2p324m1_xp2a1_mul, .-fe3t2p324m1_xp2a1_mul
.section .note.GNU-stack,"",%progbits
