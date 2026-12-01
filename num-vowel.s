#################################################
#                                               #
#               text segment                    #
#                                               #
#################################################

        .text
        .globl __start
__start:

	la $a0,prompt		# prompt for a string
	li $v0,4
	syscall

	la $a0,buffer		# read the string into buffer
	li $a1,100		# maximum of 99 characters
	li $v0,8
	syscall

	la $t0,buffer		# t0 = address of first character
	li $t2,0		# vowel count = 0
	li $t3,0		# non-vowel count = 0

loop:
	lb $t1,0($t0)		# t1 = current character
	beqz $t1,endloop	# null terminator: end of string
	beq $t1,10,endloop	# newline: end of the typed text

	move $a0,$t1		# pass the character to vowelp
	jal vowelp		# call vowelp

	beqz $v0,notvowel	# v0 == 0: not a vowel
	addi $t2,$t2,1		# vowels++
	j next
notvowel:
	addi $t3,$t3,1		# non-vowels++

next:
	addi $t0,$t0,1		# move to the next character
	j loop

endloop:
	la $a0,ans1		# print vowel count
	li $v0,4
	syscall
	move $a0,$t2
	li $v0,1
	syscall
	la $a0,endl
	li $v0,4
	syscall

	la $a0,ans2		# print non-vowel count
	li $v0,4
	syscall
	move $a0,$t3
	li $v0,1
	syscall
	la $a0,endl
	li $v0,4
	syscall

	li $v0,10
	syscall			# Exit


#################################################
#                                               #
#   procedure vowelp                            #
#   input:  $a0 = character                     #
#   output: $v0 = 1 if vowel, 0 if not          #
#                                               #
#################################################

vowelp:
	beq $a0,'a',yes
	beq $a0,'e',yes
	beq $a0,'i',yes
	beq $a0,'o',yes
	beq $a0,'u',yes
	beq $a0,'A',yes
	beq $a0,'E',yes
	beq $a0,'I',yes
	beq $a0,'O',yes
	beq $a0,'U',yes
	li $v0,0		# not a vowel
	jr $ra
yes:
	li $v0,1		# a vowel
	jr $ra


#################################################
#                                               #
#               data segment                    #
#                                               #
#################################################

        .data
	buffer:	.space 100

	prompt:	.asciiz "Enter a string: "
	ans1:	.asciiz "Number of vowels = "
	ans2:	.asciiz "Number of non-vowels = "
	endl:	.asciiz "\n"