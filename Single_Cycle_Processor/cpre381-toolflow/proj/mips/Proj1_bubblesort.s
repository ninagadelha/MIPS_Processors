.data
.align 2
array: .word 2,6,9,1,5,3,8,4,7
n: .word 0
.text
.globl main

main:
la $t0, array	#load base addy of array into t0
la $t1, n	#load base addy of n into t1
li $t2, 0	#counter=0

findSize:
lw $t3, 0($t0)		#loads first element from array into t3
li $t4, 0		#t4=0
beq $t3, $t4, storeSize
addiu $t2, $t2, 1	#add 1 to counter per element in array
addiu $t0, $t0, 4	#go to next element in array
j findSize		#loop until end of array

storeSize:
sw $t2, 0($t1)		#store size of array
lw $s4, n		#load size of array (s4=n)
la $s1, array		#load base addy of array to s1
addiu $s5, $zero, 0	#counter=0

bubbleSort:
addiu $s3, $zero, 0	#counter=0
addiu $s7, $zero, 0	#keeps track of flip
la $s2, array		#load base addy of array into s2

loop:
lw $t1 0($s2)		#load element into t1
lw $t2, 4($s2)		#load next element into t2
slt $t3, $t2, $t1	#t3=1 if t2<t1, t3=0 if t2>t1
beq $t3 $zero, noFlip	#if already in correct order, move on without swapping elements

#swap if not in correct order
sw $t2, 0($s2)		
sw $t1 4($s2)
addiu $s7, $s7, 1	#indicate flip

noFlip:
addiu $s3, $s3, 1	#increase counter
addiu $s2, $s2, 4	#move to next elements
subu $t4, $s4, $s5	#get # of unsorted elements left (size-iteration)
subu $t4, $t4, 1	#size-iteration-1
bne $s3, $t4 loop	#loop if counter < size-iteration-1
li $t8, 0		#t8=0
beq $s7, $t8, complete	#if no flip occured, bubble sort completed
addiu $s5, $s5, 1	#increase counter (# iterations)
j bubbleSort		#if flips occured, loop (bubble sort not complete)

complete:
la $s2, array		#reset pointer to beginning of array (printing)
addiu $s6, $zero, 0	#print counter

print:
li $v0, 1		
lw $a0, 0($s2)		#get element to print
syscall			#print
addiu $s2, $s2, 4	#go to next element
addiu $s6, $s6, 1	#increase counter
bne $s6, $s4, print	#loop if more elements to print

exit:
halt 



