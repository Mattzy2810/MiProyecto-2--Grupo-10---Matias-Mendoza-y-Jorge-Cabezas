.data
entradas:     .word 32
              .space 24
registro:     .word 50
              .space 24
estado:       .word 0

.text
.globl main

main:
    la   $s1, entradas
    la   $s2, registro
    la   $s3, estado

    lw   $t3, 0($s1)
    add  $t4, $t3, $t3
    sub  $t5, $t4, $t3

    add  $t6, $t3, $t4
    addi $t3, $zero, 12

    add  $t7, $t4, $t5
    sub  $t7, $t4, $t3

    add  $t8, $t4, $t5
    sub  $t9, $t4, $t5

    lw   $t0, 0($s2)
    add  $t1, $t8, $t9

    beq  $t1, $zero, CERO
    addi $t2, $zero, 404

    sw   $t2, 0($s3)
    j    FIN

CERO:
    addi $t2, $zero, 0
    sw   $t2, 0($s3)

FIN:
    li   $v0, 10
    syscall