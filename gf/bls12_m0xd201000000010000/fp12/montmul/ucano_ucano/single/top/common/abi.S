#ifndef KERNEL
#define KERNEL febls12_m0xd201000000010000_fp12_montmul
#endif

// Seed and check the nonvolatile scalar registers and vector low halves.
.text
.p2align 2
.global abi_check
.type abi_check, %function
abi_check:
    stp x19, x20, [sp, #-176]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x9, #0xc53f
    str x9, [sp, #160]

    .irp register,19,20,21,22,23,24,25,26,27,28,29
        mov x\register, #-\register
    .endr
    .irp register,8,9,10,11,12,13,14,15
        mov x9, #-\register
        fmov d\register, x9
    .endr

    bl KERNEL

    ldr x9, [sp, #160]
    mov x10, #0xc53f
    eor x0, x9, x10
    .irp register,19,20,21,22,23,24,25,26,27,28,29
        mov x10, #-\register
        eor x9, x\register, x10
        orr x0, x0, x9
    .endr
    .irp register,8,9,10,11,12,13,14,15
        fmov x9, d\register
        mov x10, #-\register
        eor x9, x9, x10
        orr x0, x0, x9
    .endr

    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #176
    ret
.size abi_check, . - abi_check
.section .note.GNU-stack,"",%progbits
