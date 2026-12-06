option casemap:none
EXTERN arch_cpp_mix:PROC
.code
PUBLIC arch_call_cpp
PUBLIC arch_sum_five

; Entry RSP is 8 modulo 16. Reserve 32-byte shadow space + 8-byte alignment.
; FRAME/.allocstack also emit unwind information for this non-leaf function.
arch_call_cpp PROC FRAME
    sub rsp, 28h
    .allocstack 28h
    .endprolog
    call arch_cpp_mix
    add rax, 1
    add rsp, 28h
    ret
arch_call_cpp ENDP

; Return address at [rsp], shadow space at [rsp+8..39], fifth argument at [rsp+40].
arch_sum_five PROC
    lea rax, [rcx+rdx]
    add rax, r8
    add rax, r9
    add rax, QWORD PTR [rsp+28h]
    ret
arch_sum_five ENDP
END
