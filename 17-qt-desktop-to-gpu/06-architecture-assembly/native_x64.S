.intel_syntax noprefix
.text
.globl course_popcount
#ifdef __ELF__
.type course_popcount, @function
#endif
course_popcount:
#ifndef _WIN32
    mov rcx, rdi
#endif
    xor eax, eax
    test rcx, rcx
    jz .Ldone
.Lloop:
    lea rdx, [rcx-1]
    and rcx, rdx
    inc rax
    test rcx, rcx
    jnz .Lloop
.Ldone:
    ret
#ifdef __ELF__
.size course_popcount, .-course_popcount
.section .note.GNU-stack,"",@progbits
#endif
