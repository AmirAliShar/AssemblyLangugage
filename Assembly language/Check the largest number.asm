.model small
.stack 100h
.data
    msg1 db "Enter the first number: $"
    msg2 db "Enter the second number: $"
    larger_msg db "Larger number is: $"
    smaller_msg db "Smaller number is: $"
    newline db 13, 10, '$'  ; New line characters (Carriage return and Line feed)
    num1 db ?               ; Variable to store the first number
    num2 db ?               ; Variable to store the second number

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Prompt user for the first number
    mov dx, offset msg1
    mov ah, 9
    int 21h

    ; Read first number from keyboard
    mov ah, 1
    int 21h
    sub al, '0'            ; Convert ASCII to integer
    mov num1, al           ; Store the first number

    ; New line for formatting
    mov dx, offset newline
    mov ah, 9
    int 21h

    ; Prompt user for the second number
    mov dx, offset msg2
    mov ah, 9
    int 21h

    ; Read second number from keyboard
    mov ah, 1
    int 21h
    sub al, '0'            ; Convert ASCII to integer
    mov num2, al           ; Store the second number

    ; New line for formatting
    mov dx, offset newline
    mov ah, 9
    int 21h

    ; Compare the two numbers
    mov al, num1
    cmp al, num2
    jg  num1_is_larger     ; Jump if num1 > num2
    jl  num2_is_larger     ; Jump if num1 < num2

    ; If numbers are equal, output both
    ;mov dx, offset larger_msg
    ;mov ah, 9
    ;int 21h

    ;mov al, num1
    ;call print_num
    ;jmp end_program

num1_is_larger:
    ; Display that num1 is larger
    mov dx, offset larger_msg
    mov ah, 9
    int 21h

    mov al, num1
    call print_num
    jmp end_program

num2_is_larger:
    ; Display that num2 is larger
    mov dx, offset larger_msg
    mov ah, 9
    int 21h

    mov al, num2
    call print_num

end_program:
    ; Exit program
    mov ah, 4Ch
    int 21h
main endp

; Subroutine to print a single digit number
print_num proc
    add al, '0'            ; Convert number to ASCII
    mov dl, al             ; Move character to DL for output
    mov ah, 2
    int 21h
    ret
print_num endp

end main

   


