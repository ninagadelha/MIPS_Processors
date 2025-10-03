#Forwarding test: as we are only forwarding from the ALU (EX->EX or EX->ID), we test each of these cases 
#as well as stalls, flushes and load use stalls

.data
.align 2
array: .word 2,6,9,1,5,3,8,4,7
n: .word 0
.text
.globl main

addi $t1, $zero, 1
addi $t2, $zero, 2
addi $t3, $zero, 3
addi $t4, $zero, 4
addi $t6, $zero, 6

main:

#test EX/MEM to EX forwarding
add $t7, $t1, $t2		#t7=3
add $t8, $t3, $t4		#t8=7
add $s0, $t7, $t8		#requires forwarding of t7 and t8 (_A and _B) from EX/MEM --> s0=10/A

#test MEM/WB to EX forwarding
add $t0, $t1, $t4		#Writes to $t0 --> t0=5
nop				#moves data to MEM/WB
add $t5, $t0, $t6		#Reads from $t0 --> requires forwarding from MEM/WB --> t5=11/B

#testing mixed stages of forwarding
add $t7, $t1, $t2		#t7=3
add $t8, $t3, $t4, 		#t8=7
nop
add $t9, $t5, $t6		#t9=11
add $s2, $t9, $t8		#requires t9 forwarding from EX/MEM and t8 forwarding from MEM/WB --> s2=18

#load-use forwarding
la $t0, array			#t0=10010000
la $t1, n			#t1=10010024
nop
nop
add $t7, $t0, $t2		#requires forwarding from MEM/WB --> t7=t0+2=10010002

#load-use hazard stall
la $t0, array	
la $t1, n
add $t8, $t0, $t2		#should stall --> t8=10010002

halt

#beq stall/flush
#addi $t0, $zero, 1	
#addi $t1, $zero, 1	
#beq $t0, $t1, beq_flush		#taken
#addi $t9, $zero, 9		#should be flushed
#beq_flush:
#add $s0, $zero, 1		#should execute --> s0=1

#bne stall/flush
#bne $t0, $t6, bne_flush		#taken
#addi $t9, $zero, 9		#should be flushed
#bne_flush:
#add $s1, $zero, 1		#should execute --> s1=1

#j and jal stall/flush
#jal target_jal			
#add $s2, $zero, 2		#skipped (at first), then s2=2
#j target_jump
#target_jal:
#add $s2, $zero, 1		#should execute --> s2=1
#jr $ra

#target_jump:
#add $s3, $zero, 1		#should execute --> s3=1