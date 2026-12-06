.intel_syntax noprefix
.text
.globl arch_call_cpp
.type arch_call_cpp, @function
arch_call_cpp:
    .cfi_startproc
    sub rsp, 8
    .cfi_def_cfa_offset 16
    call arch_cpp_mix@PLT
    add rax, 1
    add rsp, 8
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.size arch_call_cpp, .-arch_call_cpp

.globl arch_sum_five
.type arch_sum_five, @function
arch_sum_five:
    lea rax, [rdi+rsi]
    add rax, rdx
    add rax, rcx
    add rax, r8
    ret
.size arch_sum_five, .-arch_sum_five
.section .note.GNU-stack,"",@progbits
