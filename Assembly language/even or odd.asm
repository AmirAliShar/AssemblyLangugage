.model small
.stack 100h

.data
    msg db 0Dh,0Ah, "Enter a number: $"
    even_msg db 0Dh,0Ah, "The number is even.$"
    odd_msg db 0Dh,0Ah, "The number is odd.$"

.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, msg
    mov ah, 9
    int 21h    ; Display "Enter a number: "

    mov ah, 1
    int 21h    ; Read the input character

    sub al, '0'  ; Convert ASCII to numeric value

    mov ah, 0
    div byte ptr [2] ; Divide the number by 2

    cmp ah, 0  ; Check remainder
    je even    ; If remainder is 0, it's even

odd:
    lea dx, odd_msg
    mov ah, 9
    int 21h
    jmp end_program

even:
    lea dx, even_msg
    mov ah, 9
    int 21h

end_program:
    mov ah, 4Ch
    int 21h    ; Exit the program

main endp
end main
