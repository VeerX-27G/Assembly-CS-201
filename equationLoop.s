#################################################
#                                               #
#               text segment                    #
#                                               #
#################################################

        .text
        .globl __start
__start:

	lw $t1,A		# load constants A, B, C
	lw $t2,B
	lw $t3,C

	li $t6,0		# counter = 0
	li $t7,5		# loop 5 times

loop:
	bge $t6,$t7,done	# if counter >= 5, exit the loop

	la $a0,promptX		# prompt for X
	li $v0,4
	syscall

	li $v0,5		# read integer X
	syscall
	move $t0,$v0		# t0 = X

	mul $t4,$t0,$t0		# t4 = X^2
	mul $t4,$t4,$t1		# t4 = A*X^2
	mul $t5,$t2,$t0		# t5 = B*X
	add $t4,$t4,$t5		# t4 = A*X^2+B*X
	add $t4,$t4,$t3		# t4 = A*X^2+B*X+C

	la $a0,ans1		# print string before result
	li $v0,4
	syscall

	move $a0,$t4		# print result
	li $v0,1
	syscall

	la $a0,endl		# print a new line
	li $v0,4
	syscall

	addi $t6,$t6,1		# counter++
	j loop			# repeat

done:
	li $v0,10
	syscall			# Exit


#################################################
#                                               #
#               data segment                    #
#                                               #
#################################################

        .data
	A:	.word 3
	B:	.word 4
	C:	.word 5

	promptX:	.asciiz "Enter a value for X: "
	ans1:		.asciiz "Answer = "
	endl:		.asciiz "\n"