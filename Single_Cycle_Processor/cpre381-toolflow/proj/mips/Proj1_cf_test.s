.data
stack: .space 20	#stack must have depth of 5 (5*4bytes = 20)
PrintEqual: .asciiz "Equal\n"
PrintnEqual: .asciiz "Not Equal\n"
PrintJump: .asciiz "Jumping\n"
.text

main:
la $sp, stack		#initialize stack

li $t0, 10		#load 10 into reg t0
sw $t0, 0($sp)		#push 10 onto stack
addi $sp, $sp, -4	#move stack pointer down

li $t1, 20		#load 20 into reg t1
sw $t1, 0($sp)		#push 20 onto stack
addi $sp, $sp, -4	#move stack pointer down

li $t2, 40		#load 40 into reg t2
sw $t2, 0($sp)		#push 40 onto stack
addi $sp, $sp, -4	#move stack pointer down

li $t3, 40		#load 40 into reg t3
sw $t3, 0($sp)		#push 40 onto stack
addi $sp, $sp, -4	#move stack pointer down

lw $t4, 0($sp)		#pop most recent pushed value on stack (40)
addi $sp, $sp, 4	#move stack pointer up

lw $t5, 0($sp)		#pop most recent pushed value on stack (40)
addi $sp, $sp, 4	#move stack pointer up

lw $t6, 0($sp)		#pop most recent pushed value on stack (20)
addi $sp, $sp, 4	#move stack pointer up

lw $t7, 0($sp)		#pop most recent pushed value on stack (10)
addi $sp, $sp, 4	#move stack pointer up

#Testing beq/bne
beq $t4, $t5, Equal
bne $t5, $t6 nEqual		#change $t6 to $t7 to test not equal

Equal:
la $a0, PrintEqual	#load addy of "PrintEqual"
li $v0, 4		#prints string
syscall
j Jumps

nEqual:
la $a0, PrintnEqual	#load addy of "PrintnEqual"
li $v0, 4		#prints string
syscall
j Jumps

Jumps:
jal FirstDepth
jr $ra

FirstDepth:		
la $a0, PrintJump	#load addy of "PrintJump"	
li $v0, 4		#prints string
syscall
jal SecondDepth
jr $ra			#return from jump

SecondDepth:
la $a0, PrintJump	#load addy of "PrintJump"	
li $v0, 4		#prints string
syscall
jal ThirdDepth
jr $ra			#return from SecondJump

ThirdDepth:
la $a0, PrintJump	#load addy of "PrintJump"	
li $v0, 4		#prints string
syscall
jal FourthDepth
jr $ra			#return from ThirdJump

FourthDepth:
la $a0, PrintJump	#load addy of "PrintJump"	
li $v0, 4		#prints string
syscall
jal FifthDepth
jr $ra			#return from FourthJump

FifthDepth:
la $a0, PrintJump	#load addy of "PrintJump"	
li $v0, 4		#prints string
syscall
j exit

exit:
halt

li $v0, 10
syscall


