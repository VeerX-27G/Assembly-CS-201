        .data
promptLetter:   .asciiz "Enter a letter (C or c for Celsius, F or f for Fahrenheit): "
promptC:        .asciiz "Enter the temperature in Celsius: "
promptF:        .asciiz "Enter the temperature in Fahrenheit: "
resultF:        .asciiz "The temperature in Fahrenheit is: "
resultC:        .asciiz "The temperature in Celsius is: "
errMsg:         .asciiz "Wrong Letter!"
newline:        .asciiz "\n"

        .text
        .globl main
main:
# Prompt for the letter:
        li      $v0, 4
        la      $a0, promptLetter
        syscall

# Read the letter (character):
        li      $v0, 12
        syscall
        move    $t0, $v0

# Print a newline after the typed letter:
        li      $v0, 4
        la      $a0, newline
        syscall

# Check which letter was entered:
        beq     $t0, 'C', celsius
        beq     $t0, 'c', celsius
        beq     $t0, 'F', fahrenheit
        beq     $t0, 'f', fahrenheit

# Not C, c, F, or f:
        li      $v0, 4
        la      $a0, errMsg
        syscall
        li      $v0, 4
        la      $a0, newline
        syscall
        j       done

celsius:
# Prompt for Celsius temperature:
        li      $v0, 4
        la      $a0, promptC
        syscall

# Read integer:
        li      $v0, 5
        syscall
        move    $t1, $v0

# F = (9 * C / 5) + 32:
        li      $t3, 9
        mul     $t2, $t1, $t3       # 9 * C
        li      $t3, 5
        div     $t2, $t3            # (9 * C) / 5
        mflo    $t2
        addi    $t2, $t2, 32        # + 32

# Print result label:
        li      $v0, 4
        la      $a0, resultF
        syscall

# Print converted value:
        li      $v0, 1
        move    $a0, $t2
        syscall

        li      $v0, 4
        la      $a0, newline
        syscall
        j       done

fahrenheit:
# Prompt for Fahrenheit temperature:
        li      $v0, 4
        la      $a0, promptF
        syscall

# Read integer:
        li      $v0, 5
        syscall
        move    $t1, $v0

# C = 5 * (F - 32) / 9:
        addi    $t2, $t1, -32       # F - 32
        li      $t3, 5
        mul     $t2, $t2, $t3       # 5 * (F - 32)
        li      $t3, 9
        div     $t2, $t3            # / 9
        mflo    $t2

# Print result label:
        li      $v0, 4
        la      $a0, resultC
        syscall

# Print converted value:
        li      $v0, 1
        move    $a0, $t2
        syscall

        li      $v0, 4
        la      $a0, newline
        syscall

done:
# Exit program:
        li      $v0, 10
        syscall