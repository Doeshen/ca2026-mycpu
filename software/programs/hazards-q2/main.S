// SPDX-License-Identifier: MIT

    .section .text
    .globl main
    .type main, @function

main:
    la      t2, source
    li      t1, 0x12345678
    li      t0, 100

loop:
    addi    t0, t0, -1

    lw      a1, 8(t2)
    nop
    sw      t1, 4(a1)

    bnez    t0, loop

    // Verify the stored value.
    la      t3, target
    lw      t4, 4(t3)
    bne     t4, t1, failed

    // Report success.
    addi    sp, sp, -16
    sw      ra, 12(sp)
    la      a0, message
    call    puts
    lw      ra, 12(sp)
    addi    sp, sp, 16

    li      a0, 0
    ret

failed:
    li      a0, 1
    ret

    .size main, . - main

    .section .rodata
message:
    .asciz "hazards-q2: PASS"

    .section .data
    .balign 4

source:
    .word 0
    .word 0
    .word target

target:
    .word 0
    .word 0
