.text
.globl main

main:
	addi $t0, $zero, 5 # $t0 = 5 (0x00000005)
	addi $t1, $zero, 5 # $t1 = 5 (0x00000005)
	addi $t5, $zero, 10 # $t5 = 10 (0x0000000A)
	beq $t0, $t1, SKIP # Branch taken since $t0 == $t1
	slt $t4, $t0, $t1 # This instruction should be SKIPPED
SKIP:
	and $t2, $t0, $t5 # $t2 = 5 AND 10 = 0
	or $t3, $t0, $t5 # $t3 = 5 OR 10 = 15
	
# --- Infinite Halt ---
halt:
    beq $zero, $zero, halt