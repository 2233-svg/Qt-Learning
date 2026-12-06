option casemap:none
.code
PUBLIC arch_array_sum
PUBLIC arch_array_add

; RCX=pointer, RDX=count. Zero count returns before the first load.
arch_array_sum PROC
    xor eax, eax
    xor r8d, r8d
    test rdx, rdx
    jz array_sum_done
array_sum_loop:
    add rax, QWORD PTR [rcx+r8*8]
    inc r8
    cmp r8, rdx
    jb array_sum_loop
array_sum_done:
    ret
arch_array_sum ENDP

; RCX=pointer, RDX=count, R8=delta.
arch_array_add PROC
    xor r9d, r9d
    test rdx, rdx
    jz array_add_done
array_add_loop:
    add QWORD PTR [rcx+r9*8], r8
    inc r9
    cmp r9, rdx
    jb array_add_loop
array_add_done:
    ret
arch_array_add ENDP
END
