.text
.globl main

main:
	addi $s0, $zero, 100 # $s0 = 100 (Memory Base Address)
	addi $t0, $zero, 42 # $t0 = 42 (Data to store)
	addi $t3, $zero, 1 # $t3 = 1
	add $t1, $t0, $t3 # $t1 = 42 + 1 = 43
	sw $t1, 8($s0) # Mem[100+8] = Mem[108] = 43
	lw $t2, 8($s0) # $t2 = Mem[100+8] = 43

# --- Infinite Halt ---
halt:
    beq $zero, $zero, halt