.globl relu

.text
# ==============================================================================
# FUNCTION: Performs an inplace element-wise ReLU on an array of ints
# Arguments:
#   a0 (int*) is the pointer to the array
#   a1 (int)  is the # of elements in the array
# Returns:
#   None
# Exceptions:
#   - If the length of the array is less than 1,
#     this function terminates the program with error code 36
# ==============================================================================

relu:
    # Prologue
    addi t0 , x0 , 1
    bge a1 , t0 , loop_start
    li a0 , 36
    j exit


loop_start:
    li t0 , 0
    mv t1 , a1
   

loop_continue:
    slli  t2 ,t0 ,2
    add t2 , t2 , a0
    lw t3 , 0(t2)
    bge t3 , x0 , loop_end
    sw x0 , 0(t2)

loop_end:
    addi t0 , t0 , 1
    blt t0 , t1 , loop_continue


    # Epilogue


    jr ra