.model small
.stack 100h
.data 
.code
;Write the program to print A to Z letter
main proc
    mov cx,26 ; 26 leter
    mov dx,65 ; Start from A 
    
    test:
       mov ah,2
       int 21h
       add dx,1
     loop test 
 main endp

