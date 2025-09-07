.globl abs

#test code
#.data
#test : .word -3 0 100
#test code


.text
# =================================================================
# FUNCTION: Given an int return its absolute value.
# Arguments:
#   a0 (int*) is a pointer to the input integer
# Returns:
#   None
# =================================================================
abs:
    # Prologue
    lw t0 , 0(a0)


    # PASTE HERE
    bge t0 , x0 , finish
    sub t0 , x0 , t0
    
    sw t0 , 0(a0)
    # Epilogue
    finish:
    jr ra
