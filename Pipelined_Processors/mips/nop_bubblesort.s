.data
.align 2
array: .word 2,6,9,1,5,3,8,4,7
n: .word 0
.text
.globl main

main:
lasw $t0, array		#load base addy of array into t0
lasw $t1, n		#load base addy of n into t1
addiu $t2, $zero, 0		#counter=0

findSize:
nop
lw $t3, 0($t0)			#load first array element
addiu $t4, $zero, 0
nop
nop	
nop	
beq $t3, $t4, storeSize
nop
addiu $t2, $t2, 1		#counter++
addiu $t0, $t0, 4		#next element
j findSize
nop

storeSize:
nop
sw $t2, 0($t1)		#n=counter
lw $s4, n		#s4=n
lasw $s1, array		#s1=array base addy
addiu $s5, $zero, 0		#counter for number of iterations

bubbleSort:
nop
addiu $s3, $zero, 0		#s3=counter
addiu $s7, $zero, 0		#s7=swap indicator
lasw $s2, array		#s2=array base addy
nop
nop

loop:
nop
lw $t1, 0($s2)		#t1=array[i]
lw $t2, 4($s2)		#t2=array[i+1]
nop
nop
slt $t3, $t2, $t1	#if $t2<$t1, $t3=1
nop
nop
nop
beq $t3, $zero, noFlip
nop

#swapping elements (if needed)
sw $t2, 0($s2)		
sw $t1, 4($s2)
addiu $s7, $s7, 1	

noFlip:
nop
addiu $s3, $s3, 1	#counter++
addiu $s2, $s2, 4	#next element
subu $t4,$s4, $s5	#t4=n - iteration #
nop
nop
addiu $t4, $t4, -1
nop
nop
nop	
bne $s3, $t4, loop
nop
addiu $t8, $zero, 0
nop
nop
nop
beq $s7, $t8, complete 
nop
addiu $s5, $s5, 1
j bubbleSort
nop

complete:
nop
lasw $s2, array
addiu $s6, $zero, 0
nop
nop
nop
halt

