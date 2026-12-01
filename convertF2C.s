.data
prompt:     .asciiz "Enter temperature in Fahrenheit: "
msg_user:   .asciiz "Converted Celsius value: "
msg_100:    .asciiz "100 F converted to Celsius: "
msg_0:      .asciiz "0 F converted to Celsius: "
msg_70:     .asciiz "70 F converted to Celsius: "
newline:    .asciiz "\n"

.text
.globl __start
__start:
    # 1. Prompt the user to enter a temperature in Fahrenheit
    li $v0, 4
    la $a0, prompt
    syscall

    # Read integer input from user
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = user input Fahrenheit (F)

    # 2. Convert user input to Celsius: C = 5 * (F - 32) / 9
    addi $t1, $t0, -32   # $t1 = F - 32 (using addi with negative value)
    li $t2, 5
    mul $t1, $t1, $t2    # $t1 = 5 * (F - 32)
    li $t2, 9
    div $t1, $t2         # Divide by 9 (quotient goes to LO register)
    mflo $t1             # $t1 = Celsius result

    # Print user result label
    li $v0, 4
    la $a0, msg_user
    syscall

    # Print user result value
    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    # 3. Print out the converted values for inputs 100, 0, and 70
    
    # --- Calculation for F = 100 ---
    li $t0, 100
    addi $t1, $t0, -32
    li $t2, 5
    mul $t1, $t1, $t2
    li $t2, 9
    div $t1, $t2
    mflo $t1

    li $v0, 4
    la $a0, msg_100
    syscall
    li $v0, 1
    move $a0, $t1
    syscall
    li $v0, 4
    la $a0, newline
    syscall

    # --- Calculation for F = 0 ---
    li $t0, 0
    addi $t1, $t0, -32
    li $t2, 5
    mul $t1, $t1, $t2
    li $t2, 9
    div $t1, $t2
    mflo $t1

    li $v0, 4
    la $a0, msg_0
    syscall
    li $v0, 1
    move $a0, $t1
    syscall
    li $v0, 4
    la $a0, newline
    syscall

    # --- Calculation for F = 70 ---
    li $t0, 70
    addi $t1, $t0, -32
    li $t2, 5
    mul $t1, $t1, $t2
    li $t2, 9
    div $t1, $t2
    mflo $t1

    li $v0, 4
    la $a0, msg_70
    syscall
    li $v0, 1
    move $a0, $t1
    syscall
    li $v0, 4
    la $a0, newline
    syscall

    # Exit program
    li $v0, 10
    syscall