.globl classify

.text
# =====================================
# COMMAND LINE ARGUMENTS
# =====================================
# Args:
#   a0 (int)        argc
#   a1 (char**)     argv
#   a1[1] (char*)   pointer to the filepath string of m0
#   a1[2] (char*)   pointer to the filepath string of m1
#   a1[3] (char*)   pointer to the filepath string of input matrix
#   a1[4] (char*)   pointer to the filepath string of output file
#   a2 (int)        silent mode, if this is 1, you should not print
#                   anything. Otherwise, you should print the
#                   classification and a newline.
# Returns:
#   a0 (int)        Classification
# Exceptions:
#   - If there are an incorrect number of command line args,
#     this function terminates the program with exit code 31
#   - If malloc fails, this function terminates the program with exit code 26
#
# Usage:
#   main.s <M0_PATH> <M1_PATH> <INPUT_PATH> <OUTPUT_PATH>
classify:
    j start
incorrect_args_error:
    li a0 31
    j exit
malloc_error:
    li a0 26
    j exit

start:
    li t0 , 5
    bne a0 , t0 , incorrect_args_error

    addi sp , sp , -52
    sw ra , 0(sp)
    sw s0 , 4(sp) #m0 row
    sw s1 , 8(sp) #m0 col
    sw s2 , 12(sp) # pointer to a1
    sw s3 , 16(sp) #pointer to m0

    sw s4 , 20(sp) #pointer to m1 row
    sw s5 , 24(sp) #pointer to m1 col
    sw s6 , 28(sp) #pointer to m1

    sw s7 , 32(sp) #pointer to input row
    sw s8 , 36(sp) #pointer to input col
    sw s9 , 40(sp) #pointer to input matrix

    sw s10 , 44(sp) #pointer to h
    sw a2 , 48(sp) #store silent mode

    mv s2 , a1 #store a1 pointer in s2


# Read  m0
    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s0 , a0  #allocate row of m0

    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s1 , a0 #allocate col of m0

    lw a0 , 4(s2) #a1(1)
    mv a1 , s0
    mv a2 , s1
    jal ra , read_matrix
    mv s3 , a0  #m0 pointer

    #free space
    #mv a0 , s0
    #jal ra , free
    #mv a0 , s1
    #jal ra , free
    #here i want to free, but later we still need s0 and s1, so do not free now
    
#Read m1
    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s4 , a0

    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s5, a0

    lw a0 , 8(s2) #a1(2)
    mv a1 , s4
    mv a2 , s5
    jal ra , read_matrix
    mv s6 , a0  #m1 pointer

#read input matrix
    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s7 , a0

    li a0 , 4
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s8, a0

    lw a0 , 12(s2) #a1(3)
    mv a1 , s7
    mv a2 , s8
    jal ra , read_matrix
    mv s9 , a0  #m1 pointer

#h = matmul(m0, input)
    #mul t0 , s0 , s8 wrong,s0 and s8 are the base address
    lw t0 , 0(s0)
    lw t1 , 0(s8)
    mul t0 , t0 ,t1 

    slli a0 , t0 , 2
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s10 , a0

    mv a0 , s3
    lw a1 , 0(s0)
    lw a2 , 0(s1)
    mv a3 , s9
    lw a4 , 0(s7)
    lw a5 , 0(s8)
    mv a6 , s10
    jal ra , matmul

#free useless rigister

    mv a0 , s1
    jal ra , free
    mv a0 , s3
    jal ra , free

#relu(h)
    lw t0 , 0(s0)
    lw t1 , 0(s8)
    mul a1 , t0 ,t1 
    mv a0 , s10
    jal ra , relu

#matmul(m1 , h)
    lw t0 , 0(s4)
    lw t1 , 0(s8) #h col == input col
    mul t0 , t0 ,t1 

    slli a0 , t0 , 2
    jal ra , malloc
    beq a0 , x0 , malloc_error
    mv s1 , a0 #the former s1 pointer address  has freed,so reuse 

    mv a0 , s6
    lw a1 , 0(s4)
    lw a2 , 0(s5)
    mv a3 , s10
    lw a4 , 0(s0)
    lw a5 , 0(s8)
    mv a6 , s1
    jal ra , matmul

#write the s1 matmul(m1 , h)
    lw a0 , 16(s2)
    mv a1 , s1
    lw a2 , 0(s4)
    lw a3 , 0(s8)
    jal ra , write_matrix

#argmax(o),s1
    mv a0 , s1
    lw t0 , 0(s4)
    lw t1 , 0(s8)
    mul a1 , t0 , t1
    jal ra , argmax
    mv s3 , a0          #reuse s3

    lw t0 , 48(sp)
    bne t0 , x0 , silent_mode

    jal ra , print_int #a0 maybe not change 
    li a0 , '\n'
    jal ra , print_char
    


silent_mode:
    #free those malloc space except the return address,s3:return address , s2 the argv address
    mv a0, s0
    jal, ra, free
    mv a0, s1
    jal, ra, free
    mv a0, s4
    jal, ra, free
    mv a0, s5
    jal, ra, free
    mv a0, s6
    jal, ra, free
    mv a0, s7
    jal, ra, free
    mv a0, s8
    jal, ra, free
    mv a0, s9
    jal, ra, free
    mv a0, s10
    jal, ra, free

    mv a0, s3
    lw ra , 0(sp)
    lw s0 , 4(sp) #m0 row
    lw s1 , 8(sp) #m0 col
    lw s2 , 12(sp) # pointer to a1
    lw s3 , 16(sp) #pointer to m0

    lw s4 , 20(sp) #pointer to m1 row
    lw s5 , 24(sp) #pointer to m1 col
    lw s6 , 28(sp) #pointer to m1

    lw s7 , 32(sp) #pointer to input row
    lw s8 , 36(sp) #pointer to input col
    lw s9 , 40(sp) #pointer to input matrix

    lw s10 , 44(sp) #pointer to h
    lw a2 , 48(sp) #store silent mode
    addi sp , sp ,52
    jr ra














    # Read pretrained m1


    # Read input matrix


    # Compute h = matmul(m0, input)


    # Compute h = relu(h)


    # Compute o = matmul(m1, h)


    # Write output matrix o


    # Compute and return argmax(o)


    # If enabled, print argmax(o) and newline


    jr ra

