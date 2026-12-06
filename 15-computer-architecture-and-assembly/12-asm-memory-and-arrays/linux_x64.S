.intel_syntax noprefix
.text
.globl arch_array_sum
.type arch_array_sum, @function
arch_array_sum:
    xor eax, eax
    xor ecx, ecx
    test rsi, rsi
    jz .Larray_sum_done
.Larray_sum_loop:
    add rax, QWORD PTR [rdi+rcx*8]
    inc rcx
    cmp rcx, rsi
    jb .Larray_sum_loop
.Larray_sum_done:
    ret
.size arch_array_sum, .-arch_array_sum

.globl arch_array_add
.type arch_array_add, @function
arch_array_add:
    xor ecx, ecx
    test rsi, rsi
    jz .Larray_add_done
.Larray_add_loop:
    add QWORD PTR [rdi+rcx*8], rdx
    inc rcx
    cmp rcx, rsi
    jb .Larray_add_loop
.Larray_add_done:
    ret
.size arch_array_add, .-arch_array_add
.section .note.GNU-stack,"",@progbits
