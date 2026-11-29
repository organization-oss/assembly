    .section .rodata
msg:
    .asciz "hello from assembly"

    .text
    .globl main
    .type main, @function
main:
    lea msg(%rip), %rdi
    call puts@PLT
    xor %eax, %eax
    ret
    .size main, .-main
