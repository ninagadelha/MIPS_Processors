.data
array: .byte 0x78, 0x56, 0x34, 0x12
Narray: .half 0x0020
NBarray: .byte 0x80, 0x00, 0x00, 0x00
storeResult: .word 0
done: .asciiz "Base test completed sucessfully\n"
.text
.globl main

main:

#Initializations (testing lui and ori)
lui $t0, 0x1234		#set upper 16 bits to 0x1234 (t0=0x12340000)
ori $t0, $t0, 0x5678	#set lower 16 its to 0x5678 (t0=0x12345678)


#Testing arithmetic instructions
addi $t1, $zero, 5	#t1=5
addiu $t2, $zero, -3	#t2=-3 (=0xfffffffd)
addu $t3, $t1, $t2	#t3=t1+t2 --> 2=5+(-3) --> t3=2
subu $t4, $t1, $t2	#t4=t1-t2 --> 8=5-(-3) --> t4=8

#Testing logical instructions
and $t5, $t1, $t2	#t5=t1&t2 --> 5=5&-3 --> t5=5
andi $t6, $t1, 0xF	#t6=t1&0xF --> 5=5&15 --> t6=5
or $s0, $t1, $t2	#s0=t1|t2 --> -3=5|-3 --> s0=-3 (=0xfffffffd)
ori $s1, $t1, 0xA	#s1=t1|0xA --> (15)F=5|A(10) --> s1=15=F
xor $s2, $t1, $t2	#s2=t1(xor)t2 --> -8=5(xor)-3 --> s2=-8 (=0xfffffff8)
xori $s3, $t1, 0xF	#s3=t1(xor)0xF --> 10=5(xor)F(15) --> s3=10
nor $s4, $t1, $t2	#s4=!(t1|t2) --> 2=!(5|-3) --> s4=2

#Testing shift instructions
sll $s5, $t1, 2		#t1 << 2 --> 5*4=20 --> s5=20 (=0x00000014)
srl $s6, $t1, 1		#t1 >> 1 --> 0101 (shifted right by 1 =) 0010 --> s6=2
sra $s7, $t2, 1		#t2 >> 1 --> 1101 (shifted right by 1 =) 1110 --> s7=-2 (=0xfffffffe)
sllv $t8, $t1, $t6	#t1 << t6 --> 0101 (shifted left by 5 =) 160 --> t8=160 (=0x000000a0)
srlv $t9, $t1, $s4	#t1 >> s4 --> 0101 (shifted right by 2 =) 1 --> t9=1
srav $t0, $s2, $t9	#s2 >> t9 --> 1000 (shifted right by 1 =) 1100 --> t0=-4 (=0xfffffffc)

#Testing load instructions
lw $a0, array		#loads word from memory into a0 --> a0=0x12345678
sw $a0, array		#stores word from $a0 into address 4 of array[0] --> mem[0]=0x12345678
lb $a1, array		#loads (signed) byte into a1 from memory --> a1=0x78
lbu $a2, NBarray	#loads (unsigned) byte into a2 from memory --> a2=0x80
lh $a3, array		#loads (signed) halfword into a3 from memory --> a3=0x5678
lhu $t9, Narray		#loads (unsigned) halfword into a4 from memory --> t9=0x8000

#Testing 'set' instructions
slt $t8, $t1, $t2	#t8=1 if t1<t2, if t1>t2 a5=0 --> t8=0 since t1(5)>t2(-3)
slti $t7, $t1, 10	#t7=1 if t1<10, if t1>10 a6=0 --> t7=1 since t1(5)<10

#Test bne		
bne $t8, $t7 notEqual	#branches if t8!=t7 --> should branch since t8=0 and t1=7

#Test jal and j
notEqual:
jal target		
j exit

#Test store and beq
target:
sw $t7, storeResult
beq $t5, $t6 equal	#branches if t5=t6 --> should branch since t5=t6=5

equal:
j JRtarget

#Test jr
JRtarget:
jr $ra

#Exiting program, should print exit prompt
exit:

halt


