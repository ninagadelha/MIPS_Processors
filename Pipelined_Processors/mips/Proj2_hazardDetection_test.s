#hazard detection test program for hardware multicycle processor

addi $t0, $zero, 1	#t0=1
add $t1, $t0, $t0	#t1=t0+t0 --> 2=1+1
add $t2, $t1, $t1	#t2=t1+t1 --> 4=2+2
add $t3, $t2, $t2	#t3=t2+t2 --> 8=4+4

j j_hazard
addi $t4, $zero, 4	#should be flushed

j_hazard:
addi $t1, $zero, 0	#t1=0
beq $t1, $zero, b_hazard
addi $t4, $zero, 4	#should be flushed

b_hazard:
j exit

exit:
halt

