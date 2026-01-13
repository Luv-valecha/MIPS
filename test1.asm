.text
.globl main

main:
	addi $t0, $zero, 5 # $t0 = 5
	addi $t1, $zero, 10 # $t1 = 10
	add $t2, $t0, $t1 # $t2 = $t0 + $t1 = 15
	sub $t3, $t2, $t0 # $t3 = $t2 - $t0 = 10
	sw $t2, 40($zero) # Mem[40] = $t2 = 15
	lw $t4, 40($zero) # $t4 = Mem[40] = 15

# --- Infinite Halt ---
halt:
    beq $zero, $zero, halt