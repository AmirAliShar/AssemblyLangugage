.model small
.stack 100h
.data 
.code
main proc
    mov cx,9
    mov dx,49
    
    test:
          
    mov ah,2
    int 21h 
    add dx,1
    loop test
endp
end main
    