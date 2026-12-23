// SPDX-License-Identifier: MIT

    .section .text
    .globl main
    .type main, @function

main:
    li      t3, 7
    csrw    mhpmevent7, t3
    csrw    mhpmcounter7, zero

    li      t0, 100
    nop
    nop

loop:
    addi    t0, t0, -1
    nop
    csrr    t1, mhpmcounter7
    addi    t2, t1, 1
    bnez    t0, loop

    li      t3, 1
    bne     t2, t3, failed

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
    .asciz "serial-q3: PASS"
