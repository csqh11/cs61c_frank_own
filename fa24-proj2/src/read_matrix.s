.globl read_matrix

.text
# ==============================================================================
# FUNCTION: Allocates memory and reads in a binary file as a matrix of integers
#
# FILE FORMAT:
#   The first 8 bytes are two 4 byte ints representing the # of rows and columns
#   in the matrix. Every 4 bytes afterwards is an element of the matrix in
#   row-major order.
# Arguments:
#   a0 (char*) is the pointer to string representing the filename
#   a1 (int*)  is a pointer to an integer, we will set it to the number of rows
#   a2 (int*)  is a pointer to an integer, we will set it to the number of columns
# Returns:
#   a0 (int*)  is the pointer to the matrix in memory
# Exceptions:
#   - If malloc returns an error,
#     this function terminates the program with error code 26
#   - If you receive an fopen error or eof,
#     this function terminates the program with error code 27
#   - If you receive an fclose error or eof,
#     this function terminates the program with error code 28
#   - If you receive an fread error or eof,
#     this function terminates the program with error code 29
# ==============================================================================
read_matrix:
    j start

malloc_error:
    li a0 , 26
    j exit

fopen_error:
    li a0 , 27
    j exit

fclose_error:
    li a0 , 28
    j exit

fread_error:
    li a0 , 29
    j exit




start:
    # Prologue 
    addi sp , sp , -24
    sw ra , 0(sp)
    sw s0 , 4(sp)
    sw s1 , 8(sp)
    sw s2 , 12(sp) #temporary file desciptioer
    sw s3 , 16(sp) #the size of matrix
    sw s4 , 20(sp) #the malloc pointer

    mv s0 , a1  #pointer-rows
    mv s1 , a2  #pointer-columns

    #acquire the pointer to file
    li a1 , 0
    jal ra , fopen
    addi t0 , x0 , -1
    beq t0 , a0 , fopen_error
    mv s2 , a0  #later a0 will change,we still need use the value of fopen' a0

    #read rows
    mv a1 , s0
    li a2 , 4
    jal ra , fread
    li t0 , 4
    bne a0 , t0 , fread_error 

    #read columns
    mv a0 , s2
    mv a1 , s1
    li a2 , 4
    jal ra , fread
    li t0 , 4
    bne a0 , t0 , fread_error

    #malloc 
    lw t0 , 0(s0)
    lw t1 , 0(s1)
    mul s3 , t0 ,t1 #later will use,so use the stack
    slli s3 , s3 ,2
    mv a0 , s3
    jal ra , malloc
    beq a0 , x0 , malloc_error

    #write the content
    mv s4 , a0 #store the malloc pointer
    mv a1 , a0
    mv a0 , s2
    mv a2 , s3
    jal ra ,fread
    bne a0 , s3 , fread_error

    mv a0 , s2
    jal ra , fclose
    bne a0 , x0 , fclose_error

    mv a0 , s4
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    addi sp , sp , 24

    jr ra
















