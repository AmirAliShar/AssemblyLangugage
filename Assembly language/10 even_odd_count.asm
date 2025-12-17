.model small
.stack 100h
.data                              
    prompt db 'Enter a number: ',0Dh,0Ah,"$"
    even_msg db 'Even count:',0Dh,0AH,"$"
    odd_msg db 'Odd count:' ,0dh,0AH,"$"
    input db ? ; To store the user input character
    even_count dw 0 ; To store the count of even numbers
    odd_count dw 0 ; To store the count of odd numbers

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Initialize counters
    mov cx, 10        ; Loop 10 times

input_loop:
    ; Display prompt message
    mov ah, 09h
    lea dx, prompt
    int 21h

    ; Read character input from user
    mov ah, 01h
    int 21h

    ; Store input character
    sub al, '0'       ; Convert ASCII to numeric
    mov input, al     ; Store the input for later use

    ; Check if the number is even or odd
    mov ax, 0
    mov al, input
    test al, 1        ; Test the least significant bit
    jz is_even

is_odd:
    inc word ptr odd_count
    jmp check_loop

is_even:
    inc word ptr even_count

check_loop:
    loop input_loop

    ; Display even count message
    mov ah, 09h
    lea dx, even_msg
    int 21h

    ; Convert even count to ASCII and display it
    mov ax, even_count
    call print_number

    ; Display odd count message
    mov ah, 09h
    lea dx, odd_msg
    int 21h

    ; Convert odd count to ASCII and display it
    mov ax, odd_count
    call print_number

    ; Exit program
    mov ah, 4Ch
    int 21h

main endp

print_number proc
    ; Print AX as a decimal number
    push ax
    mov cx, 0

print_loop:
    xor dx, dx
    mov bx, 10
    div bx
    push dx
    inc cx
    test ax, ax
    jnz print_loop

print_digit:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_digit

    pop ax
    ret
print_number endp

end main
