        .text
        .globl __start
__start:

        # Print "Hello, what is your name?"
        la      $a0, namePrompt
        li      $v0, 4
        syscall

        # Read the name into nameBuffer
        la      $a0, nameBuffer
        li      $a1, 80
        li      $v0, 8
        syscall

        # Print "How old are you?"
        la      $a0, agePrompt
        li      $v0, 4
        syscall

        # Read an integer
        li      $v0, 5
        syscall
        move    $s0, $v0        # save age in $s0

        # Print the name
        la      $a0, nameBuffer
        li      $v0, 4
        syscall

        # Print " is "
        la      $a0, isText
        li      $v0, 4
        syscall

        # Print the age
        move    $a0, $s0
        li      $v0, 1
        syscall

        # Print " years old.\n"
        la      $a0, yearsText
        li      $v0, 4
        syscall

        # Exit
        li      $v0, 10
        syscall

        .data
namePrompt:     .asciiz "Hello, what is your name?"
agePrompt:      .asciiz "\nHow old are you?"
isText:         .asciiz "is "
yearsText:      .asciiz " years old.\n"
nameBuffer:     .space 80