section .data
    ; Part A: Required data declarations
    byte_value    db  0x2A
    word_value    dw  0x1234
    dword_value   dd  0x12345678
    qword_value   dq  0x1122334455667788
    first_number  dq  125
    second_number dq  8
    signed_number dq  -37

    ; Required constant
    MULTIPLIER    equ 3

section .bss
    ; Part B Task 2: Storage for loaded values
    saved_byte    resq 1
    saved_word    resq 1
    saved_dword   resq 1
    saved_qword   resq 1
    saved_first   resq 1
    saved_second  resq 1

    ; Part C: Arithmetic results
    add_result    resq 1   ; Expected: 133 (125 + 8)
    sub_result    resq 1   ; Expected: 117 (125 - 8)
    mul_result    resq 1   ; Expected: 1000 (125 * 8)
    div_quotient  resq 1   ; Expected: 15  (125 / 8)
    div_remainder resq 1   ; Expected: 5   (125 % 8)
    signed_result resq 1   ; Expected: -29 (-37 + 8)

section .text
    global main

main:
    mov rbp, rsp; for correct debugging
    ; --- Part B, Task 1: Load values into registers ---
    movzx r8,  byte [byte_value]      ; Zero-extend 8-bit byte to 64-bit R8
    movzx r9,  word [word_value]      ; Zero-extend 16-bit word to 64-bit R9
    mov   eax, [dword_value]          ; Load 32-bit dword into EAX (upper 32 bits of RAX zeroed)
    mov   r10, qword [qword_value]    ; Load 64-bit qword into R10
    mov   rax, qword [first_number]   ; Load 125 into RAX
    mov   rbx, qword [second_number]  ; Load 8 into RBX

    ; --- Part B, Task 2: Store loaded values into .bss memory ---
    mov   qword [saved_byte],   r8
    mov   qword [saved_word],   r9
    mov   qword [saved_dword],  rax
    mov   qword [saved_qword],  r10
    mov   qword [saved_first],  rax
    mov   qword [saved_second], rbx

    ; --- Part C: Basic arithmetic operations ---
    ; 1. Addition: first_number + second_number = 125 + 8 = 133
    mov   rax, qword [first_number]
    add   rax, qword [second_number]
    mov   qword [add_result], rax

    ; 2. Subtraction: first_number - second_number = 125 - 8 = 117
    mov   rax, qword [first_number]
    sub   rax, qword [second_number]
    mov   qword [sub_result], rax

    ; 3. Multiplication (signed/general IMUL): first_number * second_number = 125 * 8 = 1000
    mov   rax, qword [first_number]
    imul  rax, qword [second_number]
    mov   qword [mul_result], rax

    ; 4. Unsigned division (DIV): 125 / 8 -> quotient = 15 (RAX), remainder = 5 (RDX)
    xor   rdx, rdx                    ; Clear RDX before 128-bit dividend RDX:RAX
    mov   rax, qword [first_number]
    mov   rcx, qword [second_number]
    div   rcx                         ; RAX = RDX:RAX / RCX, RDX = RDX:RAX % RCX
    mov   qword [div_quotient],  rax
    mov   qword [div_remainder], rdx

    ; 5. Signed arithmetic: signed_number + second_number = -37 + 8 = -29
    mov   rax, qword [signed_number]
    add   rax, qword [second_number]
    mov   qword [signed_result], rax

    xor   rax, rax
    ret 