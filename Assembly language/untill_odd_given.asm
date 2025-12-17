.model small
.stack 100h
.data
even_msg db 'The number is even. Repeat... $'
odd_msg db 'Enter an odd number: $'
final_msg db 'Program ended. $'

.code
main proc
    mov ax, @data       ; Initialize data segment
    mov ds, ax

repeat1:
    lea dx, odd_msg     ; Load odd message
    mov ah, 9           ; DOS function to display string
    int 21h

    mov ah, 1           ; DOS function to read character
    int 21h             ; Character input from user
    sub al, '0'         ; Convert ASCII to number

    and al, 1           ; Check if the number is odd (AL & 1)
    jz repeat2          ; If zero flag set, number is even, jump to repeat2

    lea dx, final_msg   ; Load final message
    mov ah,9            ; Display final message
    int 21h
    jmp go_end          ; End the program

repeat2:
    lea dx, even_msg    ; Load even message
    mov ah, 9           ; Display even message
    int 21h
    jmp repeat1         ; Go back to repeat

go_end:
    mov ah, 4ch         ; DOS terminate program
    int 21h
main endp
end main
