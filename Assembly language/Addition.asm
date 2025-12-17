
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
.model small
.stack 100h
.data
.code
main proc
    
    ;Write a program for add two number
    
    ;Take the first number as input
    mov ah,1
    int 21h
    
    ; Save the first number in the register
    mov bl,al
    
    ;Take the second number
    mov al,1
    int 21h
    
    ;Add the both number
    add bl,al 
    sub bl,48 
    
    mov dl,bl
    
    mov ah  ,2
    int 21h
    
  
endp
end main
ret


                                        

