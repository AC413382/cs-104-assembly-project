# Windows Assembly

# Main function to open file

cmp rdi, 2
jne error

mov rsi, 0 
cmp rax, 0 
jlt error 

mov rbx, rax
sub rsp, 16

# Loop Function 

# Block 1
mov rdi, rbx
mov rsi, rsp
mov rdx, 1

# Block 2
mov rdi, 1
mov rsi, rsp
mov rdx 1

cmp rax, 1
jne error 
jmp loop

Done:
    mov rdi, 0

Error:
    mov rdi, 1


