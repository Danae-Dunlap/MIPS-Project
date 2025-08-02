.data
prompt: .asciiz "Please type a number greater than 25: "
error:  .asciiz "Error: Please type a number greater than 25.\n"

.text
main:
    # Prompt the user to input a number
    li $v0, 4         
    la $a0, prompt   
    syscall

    #Reads the number
    li $v0, 5
    syscall
    move $t0, $v0 # n

    #Checks to see if the inputted number (N) is greater than 25
    check_greater: 

        bge $t0, 25, fib # if n >= 25

        #Prints error message if number less than 25
        li $v0, 4
        la $a0, error
        syscall

        #Reads input again
        li $v0, 5
        syscall
        move $t0, $v0

        #Checks to see if new number is greater than
        j check_greater

    #Loop for the fibonnacci sequence
    fib: 
        li $t1, 0 #num1
        li $t2, 1 #num2
        li $t3, 0 #sum

        #Prints out the first value
        li $v0, 1
        move $a0, $t3
        syscall

        li $t4, 0 #Represents i in the loop

        loop: 
            bge $t4, $t0, exit #i < x

            add $t3, $t1, $t2 # sum = num1 + num2

            #Output sum
            li $v0, 1
            move $a0, $t3
            syscall

            #Newline
            li $v0, 11
            syscall

            move $t1, $t2 #num1 = num2
            move $t2, $t3 #num2 = sum

            addi $t4, $t4, 1 #i++

            j loop

        exit: 
            #Exits Program
            li $v0, 10        
            syscall








    
 
