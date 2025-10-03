#combined test program: (forwarding with hazard detection)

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
addi $t7, $zero, 0

main:

#EX/MEM to EX with load use forwarding
add $t8, $t1, $t2	#t8=3
add $t9, $t3, $t4	#t9=7
add $s0, $t8, $t9	#requires forwarding from t8 and t9 to EX/MEM  --> s0=10/A
nop
nop
la $t0, array		#t0=10010000
la $t1, n 		#t1=10010024
nop
nop
add $t7, $t0, $t2	#requires forwarding from MEM/WB --> t7=t0+2=10010002

addi $t0, $zero, 0
addi $t1, $zero, 1

#MEM/WB to EX with load use hazard stall
add $t0, $t1, $t4	#t0=5 
nop			#move data to MEM/WB
add $t5, $t0, $t6	#requires forwarding from MEM/WB --> t5=11/B
nop			#move data to EX
la $t0, array		#t0=10010000
la $t1, n		#t1=10010024
add $t8, $t0, $t2	#should stall --> t8=10010002

addi $t7, $zero, 0
addi $t8, $zero, 0

#random forwarding with flushes/stalls
addi $t7, $zero, 3		#t7=3
add $t8, $t3, $t4		#t8=7
nop
add $t9, $t5, $t6		#t9=11
add $s2, $t9, $t8		#t9 anf t8 forwarding from EX/MEM and MEM/WB --> s2=18
addi $t0, $zero, 1
addi $t1, $zero, 1
beq $t0, $t1, target_beq	#control hazard-->should flush
addi $t4, $zero, 4		#should be flushed

target_beq:
addi $t1, $zero, 0		#t1=0
beq $t1, $zero, exit
addi $t4, $zero, 4		#should be flushed

exit:
j end

end:
halt