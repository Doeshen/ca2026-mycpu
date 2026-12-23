// SPDX-License-Identifier: MIT

    .section .text
    .globl main
    .type main, @function

main:
    li      t1, 0x00123456
    la      t2, ram_target
    li      t0, 100

ram_begin:
    nop

ram_loop:
    .rept 8
    sw      t1, 0(t2)
    .endr

    addi    t0, t0, -1
    bnez    t0, ram_loop

ram_end:
    li      t2, 0x20000040
    li      t0, 100

vga_begin:
    nop

vga_loop:
    .rept 8
    sw      t1, 0(t2)
    .endr

    addi    t0, t0, -1
    bnez    t0, vga_loop

vga_end:
    lw      t3, 0(t2)
    bne     t3, t1, failed

    la      t2, ram_target
    lw      t3, 0(t2)
    bne     t3, t1, failed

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
    .asciz "palette-q3: PASS"

    .section .data
    .balign 4
ram_target:
    .word 0
