##
## 	Program Name:	loop2.s 
##
##		- will calculate the sum of all elements in the array "numbers"
##		  whose value is less than or equal to 1000.
##		- "numbers" is an array with 5 integer elements.
##		- "count" holds the number of elements in "numbers".
##		
##		- Output the sum 
##
##		$t0 - points to array elements in turn
##		$t1 - contains a count of elements
##      	$t2 - contains sum
##		
##		$t3 - each word from the array "numbers" in turn
##

#################################################
#                                               #
#               text segment                    #
#                                               #
#################################################

        .text
        .globl __start
__start:                # execution starts here


#	Put your answer between dashed lines.
#
#------------------Your code starts next line---------------

	la $t0,numbers		# t0 points to the first element
	lw $t1,count		# t1 = number of elements
	li $t2,0		# sum = 0

loop:
	beqz $t1,endloop	# exit the loop if there are no elements left
	lw $t3,0($t0)		# t3 = current element
	bgt $t3,1000,skip	# do not add it if element > 1000
	add $t2,$t2,$t3		# sum = sum + element
skip:
	addi $t0,$t0,4		# point to the next element (4 bytes per word)
	addi $t1,$t1,-1		# count--
	j loop			# repeat

endloop:
	la $a0,ans1		# print "sum = "
	li $v0,4
	syscall

	move $a0,$t2		# print the sum
	li $v0,1
	syscall

#-----------------Your code ends above this line----------------

	la $a0,endl	# syscall to print out
	li $v0,4	# a new line
	syscall 

	li $v0,10	# Exit
	syscall		# Bye!


#################################################
#                                               #
#               data segment                    #
#                                               #
#################################################

        .data
	numbers:	
		.word 3, 1000, 2, 6, 3000
	count:	.word 5
	
	ans1:	.asciiz "sum = "
	endl:	.asciiz "\n"	   

##
## 	end of file loop2.s