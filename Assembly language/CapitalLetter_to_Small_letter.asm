
;Write the program to convert the Capital letter into small letter
.model small
.stack 100h
.data 
.code
main proc
    
    ;Take the input 
    ; As a=97 and A=65 ,difference =32 so we convert capital to small we add 32
    mov ah,1
    int 21h
    
    mov dl,al
    add dl,32
    
    ;print the letter
    mov ah,2
    int 21h
    
endp
end main




