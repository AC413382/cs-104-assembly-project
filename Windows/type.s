
# Monmouth University CS-104 Project 1
# Type command in assembly 

.intel_syntax noprefix
.text
.globl main

main:
    # Check that exactly 2 arguments were provided
    cmp rdi, 2
    jne error

    # Get the filename from argv[1]
    mov rdi, [rsi + 8]
    add rsi, 8

    # Open the file (read-only)
    mov rsi, 0
    mov rdx, 0
    mov rax, 2
    syscall

    # Check whether the file opened successfully
    cmp rax, 0
    jl error

    # Save the file descriptor
    mov rbx, rax

    # Reserve 16 bytes of stack space
    sub rsp, 16

loop:
    # Read one character from the file
    mov rdi, rbx
    mov rsi, rsp
    mov rdx, 1
    mov rax, 0
    syscall

    # Check the result of read
    cmp rax, 0
    je done
    jl error

    # Write the character to the screen
    mov rdi, 1
    mov rsi, rsp
    mov rdx, 1
    mov rax, 1
    syscall

    # Check whether write succeeded
    cmp rax, 1
    jne error

    # Repeat for the next character
    jmp loop

done:
    # Exit successfully
    mov rdi, 0
    mov rax, 60
    syscall

error:
    # Exit with an error
    mov rdi, 1
    mov rax, 60
    syscall


