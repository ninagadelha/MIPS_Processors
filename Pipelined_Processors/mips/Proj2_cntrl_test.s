#control hazard test program for hardware multicycle processor

addi $t0, $zero, 1
addi $t1, $zero, 1
addi $t2, $zero, 2
addi $t3, $zero, 3
addi $t4, $zero, 4

#test beq
beq $t0, $t1, branch_beq	#taken
addi $t5, $zero, 7		#should be flushed
branch_beq:
addi $t5, $zero, 1		#should execute --> t5=1

#test bne
bne $t0, $t2, branch_bne	#taken
addi $t5, $zero, 7		#should be flushed
branch_bne:
addi $t5, $zero, 2		#should execute --> t5=2

#test jal, j and jr
jal jump_jal			#$ra takes address of next instr --> jump to 'jump_jal'
addi $t6, $zero, 1		#skipped (at first) --> t6=1
j jump_j			#skipped (at first) --> jump to 'jump_j'
addi $t6, $zero, 2		#not executed
jump_jal:			
addi $t6, $zero, 3		#t6=3
jr $ra				

jump_j:
nop
nop
nop

jal joint_jal			#jump to 'joint_jal'
addi $t7, $zero, 1		#skipped (at first) --> t7=1
beq $zero, $zero, joint_beq	#skipped (at first) --> branch to 'joint_beq'
addi $t7, $zero, 2		#should be flushed

joint_jal:
addi $t9, $zero, 1		#t9=1
jr $ra				#jump to "addi $t7, $zero, 1"

joint_beq:			
j joint_j			#jump to 'joint_j'
addi $t8, $zero, 1		#should be flushed

joint_j:
addi $s0, $zero, 1		#s0=1

bne $t0, 2, joint_bne		#taken
addi $t1, $zero, 1		#should be flushed
joint_bne:
halt