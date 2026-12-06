.intel_syntax noprefix
.text
.globl arch_sum_to_n
.type arch_sum_to_n, @function
arch_sum_to_n:
    xor eax, eax
    xor r8d, r8d
    test rdi, rdi
    jz .Lsum_done
.Lsum_loop:
    inc r8
    add rax, r8
    cmp r8, rdi
    jb .Lsum_loop
.Lsum_done:
    ret
.size arch_sum_to_n, .-arch_sum_to_n

.globl arch_signed_max
.type arch_signed_max, @function
arch_signed_max:
    mov rax, rdi
    cmp rdi, rsi
    jge .Lsigned_done
    mov rax, rsi
.Lsigned_done:
    ret
.size arch_signed_max, .-arch_signed_max

.globl arch_unsigned_max
.type arch_unsigned_max, @function
arch_unsigned_max:
    mov rax, rdi
    cmp rdi, rsi
    jae .Lunsigned_done
    mov rax, rsi
.Lunsigned_done:
    ret
.size arch_unsigned_max, .-arch_unsigned_max
.section .note.GNU-stack,"",@progbits
