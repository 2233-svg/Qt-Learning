option casemap:none
.code
PUBLIC arch_register_mix
PUBLIC arch_zero_extend32

; Windows x64: RCX=a, RDX=b, RAX=result. These leaf functions change only volatile registers.
arch_register_mix PROC
    lea rax, [rcx+rdx]
    xor rax, 055h
    ret
arch_register_mix ENDP

arch_zero_extend32 PROC
    mov eax, ecx                 ; Writing EAX zeroes the upper half of RAX.
    ret
arch_zero_extend32 ENDP
END
