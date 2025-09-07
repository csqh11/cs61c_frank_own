.globl dot

.text
# =======================================================
# FUNCTION: Dot product of 2 int arrays
# Arguments:
#   a0 (int*) is the pointer to the start of arr0
#   a1 (int*) is the pointer to the start of arr1
#   a2 (int)  is the number of elements to use
#   a3 (int)  is the stride of arr0
#   a4 (int)  is the stride of arr1
# Returns:
#   a0 (int)  is the dot product of arr0 and arr1
# Exceptions:
#   - If the number of elements to use is less than 1,
#     this function terminates the program with error code 36
#   - If the stride of either array is less than 1,
#     this function terminates the program with error code 37
# =======================================================
dot:

    # Prologue
    addi t0 , x0 , 1
    blt a2 , t0 , 1_error_condi
    blt a3 , t0 , 2_error_condi
    blt a4 , t0 , 2_error_condi
    j loop_start
    
    
    
1_error_condi:
    li a0 , 36
    j exit
    
2_error_condi:
    li a0 , 37
    j exit
    


loop_start:
    li t0 , 0 # i in c
    mv t1 , x0 #dot product
    
    li t3 , 0  #array1
    li t4 , 0  #array2
    
    
loop_continue:
    slli a5 , t3 , 2
    slli a6 ,t4 , 2
    add a5 , a5 , a0
    add a6 , a6 ,a1
    lw a5 , 0(a5)
    lw a6 , 0(a6)
    
    mul a5 , a5 ,a6
    add t1 , t1 , a5
    
    add t3 , t3 ,a3
    add t4 , t4 ,a4
    
    addi t0 , t0 , 1
    blt t0 , a2 , loop_continue
    
    
    
    
loop_end:
    mv a0 , t1
    # Epilogue


    jr ra
