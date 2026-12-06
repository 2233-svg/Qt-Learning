.intel_syntax noprefix
.text
.globl arch_register_mix
.type arch_register_mix, @function
arch_register_mix:
    lea rax, [rdi+rsi]           # System V: RDI=a, RSI=b, RAX=result.
    xor rax, 0x55
    ret
.size arch_register_mix, .-arch_register_mix

.globl arch_zero_extend32
.type arch_zero_extend32, @function
arch_zero_extend32:
    mov eax, edi
    ret
.size arch_zero_extend32, .-arch_zero_extend32
.section .note.GNU-stack,"",@progbits
