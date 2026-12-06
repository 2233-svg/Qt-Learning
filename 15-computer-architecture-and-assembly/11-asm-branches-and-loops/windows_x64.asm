option casemap:none
.code
PUBLIC arch_sum_to_n
PUBLIC arch_signed_max
PUBLIC arch_unsigned_max

arch_sum_to_n PROC
    xor eax, eax
    xor r8d, r8d
    test rcx, rcx
    jz sum_done
sum_loop:
    inc r8
    add rax, r8
    cmp r8, rcx
    jb sum_loop
sum_done:
    ret
arch_sum_to_n ENDP

arch_signed_max PROC
    mov rax, rcx
    cmp rcx, rdx
    jge signed_done
    mov rax, rdx
signed_done:
    ret
arch_signed_max ENDP

arch_unsigned_max PROC
    mov rax, rcx
    cmp rcx, rdx
    jae unsigned_done
    mov rax, rdx
unsigned_done:
    ret
arch_unsigned_max ENDP
END
