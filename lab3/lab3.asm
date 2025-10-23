global _start

section .text
_start:
    ; write(stdout, message, 7)
    mov rax, 1          ; syscall: write
    mov rdi, 1          ; fd = stdout
    mov rsi, message    ; buffer
    mov rdx, 19          ; length
    syscall

    ; exit(0)
    mov rax, 60         ; syscall: exit
    xor rdi, rdi        ; status = 0
    syscall

section .data
message: db "KI-241 Kumanovskyi", 10