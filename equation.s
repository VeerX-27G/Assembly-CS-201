#################################################
#                                               #
#               text segment                    #
#                                               #
#################################################

        .text
        .globl __start
__start:                # execution starts here

	# Load coefficients A, B, C into registers
	lw $t1, A
	lw $t2, B
	lw $t3, C

	# -----------------------------------------------
	# 1. Prompt the user for X and calculate result
	# -----------------------------------------------
	la $a0, prompt
	li $v0, 4
	syscall

	# Read integer input X from user into $t0
	li $v0, 5
	syscall
	move $t0, $v0

	# Calculate A*X^2 + B*X + C for user input
	mul $t4, $t0, $t0     # $t4 = X^2
	mul $t4, $t4, $t1     # $t4 = A * X^2
	mul $t5, $t2, $t0     # $t5 = B * X
	add $t4, $t4, $t5     # $t4 = A * X^2 + B * X
	add $t4, $t4, $t3     # $t4 = A * X^2 + B * X + C

	# Print user result message
	la $a0, ans_user
	li $v0, 4
	syscall

	move $a0, $t4
	li $v0, 1
	syscall

	la $a0, endl
	li $v0, 4
	syscall

	# -----------------------------------------------
	# 2. Test Case: X = 7
	# -----------------------------------------------
	li $t0, 7
	mul $t4, $t0, $t0
	mul $t4, $t4, $t1
	mul $t5, $t2, $t0
	add $t4, $t4, $t5
	add $t4, $t4, $t3

	la $a0, ans_7
	li $v0, 4
	syscall

	move $a0, $t4
	li $v0, 1
	syscall

	la $a0, endl
	li $v0, 4
	syscall

	# -----------------------------------------------
	# 3. Test Case: X = 5
	# -----------------------------------------------
	li $t0, 5
	mul $t4, $t0, $t0
	mul $t4, $t4, $t1
	mul $t5, $t2, $t0
	add $t4, $t4, $t5
	add $t4, $t4, $t3

	la $a0, ans_5
	li $v0, 4
	syscall

	move $a0, $t4
	li $v0, 1
	syscall

	la $a0, endl
	li $v0, 4
	syscall

	# -----------------------------------------------
	# 4. Test Case: X = 9
	# -----------------------------------------------
	li $t0, 9
	mul $t4, $t0, $t0
	mul $t4, $t4, $t1
	mul $t5, $t2, $t0
	add $t4, $t4, $t5
	add $t4, $t4, $t3

	la $a0, ans_9
	li $v0, 4
	syscall

	move $a0, $t4
	li $v0, 1
	syscall

	la $a0, endl
	li $v0, 4
	syscall

	# Exit program
	li $v0, 10
	syscall


#################################################
#                                               #
#               data segment                    #
#                                               #
#################################################

        .data
	A:	.word 3
	B:	.word 4
	C:	.word 5

	prompt:		.asciiz "Enter a value for X: "
	ans_user:	.asciiz "Result for your input X = "
	ans_7:		.asciiz "Result for X = 7 is "
	ans_5:		.asciiz "Result for X = 5 is "
	ans_9:		.asciiz "Result for X = 9 is "
	endl:		.asciiz "\n"