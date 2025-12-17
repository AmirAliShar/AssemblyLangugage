
;Write the program which convert the small letter into capital letter
.model small
.stack 100h
.data
.code
main proc
    
    ;Take the input
    mov ah,1
    int 21h
    
    mov dl,al
    sub dl,32
    
    ;print the letter
    mov ah,2
    int 21h
    
endp
end main