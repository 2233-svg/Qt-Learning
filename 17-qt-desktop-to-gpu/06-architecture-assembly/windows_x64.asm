option casemap:none
.code
PUBLIC course_popcount
course_popcount PROC
    xor eax, eax
    test rcx, rcx
    jz count_done
count_loop:
    lea rdx, [rcx-1]
    and rcx, rdx
    inc rax
    test rcx, rcx
    jnz count_loop
count_done:
    ret
course_popcount ENDP
END
