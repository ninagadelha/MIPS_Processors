.data
array: .byte 0x78, 0x56, 0x34, 0x12
Narray: .half 0x0020
NBarray: .byte 0x80, 0x00, 0x00, 0x00
storeResult: .word 0
.text
.globl main

main:
lui $t0, 0x1234			#t0=0x12340000
addi $t1, $zero, 5		#t1=5
nop
ori $t0, $t0, 0x5678		#t0=0x12345678
addiu $t2, $zero, -3		#t2=-3=0xFFFFFFFD
nop
nop
and $t5, $t1, $t2		#t5=5
andi $t6, $t1, 0xF		#t6=5
or $s0, $t1, $t2		#s0=-3=0xFFFFFFFD
ori $s1, $t1, 0xA		#s1=15=0x0000000F
xor $s2, $t1, $t2		#s2=-8=0xFFFFFFF8
xori $s3, $t1, 0xF		#s3=10
nor $s4, $t1, $t2		#s4=2

addu $t3, $t1, $t2		#t3=2
subu $t4, $t1, $t2		#t4=8

sll $s5, $t1, 2			#s5=20=0x00000014
srl $s6, $t1, 1			#s6=2
sra $s7, $t2, 1			#s7=-2=0xFFFFFFFE
sllv $t8, $t1, $t6		#t8=160=0x000000A0
srlv $t9, $t1, $s4		#t9=1
nop
nop
srav $t0, $s2, $t9		#t0=-4=0xFFFFFFFC

lw $a0, array			#a0=0x12345678
lb $a1, array			#a1=78
lbu $a2, NBarray		#a2=80
lh $a3, array			#a3=0x5678
lhu $t9, Narray			#t9=0x0020

slt $t8, $t1, $t2		#t8=0
slti $t7, $t1, 10		#t7=1

lasw $t0, storeResult
nop
nop
sw $t7, 0($t0)

nop
bne $t8, $t7, notEqual
nop

j exit
nop

notEqual:
jal target
nop
j exit
nop

target:
beq $t5, $t6, equal
nop

equal:
j JRtarget
nop

JRtarget:
jr $ra
nop

exit:
halt
