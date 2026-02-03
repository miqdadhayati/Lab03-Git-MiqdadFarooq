# Task 1
addi x10, x0, 12
addi x11, x0, 12
jal x1, sum
addi x11, x10, 0
li x10, 1
ecall
j exit

sum:
    add x10, x11, x10
    jalr x0, 0(x1)

exit:

# Task 2
li x10, 20
li x11, 30
li x12, 5
li x13, 5
jal x1, leaf_example
addi x11, x10, 0
li x10, 1
ecall
li x10, 10
ecall
leaf_example:
    addi sp, sp, -12   
    sw x18, 8(sp)       
    sw x19, 4(sp)       
    sw x20, 0(sp)       
    add x18, x10, x11
    add x19, x12, x13
    sub x20, x18, x19
    addi x10, x20, 0
    lw x20, 0(sp)       
    lw x19, 4(sp)       
    lw x18, 8(sp)       
    addi sp, sp, 12     
    jalr x0, 0(x1)

# Task 3
swap:
    slli x5, x11, 2     
    add x5, x10, x5      
    lw x6, 0(x5)         
    lw x7, 4(x5)        
    sw x7, 0(x5)        
    sw x6, 4(x5)        
    jalr x0, 0(x1)

Task 4

addi sp, sp, -16
li t0, 0x006948
sw t0, 8(sp)
addi x11, sp, 8
addi x10, sp, 0
jal x1, strcpy
addi x11, x10, 0
li x10, 4
ecall
li x10, 10
ecall
strcpy:
    addi sp, sp, -4
    sw x19, 0(sp)
    addi x19, x0, 0
loop:
    add x5, x11, x19
    lbu x6, 0(x5)
    add x7, x10, x19
    sb x6, 0(x7)
    addi x19, x19, 1    
    bne x6, x0, loop    
    lw x19, 0(sp)
    addi sp, sp, 4
    jalr x0, 0(x1)




























